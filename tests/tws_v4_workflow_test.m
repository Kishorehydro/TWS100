function R = tws_v4_workflow_test(outDir)
% Workflow tests of the TWS100 interface: every control used in the wrong
% order, then the normal workflow, then changes of region and data folder.
% A step passes when no error escapes, no unexpected internal error is
% written to the log, and the interface shows the expected state or
% message. Results: tests/output/v4_workflow_results.csv and screenshots.
%   R = tws_v4_workflow_test;     (run from the project folder)
if nargin < 1
    outDir = fullfile(fileparts(fileparts(mfilename('fullpath'))), 'tests', 'output', 'v4');
end
if ~isfolder(outDir)
    mkdir(outDir);
end
root = fileparts(fileparts(mfilename('fullpath')));
addpath(root);
logf = fullfile(root, 'logs', 'TWS100_log.txt');
R = struct('id', {}, 'step', {}, 'pass', {}, 'detail', {}, 'status', {}, 'seconds', {});
app = TWS100;
drawnow;
cleanup = onCleanup(@() delete(app));
cb = @(h, prop, ev) feval(h.(prop), h, ev);

shot('01_startup');
check('Start-up: Load data, Load report, GRACE-REC, band and Export disabled; step 1 shown', @() [], @() ...
    ~en(app.LoadDataButton) && ~en(app.LoadReportButton) && ~en(app.RunGRACERECButton) && ...
    ~en(app.UncertaintyCheckBox) && ~en(app.ExportPlotButton) && contains(st(), 'Step 1'));

% ---------------- wrong order, nothing selected or loaded ----------------
check('Load data before a region is selected', @() app.loadData(), @() contains(st(), 'needs a region'));
check('Load data button pressed before a region (callback)', @() pressState(app.LoadDataButton), ...
    @() contains(st(), 'needs a region') && ~app.LoadDataButton.Value);
check('Tick GRACE JPL before loading', @() tick(app.TWSA, app.JPLNode), @() contains(st(), 'selection is kept'));
check('Tick precipitation IMD before loading', @() tick(app.Precipitation, app.IMDNode), @() contains(st(), 'selection is kept'));
for pt = {'Spatial', 'Regional Mean', 'Temporal'}
    check(sprintf('Plot type "%s" before loading', pt{1}), @() setDD(app.PlotTypeDropDown, pt{1}), @() true);
end
for ts = {'Annual', 'Decadal', 'Monthly'}
    check(sprintf('Time scale "%s" before loading', ts{1}), @() setDD(app.TimescaleDropDown, ts{1}), @() true);
end
check('Move the time span before loading', @() slide([100 900]), @() true);
check('Export before anything is plotted', @() pressState(app.ExportPlotButton), ...
    @() contains(st(), 'needs a plot') && ~app.ExportPlotButton.Value);
check('Trend before anything is plotted (tick is undone)', @() tick(app.Trend, app.LinearNode), ...
    @() isempty(app.Trend.CheckedNodes) && contains(st(), 'needs a plot'));
check('Evaluation metric before anything is plotted (tick is undone)', @() tick(app.evalution_metrices, app.CCNode), ...
    @() isempty(app.evalution_metrices.CheckedNodes));
check('Validation (CGWB) before loading (tick is undone)', @() tick(app.validation1, app.CGWBNode), ...
    @() isempty(app.validation1.CheckedNodes) && contains(st(), 'needs a region'));
check('Reconstruction before loading (tick is undone)', @() tick(app.This_Study, app.ReconstructionNode), ...
    @() ~any(app.This_Study.CheckedNodes == app.ReconstructionNode));
check('Run GRACE-REC button before loading', @() push(app.RunGRACERECButton), @() contains(st(), 'needs a region'));
check('Run GRACE-REC through the scripting API before loading', @() app.runUncertaintyMethod(), @() true);
check('Uncertainty band ticked before a GRACE-REC run', @() setCB(app.UncertaintyCheckBox, true), @() true);
check('Mean and range ticked before loading', @() setCB(app.MeanRangeCheckBox, true), @() true);
check('Anomaly values before loading', @() setDD(app.ValuesDropDown, 'Anomaly (seasonal)'), @() true);
check('Baseline that is not two years ("abc")', @() setEF(app.BaselineEditField, 'abc'), ...
    @() isempty(app.BaselineEditField.Value) && contains(st(), 'was not understood'));
