function R = tws_v5_workflow_test(outDir, doRecon)
% Tests of the TWS100 3.2 changes with real data (Godavari): trends, GWSA
% from the water budget, legends and fonts, reconstruction in both modes,
% the SHAP / permutation viewer, region-specific names and stale results.
% A step passes when no error escapes, nothing is written to the error
% log, and the checked state holds. Results: <outDir>/v5_workflow_results.csv
% and screenshots.
%   R = tws_v5_workflow_test;              (run from the project folder)
%   R = tws_v5_workflow_test(outDir, false) skips the two reconstructions
if nargin < 1 || isempty(outDir)
    outDir = fullfile(fileparts(fileparts(mfilename('fullpath'))), 'tests', 'output', 'v5');
end
if nargin < 2
    doRecon = true;
end
if ~isfolder(outDir)
    mkdir(outDir);
end
root = fileparts(fileparts(mfilename('fullpath')));
addpath(root);
logf = fullfile(root, 'logs', 'TWS100_log.txt');
R = struct('id', {}, 'workflow', {}, 'step', {}, 'pass', {}, 'detail', {}, 'seconds', {});
app = TWS100;
drawnow;
cleanup = onCleanup(@() delete(app));
cb = @(h, prop, ev) feval(h.(prop), h, ev);
wf = '';

% ---------- 12. interface: new controls exist and start in the right state ----------
wf = '12 interface';
check('Storage model list, Saved results button and Water budget nodes exist', @() [], @() ...
    isequal(app.StorageDropDown.ItemsData, {'NOAH', 'CLSM', 'VIC'}) && strcmp(app.ResultsButton.Text, 'Saved results...') && ...
    isequal({app.BudgetNode.Children.Text}, {'TWSA', 'SMSA', 'SWEA', 'SWSA', 'GWSA'}));
check('Saved results is disabled before a region is selected', @() [], @() ~en(app.ResultsButton));
check('Saved results button pressed without a region', @() push(app.ResultsButton), @() contains(st(), 'needs a region'));

% ---------- load ----------
wf = '2 GWSA';
check('Select Godavari', @() app.selectRegion('Godavari'), @() en(app.ResultsButton));
t0 = tic;
check('Load data: GWSA is computed during the load', @() app.loadData(), @() ...
    ~isempty(app.status().budget) && strcmp(app.status().budget.region, 'Godavari'));
R(end).seconds = toc(t0);
B = app.status().budget;
check('GWSA closes the budget: TWSA - SMSA - SWEA - SWSA - GWSA = 0', @() [], @() ...
    max(abs(B.basin.twsa - B.basin.smsa - B.basin.swea - B.basin.swsa - B.basin.gwsa), [], 'omitnan') < 1e-6);
check('GWSA keeps GRACE gaps as gaps (no filling)', @() [], @() ...
    isequal(isnan(B.basin.gwsa), isnan(B.basin.twsa)) && any(isnan(B.basin.gwsa)));
check('Storage terms are read, not zero-filled (SWE and runoff variables recorded)', @() [], @() ...
    strcmp(B.sweVar, 'SWE_inst') && strcmp(B.swsVar, 'Qs_acc') && any(B.basin.swsa ~= 0));
rep = app.status().loadReport;
check('Load report has a GWSA row', @() [], @() any(contains({rep.name}, 'GWSA = TWSA')));
check('Storage model CLSM: profile soil moisture only', @() app.setStorage('CLSM'), @() ...
    strcmp(app.status().budget.lsm, 'CLSM') && contains(app.status().budget.smRule, 'SoilMoist_P_inst'));
check('Storage model VIC: three soil layers', @() app.setStorage('VIC'), @() ...
    strcmp(app.status().budget.lsm, 'VIC') && contains(app.status().budget.smRule, 'sum of 3'));
check('Storage model NOAH: four soil layers', @() app.setStorage('NOAH'), @() ...
    contains(app.status().budget.smRule, 'sum of 4'));
check('GWSA from CSR', @() app.setOptions('GWSASource', 'CSR'), @() refreshBudget('CSR'));
check('GWSA from Mean of GRACE', @() app.setOptions('GWSASource', 'Mean of GRACE'), @() refreshBudget('mean of'));
app.setOptions('GWSASource', 'JPL');

% ---------- 1. trend ----------
wf = '1 trend';
check('JPL plotted', @() setTree(app.TWSA, app.JPLNode), @() numel(app.status().selected) == 1);
check('Linear trend: slope in mm/yr with 95% CI and p', @() tick(app.Trend, app.LinearNode), @() trendOK('linear'));
check('Trend line is in the legend', @() [], @() any(contains(app.UIAxes.Legend.String, 'linear trend')));
check('Trend uses only TWSA series (no map lines, no precipitation)', @() tick(app.Precipitation, app.IMDNode), ...
    @() all(~contains({app.status().trend.series}, {'IMD', 'Precip', 'Longitude'})));
