function results = tws_v3_test(dataRoot, varargin)
%TWS_V3_TEST End-to-end test of TWS100 v3 (registry, data folder, layout).
%   tws_v3_test(DATAROOT) runs from the project's tests folder. DATAROOT is
%   the folder that holds the data (the original Data folder or an
%   unpacked Zenodo download). Options (name-value):
%     'Regions'  true/false  multi-region loads (default true)
%     'Moved'    true/false  copy the project to tempdir and run from there
%     'Unc'      true/false  run GRACE-REC on Godavari (default true)
%     'Godavari' true/false  Godavari checks against v2 (default true)
%   Log, CSV tables and screenshots go to <project>/tests/output.
p = inputParser;
p.addParameter('Regions', true);
p.addParameter('Moved', true);
p.addParameter('Unc', true);
p.addParameter('Godavari', true);
p.parse(varargin{:});
opt = p.Results;

testDir = fileparts(mfilename('fullpath'));
proj = fileparts(testDir);
outDir = fullfile(testDir, 'output');
if ~isfolder(outDir), mkdir(outDir); end
logf = fullfile(outDir, 'tws_v3_test_log.txt');
if isfile(logf), delete(logf); end
diary(logf); diary on
results = struct('name', {}, 'pass', {}, 'detail', {});
oldDir = cd(proj);
cleanup = onCleanup(@() cd(oldDir));
fprintf('TWS100 v3 test, %s\nproject: %s\ndata: %s\nMATLAB %s\n', string(datetime('now')), proj, dataRoot, version);

% isolate from older copies on the path
op = strsplit(path, pathsep);
for k = 1:numel(op)
    if isfolder(fullfile(op{k}, '+tws')) && ~strcmpi(op{k}, fullfile(proj, 'src'))
        rmpath(op{k});
        fprintf('removed from path: %s\n', op{k});
    end
end
addpath(proj);
addpath(fullfile(proj, 'src'));
uf = fullfile(proj, 'config', 'user_datasets.json');
if isfile(uf), delete(uf); end
setenv('TWS100_DATA', '');
if ispref('TWS100'), rmpref('TWS100'); end
clear('TWS100');
delete(findall(groot, 'Type', 'figure'));
fprintf('which TWS100: %s\nwhich tws.registry: %s\n', which('TWS100'), which('tws.registry'));