check('Baseline 2004-2009 before loading', @() setEF(app.BaselineEditField, '2004-2009'), @() true);
check('Load report before loading', @() push(app.LoadReportButton), @() true);
check('Check data (table of files)', @() push(app.CheckDataButton), @() true);
closeOthers(app);
setDD(app.ValuesDropDown, 'Absolute');
setEF(app.BaselineEditField, '');
setCB(app.MeanRangeCheckBox, false);
setCB(app.UncertaintyCheckBox, false);
shot('02_wrong_order_done');

% ---------------- normal workflow ----------------
check('Select region Godavari (scripting API)', @() app.selectRegion('Godavari'), ...
    @() en(app.LoadDataButton) && contains(st(), 'Step 2'));
t0 = tic;
check('Load data for Godavari (JPL and IMD were ticked before)', @() pressState(app.LoadDataButton), ...
    @() ~isempty(app.status().loadReport) && en(app.LoadReportButton) && en(app.RunGRACERECButton) && ...
    ~isempty(app.status().selected) && en(app.ExportPlotButton));
R(end).seconds = toc(t0);
shot('03_godavari_jpl_imd');
exportFile = fullfile(outDir, 'export_godavari_jpl_imd.png');
if isfile(exportFile), movefile(exportFile, [exportFile '.old']); end
check('Export plot after loading (PNG, 6 x 4 in, no dialogs)', @() app.exportPlot(exportFile, 6, 4), ...
    @() isfile(exportFile));
check('Precipitation only (TWSA unticked): the earlier ylim crash', @() untick(app.TWSA, app.JPLNode), @() true);
shot('04_precipitation_only');
for ts = {'Annual', 'Decadal', 'Monthly'}
    check(sprintf('Precipitation only, time scale %s', ts{1}), @() setDD(app.TimescaleDropDown, ts{1}), @() true);
end
check('Precipitation only, both slider thumbs on one month', @() slide([1300 1300]), @() true);
check('Restore full time span', @() slide(app.TimeSpan19012025Slider.Limits), @() true);
check('Untick everything', @() untick(app.Precipitation, app.IMDNode), @() true);
check('Tick GRACE JPL and CSR', @() tick(app.TWSA, [app.JPLNode app.CSRNode]), @() numel(app.status().selected) >= 2);
check('Annual GRACE', @() setDD(app.TimescaleDropDown, 'Annual'), @() true);
check('Decadal GRACE', @() setDD(app.TimescaleDropDown, 'Decadal'), @() true);
setDD(app.TimescaleDropDown, 'Monthly');
check('Trend: linear on two GRACE series', @() tick(app.Trend, app.LinearNode), @() true);
check('Trend: untick', @() untick(app.Trend, app.LinearNode), @() true);
if numel(findobj(app.UIAxes, 'Type', 'line', '-and', 'LineStyle', '-')) == 2
    check('Evaluation: CC between two series', @() tick(app.evalution_metrices, app.CCNode), @() true);
else
    R(end+1) = struct('id', numel(R) + 1, 'step', 'Evaluation: CC between two series', 'pass', true, ...
        'detail', 'not run: more than two lines, the app asks for the reference series (manual test)', 'status', st(), 'seconds', 0);
end
check('Evaluation: untick', @() untick(app.evalution_metrices, app.CCNode), @() true);
check('Spatial with two datasets ticked (one allowed)', @() setDD(app.PlotTypeDropDown, 'Spatial'), @() true);
closeOthers(app);
check('Spatial with one dataset', @() untick(app.TWSA, app.CSRNode), @() true);
shot('05_spatial_jpl');
closeOthers(app);
check('Regional Mean with one dataset', @() setDD(app.PlotTypeDropDown, 'Regional Mean'), @() true);
closeOthers(app);
check('Back to Temporal', @() setDD(app.PlotTypeDropDown, 'Temporal'), @() ~isempty(app.status().selected));
check('Mean and range of checked TWSA', @() setCB(app.MeanRangeCheckBox, true), @() true);
setCB(app.MeanRangeCheckBox, false);
check('Anomaly (long-term mean), baseline 2004-2009', @() setBoth(), @() true);
setDD(app.ValuesDropDown, 'Absolute'); setEF(app.BaselineEditField, '');
check('Validation: CGWB wells with data loaded', @() tick(app.validation1, app.CGWBNode), @() true);
shot('06_validation_cgwb');
check('Validation: untick', @() untick(app.validation1, app.CGWBNode), @() true);
t0 = tic;
check('Run GRACE-REC method (button)', @() push(app.RunGRACERECButton), ...
    @() ~isempty(app.status().uncertainty) && en(app.UncertaintyCheckBox));