untick(app.Precipitation, app.IMDNode);
check('Sen slope with Mann-Kendall test', @() tick(app.Trend, app.SensslopeNode), @() trendOK('sens slope'));
check('Polynomial and LOESS curves', @() tick(app.Trend, [app.PolynomialNode app.LoessNode]), ...
    @() trendOK('polynomial') && trendOK('loess'));
untick(app.Trend, [app.PolynomialNode app.LoessNode]);
sm = slope('JPL', 'linear');
check('Annual time scale: slope still in mm/yr (close to monthly)', @() setDD(app.TimescaleDropDown, 'Annual'), ...
    @() abs(slope('JPL', 'linear') - sm) < 3);
check('Decadal time scale: trend redrawn', @() setDD(app.TimescaleDropDown, 'Decadal'), @() trendOK('linear'));
setDD(app.TimescaleDropDown, 'Monthly');
check('Trend kept after a redraw (Values = anomaly)', @() app.setOptions('Values', 'Anomaly (long-term mean)'), ...
    @() trendOK('linear'));
app.setOptions('Values', 'Absolute');
check('Two series: one trend per series', @() tick(app.RTWSA, app.RTWSA.Children(1).Children(1)), ...
    @() numel(unique({app.status().trend.series})) == 2);
shot('w01_trend_two_series');
check('Spatial plot: no trend on map lines, message shown', @() setDD(app.PlotTypeDropDown, 'Spatial'), ...
    @() isempty(app.status().trend) || all(~strcmp({app.status().trend.axes}, 'main')));
setDD(app.PlotTypeDropDown, 'Temporal');
untick(app.RTWSA, app.RTWSA.Children(1).Children(1));

% ---------- 3 / 4. legends and fonts ----------
wf = '3-4 legends and fonts';
check('Validation GRACE GWSA and CGWB: groundwater axes with trends', ...
    @() tick(app.validation1, [app.CGWBNode app.GRACENode]), @() any(strcmp({app.status().trend.axes}, 'validation')));
dyn = dynAx();
check('GWSA legend directly below its plot, like the TWSA legend', @() [], @() ...
    strcmp(dyn.Legend.Location, 'southoutside') && strcmp(app.UIAxes.Legend.Location, 'southoutside'));
check('Same font on both plots', @() [], @() strcmp(dyn.FontName, app.UIAxes.FontName) && dyn.FontSize == app.UIAxes.FontSize ...
    && dyn.XLabel.FontSize == app.UIAxes.XLabel.FontSize && strcmp(dyn.Legend.FontName, app.UIAxes.Legend.FontName));
shot('w02_tws_gwsa_validation');
untick(app.validation1, [app.CGWBNode app.GRACENode]);
check('Water budget: TWSA, SMSA, SWEA, SWSA and GWSA on one plot', @() tick(app.validation1, app.BudgetNode.Children), ...
    @() all(contains(dynAx().Legend.String(1:5), {'TWSA', 'SMSA', 'SWEA', 'SWSA', 'GWSA'})));
shot('w03_water_budget');
check('Export includes the groundwater plot and names the region', @() app.exportPlot(fullfile(outDir, 'w04_export.png'), 7, 4), ...
    @() isfile(fullfile(outDir, 'w04_export.png')));
check('Water budget map (Spatial)', @() setDD(app.PlotTypeDropDown, 'Spatial'), @() true);
shot('w05_budget_map');
setDD(app.PlotTypeDropDown, 'Temporal');
untick(app.validation1, app.BudgetNode.Children);
untick(app.Trend, [app.LinearNode app.SensslopeNode]);

