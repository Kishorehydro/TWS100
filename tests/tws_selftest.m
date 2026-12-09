% tws_selftest  Checks the +tws functions on the real data (Godavari).
% Run from anywhere: run('tests/tws_selftest.m'). Log: tests/output/tws_selftest_log.txt
testDir = fileparts(mfilename('fullpath'));
addpath(fileparts(testDir));          % repository root, so the +tws package is found
outDir = fullfile(testDir, 'output');
if ~isfolder(outDir), mkdir(outDir); end
logf = fullfile(outDir, 'tws_selftest_log.txt');
if isfile(logf), delete(logf); end
diary(logf); diary on
fprintf('TWS100 self-test %s, MATLAB %s\n', string(datetime('now')), version);
try
    paths = tws.dataPaths();
    f = fieldnames(paths);
    for k = 1:numel(f)
        fprintf('%-18s %s\n', f{k}, paths.(f{k}));
    end
    S = shaperead(char(paths.BasinShp));
    i = find(strcmpi({S.RIVER_BASI}, 'Godavari'), 1);
    poly = [S(i).X(:) S(i).Y(:)];
    fprintf('Polygon rows %d, NaN rows %d\n', size(poly, 1), nnz(any(isnan(poly), 2)));

    jobs = {
        'JPL',  paths.JPL,  'lwe_thickness', 'lat', 'lon', 'time', true
        'CSR',  paths.CSR,  'lwe_thickness', 'lat', 'lon', 'time', false
        'GSFC', paths.GSFC, 'lwe_thickness', 'lat', 'lon', 'time', false
        'IMD',  paths.IMD,  'RAINFALL', 'LATITUDE', 'LONGITUDE', 'time', false
        'GPCP', paths.GPCP, 'tp_monthly_total', 'lat', 'lon', 'time', false
        'ERA5', paths.ERA5, 'tp_monthly_total', 'latitude', 'longitude', 'valid_time', false
        'H19',  paths.H19_JPL_ERA5, 'TWS', 'lat', 'lon', 'time', false
        'D23',  paths.D23, 'twsa_rec', 'lat', 'lon', 'time', false
        'L21',  paths.L21, 'lwe_thickness', 'lat', 'lon', 'time', false
        'M25',  paths.M25, 'bnml_twsa', 'latitude', 'longitude', 'time', false
        'P25',  paths.P25_LSTM, 'TWSA', 'lat', 'lon', 'time', false
        'TS_RF', paths.TS_RF, 'TWSA', 'lat', 'lon', 'time', false};
    D = struct();
    for j = 1:size(jobs, 1)
        tic;
        [d, t, la, lo, mn, St] = tws.loadBasinDataset(jobs{j, 2}, jobs{j, 3}, jobs{j, 4}, jobs{j, 5}, jobs{j, 6}, poly, jobs{j, 1}, struct('applyGain', jobs{j, 7}));
        fprintf('[%5.1fs] ok=%d %s | units=%s gain=%d | range %.2f..%.2f\n', toc, St.ok, St.msg, St.units, St.gainApplied, min(d(:)), max(d(:)));
        D.(jobs{j, 1}) = struct('data', d, 'time', t, 'lat', la, 'lon', lo, 'mn', mn, 'name', jobs{j, 1});
    end

    tic; G = tws.gldasStorage(paths.GLDAS_NOAH_v21, poly); fprintf('[%5.1fs] %s\n', toc, G.msg);
    W = tws.loadCGWB(paths.CGWB, poly);
    fprintf('CGWB wells %d, %s to %s; May-2005 mean depth %.2f m, mean GWSA range %.0f..%.0f mm\n', W.nWells, ...
        string(W.time(1)), string(W.time(end)), W.meanDepth(find(W.time == datetime(2005,5,1))), min(W.meanGWSA), max(W.meanGWSA));

    TW = D.JPL; TW.data = 10 * TW.data; TW.name = 'JPL';
    R = tws.computeGWSA(TW, G);
    fprintf('GWSA JPL: %d points, %s to %s, basin range %.0f..%.0f mm\n', size(R.gwsa, 1), ...
        string(R.time(1)), string(R.time(end)), min(R.basin), max(R.basin));
    sel = ismember(R.time, W.time);
    [tf, loc] = ismember(R.time(sel), W.time);
    c = corrcoef(R.basin(sel), W.meanGWSA(loc(tf)), 'rows', 'complete');
    fprintf('Correlation GRACE GWSA vs CGWB GWSA (n=%d): %.2f\n', nnz(sel), c(1, 2));

    ser = struct('mn', {}, 'y', {});
    for nm = {'JPL', 'CSR', 'GSFC'}
        X = D.(nm{1});
        ser(end+1) = struct('mn', X.mn, 'y', 10 * tws.weightedMean(X.data, X.lat)); %#ok<SAGROW>
    end
    M = tws.seriesMean(ser, min([ser.mn]):max([ser.mn]));
    fprintf('Mean of 3 GRACE: %d months, max n=%d, last month %s\n', numel(M.mn), max(M.n), string(tws.mnToDate(M.mn(end))));
    A = tws.anomaly(M.mean, tws.mnToDate(M.mn), 'seasonal', [2004 2009]);
    fprintf('Seasonal anomaly std %.1f mm (raw %.1f)\n', std(A, 'omitnan'), std(M.mean, 'omitnan'));

    % Uncertainty of the This-Study RF reconstruction against JPL
    tAx = (datetime(2002, 4, 1):calmonths(1):datetime(2024, 12, 1))';
    rf = D.TS_RF;
    pred = tws.alignMonths(rf.data, rf.time, tAx);
    obs = tws.alignMonths(10 * D.JPL.data, D.JPL.time, tAx);
    obs = tws.regridPoints(obs, D.JPL.lat, D.JPL.lon, rf.lat, rf.lon);
    tic; U = tws.reconUncertainty(pred, obs, rf.lat, rf.lon, tAx, struct('nMembers', 50, 'trendYears', [2003 2024]));
    fprintf('[%5.1fs] RF uncertainty: mean phi %.2f, mean sigma %.1f mm, median k %.0f km\n', toc, mean(U.sar.phi), mean(U.sar.sigEps), median(U.sar.k, 'omitnan'));
    disp(U.summary.table);

    % GRACE-REC basin run, 2000-2024, IMD precipitation and GLDAS temperature
    [Tk, tT, laT, loT] = tws.loadBasinDataset(paths.GLDAS_NOAH_v21, 'Tair_f_inst', 'lat', 'lon', 'time', poly, 'GLDAS T');
    tAx2 = (datetime(2000, 1, 1):calmonths(1):datetime(2024, 12, 1))';
    Pb = tws.alignMonths(tws.weightedMean(D.IMD.data, D.IMD.lat), D.IMD.time, tAx2);
    Tb = tws.alignMonths(tws.weightedMean(Tk, laT) - 273.15, tT, tAx2);
    Ob = tws.alignMonths(10 * tws.weightedMean(D.JPL.data, D.JPL.lat), D.JPL.time, tAx2);
    fprintf('IMD basin P mean %.1f (units %s); T mean %.1f C\n', mean(Pb, 'omitnan'), 'see IMD line', mean(Tb, 'omitnan'));
    rng(42);
    tic; G2 = tws.grecRun(Pb, Tb, Ob, 19, 78, tAx2, struct('nSamples', 50, 'trendYears', [2003 2024]));
    C = G2.calib{1};
    fprintf('[%5.1fs] GRACE-REC: a=%.2f b=%.2f beta=%.3f r=%.2f\n', toc, C.best(1), C.best(2), C.best(3), C.r);
    disp(G2.summary.table);
    fprintf('SELFTEST DONE\n');
catch ME
    fprintf(2, 'SELFTEST ERROR: %s\n', getReport(ME, 'extended', 'hyperlinks', 'off'));
end
diary off