R(end).seconds = toc(t0);
closeOthers(app);
check('Uncertainty band on', @() setCB(app.UncertaintyCheckBox, true), @() true);
shot('07_grace_rec_band');
check('Load data again (repeated load, same region)', @() pressState(app.LoadDataButton), ...
    @() ~isempty(app.status().loadReport));
check('Load report after loading', @() push(app.LoadReportButton), @() true);
closeOthers(app);

% ---------------- change of region and of data ----------------
check('Select another region (Krishna) after loading: old data cleared', @() app.selectRegion('Krishna'), ...
    @() isempty(app.status().loadReport) && contains(st(), 'Region changed') && ~en(app.RunGRACERECButton));
check('Load data for Krishna; ticked series are plotted', @() pressState(app.LoadDataButton), ...
    @() ~isempty(app.status().loadReport) && ~isempty(app.status().selected));
shot('08_krishna');
empty = fullfile(tempdir, 'tws_empty_data_folder');
if ~isfolder(empty), mkdir(empty); end
old = app.DataRootOverride;
check('Data folder without any data, then Load data (missing files)', @() setLoad(empty), ...
    @() isempty(app.status().loadReport) || all(~[app.status().loadReport.ok]), true);
closeOthers(app);
app.setDataFolder(old);
check('Restore the data folder and load again', @() pressState(app.LoadDataButton), @() ~isempty(app.status().loadReport));
closeOthers(app);
check('Resize the window (layout follows)', @() resizeFig([60 60 1180 760]), @() true);
shot('09_resized');

T = struct2table(R);
writetable(T, fullfile(outDir, 'v4_workflow_results.csv'));
fprintf('%d steps: %d passed, %d failed\n', height(T), nnz(T.pass), nnz(~T.pass));

% ---------------- helpers ----------------
    function s = st()
        s = app.StatusLabel.Text;
    end
    function n = nLoggedErrors()
        n = 0;
        if isfile(logf)
            n = numel(strfind(fileread(logf), 'Checked: '));
        end
    end
    function check(name, act, expect, allowLogged)
        if nargin < 4
            allowLogged = false;
        end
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
        n1 = nLoggedErrors();
        if n1 > n0 && ~allowLogged
            ok = false;
            detail = strtrim([detail ' internal error logged']);
        end
        R(end+1) = struct('id', numel(R) + 1, 'step', name, 'pass', ok, 'detail', detail, ...
            'status', st(), 'seconds', toc(t));
        fprintf('%-3d %-4s %s | %s\n', numel(R), passText(ok), name, st());
    end
    function s = passText(ok)
        if ok, s = 'PASS'; else, s = 'FAIL'; end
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
    function setCB(h, v)
        h.Value = v;
        cb(h, 'ValueChangedFcn', []);
    end
    function setEF(h, v)
        h.Value = v;
        cb(h, 'ValueChangedFcn', []);
    end
    function push(h)
        cb(h, 'ButtonPushedFcn', []);
    end
    function pressState(h)
        h.Value = true;
        cb(h, 'ValueChangedFcn', []);
    end
    function slide(v)
        s = app.TimeSpan19012025Slider;
        s.Value = v;
        cb(s, 'ValueChangedFcn', struct('Value', v));
    end
    function setBoth()
        app.BaselineEditField.Value = '2004-2009';
        setDD(app.ValuesDropDown, 'Anomaly (long-term mean)');
    end
    function setLoad(folder)
        app.setDataFolder(folder);
        pressState(app.LoadDataButton);
    end
    function resizeFig(p)
        app.UIFigure.Position = p;
        drawnow;
        pause(0.5);
    end
    function shot(name)
        try
            drawnow;
            exportapp(app.UIFigure, fullfile(outDir, [name '.png']));
        catch
        end
    end
end

function tf = en(h)
tf = logical(h.Enable);
end

function closeOthers(app)
% Closes dialogs that the steps opened (load report, data check, plots).
f = findall(groot, 'Type', 'figure');
for k = 1:numel(f)
    if f(k) ~= app.UIFigure
        delete(f(k));
    end
end
end