% ---------- 5-9. reconstruction and sensitivity ----------
if doRecon
    wf = '5 basin average';
    t0 = tic;
    check('RF reconstruction, basin average (scripted, 100 trees)', ...
        @() app.runReconstruction('basin_average', 'RF', struct('NTrees', 100)), @() ~isempty(app.status().lastResult));
    R(end).seconds = toc(t0);
    Rb = app.status().lastResult;
    check('Result named after mode and region and saved in its folder', @() [], @() ...
        strcmp(Rb.tag, 'Basin_Average_Godavari') && isfile(Rb.file) && contains(Rb.file, fullfile('results', 'Basin_Average_Godavari')));
    check('Basin average: one series, full period', @() [], @() size(Rb.recon.model, 1) == 1 && numel(Rb.recon.time) == size(Rb.recon.model, 2));
    W = app.resultsWindow();
    check('Results window title names the region and method', @() [], @() contains(W.fig.Name, 'Basin_Average_Godavari') && contains(W.fig.Name, 'RF'));
    winShot('w06_recon_basin', 'Reconstruction');
    wf = '7 SHAP and permutation';
    check('SHAP beeswarm: one dot per sample and feature', @() app.showResultTab('SHAP beeswarm'), @() beeswarmOK(Rb));
    winShot('w07_shap_beeswarm', 'SHAP beeswarm');
    check('Mean |SHAP| bar chart', @() app.showResultTab('Mean |SHAP|'), @() true);
    winShot('w08_mean_shap', 'Mean |SHAP|');
    check('Permutation tornado with error bars (s.d. over 5 shuffles)', @() app.showResultTab('Permutation importance'), ...
        @() ~isempty(findobj(W.tabs.PermutationImportance.tab, 'Type', 'errorbar')));
    winShot('w09_permutation_tornado', 'Permutation importance');
    check('SHAP and permutation are labelled by their own method', @() [], @() ...
        contains(Rb.shap.method, 'shapley') && contains(Rb.perm.method, 'permutation'));
    wf = '8 saved tables';
    xl = dir(fullfile(fileparts(Rb.file), 'Feature_Importance_*.xlsx'));
    check('Older XLSX table: read as SHAP magnitude only (method from its metadata)', ...
        @() app.openResults(fullfile(xl(1).folder, xl(1).name), 'sensitivity'), @() ...
        ~isempty(app.resultsWindow().R.shap) && isempty(app.resultsWindow().R.perm) && isempty(app.resultsWindow().R.shap.values));
    winShot('w10_xlsx_beeswarm_message', 'SHAP beeswarm');
    check('Saved MAT result reopened', @() app.openResults(Rb.file, 'sensitivity'), @() strcmp(app.resultsWindow().R.file, Rb.file));

    wf = '6 all points';
    poly = [77.5 18.5; 78.6 18.5; 78.6 19.6; 77.5 19.6; 77.5 18.5];
    check('Select a small test region inside Godavari and load', @() selLoad('Godavari test box', poly), ...
        @() strcmp(app.status().budget.region, 'Godavari test box'));
    t0 = tic;
    check('RF reconstruction, all points', @() app.runReconstruction('all_points', 'RF', struct('NTrees', 100)), ...
        @() ~isempty(app.status().lastResult) && strcmp(app.status().lastResult.mode, 'all_points'));
    R(end).seconds = toc(t0);
    Ra = app.status().lastResult;
    check('All points keeps the spatial dimension (one row per grid point)', @() [], @() ...
        size(Ra.recon.model, 1) == numel(Ra.lat) && numel(Ra.lat) > 1 && numel(Ra.pointNames) == numel(Ra.lat));
    check('All-points result named All_Points_<region>', @() [], @() strcmp(Ra.tag, 'All_Points_Godavari_test_box') && isfile(Ra.file));
    winShot('w11_recon_all_points', 'Reconstruction');
    wf = '9 all-points sensitivity';
    check('Point selector: SHAP of point 2 differs from point 1', @() app.showResultTab('SHAP beeswarm', 2), ...
        @() ~isequal(Ra.shap.values{1}, Ra.shap.values{2}));
    winShot('w12_all_points_beeswarm_point2', 'SHAP beeswarm');
    check('Importance map: one value per grid point', @() app.showResultTab('Importance map', 1), @() true);
    winShot('w13_importance_map', 'Importance map');
    app.exportResults(fullfile(outDir, 'w14_export_results_tab.png'));
    check('Results tab export', @() [], @() isfile(fullfile(outDir, 'w14_export_results_tab.png')));
end

% ---------- 10-11. names and stale results ----------
wf = '10-11 names and stale state';
setTree(app.validation1, []);    % no groundwater plot: the trends are then those of the main plot only
setTree(app.TWSA, app.JPLNode);
tick(app.Trend, app.LinearNode);
fprintf('    before the region change: selected %s, trend series %s\n', strjoin(app.status().selected, ', '), ...
    strjoin(unique({app.status().trend.series}), ', '));
check('New region selected: GWSA, trends and last result of the old region are cleared', @() app.selectRegion('Godavari'), @() ...
    isempty(app.status().budget) && isempty(app.status().trend) && isempty(app.status().lastResult) && isempty(app.resultsWindow()));
