% tws_app_test  Drives TWS100.mlapp through the v2 features on the Godavari data.
% Run from anywhere: run('tests/tws_app_test.m'). Log and screenshots go to tests/output.
testDir = fileparts(mfilename('fullpath'));
guiDir = fileparts(testDir);          % repository root (TWS100.mlapp, +tws, Data)
outDir = fullfile(testDir, 'output');
if ~isfolder(outDir), mkdir(outDir); end
logf = fullfile(outDir, 'tws_app_test_log.txt');
if isfile(logf), delete(logf); end
diary(logf); diary on
addpath(guiDir);
delete(findall(groot, 'Type', 'figure'));
clear TWS100
oldDir = cd(guiDir);
fprintf('TWS100 app test %s\nwhich TWS100: %s\n', string(datetime('now')), which('TWS100'));
lastwarn('');
try
    app = TWS100;
    drawnow;
    s = app.status();
    fprintf('startup: slider limits %s, status "%s"\n', mat2str(s.sliderLimits), s.statusText);
    app.selectRegion('Godavari');
    tic; app.loadData(); fprintf('[load %.1fs]\n', toc);
    s = app.status();
    fprintf('data %s to %s, NMonths %d, slider %s value %s\n', string(s.dataStart), string(s.dataEnd), s.nMonths, ...
        mat2str(s.sliderLimits), mat2str(s.sliderValue));
    fprintf('status: %s\n', s.statusText);
    for k = 1:numel(s.loadReport)
        r = s.loadReport(k);
        fprintf('  %-45s ok=%d  %s\n', r.name, r.ok, r.msg);
    end
    fprintf('warnings: %d\n', numel(s.warnings));
    shot = @(nm) exportapp(app.UIFigure, fullfile(outDir, ['test_' nm '.png']));

    % ---- Temporal monthly, several series, mean, anomalies ----
    app.TWSA.CheckedNodes = [app.JPLNode app.CSRNode app.GSFCNode];
    app.RTWSA.CheckedNodes = [app.HG19Node app.L21Node];
    app.refresh(); drawnow;
    s = app.status(); fprintf('selected: %s\n', strjoin(s.selected, ', '));
    app.setOptions('Mean', true); drawnow;
    h = findobj(app.UIAxes, '-regexp', 'DisplayName', '^Mean of');
    fprintf('mean line objects: %d, status: %s\n', numel(h), app.status().statusText);
    shot('1_absolute_mean');
    app.setOptions('Values', 'Anomaly (long-term mean)'); drawnow;
    hj = findobj(app.UIAxes, 'DisplayName', 'JPL');
    if ~isempty(hj), fprintf('JPL long-term anomaly: mean over window %.2f mm\n', mean(hj(1).YData, 'omitnan')); end
    app.setOptions('Values', 'Anomaly (seasonal)', 'Baseline', '2004-2009'); drawnow;
    shot('2_seasonal_anom');
    app.TimescaleDropDown.Value = 'Annual'; app.refresh(); drawnow; shot('3_annual');
    app.TimescaleDropDown.Value = 'Decadal'; app.refresh(); drawnow; shot('4_decadal');
    app.TimescaleDropDown.Value = 'Monthly';
    % slider release at Jan 2000 .. end
    f = app.TimeSpan19012025Slider.ValueChangedFcn;
    v = [(2000 - 1901) * 12 + 1, app.TimeSpan19012025Slider.Limits(2)];
    app.TimeSpan19012025Slider.Value = v;
    f(app.TimeSpan19012025Slider, struct('Value', v)); drawnow;
    fprintf('slider label: %s | xlim %s\n', strjoin(cellstr(app.TimeSpan19012025SliderLabel.Text), ' / '), mat2str(xlim(app.UIAxes)));
    shot('5_slider_2000');

    % ---- Groundwater: CGWB in situ / anomaly, GWSA source ----
    app.setOptions('Values', 'Absolute', 'Baseline', '');
    app.validation1.CheckedNodes = [app.CGWBNode app.GRACENode];
    app.refresh(); drawnow; shot('6_gw_absolute');
    app.setOptions('Values', 'Anomaly (long-term mean)'); drawnow; shot('7_gw_anomaly');
    for src = {'JPL', 'CSR', 'GSFC', 'Mean of GRACE'}
        app.setOptions('GWSASource', src{1}); drawnow;
        g = app.status().gwsa;
        if isempty(g)
            fprintf('GWSA %s: not computed\n', src{1});
        else
            fprintf('GWSA %-14s source=%s months=%d range %.0f..%.0f mm\n', src{1}, g.source, numel(g.time), min(g.basin), max(g.basin));
        end
    end
    app.validation1.CheckedNodes = []; app.refresh();

    % ---- Uncertainty (GRACE-REC) ----
    app.setOptions('GWSASource', 'JPL', 'Values', 'Anomaly (seasonal)');
    tic; app.runUncertaintyMethod(); fprintf('[uncertainty %.1fs]\n', toc); drawnow;
    U = app.status().uncertainty;
    if ~isempty(U)
        C = U.calib{1};
        fprintf('GRACE-REC: %s; a=%.2f b=%.2f beta=%.3f r=%.2f; trend %.2f (%.2f..%.2f) mm/yr %d-%d\n', U.inputs, ...
            C.best(1), C.best(2), C.best(3), C.r, U.summary.trendMed, U.summary.trendLo, U.summary.trendHi, U.trendYears);
        disp(U.summary.table); disp(U.summaryGRACE.table);
        if ~isempty(U.rf), disp(U.rf.summary.table); end
    end
    fprintf('status: %s\n', app.status().statusText);
    shot('8_uncertainty');
    figs = findall(groot, 'Type', 'figure', 'Name', 'Uncertainty and trends: GRACE-REC method');
    if ~isempty(figs), exportapp(figs(1), fullfile(outDir, 'test_9_unc_panel.png')); end
    fprintf('lastwarn: %s\n', lastwarn);
    fprintf('APP TEST DONE\n');
catch ME
    fprintf(2, 'APP TEST ERROR: %s\n', getReport(ME, 'extended', 'hyperlinks', 'off'));
end
cd(oldDir);
diary off
fprintf('Close the test windows with: delete(findall(groot, ''Type'', ''figure''))\n');