%% 1. package
try
    cases = {'cm', 10; 'cm of equivalent water thickness', 10; 'mm', 1; 'm', 1000; 'kg m-2', 1; 'K', 1; '', 1};
    ok = true;
    for k = 1:size(cases, 1)
        f = tws.unitFactor(cases{k, 1});
        ok = ok && f == cases{k, 2};
    end
    add('unitFactor cm/mm/m/kg m-2/K/empty', ok, '');
    R = tws.registry(true);
    add('registry read', numel(R.datasets) > 30, sprintf('%d datasets, %d boundary layers, %d well files', ...
        numel(R.datasets), numel(R.boundaries), numel(R.wells)));
    T = tws.checkData(dataRoot, false);
    writetable(T, fullfile(outDir, 'data_check.csv'));
    miss = T(strcmp(T.Status, 'MISSING'), :);
    add('data check', true, sprintf('%d of %d found; missing: %s', height(T) - height(miss), height(T), strjoin(miss.Id', ', ')));
    disp(T(:, {'Kind', 'Id', 'ReadByApp', 'Status', 'SizeMB'}));
    r0 = tws.dataRoots('');
    add('no absolute default paths', ~any(contains(lower(r0), 'e:\papers')) || contains(lower(proj), 'e:\papers'), strjoin(r0, ' | '));
catch ME
    add('package', false, ME.message);
end

%% 1b. metadata inspection, variable identification, units
try
    U = @(u, q) tws.unitInfo(u, q);
    uc = {'cm', 'tws', 'convert', 10; 'cm of equivalent water thickness', 'tws', 'convert', 10; ...
        'mm', 'tws', 'native', 1; 'm', 'tws', 'convert', 1000; 'kg m-2', 'soil_moisture', 'convert', 1; ...
        'kg/m^2', 'swe', 'convert', 1; 'mm/month', 'precipitation', 'native', 1; ...
        'kg m-2 s-1', 'precipitation', 'convert', 1; 'mm day-1', 'precipitation', 'convert', 1; ...
        'kg m-2 s-1', 'tws', 'incompatible', 1; 'K', 'tws', 'incompatible', 1; 'K', 'temperature', 'not water', 1; ...
        '', 'tws', 'missing', 1; 'furlongs', 'tws', 'unknown', 1; 'm3 m-3', 'soil_moisture', 'incompatible', 1};
    okU = true; bad = strings(0);
    for k = 1:size(uc, 1)
        r = U(uc{k, 1}, uc{k, 2});
        if ~strcmp(r.status, uc{k, 3}) || (r.ok && r.factor ~= uc{k, 4})
            okU = false; bad(end+1) = sprintf('"%s"/%s -> %s x%g', uc{k, 1}, uc{k, 2}, r.status, r.factor); %#ok<AGROW>
        end
    end
    add('unit interpretation (15 cases)', okU, strjoin(bad, '; '));
    [x, u2] = tws.applyUnits(ones(1, 2), 'kg m-2 s-1', 'precipitation', datetime(2001, [1 2], 15));
    add('rate to monthly total uses month length', isequal(x, [31 28] * 86400) && strcmp(u2.target, 'mm/month'), mat2str(x));
    % real files
    chk = {'GRACE/JPL/GRCTellus.JPL.200204_202508.GLO.RL06.3M.MSCNv04CRI.nc', 'tws', 'lwe_thickness'; ...
        'Reconstructed_TWSA/Li_2021/GRACE_REC_Li.nc', 'tws', 'lwe_thickness'; ...
        'Reconstructed_TWSA/Mandal_2025/BNML_TWSA_Global.nc', 'tws', 'bnml_twsa'; ...
        'Reconstructed_TWSA/Palazzoli_2025/GRAiCE_LSTM.nc', 'tws', 'TWSA'; ...
        'Reconstructed_TWSA/Deng_2023/GRID_JPL_ERA_REC.nc', 'tws', 'twsa_rec'; ...
        'Precipitation/ERA5/ERA5_Total_Monthly_Precipitation_mm.nc', 'precipitation', 'tp_monthly_total'; ...
        'Precipitation/IMD/IMD_Monthly_1901_2024.nc', 'precipitation', 'RAINFALL'; ...
        'GLDAS/GLDAS_NOAH/GLDAS_NOAH_2000_2024_monthly_TWS100vars.nc', 'precipitation', 'Rainf_f_tavg'; ...
        'GLDAS/GLDAS_NOAH/GLDAS_NOAH_2000_2024_monthly_TWS100vars.nc', 'temperature', 'Tair_f_inst'; ...
        'GLDAS/GLDAS_NOAH/GLDAS_NOAH_2000_2024_monthly_TWS100vars.nc', 'swe', 'SWE_inst'};
    rows = strings(0); okI = true;
    for k = 1:size(chk, 1)
        f = tws.findDataFile(chk{k, 1}, {}, dataRoot);
        if f == "", rows(end+1) = chk{k, 1} + ": file missing"; okI = false; continue; end %#ok<AGROW>
        M = tws.ncInspect(f);
        [v, conf] = tws.identifyVariable(M, chk{k, 2});
        hit = strcmp(v, chk{k, 3}) && ~strcmp(conf, 'low');
        okI = okI && hit && ~isempty(M.lat) && ~isempty(M.lon) && ~isempty(M.time) && ~isnat(M.tStart);
        rows(end+1) = sprintf('%s/%s -> %s (%s)', chk{k, 3}, chk{k, 2}, v, conf); %#ok<AGROW>
    end
    add('metadata inspection and variable identification on real files', okI, strjoin(rows, '; '));
    % synthetic files: renamed variable with cm units; no units; two anonymous variables
    tmp = fullfile(tempdir, 'tws100_meta'); if ~isfolder(tmp), mkdir(tmp); end
    lon = 78.25:0.5:81.75; lat = 17.25:0.5:19.75; tt = 0:11;
    f1 = mk(fullfile(tmp, 'renamed_cm.nc'), lon, lat, tt, {'ewt_anomaly', 'cm', 'equivalent water thickness anomaly', 'lwe_thickness'}, 'y', 'x');
    f2 = mk(fullfile(tmp, 'no_units.nc'), lon, lat, tt, {'TWSA', '', 'terrestrial water storage anomaly', ''}, 'lat', 'lon');
    f3 = mk(fullfile(tmp, 'anonymous.nc'), lon, lat, tt, {'a', '', '', ''; 'b', '', '', ''}, 'lat', 'lon');
    P = [78 17; 82 17; 82 20; 78 20; 78 17];
    q = struct('quantity', 'tws');
    [d1, ~, ~, ~, ~, S1] = tws.loadBasinDataset(f1, 'TWSA', 'lat', 'lon', 'time', P, 'synthetic cm', q);
    add('missing variable identified from metadata and cm converted', S1.ok && strcmp(S1.varUsed, 'ewt_anomaly') && ...
        abs(max(d1(:)) - 10 * 2.5) < 1e-9, S1.msg);
    [~, ~, ~, ~, ~, S2] = tws.loadBasinDataset(f2, 'TWSA', 'lat', 'lon', 'time', P, 'synthetic no units', q);
    add('missing units: not guessed, reported', ~S2.ok && strcmp(S2.status, 'units unconfirmed'), S2.msg);
    q2 = q; q2.units = 'mm';
    [~, ~, ~, ~, ~, S2b] = tws.loadBasinDataset(f2, 'TWSA', 'lat', 'lon', 'time', P, 'synthetic no units + registry mm', q2);
    add('missing units: accepted when confirmed', S2b.ok && strcmp(S2b.unitsSource, 'registry'), S2b.msg);
    [~, ~, ~, ~, ~, S3] = tws.loadBasinDataset(f3, '', 'lat', 'lon', 'time', P, 'synthetic anonymous', q);
    add('ambiguous variable: not picked, candidates listed', ~S3.ok && strcmp(S3.status, 'variable unconfirmed') && ...
        height(S3.candidates) == 2, S3.msg);
catch ME
    add('metadata', false, getReport(ME, 'basic'));
end

%% 2. missing data folder: informative, no crash
try
    emptyDir = fullfile(tempdir, 'tws100_empty_data');
    if ~isfolder(emptyDir), mkdir(emptyDir); end
    app = TWS100;
    drawnow;
    exportapp(app.UIFigure, fullfile(outDir, 'v3_0_startup.png'));
    app.setDataFolder(emptyDir);
    cd(emptyDir);   % so pwd holds no data either
    P = [79 18; 81 18; 81 20; 79 20; 79 18];
    app.selectRegion('Test box', P);
    app.loadData();
    s = app.status();
    st = arrayfun(@(r) string(r.status), s.loadReport);
    add('missing data: load completes', ~isempty(s.loadReport), sprintf('%d entries, statuses: %s', ...
        numel(st), strjoin(unique(st), ', ')));
    add('missing data: message names the file', any(contains(string({s.loadReport.msg}), 'not found')), s.loadReport(1).msg);
    delete(app);
    cd(proj);
catch ME
    cd(proj);
    add('missing data', false, getReport(ME, 'basic'));
end

%% 3. Godavari: all datasets, compare with v2
if opt.Godavari
try
    app = TWS100;
    app.setDataFolder(dataRoot);
    app.setWellSource('CGWB_GODAVARI_PAPER');
    app.selectRegion('Godavari');
    tic; app.loadData(); tl = toc;
    s = app.status();
    reportTable(s, 'Godavari');
    nOk = nnz([s.loadReport.ok]);
    add('Godavari load', nOk >= 28, sprintf('%d of %d entries loaded in %.0f s; %s to %s', nOk, ...
        numel(s.loadReport), tl, string(s.dataStart, 'MMM yyyy'), string(s.dataEnd, 'MMM yyyy')));
    xs = fieldnames(s.extra);
    add('extra datasets loaded', all(ismember({'GFZ', 'TS_BEST', 'TS_LSTM', 'TS_1925'}, xs)), strjoin(xs', ', '));
    % unit conversion: GRACE and Deng are mm now
    m = @(pfx) mean(abs(app.basinMean(pfx)), 'omitnan');
    fprintf('mean |basin TWSA| mm: JPL %.1f CSR %.1f GSFC %.1f GFZ %.1f Deng %.1f Li %.1f Mandal %.1f HG19(JE) %.1f P25 %.1f\n', ...
        m('JPLTWS'), m('CSRTWS'), m('GFSCTWS'), m('GFZ'), m('DengREC'), m('LiREC'), m('MandalREC'), m('Hp_JEREC'), m('PalazzoliLSTM'));
    rJ = m('DengREC') / m('JPLTWS');
    add('Deng in mm (same order as JPL)', rJ > 0.3 && rJ < 3, sprintf('Deng/JPL mean |TWSA| = %.2f', rJ));

    shot = @(nm) exportapp(app.UIFigure, fullfile(outDir, ['v3_' nm '.png']));
    app.TWSA.CheckedNodes = [app.JPLNode app.CSRNode app.GSFCNode];
    app.RTWSA.CheckedNodes = [app.HG19Node app.L21Node app.D23Node app.M25Node app.P25Node];
    app.refresh(); drawnow;
    app.setOptions('Mean', true); drawnow;
    hj = findobj(app.UIAxes, 'DisplayName', 'JPL');
    add('monthly plot with mean', ~isempty(hj), sprintf('series: %s', strjoin(app.status().selected, ', ')));
    shot('1_godavari_monthly');
    app.setOptions('Values', 'Anomaly (long-term mean)'); drawnow;
    hj = findobj(app.UIAxes, 'DisplayName', 'JPL');
    add('JPL long-term anomaly mean ~0 (v2: 0.00)', abs(mean(hj(1).YData, 'omitnan')) < 0.5, ...
        sprintf('%.2f mm', mean(hj(1).YData, 'omitnan')));
    % extra nodes
    tsKids = app.ThisStudyNode.Children;
    gKids = app.GRACETWSANode.Children;
    nb = tsKids(ismember({tsKids.Text}, {'Best', 'LSTM', 'TWSA_1925_2024'}));
    ng = gKids(strcmp({gKids.Text}, 'GFZ'));
    add('extra tree nodes created', numel(nb) == 3 && numel(ng) == 1, strjoin({tsKids.Text, gKids.Text}, ', '));
    app.setOptions('Mean', false, 'Values', 'Absolute');
    app.RTWSA.CheckedNodes = [];
    app.TWSA.CheckedNodes = [app.JPLNode ng];
    app.This_Study.CheckedNodes = [app.RF_GNode nb(:)'];
    for sc = {'Monthly', 'Annual', 'Decadal'}
        app.TimescaleDropDown.Value = sc{1};
        app.refresh(); drawnow;
        h = [findobj(app.UIAxes, 'DisplayName', 'GFZ'); findobj(app.UIAxes, 'DisplayName', 'Best')];
        add(sprintf('extras plotted (%s)', sc{1}), numel(h) >= 2, sprintf('%d objects', numel(h)));
        shot(['2_extras_' lower(sc{1})]);
    end
    app.TimescaleDropDown.Value = 'Monthly';
    app.TWSA.CheckedNodes = []; app.This_Study.CheckedNodes = [];
    % groundwater, GWSA as v2
    app.validation1.CheckedNodes = [app.CGWBNode app.GRACENode];
    app.refresh(); drawnow; shot('3_gw');
    v2 = struct('JPL', [-140 246], 'CSR', [-151 218], 'GSFC', [-127 210], 'MeanOfGRACE', [-134 209]);
    for src = {'JPL', 'CSR', 'GSFC', 'Mean of GRACE'}
        app.setOptions('GWSASource', src{1}); drawnow;
        g = app.status().gwsa;
        ref = v2.(matlab.lang.makeValidName(src{1}));
        if isempty(g)
            add(['GWSA ' src{1}], false, 'not computed');
        else
            rg = [min(g.basin) max(g.basin)];
            add(['GWSA ' src{1} ' equals v2'], all(abs(round(rg) - ref) <= 1), ...
                sprintf('%d months, %.0f..%.0f mm (v2 %d..%d)', numel(g.time), rg, ref));
        end
    end
    app.validation1.CheckedNodes = []; app.refresh();
    if opt.Unc
        app.setOptions('GWSASource', 'JPL', 'Values', 'Anomaly (seasonal)');
        app.runUncertaintyMethod(); drawnow;
        U = app.status().uncertainty;
        C = U.calib{1};
        add('GRACE-REC equals v2 (a 10.31, b 0.98, beta 0.460, r 0.76)', ...
            abs(C.best(1) - 10.31) < 0.02 && abs(C.best(2) - 0.98) < 0.02 && abs(C.best(3) - 0.460) < 0.002, ...
            sprintf('a %.2f b %.2f beta %.3f r %.2f, trend %.2f (%.2f..%.2f)', C.best, C.r, ...
            U.summary.trendMed, U.summary.trendLo, U.summary.trendHi));
        shot('4_uncertainty');
        delete(findall(groot, 'Type', 'figure', 'Name', 'Uncertainty and trends: GRACE-REC method'));
        app.setOptions('Values', 'Absolute');
    end
    % spatial and trend
    app.TWSA.CheckedNodes = app.JPLNode;
    app.PlotTypeDropDown.Value = 'Spatial'; app.refresh(); drawnow; shot('5_spatial');
    app.PlotTypeDropDown.Value = 'Temporal';
    app.Trend.CheckedNodes = app.LinearNode;
    TrendCB = app.Trend.CheckedNodesChangedFcn;
    TrendCB(app.Trend, struct()); drawnow; shot('6_trend');
    add('spatial and trend views', true, '');
    app.Trend.CheckedNodes = [];
    % resize
    for sz = [1180 720; 1600 960]'
        app.UIFigure.Position(3:4) = sz';
        drawnow; pause(0.5);
        shot(sprintf('7_size_%dx%d', sz));
    end
    add('layout resizes', true, 'see v3_7_size_*.png');
    delete(app);
catch ME
    add('Godavari', false, getReport(ME, 'extended', 'hyperlinks', 'off'));
end
end

%% 4. other regions and boundary layers
if opt.Regions
    regs = {'Krishna', 'MRB174'; 'Amazon', 'MRB174'; 'Niger', 'MRB520'; 'India', 'COUNTRIES'; ...
        'Brazil', 'COUNTRIES'; '', 'GODAVARI_SUB'};
    for k = 1:size(regs, 1)
        try
            [nm, layer] = pickName(regs{k, 1}, regs{k, 2}, dataRoot);
            app = TWS100;
            app.setDataFolder(dataRoot);
            app.setWellSource('CGWB_INDIA');
            app.selectRegion(nm, layer);
            tic; app.loadData(); tl = toc;
            s = app.status();
            reportTable(s, nm);
            st = arrayfun(@(r) string(r.status), s.loadReport);
            nW = s.nWells;
            add(sprintf('%s (%s)', nm, layer), nnz([s.loadReport.ok]) > 5, sprintf( ...
                '%.0f s; loaded %d, no coverage %d, missing %d; JPL points %d; wells %d', tl, nnz(st == "loaded"), ...
                nnz(st == "no coverage"), nnz(st == "missing file"), numelPts(app), nW));
            app.TWSA.CheckedNodes = [app.JPLNode app.CSRNode];
            app.RTWSA.CheckedNodes = [app.HG19Node app.D23Node app.M25Node];
            app.Precipitation.CheckedNodes = app.ERA5Node;
            app.refresh(); drawnow;
            exportapp(app.UIFigure, fullfile(outDir, sprintf('v3_8_region_%s.png', matlab.lang.makeValidName(nm))));
            if k == 1
                % year labels must still match the ticks after the precipitation axis is drawn
                msg = strings(0); okT = true;
                for sc = {'Monthly', 'Annual', 'Decadal'}
                    app.TimescaleDropDown.Value = sc{1}; app.refresh(); drawnow;
                    lab = string(app.UIAxes.XTickLabel);
                    yr = str2double(regexp(lab(end), '\d{4}', 'match', 'once'));
                    okT = okT && numel(lab) == numel(app.UIAxes.XTick) && yr >= 2000;
                    msg(end+1) = sprintf('%s %d ticks, last label %s', sc{1}, numel(app.UIAxes.XTick), lab(end)); %#ok<AGROW>
                    exportapp(app.UIFigure, fullfile(outDir, sprintf('v3_8_ticks_%s.png', sc{1})));
                end
                app.TimescaleDropDown.Value = 'Monthly';
                add('year labels with precipitation axis', okT, strjoin(msg, '; '));
            end
            delete(app);
        catch ME
            add(sprintf('region %s/%s', regs{k, 1}, regs{k, 2}), false, getReport(ME, 'basic'));
            delete(findall(groot, 'Type', 'figure'));
        end
    end
end

%% 5. user dataset (Provide_data path, without dialogs): variable and units from metadata
try
    f = tws.findDataFile('Precipitation/GPCP/GPCP_Total_Monthly_Precipitation_mm.nc', {}, dataRoot);
    e = struct('id', 'USER_GPCPcopy', 'label', 'GPCP (user test, variable from metadata)', 'group', 'precipitation', ...
        'node', 'GPCP_user', 'prop', '', 'file', char(f), 'patterns', {{}}, 'var', '', ...
        'lat', '', 'lon', '', 'time', '', 'units', '', 'applyGain', false, 'load', true, 'quantity', 'precipitation');
    tws.addUserEntry('datasets', e);
    app = TWS100;
    app.setDataFolder(dataRoot);
    app.selectRegion('Godavari');
    app.loadData();
    kids = app.PrecipitationNode.Children;
    n = kids(strcmp({kids.Text}, 'GPCP_user'));
    app.Precipitation.CheckedNodes = [app.IMDNode n];
    app.refresh(); drawnow;
    exportapp(app.UIFigure, fullfile(outDir, 'v3_9_user_dataset.png'));
    s = app.status();
    rr = s.loadReport(strcmp({s.loadReport.id}, 'USER_GPCPcopy'));
    add('user dataset: variable identified, loaded and plotted', ~isempty(n) && isfield(s.extra, 'USER_GPCPcopy') && ...
        ~isempty(rr) && rr.ok, ternary(isempty(rr), 'no report row', rr.msg));
    delete(app);
    delete(fullfile(proj, 'config', 'user_datasets.json'));
    tws.registry(true);
catch ME
    add('user dataset', false, getReport(ME, 'basic'));
end

%% 6. moved project
if opt.Moved
    try
        dest = fullfile(tempdir, 'TWS100_moved_copy');
        if isfolder(dest), rmdir(dest, 's'); end
        mkdir(dest);
        appFile = dir(fullfile(proj, 'TWS100.m*'));
        copyfile(fullfile(proj, appFile(1).name), dest);
        copyfile(fullfile(proj, 'src'), fullfile(dest, 'src'));
        copyfile(fullfile(proj, 'config'), fullfile(dest, 'config'));
        rmpath(fullfile(proj, 'src'));
        rmpath(proj);
        clear('TWS100');
        cd(dest);
        setenv('TWS100_DATA', dataRoot);
        app = TWS100;
        fprintf('moved: which TWS100 %s, tws.registry %s\n', which('TWS100'), which('tws.registry'));
        app.selectRegion('Godavari');
        app.loadData();
        s = app.status();
        add('moved project + TWS100_DATA', nnz([s.loadReport.ok]) >= 29 && startsWith(which('tws.registry'), dest), ...
            sprintf('%d loaded; package from %s', nnz([s.loadReport.ok]), fileparts(fileparts(which('tws.registry')))));
        delete(app);
        setenv('TWS100_DATA', '');
        cd(proj);
        rmpath(fullfile(dest, 'src'));
        addpath(proj);
        addpath(fullfile(proj, 'src'));
    catch ME
        add('moved project', false, getReport(ME, 'basic'));
        cd(proj);
    end
end

%% summary
fprintf('\n==== SUMMARY ====\n');
for k = 1:numel(results)
    fprintf('%-4s %s  %s\n', ternary(results(k).pass, 'PASS', 'FAIL'), results(k).name, results(k).detail);
end
fprintf('%d passed, %d failed\nV3 TEST DONE\n', nnz([results.pass]), nnz(~[results.pass]));
diary off

    function add(name, pass, detail)
        results(end+1) = struct('name', name, 'pass', logical(pass), 'detail', char(string(detail)));
        fprintf('[%s] %s: %s\n', ternary(pass, 'PASS', 'FAIL'), name, char(string(detail)));
    end

    function reportTable(s, tag)
        R = s.loadReport;
        Tn = table(string({R.name})', string({R.status})', [R.nPoints]', string({R.units})', [R.scale]', string({R.msg})', ...
            'VariableNames', {'Dataset', 'Status', 'Points', 'Units', 'Scale', 'Message'});
        writetable(Tn, fullfile(outDir, sprintf('load_report_%s.csv', matlab.lang.makeValidName(tag))));
    end
end

function [nm, layer] = pickName(want, layer, dataRoot)
R = tws.registry();
b = R.boundaries(strcmp({R.boundaries.id}, layer));
S = tws.readShapeLonLat(char(tws.resolveDataset(b, dataRoot)));
names = strtrim(string({S.(b.field)}));
if isempty(want)
    nm = char(names(1));
    return;
end
i = find(strcmpi(names, want), 1);
if isempty(i)
    i = find(contains(names, want, 'IgnoreCase', true), 1);
end
if isempty(i)
    error('No feature like "%s" in %s', want, layer);
end
nm = char(names(i));
end

function n = numelPts(app)
[~, n] = app.basinMean('JPLTWS');
end

function s = ternary(c, a, b)
if c, s = a; else, s = b; end
end

function f = mk(f, lon, lat, tt, vars, latName, lonName)
% small CF-like NetCDF test file; values = 2.5 everywhere
if isfile(f), delete(f); end
nccreate(f, latName, 'Dimensions', {latName, numel(lat)});
nccreate(f, lonName, 'Dimensions', {lonName, numel(lon)});
nccreate(f, 'time', 'Dimensions', {'time', numel(tt)});
ncwrite(f, latName, lat); ncwrite(f, lonName, lon); ncwrite(f, 'time', tt);
ncwriteatt(f, latName, 'standard_name', 'latitude'); ncwriteatt(f, latName, 'units', 'degrees_north');
ncwriteatt(f, lonName, 'standard_name', 'longitude'); ncwriteatt(f, lonName, 'units', 'degrees_east');
ncwriteatt(f, 'time', 'units', 'days since 2003-01-15'); ncwriteatt(f, 'time', 'standard_name', 'time');
ncwrite(f, 'time', (0:numel(tt)-1) * 30.4);
for k = 1:size(vars, 1)
    nccreate(f, vars{k, 1}, 'Dimensions', {lonName, numel(lon), latName, numel(lat), 'time', numel(tt)});
    ncwrite(f, vars{k, 1}, 2.5 * ones(numel(lon), numel(lat), numel(tt)));
    if ~isempty(vars{k, 2}), ncwriteatt(f, vars{k, 1}, 'units', vars{k, 2}); end
    if ~isempty(vars{k, 3}), ncwriteatt(f, vars{k, 1}, 'long_name', vars{k, 3}); end
    if ~isempty(vars{k, 4}), ncwriteatt(f, vars{k, 1}, 'standard_name', vars{k, 4}); end
end
end