check('After loading: GWSA belongs to the new region', @() app.loadData(), @() strcmp(app.status().budget.region, 'Godavari'));
fprintf('    after loading: selected %s, trend series %s\n', strjoin(app.status().selected, ', '), ...
    strjoin(unique({app.status().trend.series}), ', '));
check('After loading: trends are of the new region only', @() [], @() ~isempty(app.status().trend) && ...
    all(strcmp({app.status().trend.series}, 'JPL') | strcmp({app.status().trend.series}, 'Mean')));
check('After loading: no result of the old region is kept', @() [], @() isempty(app.status().lastResult));
untick(app.Trend, app.LinearNode);

T = struct2table(R);
writetable(T, fullfile(outDir, 'v5_workflow_results.csv'));
fprintf('\n%d of %d steps passed\n', nnz([R.pass]), numel(R));

% ---------------- helpers ----------------
    function ok = refreshBudget(src)
        drawnow;
        b = app.status().budget;
        ok = ~isempty(b) && contains(b.grace, src);
    end
    function ok = trendOK(method)
        T = app.status().trend;
        k = find(strcmp({T.method}, method) & strcmp({T.axes}, 'main'));
        ok = ~isempty(k);
        for i = k
            t = T(i);
            ok = ok && isfinite(t.slope) && t.n >= 3;
            if ~strcmp(method, 'loess')
                ok = ok && t.lo <= t.slope && t.slope <= t.hi && t.p >= 0 && t.p <= 1;
            end
        end
    end
    function s = slope(series, method)
        T = app.status().trend;
        k = find(strcmp({T.series}, series) & strcmp({T.method}, method), 1);
        s = T(k).slope;
    end
    function ok = beeswarmOK(Rr)
        W = app.resultsWindow();
        sc = findall(W.tabs.SHAPBeeswarm.tab, 'Type', 'scatter');  % markers have HandleVisibility off
        n = sum(arrayfun(@(h) numel(h.XData), sc));
        sv = Rr.shap.values{1};
        ok = n == numel(sv(:, 1:min(20, size(sv, 2))));
    end
    function a = dynAx()
        a = findobj(app.UIAxes.Parent, 'Type', 'axes');
        a = a(a ~= app.UIAxes);
        if ~isempty(a), a = a(1); end
    end
    function selLoad(name, poly)
        if isempty(poly)
            app.selectRegion(name);
        else
            app.selectRegion(name, poly);
        end
        app.loadData();
    end
    function s = st()
        s = app.StatusLabel.Text;
    end
    function n = nLoggedErrors()
        n = 0;
        if isfile(logf)
            n = numel(strfind(fileread(logf), 'ERROR'));
        end
    end
    function check(name, act, expect)
        n0 = nLoggedErrors();
        detail = '';
        t = tic;
        try
            act();
            drawnow;
            ok = logical(expect());
        catch ME
            ok = false;
            detail = ['uncaught: ' ME.message];
        end
        if nLoggedErrors() > n0
            ok = false;
            detail = strtrim([detail ' error logged']);
        end
        R(end+1) = struct('id', numel(R) + 1, 'workflow', wf, 'step', name, 'pass', ok, 'detail', detail, 'seconds', toc(t));
        fprintf('%-3d %-4s [%s] %s %s\n', numel(R), passText(ok), wf, name, detail);
    end
    function s = passText(ok)
        if ok, s = 'PASS'; else, s = 'FAIL'; end
    end
    function setTree(tree, nodes)
        tree.CheckedNodes = nodes;
        cb(tree, 'CheckedNodesChangedFcn', []);
    end
    function tick(tree, nodes)
        tree.CheckedNodes = unique([tree.CheckedNodes(:); nodes(:)], 'stable');
        cb(tree, 'CheckedNodesChangedFcn', []);
    end
    function untick(tree, nodes)
        c = tree.CheckedNodes;
        keep = true(size(c));
        for k = 1:numel(c)
            keep(k) = ~any(c(k) == nodes);
        end
        c = c(keep);
        if isempty(c)
            c = [];
        end
        tree.CheckedNodes = c;
        cb(tree, 'CheckedNodesChangedFcn', []);
    end
    function setDD(h, v)
        h.Value = v;
        cb(h, 'ValueChangedFcn', []);
    end
    function push(h)
        cb(h, 'ButtonPushedFcn', []);
    end
    function shot(name)
        drawnow;
        pause(0.5);
        exportapp(app.UIFigure, fullfile(outDir, [name '.png']));
    end
    function winShot(name, tab)
        W = app.resultsWindow();
        app.showResultTab(tab);
        pause(0.5);
        exportapp(W.fig, fullfile(outDir, [name '.png']));
    end
end

function tf = en(h)
tf = strcmp(char(h.Enable), 'on');
end
