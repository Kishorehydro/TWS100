classdef TWS100 < matlab.apps.AppBase

    % Properties that correspond to app components
    properties (Access = public)
        UIFigure                     matlab.ui.Figure
        RootGrid                     matlab.ui.container.GridLayout
        HeaderGrid                   matlab.ui.container.GridLayout
        TitleLabel                   matlab.ui.control.Label
        SubtitleLabel                matlab.ui.control.Label
        RegionLabel                  matlab.ui.control.Label
        SideGrid                     matlab.ui.container.GridLayout
        Step1Heading                 matlab.ui.control.Label
        SelectPolygonBasinCountryetcButton  matlab.ui.control.Button
        RegionInfoLabel              matlab.ui.control.Label
        Step2Heading                 matlab.ui.control.Label
        DataFolderButton             matlab.ui.control.Button
        CheckDataButton              matlab.ui.control.Button
        WellsLabel                   matlab.ui.control.Label
        WellsDropDown                matlab.ui.control.DropDown
        LoadDataButton               matlab.ui.control.StateButton
        LoadReportButton             matlab.ui.control.Button
        InspectNetCDFButton          matlab.ui.control.Button
        Step3Heading                 matlab.ui.control.Label
        PlotTypeDropDownLabel        matlab.ui.control.Label
        PlotTypeDropDown             matlab.ui.control.DropDown
        TimescaleDropDownLabel       matlab.ui.control.Label
        TimescaleDropDown            matlab.ui.control.DropDown
        ValuesLabel                  matlab.ui.control.Label
        ValuesDropDown               matlab.ui.control.DropDown
        BaselineLabel                matlab.ui.control.Label
        BaselineEditField            matlab.ui.control.EditField
        MeanRangeCheckBox            matlab.ui.control.CheckBox
        Step4Heading                 matlab.ui.control.Label
        GWSAfromLabel                matlab.ui.control.Label
        GWSAfromDropDown             matlab.ui.control.DropDown
        StorageLabel                 matlab.ui.control.Label
        StorageDropDown              matlab.ui.control.DropDown
        UncertaintyCheckBox          matlab.ui.control.CheckBox
        RunGRACERECButton            matlab.ui.control.Button
        ResultsButton                matlab.ui.control.Button
        Step5Heading                 matlab.ui.control.Label
        ExportPlotButton             matlab.ui.control.StateButton
        DataInfoLabel                matlab.ui.control.Label
        MainGrid                     matlab.ui.container.GridLayout
        PlotPanel                    matlab.ui.container.Panel
        UIAxes                       matlab.ui.control.UIAxes
        TimeSpanGrid                 matlab.ui.container.GridLayout
        TimeSpan19012025SliderLabel  matlab.ui.control.Label
        TimeSpan19012025Slider       matlab.ui.control.RangeSlider
        TreesHeaderGrid              matlab.ui.container.GridLayout
        TreesHeading                 matlab.ui.control.Label
        ProvideHintLabel             matlab.ui.control.Label
        TreesGrid                    matlab.ui.container.GridLayout
        ThisStudyCaption             matlab.ui.control.Label
        This_Study                   matlab.ui.container.CheckBoxTree
        ThisStudyNode                matlab.ui.container.TreeNode
        ANN_GNode                    matlab.ui.container.TreeNode
        RF_GNode                     matlab.ui.container.TreeNode
        ANN_IMDNode                  matlab.ui.container.TreeNode
        RF_IMDNode                   matlab.ui.container.TreeNode
        ReconstructionNode           matlab.ui.container.TreeNode
        PublishedCaption             matlab.ui.control.Label
        RTWSA                        matlab.ui.container.CheckBoxTree
        Previous_TWSANode            matlab.ui.container.TreeNode
        HG19Node                     matlab.ui.container.TreeNode
        D23Node                      matlab.ui.container.TreeNode
        L21Node                      matlab.ui.container.TreeNode
        M25Node                      matlab.ui.container.TreeNode
        P25Node                      matlab.ui.container.TreeNode
        Provide_dataNode             matlab.ui.container.TreeNode
        GRACECaption                 matlab.ui.control.Label
        TWSA                         matlab.ui.container.CheckBoxTree
        GRACETWSANode                matlab.ui.container.TreeNode
        JPLNode                      matlab.ui.container.TreeNode
        CSRNode                      matlab.ui.container.TreeNode
        GSFCNode                     matlab.ui.container.TreeNode
        Provide_dataNode_2           matlab.ui.container.TreeNode
        PrecipitationCaption         matlab.ui.control.Label
        Precipitation                matlab.ui.container.CheckBoxTree
        PrecipitationNode            matlab.ui.container.TreeNode
        IMDNode                      matlab.ui.container.TreeNode
        ERA5Node                     matlab.ui.container.TreeNode
        GPCPNode                     matlab.ui.container.TreeNode
        Provide_dataNode_3           matlab.ui.container.TreeNode
        ValidationCaption            matlab.ui.control.Label
        validation1                  matlab.ui.container.CheckBoxTree
        GroundwaterNode              matlab.ui.container.TreeNode
        CGWBNode                     matlab.ui.container.TreeNode
        GRACENode                    matlab.ui.container.TreeNode
        Provide_dataNode_4           matlab.ui.container.TreeNode
        PrecipitationNode_2          matlab.ui.container.TreeNode
        IMDNode_2                    matlab.ui.container.TreeNode
        ERA5Node_2                   matlab.ui.container.TreeNode
        GPCPNode_2                   matlab.ui.container.TreeNode
        BudgetNode                   matlab.ui.container.TreeNode
        TWSABudgetNode               matlab.ui.container.TreeNode
        SMSANode                     matlab.ui.container.TreeNode
        SWEANode                     matlab.ui.container.TreeNode
        SWSANode                     matlab.ui.container.TreeNode
        GWSANode                     matlab.ui.container.TreeNode
        TrendCaption                 matlab.ui.control.Label
        Trend                        matlab.ui.container.CheckBoxTree
        TrendsNode                   matlab.ui.container.TreeNode
        LinearNode                   matlab.ui.container.TreeNode
        PolynomialNode               matlab.ui.container.TreeNode
        LoessNode                    matlab.ui.container.TreeNode
        SensslopeNode                matlab.ui.container.TreeNode
        EvaluationCaption            matlab.ui.control.Label
        evalution_metrices           matlab.ui.container.CheckBoxTree
        EvaluationMetricsNode        matlab.ui.container.TreeNode
        CCNode                       matlab.ui.container.TreeNode
        NSENode                      matlab.ui.container.TreeNode
        RSMENode                     matlab.ui.container.TreeNode
        SensitivityAnalysisNode      matlab.ui.container.TreeNode
        StatusLabel                  matlab.ui.control.Label
        RegionContextMenu            matlab.ui.container.ContextMenu
        PlotNetCDFVariableMenu       matlab.ui.container.Menu
    end

    properties (Access = private)
        MainAxesOriginalPosition
        % Variable to store IMD data
        IMDData;IMDLat;IMDLon;IMDTime;IMDMN
        % Variable to store GPCP data
        GPCPData;GPCPTime;GPCPLat;GPCPLon;GPCPMN
        % Variable to store ERA5 data
        ERA5Data;ERA5Time;ERA5Lat;ERA5Lon;ERA5MN
        % Variable to store Humphrey reconstructed data
        Hp_GERECData;Hp_GERECTime;Hp_GERECLat;Hp_GERECLon;Hp_GERECMN
        Hp_GGRECData;Hp_GGRECTime;Hp_GGRECLat;Hp_GGRECLon;Hp_GGRECMN
        Hp_GMRECData;Hp_GMRECTime;Hp_GMRECLat;Hp_GMRECLon;Hp_GMRECMN
        Hp_JERECData;Hp_JERECTime;Hp_JERECLat;Hp_JERECLon;Hp_JERECMN
        Hp_JGRECData;Hp_JGRECTime;Hp_JGRECLat;Hp_JGRECLon;Hp_JGRECMN
        Hp_JMRECData;Hp_JMRECTime;Hp_JMRECLat;Hp_JMRECLon;Hp_JMRECMN
        Hp_JPL_TWS_BA;Hp_CSR_TWS_BA
        % Variable to store Yin reconstructed data
        YinRECData
        % Variable to store Li reconstructed data
        LiRECData;LiRECTime;LiRECLat;LiRECLon;LiRECMN
        % Variable to store JPL TWS data
        JPLTWSData;JPLTWSTime;JPLTWSLat;JPLTWSLon;JPLTWSMN
        % Variable to store CSR TWS data
        CSRTWSData;CSRTWSTime;CSRTWSLat;CSRTWSLon;CSRTWSMN
        % Variable to store GFSC TWS data
        GFSCTWSData;GFSCTWSTime;GFSCTWSLat;GFSCTWSLon;GFSCTWSMN
        Basins;selectedStartTime;selectedEndTime;StartTimeLabel;EndTimeLabel;H_REC;IMD_BA;GPCP_BA;ERA5_BA
        % Deng 2023
        DengRECData;DengRECTime;DengRECLat;DengRECLon;DengRECMN
        % Mandal 2025
        MandalRECData;MandalRECTime;MandalRECLat;MandalRECLon;MandalRECMN
        % Nabakishor 2025
        NabakishorRECData;NabakishorRECTime;NabakishorRECLat;NabakishorRECLon;NabakishorRECMN

        % Palazzoli 2025 - multiple models
        PalazzoliLSTMData;PalazzoliLSTMTime;PalazzoliLSTMLat;PalazzoliLSTMLon;PalazzoliLSTMMN

        PalazzoliLSTMnoLCSIFData;PalazzoliLSTMnoLCSIFTime;PalazzoliLSTMnoLCSIFLat;PalazzoliLSTMnoLCSIFLon;PalazzoliLSTMnoLCSIFMN

        PalazzoliBiLSTMData;PalazzoliBiLSTMTime;PalazzoliBiLSTMLat;PalazzoliBiLSTMLon;PalazzoliBiLSTMMN

        PalazzoliBiLSTMnoLCSIFData;PalazzoliBiLSTMnoLCSIFTime;PalazzoliBiLSTMnoLCSIFLat;PalazzoliBiLSTMnoLCSIFLon;PalazzoliBiLSTMnoLCSIFMN

        % ================= THIS STUDY - multiple models =================
        ThisStudyBestData;ThisStudyBestTime;ThisStudyBestLat;ThisStudyBestLon;ThisStudyBestMN

        ThisStudyANNData;ThisStudyANNTime;ThisStudyANNLat;ThisStudyANNLon;ThisStudyANNMN

        ThisStudyLSTMData;ThisStudyLSTMTime;ThisStudyLSTMLat;ThisStudyLSTMLon;ThisStudyLSTMMN

        ThisStudyRFData;ThisStudyRFTime;ThisStudyRFLat;ThisStudyRFLon;ThisStudyRFMN
        GLDAS_PData;GLDAS_PTime;GLDAS_PLat;GLDAS_PLon;GLDAS_PMN

        GLDAS_ETData; GLDAS_ETTime; GLDAS_ETLat; GLDAS_ETLon; GLDAS_ETMN

        GLDAS_SMData; GLDAS_SMTime; GLDAS_SMLat; GLDAS_SMLon; GLDAS_SMMN

        GLDAS_TData; GLDAS_TTime; GLDAS_TLat; GLDAS_TLon; GLDAS_TMN

        GLDAS_WSData; GLDAS_WSTime; GLDAS_WSLat; GLDAS_WSLon; GLDAS_WSMN

        GLDAS_SHData; GLDAS_SHTime; GLDAS_SHLat; GLDAS_SHLon; GLDAS_SHMN

        GLDAS_LWData; GLDAS_LWTime; GLDAS_LWLat; GLDAS_LWLon; GLDAS_LWMN

        GLDAS_SWData; GLDAS_SWTime; GLDAS_SWLat; GLDAS_SWLon; GLDAS_SWMN

        CGWBData;CGWBAnomalies; CGWBAvg; CGWBTime; CGWBLat; CGWBLon; SensitivityData; SensitivityNavHandles; tornadoAxes
        MainAxesOriginalUnits
        SelectedRegionAttribute     % name of the attribute field used to identify it
        % ==================== NEW: multi-source data support ====================
        GLDAS_Cache                 % struct: caches the last loaded/merged GLDAS series so re-running reconstruction with the same region+LSM+overlap choice doesn't re-read files
        CustomForcingData; CustomForcingTime; CustomForcingLat; CustomForcingLon; CustomForcingName; CustomForcingVariable
        CustomPlotData; CustomPlotTime; CustomPlotLat; CustomPlotLon; CustomPlotName
        GLDASVariableMappingCache   % containers.Map: remembers your confirmed variable picks per file, for the rest of the session
        SelectedRegionName          % char: display name of the chosen feature
        SelectedRegionPolygon       % Nx2 double [Lon Lat]; NaN rows separate polygon parts
        SelectedRegionType          % 'Basin' | 'Country' | 'Shapefile'
        NewAxes matlab.ui.control.UIAxes
        CGWBAxes matlab.ui.control.UIAxes
        GRACEAxes matlab.ui.control.UIAxes
        PrecipitationAxes matlab.ui.control.UIAxes
        DynamicAxes matlab.ui.control.UIAxes
        IMD_datetime; JPL_datetime; GLDAS_datetime;CurrentBasin
        GLDAS_SWEData; GLDAS_SWSData        % snow water equivalent and surface-runoff proxy, same grid as GLDAS_SMData
        LoadWarnings = {}                   % files that were missing or unreadable during the last load
        LoadReport = []                     % one entry per dataset read in the last load (see showLoadReport)
        DataStartMN = 1                     % first month index of the loaded data (1 = Jan 1901)
        DataEndMN = 1500                    % last month index of the loaded data
        NMonths = 1500                      % length of the monthly plotting axis (whole years from Jan 1901)
        NYears = 125                        % length of the annual plotting axis
        DataEndDate = datetime(2025, 12, 1) % last month of the plotting axis
        SelSeries = {}                      % series plotted in the current Temporal view
        SelNames = {}
        OptsUI = struct()                   % display and analysis controls (ensureOptionsPanel)
        UncertaintyResult = []              % last GRACE-REC run (runUncertainty)
        TairCache = []                      % basin air temperature for GRACE-REC, per region
        CGWBDepthMean = []                  % mean depth to water of the wells in the region (m bgl)
        LastGWSA = []                       % last GRACE-derived GWSA (basin mean)
        Extra = struct()                    % datasets without an app property (GFZ, user files, ...), see loadRegistryDatasets
        UI = struct()                       % handles used by the code (initLayout maps them to the designed components)
        Busy = false                        % a long task (load, reconstruction, GRACE-REC) is running
        BusyLabel = ''                      % name of that task, shown when another action is refused
        LoadedPolygon = []                  % region polygon of the data in memory
        ExportRequest = {}                  % {file, width, height} set by exportPlot; skips the dialogs
        TrendResults = []                   % last trend fits: series, method, slope (mm/yr), 95% CI, p
        GWSABudget = []                     % TWSA, SMSA, SWEA, SWSA and GWSA of the region (computeGWSABudget)
        GWSAStatus = ''                     % why GWSA was or was not computed
        StorageSets = struct()              % GLDAS-2.1 storage components per land surface model
        StoragePolygon = []                 % region polygon used for the storage components
        ResultsWin = []                     % results window (reconstruction and sensitivity)
        ResultRequest = ''                  % result file chosen by a script (skips the picker)
        ReconConfigOverride = []            % reconstruction settings from a script (skips the dialogs)
        LastResult = []                     % result of the last reconstruction (struct R)
        RegionLayer = ''                    % boundary layer of the selected region
    end
    properties (Access = public)
        DataRootOverride = ""               % optional folder that holds the Data tree
        ApplyJPLScaleFactor = true          % multiply JPL lwe_thickness by its scale_factor grid (gain factors)
        CGWBSpecificYield = 0.05            % default Sy when the well table has no Sy column
        GWSASurfaceWaterVariable = 'Qs_acc' % GLDAS variable used as the surface-water storage proxy in Eq. (3)
        RandomSeed = 42                     % seed used before every model fit
    end
    properties (Access = public)
        ReconstructionConfig struct
    end
    methods (Access = private)
        function paths = getGlobalDataPaths(app)
            % Every external data file, found relative to the app folder or
            % the current folder by tws.dataPaths. A newer download with a
            % different date stamp is picked up by the wildcard fallbacks.
            % Set app.DataRootOverride to use another data folder.
            paths = tws.dataPaths(app.DataRootOverride);
        end
        function config = showReconstructionConfigDialog(app, methodType)
            % Creates a modal popup for hyperparameter and dataset selection
            % Returns a struct with all user choices, or empty if cancelled

            config = struct();
            config.cancelled = true;
            customFilePath = '';
            customVarName = '';
            customReplaceIdx = 1;

            d = uifigure('Name', sprintf('%s Configuration', methodType), ...
                'Position', [470 120 420 610], 'WindowStyle', 'modal');

            % ==================== DATASET SELECTION ====================
            lbl0 = uilabel(d, 'Text', 'Forcing Dataset:', ...
                'Position', [20 570 150 22], 'FontWeight', 'bold');
            ddDataset = uidropdown(d, 'Position', [180 570 180 22], ...
                'Items', {'GLDAS only', 'IMD Precipitation + GLDAS', 'ERA5 Precipitation + GLDAS', 'Custom Dataset + GLDAS'}, ...
                'Value', 'GLDAS only');

            lbl0b = uilabel(d, 'Text', 'GRACE Product:', ...
                'Position', [20 535 150 22], 'FontWeight', 'bold');
            ddGrace = uidropdown(d, 'Position', [180 535 180 22], ...
                'Items', {'JPL', 'CSR', 'GSFC'}, 'Value', 'JPL');

            % ==================== NEW: GLDAS LAND-SURFACE MODEL ====================
            lbl0c = uilabel(d, 'Text', 'GLDAS Land-Surface Model:', ...
                'Position', [20 500 170 22], 'FontWeight', 'bold');
            ddLSM = uidropdown(d, 'Position', [195 500 165 22], ...
                'Items', {'NOAH', 'CLSM', 'VIC', 'Ensemble (NOAH+CLSM+VIC)'}, 'Value', 'NOAH', ...
                'Tooltip', 'Ensemble loads and averages all three LSMs - loads ~3x as many files.');

            % ==================== NEW: GLDAS 2.0 / 2.1 OVERLAP (2000-2014) ====================
            lbl0d = uilabel(d, 'Text', 'GLDAS 2.0/2.1 Overlap (2000-14):', ...
                'Position', [20 465 190 22], 'FontWeight', 'bold');
            ddOverlap = uidropdown(d, 'Position', [195 465 165 22], ...
                'Items', {'Average 2.0 and 2.1', 'Prefer 2.0 (1948-2014 run)', 'Prefer 2.1 (2000-2024 run)'}, ...
                'Value', 'Average 2.0 and 2.1');

            % ==================== NEW: CUSTOM DATASET ====================
            lbl0e = uilabel(d, 'Text', 'Custom Dataset:', ...
                'Position', [20 430 110 22]);
            lblCustomFile = uilabel(d, 'Text', '(none selected)', ...
                'Position', [130 430 155 22], 'FontColor', [0.4 0.4 0.4]);
            btnBrowse = uibutton(d, 'push', 'Text', 'Browse...', ...
                'Position', [290 430 100 24], ...
                'ButtonPushedFcn', @(btn,event) browseCustomData());

            if strcmpi(methodType, 'RF')
                % ==================== RF HYPERPARAMETERS ====================
                lbl1 = uilabel(d, 'Text', 'Number of Trees:', ...
                    'Position', [20 385 150 22]);
                spNTrees = uispinner(d, 'Position', [180 385 180 22], ...
                    'Limits', [50 1000], 'Value', 300, 'Step', 50);

                lbl2 = uilabel(d, 'Text', 'Min Leaf Size:', ...
                    'Position', [20 345 150 22]);
                spMinLeaf = uispinner(d, 'Position', [180 345 180 22], ...
                    'Limits', [1 100], 'Value', 3, 'Step', 1);

                lbl3 = uilabel(d, 'Text', 'Max Num Splits:', ...
                    'Position', [20 305 150 22]);
                spMaxSplits = uispinner(d, 'Position', [180 305 180 22], ...
                    'Limits', [10 500], 'Value', 50, 'Step', 10);

            elseif strcmpi(methodType, 'ANN')
                % ==================== ANN HYPERPARAMETERS ====================
                lbl1 = uilabel(d, 'Text', 'Hidden Layers (comma-sep):', ...
                    'Position', [20 385 180 22]);
                efLayers = uieditfield(d, 'text', 'Position', [200 385 160 22], ...
                    'Value', '20,10');

                lbl2 = uilabel(d, 'Text', 'Max Epochs:', ...
                    'Position', [20 345 150 22]);
                spEpochs = uispinner(d, 'Position', [180 345 180 22], ...
                    'Limits', [50 2000], 'Value', 500, 'Step', 50);

                lbl3 = uilabel(d, 'Text', 'Early Stop Patience:', ...
                    'Position', [20 305 150 22]);
                spMaxFail = uispinner(d, 'Position', [180 305 180 22], ...
                    'Limits', [5 100], 'Value', 20, 'Step', 5);

            elseif strcmpi(methodType, 'LSTM') || strcmpi(methodType, 'BiLSTM')
                % ==================== LSTM / BiLSTM HYPERPARAMETERS ====================
                lbl1 = uilabel(d, 'Text', 'Hidden Units:', ...
                    'Position', [20 385 150 22]);
                spHidden = uispinner(d, 'Position', [180 385 180 22], ...
                    'Limits', [4 256], 'Value', 32, 'Step', 4);

                lbl2 = uilabel(d, 'Text', 'Max Epochs:', ...
                    'Position', [20 345 150 22]);
                spEpochs2 = uispinner(d, 'Position', [180 345 180 22], ...
                    'Limits', [10 500], 'Value', 100, 'Step', 10);

                lbl3 = uilabel(d, 'Text', 'Mini-Batch Size:', ...
                    'Position', [20 305 150 22]);
                spBatch = uispinner(d, 'Position', [180 305 180 22], ...
                    'Limits', [4 128], 'Value', 16, 'Step', 4);
            end

            % ==================== LAG MONTHS (shared) ====================
            lbl5 = uilabel(d, 'Text', 'Lag Months:', ...
                'Position', [20 260 150 22], 'FontWeight', 'bold');
            spLagMonths = uispinner(d, 'Position', [180 260 180 22], ...
                'Limits', [1 12], 'Value', 2, 'Step', 1, ...
                'Tooltip', 'Number of preceding months used as lagged predictors (e.g. 2 = t-1 and t-2). Default: 2.');

            % ==================== CAUSAL MODE TOGGLE ====================
            lbl4 = uilabel(d, 'Text', 'Predictor Strategy:', ...
                'Position', [20 215 150 22], 'FontWeight', 'bold');
            ddCausal = uidropdown(d, 'Position', [180 215 180 22], ...
                'Items', {'Lags only (causal)', 'Current month + lags'}, ...
                'Value', 'Current month + lags');

            % ==================== CORRELATION PRUNING THRESHOLD ====================
            lbl6 = uilabel(d, 'Text', 'Corr. Threshold:', ...
                'Position', [20 170 150 22], 'FontWeight', 'bold');
            spCorrThresh = uispinner(d, 'Position', [180 170 180 22], ...
                'Limits', [0.5 0.99], 'Value', 0.90, 'Step', 0.05, ...
                'Tooltip', 'Predictor variables correlated above this |r| are pruned before training, independently per point/grid cell.');

            % ==================== OK / CANCEL BUTTONS ====================
            btnOK = uibutton(d, 'push', 'Text', 'Run Reconstruction', ...
                'Position', [200 30 180 35], 'BackgroundColor', [0.2 0.6 0.3], ...
                'FontColor', 'white', 'FontWeight', 'bold', ...
                'ButtonPushedFcn', @(btn,event) okPressed());
            btnCancel = uibutton(d, 'push', 'Text', 'Cancel', ...
                'Position', [20 30 150 35], ...
                'ButtonPushedFcn', @(btn,event) cancelPressed());

            uiwait(d);

            function browseCustomData()
                [fname, fpath] = uigetfile({'*.nc', 'NetCDF Files (*.nc)'}, 'Select Custom Dataset');
                if isequal(fname, 0)
                    return;
                end
                fullPath = fullfile(fpath, fname);
                try
                    info = ncinfo(fullPath);
                    varNames = {info.Variables.Name};
                catch ME
                    uialert(d, sprintf('Could not read file:\n%s', ME.message), 'Error', 'Icon', 'error');
                    return;
                end
                chosenVar = app.showListPickerDialog(varNames, 'Select Variable', ...
                    'Which variable in this file should be used?');
                if isempty(chosenVar)
                    return;
                end
                gldasSlotNames = {'Precipitation (P)', 'Evapotranspiration (ET)', 'Soil Moisture (SM)', ...
                    'Temperature (T)', 'Wind Speed (WS)', 'Specific Humidity (SH)', ...
                    'Longwave Radiation (LW)', 'Shortwave Radiation (SW)'};
                chosenSlot = app.showListPickerDialog(gldasSlotNames, 'Replace Which Variable?', ...
                    'Which GLDAS predictor should this custom dataset replace?');
                if isempty(chosenSlot)
                    return;
                end
                customFilePath = fullPath;
                customVarName = chosenVar;
                customReplaceIdx = find(strcmp(gldasSlotNames, chosenSlot), 1);
                lblCustomFile.Text = fname;
                ddDataset.Value = 'Custom Dataset + GLDAS';
            end

            function okPressed()
                config.cancelled = false;
                config.datasetChoice = ddDataset.Value;
                config.graceProduct = ddGrace.Value;
                config.GldasLSM = ddLSM.Value;
                config.GldasOverlapChoice = ddOverlap.Value;
                config.CustomFilePath = customFilePath;
                config.CustomVarName = customVarName;
                config.CustomReplaceIdx = customReplaceIdx;
                config.useCurrentMonth = strcmp(ddCausal.Value, 'Current month + lags');
                config.LagMonths = round(spLagMonths.Value);
                config.CorrThreshold = spCorrThresh.Value;

                if strcmpi(methodType, 'RF')
                    config.NTrees = round(spNTrees.Value);
                    config.MinLeafSize = round(spMinLeaf.Value);
                    config.MaxNumSplits = round(spMaxSplits.Value);
                elseif strcmpi(methodType, 'ANN')
                    tokens = strsplit(efLayers.Value, ',');
                    layers = zeros(1, numel(tokens));
                    for k = 1:numel(tokens)
                        v = str2double(strtrim(tokens{k}));
                        if isnan(v) || v < 1
                            v = 10;
                        end
                        layers(k) = round(v);
                    end
                    config.HiddenLayers = layers;
                    config.MaxEpochs = round(spEpochs.Value);
                    config.MaxFail = round(spMaxFail.Value);
                elseif strcmpi(methodType, 'LSTM') || strcmpi(methodType, 'BiLSTM')
                    config.HiddenUnits = round(spHidden.Value);
                    config.MaxEpochs = round(spEpochs2.Value);
                    config.MiniBatchSize = round(spBatch.Value);
                end

                delete(d);
            end

            function cancelPressed()
                config.cancelled = true;
                delete(d);
            end
        end
        function roots = getDataRoots(app)
            % Folders searched for data, in order. The app works when it
            % sits in GUI\ or in a subfolder of GUI\, and when MATLAB's
            % current folder is GUI\.
            appDir = fileparts(mfilename('fullpath'));
            parentDir = fileparts(appDir);
            here = pwd;
            roots = {fullfile(appDir, 'Data', 'Data'), fullfile(appDir, 'Data'), ...
                fullfile(parentDir, 'Data', 'Data'), fullfile(parentDir, 'Data'), ...
                fullfile(here, 'Data', 'Data'), fullfile(here, 'Data'), here, appDir};
            if ~isempty(app.DataRootOverride) && isfolder(app.DataRootOverride)
                roots = [{char(app.DataRootOverride), fullfile(char(app.DataRootOverride), 'Data')}, roots];
            end
            [~, ia] = unique(roots, 'stable');
            roots = roots(sort(ia));
        end

        function p = findDataFile(app, relPath, patterns)
            % Returns the first existing file for relPath (relative to a
            % data root). If the exact name is missing, the folder of
            % relPath and the root itself are searched with the wildcard
            % patterns (cellstr), so renamed downloads are still found.
            % Returns "" when nothing matches; callers report it.
            if nargin < 3
                patterns = {};
            end
            relPath = char(relPath);
            [relDir, fname, fext] = fileparts(relPath);
            roots = app.getDataRoots();
            p = "";
            for r = 1:numel(roots)
                cand = {fullfile(roots{r}, relPath), fullfile(roots{r}, [fname fext])};
                for c = 1:numel(cand)
                    if isfile(cand{c})
                        p = string(cand{c});
                        return;
                    end
                end
            end
            for r = 1:numel(roots)
                dirsToSearch = {fullfile(roots{r}, relDir), roots{r}};
                for d = 1:numel(dirsToSearch)
                    for k = 1:numel(patterns)
                        hits = dir(fullfile(dirsToSearch{d}, patterns{k}));
                        hits = hits(~[hits.isdir]);
                        if ~isempty(hits)
                            [~, newest] = max([hits.datenum]);
                            p = string(fullfile(hits(newest).folder, hits(newest).name));
                            return;
                        end
                    end
                end
            end
        end

        function bbox = polygonBBox(~, polygon, pad)
            % [lonMin lonMax latMin latMax] of a NaN-separated polygon,
            % padded by pad degrees so edge cells are still read.
            if nargin < 3
                pad = 1.0;
            end
            if isempty(polygon)
                bbox = [];
                return;
            end
            bbox = [min(polygon(:,1)) - pad, max(polygon(:,1)) + pad, ...
                min(polygon(:,2)) - pad, max(polygon(:,2)) + pad];
        end

        function name = resolveVarName(~, allVars, preferred, fallbacks)
            % Picks the first variable name present in the file, trying
            % the requested name first and then common alternatives
            % (case-insensitive).
            name = '';
            cands = [{char(preferred)}, fallbacks];
            for k = 1:numel(cands)
                hit = find(strcmpi(allVars, cands{k}), 1);
                if ~isempty(hit)
                    name = allVars{hit};
                    return;
                end
            end
        end

        function time = parseNetCDFTime(~, rawTime, timeUnits)
            % CF time decoding: days/hours/minutes/seconds/months/years
            % since a reference date with optional clock time.
            rawTime = double(rawTime(:));
            tok = regexp(timeUnits, ...
                'since\s*(\d{1,4})-(\d{1,2})-(\d{1,2})(?:[T\s]+(\d{1,2}):(\d{1,2})(?::(\d{1,2}(?:\.\d*)?))?)?', ...
                'tokens', 'once');
            if isempty(tok)
                error('TWS:TimeUnits', 'Unable to parse reference date from time units "%s".', timeUnits);
            end
            hh = 0; mi = 0; ss = 0;
            if numel(tok) >= 4 && ~isempty(tok{4}), hh = str2double(tok{4}); end
            if numel(tok) >= 5 && ~isempty(tok{5}), mi = str2double(tok{5}); end
            if numel(tok) >= 6 && ~isempty(tok{6}), ss = str2double(tok{6}); end
            baseDate = datetime(str2double(tok{1}), str2double(tok{2}), str2double(tok{3}), hh, mi, ss);
            u = lower(strtrim(extractBefore(lower(timeUnits), 'since')));
            if startsWith(u, 'day')
                time = baseDate + days(rawTime);
            elseif startsWith(u, 'hour')
                time = baseDate + hours(rawTime);
            elseif startsWith(u, 'min')
                time = baseDate + minutes(rawTime);
            elseif startsWith(u, 'sec')
                time = baseDate + seconds(rawTime);
            elseif startsWith(u, 'month')
                whole = floor(rawTime);
                time = baseDate + calmonths(whole) + days((rawTime - whole) * 30.4375);
            elseif startsWith(u, 'year')
                whole = floor(rawTime);
                time = baseDate + calyears(whole) + days((rawTime - whole) * 365.25);
            else
                error('TWS:TimeUnits', 'Unsupported time step in units "%s".', timeUnits);
            end
        end

        function mappedTime = mapToMonthIndex(~, time)
            % Month index used by every plot: 1 = Jan 1901, 2400 = Dec 2100.
            % Months outside that range get NaN.
            mappedTime = (year(time(:)) - 1901) * 12 + month(time(:));
            mappedTime(mappedTime < 1 | mappedTime > 2400) = NaN;
        end

        function [basinData, basinTime, basinLat, basinLon, mappedTime] = loadBasinDataset(app, filepath, varname, latname, lonname, timename, basinPolygon, dataName, applyGain)
            % Reads one dataset for the region with tws.loadBasinDataset:
            % bounding-box read, polygon clip, CF time decoding and, for JPL,
            % the gain factors. A missing file or variable is recorded in the
            % load report and does not stop the rest of the load.
            if nargin < 9
                applyGain = false;
            end
            % Units are kept as stored (toMM = false): this wrapper serves
            % GLDAS components, custom variables and forcing files. Registry
            % datasets go through loadEntry, which converts to mm.
            opts = struct('applyGain', applyGain && app.ApplyJPLScaleFactor, 'toMM', false);
            [basinData, basinTime, basinLat, basinLon, mappedTime, S] = tws.loadBasinDataset( ...
                string(filepath), varname, latname, lonname, timename, basinPolygon, dataName, opts);
            app.addReport(S);
            if ~S.ok
                app.LoadWarnings{end+1} = S.msg;
                warning('TWS:LoadSkipped', '%s', S.msg);
            elseif S.gainApplied
                fprintf('%s: JPL gain factors (scale_factor) applied.\n', dataName);
            end
            if ~isempty(basinTime)
                basinTime = basinTime(:);
            end
        end

        function field2D = loadNetCDFStatic(app, filepath, nameCandidates, latname, lonname, bbox)
            % Reads a 2-D (lon x lat) field such as the JPL scale_factor
            % grid on the same bounding box used for the data variable.
            field2D = [];
            info = ncinfo(filepath);
            allVars = {info.Variables.Name};
            vname = app.resolveVarName(allVars, nameCandidates{1}, nameCandidates(2:end));
            if isempty(vname)
                return;
            end
            [field2D, ~, ~, ~] = app.loadNetCDFData(filepath, vname, latname, lonname, '', bbox);
        end

        function [data, time, lat, lon, mappedTime] = loadNetCDFData(app, filepath, varname, latname, lonname, timename, bbox)
            % Reads a variable as [lon x lat x time] together with its
            % coordinates and decoded time. With bbox = [lonMin lonMax
            % latMin latMax] only that window is read from disk, which
            % keeps the 8-20 GB GLDAS files usable. Dimension order is
            % taken from the file, not guessed from array sizes.
            % timename = '' reads a variable without a time axis.
            if nargin < 7
                bbox = [];
            end
            data = []; time = []; lat = []; lon = []; mappedTime = [];
            try
                info = ncinfo(filepath);
                allVars = {info.Variables.Name};
                vName = app.resolveVarName(allVars, varname, {});
                if isempty(vName)
                    error('TWS:VarNotFound', 'Variable "%s" not found. Available: %s', varname, strjoin(allVars, ', '));
                end
                latVar = app.resolveVarName(allVars, latname, {'lat', 'latitude', 'LAT', 'LATITUDE', 'Latitude', 'y'});
                lonVar = app.resolveVarName(allVars, lonname, {'lon', 'longitude', 'LON', 'LONGITUDE', 'Longitude', 'x'});
                if isempty(latVar) || isempty(lonVar)
                    error('TWS:CoordNotFound', 'Latitude/longitude variables not found in %s', filepath);
                end
                lat = double(ncread(filepath, latVar)); lat = lat(:);
                lon = double(ncread(filepath, lonVar)); lon = lon(:);

                vInfo = ncinfo(filepath, vName);
                dimNames = {vInfo.Dimensions.Name};
                dimLens = [vInfo.Dimensions.Length];
                latInfo = ncinfo(filepath, latVar);
                lonInfo = ncinfo(filepath, lonVar);
                latDim = find(strcmp(dimNames, latInfo.Dimensions(1).Name), 1);
                lonDim = find(strcmp(dimNames, lonInfo.Dimensions(1).Name), 1);
                if isempty(latDim) || isempty(lonDim)
                    error('TWS:DimNotFound', 'Could not match lat/lon dimensions of "%s".', vName);
                end

                timeVar = '';
                timeDim = [];
                if ~isempty(timename)
                    timeVar = app.resolveVarName(allVars, timename, {'time', 'valid_time', 'TIME', 'Time', 't'});
                    if isempty(timeVar)
                        error('TWS:TimeNotFound', 'Time variable not found in %s', filepath);
                    end
                    tInfo = ncinfo(filepath, timeVar);
                    timeDim = find(strcmp(dimNames, tInfo.Dimensions(1).Name), 1);
                end

                % ---- bounding-box window on lat/lon ----
                latIdx = 1:numel(lat);
                lonIdx = 1:numel(lon);
                if ~isempty(bbox)
                    lonMin = bbox(1); lonMax = bbox(2);
                    if any(lon > 180)
                        lonMin = mod(lonMin, 360); lonMax = mod(lonMax, 360);
                    end
                    li = find(lat >= bbox(3) & lat <= bbox(4));
                    if lonMin <= lonMax
                        oi = find(lon >= lonMin & lon <= lonMax);
                    else
                        oi = []; % window crosses the dateline: read all longitudes
                    end
                    if ~isempty(li), latIdx = min(li):max(li); end
                    if ~isempty(oi), lonIdx = min(oi):max(oi); end
                end

                start = ones(1, numel(dimNames));
                count = dimLens;
                count(latDim) = numel(latIdx); start(latDim) = latIdx(1);
                count(lonDim) = numel(lonIdx); start(lonDim) = lonIdx(1);
                otherDims = setdiff(1:numel(dimNames), [latDim lonDim timeDim]);
                count(otherDims) = 1; % e.g. ERA5 ensemble 'number' or 'expver'
                if isempty(dimNames)
                    data = double(ncread(filepath, vName));
                else
                    data = double(ncread(filepath, vName, start, count));
                end
                lat = lat(latIdx);
                lon = lon(lonIdx);

                order = [lonDim latDim timeDim otherDims];
                if numel(order) > 1
                    data = permute(data, [order, numel(order)+1:max(ndims(data), numel(order))]);
                end
                data = reshape(data, numel(lon), numel(lat), []);

                if ~isempty(timeVar)
                    rawTime = ncread(filepath, timeVar);
                    tAttr = ncinfo(filepath, timeVar);
                    timeUnits = '';
                    for k = 1:numel(tAttr.Attributes)
                        if strcmpi(tAttr.Attributes(k).Name, 'units')
                            timeUnits = char(tAttr.Attributes(k).Value);
                            break;
                        end
                    end
                    if isempty(timeUnits)
                        error('TWS:TimeUnits', 'Time units attribute missing in %s', filepath);
                    end
                    time = app.parseNetCDFTime(rawTime, timeUnits);
                    mappedTime = app.mapToMonthIndex(time);
                end
            catch ME
                warning('TWS:NetCDFRead', 'Error reading %s from %s: %s', varname, filepath, ME.message);
                data = []; time = []; lat = []; lon = []; mappedTime = [];
            end
        end

        function [smData, sweData, swsData, gLat, gLon, gTime] = loadGLDASStorageComponents(app, basinPolygon)
            % Soil moisture (sum of all SoilMoi* layers), snow water
            % equivalent and surface runoff (proxy for surface water
            % storage) from GLDAS NOAH 2.1, clipped to the region. These
            % are the components subtracted from TWSA in Eq. (3).
            smData = []; sweData = []; swsData = []; gLat = []; gLon = []; gTime = [];
            paths = app.getGlobalDataPaths();
            f = paths.GLDAS_NOAH_v21;
            if strlength(f) == 0 || ~isfile(f)
                app.LoadWarnings{end+1} = 'GLDAS NOAH 2.1 file not found: GRACE-derived GWSA cannot be computed';
                return;
            end
            info = ncinfo(f);
            allVars = {info.Variables.Name};
            smVars = allVars(startsWith(allVars, 'SoilMoi', 'IgnoreCase', true));
            sweVar = app.resolveVarName(allVars, 'SWE_inst', {'SWE', 'SnowWaterEq'});
            rofVar = app.resolveVarName(allVars, app.GWSASurfaceWaterVariable, {'Qs_acc', 'Qs_tavg'});
            if isempty(smVars)
                app.LoadWarnings{end+1} = 'GLDAS NOAH 2.1: no SoilMoi* variables found';
                return;
            end
            for k = 1:numel(smVars)
                [d, t, la, lo] = app.loadBasinDataset(f, smVars{k}, 'lat', 'lon', 'time', basinPolygon, ['GLDAS ' smVars{k}]);
                if isempty(d), smData = []; return; end
                if isempty(smData)
                    smData = d; gTime = t; gLat = la; gLon = lo;
                else
                    smData = smData + d;
                end
            end
            if ~isempty(sweVar)
                sweData = app.loadBasinDataset(f, sweVar, 'lat', 'lon', 'time', basinPolygon, 'GLDAS SWE');
            end
            if ~isempty(rofVar)
                swsData = app.loadBasinDataset(f, rofVar, 'lat', 'lon', 'time', basinPolygon, 'GLDAS surface runoff');
            end
            if isempty(sweData), sweData = zeros(size(smData)); end
            if isempty(swsData), swsData = zeros(size(smData)); end
        end

        function anom = anomalyFromBaseline(~, data, time, baseYears)
            % Removes the per-point mean of the baseline years (default
            % 2004-2009, as in the manuscript).
            if nargin < 4
                baseYears = 2004:2009;
            end
            idx = ismember(year(time(:))', baseYears);
            if ~any(idx)
                anom = data - mean(data, 2, 'omitnan');
            else
                anom = data - mean(data(:, idx), 2, 'omitnan');
            end
        end

        function colMask = selectUncorrelatedFeatures(~, X, y, featureLag, corr_threshold)
            % Feature-level multicollinearity pruning, as described in the
            % R1 response: training rows only; when two features have
            % |r| > corr_threshold, the one with the weaker |r| to the
            % target is removed; ties keep the smaller lag.
            n_feat = size(X, 2);
            colMask = true(1, n_feat);
            if n_feat < 2 || size(X, 1) < 5
                return;
            end
            C = corr(X, 'rows', 'pairwise');
            r_target = abs(corr(X, y, 'rows', 'pairwise'));
            r_target(isnan(r_target)) = 0;
            [~, order] = sortrows([-r_target(:), featureLag(:)]);
            for a = 1:n_feat
                i = order(a);
                if ~colMask(i), continue; end
                for b = a+1:n_feat
                    j = order(b);
                    if colMask(j) && abs(C(i, j)) > corr_threshold
                        colMask(j) = false;
                    end
                end
            end
        end
        function clearBasinData(app)
            % Clears every region-specific data property. The list holds
            % property NAMES (the old version held their values, so
            % isprop never matched and nothing was cleared).
            prefixes = {'IMD', 'GPCP', 'ERA5', 'Hp_GEREC', 'Hp_GGREC', 'Hp_GMREC', 'Hp_JEREC', 'Hp_JGREC', 'Hp_JMREC', ...
                'LiREC', 'JPLTWS', 'CSRTWS', 'GFSCTWS', 'DengREC', 'MandalREC', 'NabakishorREC', ...
                'PalazzoliLSTM', 'PalazzoliLSTMnoLCSIF', 'PalazzoliBiLSTM', 'PalazzoliBiLSTMnoLCSIF', ...
                'ThisStudyBest', 'ThisStudyANN', 'ThisStudyLSTM', 'ThisStudyRF', ...
                'GLDAS_P', 'GLDAS_ET', 'GLDAS_SM', 'GLDAS_T', 'GLDAS_WS', 'GLDAS_SH', 'GLDAS_LW', 'GLDAS_SW'};
            suffixes = {'Data', 'Time', 'Lat', 'Lon', 'MN'};
            names = {};
            for p = 1:numel(prefixes)
                for s = 1:numel(suffixes)
                    names{end+1} = [prefixes{p} suffixes{s}]; %#ok<AGROW>
                end
            end
            names = [names, {'Hp_JPL_TWS_BA', 'Hp_CSR_TWS_BA', 'YinRECData', 'H_REC', 'IMD_BA', 'GPCP_BA', 'ERA5_BA', ...
                'GLDAS_SWEData', 'GLDAS_SWSData', 'IMD_datetime', 'JPL_datetime', 'GLDAS_datetime', ...
                'CGWBData', 'CGWBAnomalies', 'CGWBAvg', 'CGWBTime', 'CGWBLat', 'CGWBLon', 'CurrentBasin'}];
            for k = 1:numel(names)
                if isprop(app, names{k})
                    app.(names{k}) = [];
                end
            end
            % app.Basins and the selected region are kept on purpose: the
            % region must survive a reload.
        end
        function [basinData, basinTime, basinLat, basinLon] = extractBasinData(app, data, time, lat, lon, basinPolygon, dataName)
            % Extract only data within the specified basin polygon
            % Inputs:
            %   app - app object
            %   data - data array
            %   time - time vector
            %   lat - latitude vector
            %   lon - longitude vector
            %   basinPolygon - basin boundary coordinates [lon, lat]
            %   dataName - string name of the dataset for meaningful error messages

            % Check if dataName is provided
            if nargin < 7
                dataName = 'unknown dataset';
            end

            % Store original lon range for reference
            lonOriginal = lon;

            % Convert longitudes if needed - determine if lon is in 0-360 range
            lonNeedsConversion = any(lon > 180);

            if lonNeedsConversion
                % Convert lon from 0-360 to -180 to 180
                lon = lon - 360;
            end

            % Ensure basin polygon longitudes match the data's lon coordinate system
            if lonNeedsConversion
                % If data lon is 0-360, basin polygon should be converted to 0-360 too
                % OR we need to handle both cases

                % Check basin polygon range
                if any(basinPolygon(:,1) < 0)
                    % Basin polygon is in -180 to 180, data is in 0-360
                    % Convert basin polygon to 0-360
                    basinPolygon(:,1) = mod(basinPolygon(:,1), 360);
                    % Now we need to convert lon back to 0-360 for consistency
                    lon = lonOriginal; % Use original 0-360 lon
                else
                    % Basin polygon is already in 0-360, data is in 0-360
                    % Keep as is, but convert lon back to 0-360
                    lon = lonOriginal; % Use original 0-360 lon
                end
            else
                % Data lon is in -180 to 180
                % Ensure basin polygon is also in -180 to 180
                basinPolygon(:,1) = mod(basinPolygon(:,1) + 180, 360) - 180;
            end

            % Create meshgrid for coordinates
            [LonGrid, LatGrid] = meshgrid(lon, lat);

            % Create mask for points inside basin
            inBasin = inpolygon(LonGrid(:), LatGrid(:), basinPolygon(:,1), basinPolygon(:,2));

            % Check if any points are inside basin
            if sum(inBasin) == 0
                warningMessage = sprintf('No data points found within the selected basin for %s data.', dataName);
                warning(warningMessage);

                % Also display in app if it has a UIStatusLabel property
                if isprop(app, 'UIStatusLabel')
                    app.UIStatusLabel.Text = warningMessage;
                    app.UIStatusLabel.FontColor = [0.8, 0, 0]; % Red color for error
                end

                basinData = [];
                basinTime = [];
                basinLat = [];
                basinLon = [];
                return;
            end

            % Handle different data dimensions
            dataSize = size(data);

            if length(dataSize) == 3
                % 3D data (lat x lon x time or lon x lat x time)
                if dataSize(1) == numel(lon) && dataSize(2) == numel(lat)
                    % Data is lon x lat x time, permute to lat x lon x time
                    data = permute(data, [2, 1, 3]);
                    dataSize = size(data);
                end

                % Reshape to (space x time)
                data2D = reshape(data, [], dataSize(3));
                basinData = data2D(inBasin, :);

            elseif length(dataSize) == 2
                % 2D data (already space x time)
                if size(data, 1) ~= numel(lat) * numel(lon)
                    error('2D data dimensions do not match lat/lon grid for %s data', dataName);
                end
                basinData = data(inBasin, :);
            else
                error('Unsupported data dimensions for %s: %s', dataName, mat2str(dataSize));
            end

            % Extract coordinates of points inside basin
            basinLat = LatGrid(inBasin);
            basinLon = LonGrid(inBasin);
            basinTime = time;

            % Reshape if needed for consistency
            if length(dataSize) == 3
                basinData = reshape(basinData, [sum(inBasin), dataSize(3)]);
            end

            % Success message
            successMessage = sprintf('%s: Extracted %d points from basin (out of %d total grid points)', ...
                dataName, sum(inBasin), numel(LatGrid));
            fprintf('%s\n', successMessage);

            % Update app status if available
            if isprop(app, 'UIStatusLabel')
                app.UIStatusLabel.Text = successMessage;
                app.UIStatusLabel.FontColor = [0, 0.5, 0]; % Green color for success
            end
        end

        % Helper ternary function (inline)
        function out = ternary(~,cond,a,b)
            if cond, out=a; else, out=b; end
        end

        function plotSpatialBasinMap(app, lonPts, latPts, values, basinPolygon, plotTitle)
            % % Get dropdown selection
            screenSize = get(0,'ScreenSize');

            % Design size (from your UIFigure in Design View)
            designWidth = 1212;
            designHeight = 764;

            % Compute scale factor relative to screen size
            scale = app.plotFontScale();   % was screen size / design size
            % 1. Define fine grid (0.025 degree, coarser for large regions:
            % at most about 400 cells along the longer side)
            res = max(0.025, max(max(basinPolygon(:,1)) - min(basinPolygon(:,1)), max(basinPolygon(:,2)) - min(basinPolygon(:,2))) / 400);
            lonRange = min(basinPolygon(:,1)):res:max(basinPolygon(:,1));
            latRange = min(basinPolygon(:,2)):res:max(basinPolygon(:,2));
            [LonGrid, LatGrid] = meshgrid(lonRange, latRange);

            % 2. Interpolate
            F = scatteredInterpolant(lonPts, latPts, values, 'natural','linear');
            GridVals = F(LonGrid, LatGrid);

            % 3. Mask outside
            inMask = reshape(tws.inPolygonParts(LonGrid(:), LatGrid(:), basinPolygon), size(LonGrid));
            GridVals(~inMask) = NaN;

            % 4. Plot
            cla(app.UIAxes);
            pcolor(app.UIAxes, LonGrid, LatGrid, GridVals);
            shading(app.UIAxes,'flat');

            baseColors = [...
                103 0   31;   % dark red
                178 24  43;   % medium red
                214 96  77;   % light red
                244 165 130;  % very light red
                247 247 247;  % white
                146 197 222;  % light blue
                67  147 195;  % medium blue
                33  102 172;  % darker blue
                5   48  97];  % darkest blue

            % Normalize to [0,1]
            baseColors = baseColors ./ 255;

            % --- Interpolate colormap ---
            x  = linspace(0, 1, size(baseColors,1));
            xi = linspace(0, 1, 256);
            cmap = interp1(x, baseColors, xi, 'linear');
            colormap(app.UIAxes, cmap);

            % --- Symmetric color axis ---
            cmin = min(values(:));
            cmax = max(values(:));
            cabs = max(abs([cmin cmax]));
            clim(app.UIAxes, [-cabs cabs]);

            % --- Colorbar below, centered ---
            c = colorbar(app.UIAxes,'southoutside');
            c.Label.String     = 'TWSA (mm)';
            c.Label.FontWeight = 'bold';
            c.Label.FontName   = 'Times New Roman';
            c.Label.FontSize   = 12;



            % Labels & title
            xlabel(app.UIAxes,'Longitude','FontWeight','bold');
            ylabel(app.UIAxes,'Latitude','FontWeight','bold');
            title(app.UIAxes, sprintf('%s, %s', plotTitle, app.SelectedRegionName), 'Interpreter', 'none');

            % Fix aspect
            axis(app.UIAxes,'equal','tight');

            % Overlay polygon
            hold(app.UIAxes,'on');
            plot(app.UIAxes, basinPolygon(:,1), basinPolygon(:,2), 'k-', 'LineWidth',2);
            hold(app.UIAxes,'off');

            % Format ticks (°E/°W, °N/°S)
            app.geoTicks(app.UIAxes);
            % ✅ Rotate Y-axis labels and set font
            %app.UIAxes.XAxis.TickLabelRotation = 90;         % rotate 90 degrees
            app.UIAxes.XAxis.FontName = 'Times New Roman';   % font style
            app.UIAxes.XAxis.FontSize = 12;                  % (optional) font size
            app.UIAxes.XAxis.FontWeight = 'normal';          % or 'bold' if you want bold
            % ✅ Rotate Y-axis labels and set font
            app.UIAxes.YAxis.TickLabelRotation = 90;         % rotate 90 degrees
            app.UIAxes.YAxis.FontName = 'Times New Roman';   % font style
            app.UIAxes.YAxis.FontSize = 12;                  % (optional) font size
            app.UIAxes.YAxis.FontWeight = 'normal';          % or 'bold' if you want bold
        end

        function plotSpatialBasinMapDynamic(app, lonPts, latPts, values, basinPolygon, plotTitle, cbLabel)
            if nargin < 7
                cbLabel = 'GWSA (mm)';
            end
            % 1. Define fine grid (0.025 degree, coarser for large regions:
            % at most about 400 cells along the longer side)
            res = max(0.025, max(max(basinPolygon(:,1)) - min(basinPolygon(:,1)), max(basinPolygon(:,2)) - min(basinPolygon(:,2))) / 400);
            lonRange = min(basinPolygon(:,1)):res:max(basinPolygon(:,1));
            latRange = min(basinPolygon(:,2)):res:max(basinPolygon(:,2));
            [LonGrid, LatGrid] = meshgrid(lonRange, latRange);

            % 2. Interpolate scattered points
            F = scatteredInterpolant(lonPts, latPts, values, 'natural', 'linear');
            GridVals = F(LonGrid, LatGrid);

            % 3. Mask outside the basin
            inMask = reshape(tws.inPolygonParts(LonGrid(:), LatGrid(:), basinPolygon), size(LonGrid));
            GridVals(~inMask) = NaN;

            % 4. Plot on dynamic axes (a time-series plot leaves a datetime
            % ruler behind, which a map cannot use)
            if ~isnumeric(app.DynamicAxes.XLim) || ~isnumeric(app.DynamicAxes.YLim)
                cla(app.DynamicAxes, 'reset');
            else
                cla(app.DynamicAxes);
            end
            pcolor(app.DynamicAxes, LonGrid, LatGrid, GridVals);
            shading(app.DynamicAxes, 'flat');

            % 5. Custom colormap
            baseColors = [...
                103 0   31;   % dark red
                178 24  43;   % medium red
                214 96  77;   % light red
                244 165 130;  % very light red
                247 247 247;  % white
                146 197 222;  % light blue
                67  147 195;  % medium blue
                33  102 172;  % darker blue
                5   48  97];  % darkest blue

            baseColors = baseColors ./ 255;
            x  = linspace(0, 1, size(baseColors,1));
            xi = linspace(0, 1, 256);
            cmap = interp1(x, baseColors, xi, 'linear');
            colormap(app.DynamicAxes, cmap);

            % 6. Symmetric color axis
            cmin = min(values(:));
            cmax = max(values(:));
            cabs = max(abs([cmin cmax]));
            clim(app.DynamicAxes, [-cabs cabs]);

            % 7. Colorbar
            c = colorbar(app.DynamicAxes, 'southoutside');
            c.Label.String = cbLabel;
            c.Label.FontWeight = 'bold';
            c.Label.FontName   = 'Times New Roman';
            c.Label.FontSize   = 12;
            % Adjust position

            % 8. Labels & title
            xlabel(app.DynamicAxes, 'Longitude');
            ylabel(app.DynamicAxes, 'Latitude');
            title(app.DynamicAxes, plotTitle);

            % 9. Grid & aspect
            grid(app.DynamicAxes, 'on');
            axis(app.DynamicAxes, 'equal');

            % 10. Overlay polygon
            hold(app.DynamicAxes, 'on');
            plot(app.DynamicAxes, basinPolygon(:,1), basinPolygon(:,2), 'k-', 'LineWidth', 2);
            hold(app.DynamicAxes, 'off');

            % 11. Tick labels formatting
            app.geoTicks(app.DynamicAxes);

            app.DynamicAxes.XAxis.TickLabelRotation = 0;  % optional
            app.DynamicAxes.XAxis.FontName = 'Times New Roman';
            app.DynamicAxes.XAxis.FontSize = 12;
            app.DynamicAxes.XAxis.FontWeight = 'normal';
            app.DynamicAxes.YAxis.TickLabelRotation = 90;
            app.DynamicAxes.YAxis.FontName = 'Times New Roman';
            app.DynamicAxes.YAxis.FontSize = 12;
            app.DynamicAxes.YAxis.FontWeight = 'normal';
        end
        %% ==================== HELPER FUNCTIONS ====================
        function [trendLine, slope, intercept, r2, pval] = calculateTrend(app, x, y, method)
            % Calculate trend line and statistics based on selected method
            trendLine = [];
            slope = NaN;
            intercept = NaN;
            r2 = NaN;
            pval = NaN;

            n = length(x);
            if n < 2
                return;
            end

            switch method
                case 'linear'
                    % Linear regression
                    p = polyfit(x, y, 1);
                    slope = p(1);
                    intercept = p(2);
                    trendLine = polyval(p, x);

                case 'polynomial'
                    % Polynomial fit (2nd degree)
                    p = polyfit(x, y, 2);
                    trendLine = polyval(p, x);
                    % For polynomial, use linear slope for consistency in reporting
                    p_linear = polyfit(x, y, 1);
                    slope = p_linear(1);
                    intercept = p_linear(2);

                case 'loess'
                    % LOESS smoothing
                    span = 0.5; % Span parameter
                    if length(x) > 5
                        trendLine = smooth(x, y, span, 'loess');
                        % Calculate linear trend of the LOESS curve for slope
                        p_linear = polyfit(x, trendLine, 1);
                        slope = p_linear(1);
                        intercept = p_linear(2);
                    else
                        % Fallback to linear for small datasets
                        p = polyfit(x, y, 1);
                        slope = p(1);
                        intercept = p(2);
                        trendLine = polyval(p, x);
                    end

                case 'sens slope'
                    % Sen's slope (non-parametric)
                    slopes = zeros(n*(n-1)/2, 1);
                    k = 0;

                    for i = 1:n-1
                        for j = i+1:n
                            k = k + 1;
                            slopes(k) = (y(j) - y(i)) / (x(j) - x(i));
                        end
                    end

                    % Sen's slope is the median of all slopes
                    slope = median(slopes, 'omitnan');

                    % Calculate intercept using median of y - slope*x
                    intercepts = y - slope * x;
                    intercept = median(intercepts, 'omitnan');

                    trendLine = slope * x + intercept;
            end

            % Calculate R-squared and p-value (for all methods)
            if ~isempty(trendLine)
                % R-squared calculation
                y_fit = trendLine;
                y_mean = mean(y);
                ss_res = sum((y - y_fit).^2);
                ss_tot = sum((y - y_mean).^2);
                if ss_tot > 0
                    r2 = 1 - (ss_res / ss_tot);
                else
                    r2 = NaN;
                end

                % p-value calculation (using linear model for consistency)
                if n > 2
                    [~, ~, ~, ~, stats] = regress(y(:), [ones(length(x), 1), x(:)]);
                    if ~isempty(stats)
                        pval = stats(3);
                    else
                        pval = NaN;
                    end
                else
                    pval = NaN;
                end
            end
        end

        function [y1_aligned, y2_aligned] = alignData(~, x1, y1, x2, y2)
            % Pairs the two series by their x values (time index), then
            % drops pairs where either value is NaN. Lines of different
            % length or start date are now compared month by month.
            [~, i1, i2] = intersect(round(double(x1(:)) * 1e6), round(double(x2(:)) * 1e6), 'stable');
            a = y1(i1); b = y2(i2);
            validMask = ~isnan(a) & ~isnan(b);
            y1_aligned = a(validMask);
            y2_aligned = b(validMask);
        end

        function cc = calculateCorrelationCoefficient(app,y1, y2)
            % Calculate correlation coefficient
            if length(y1) < 2
                cc = NaN;
                return;
            end
            R = corrcoef(y1, y2);
            cc = R(1,2);
        end

        function nse = calculateNSE(app,observed, simulated)
            % Calculate Nash-Sutcliffe Efficiency
            % NSE = 1 - (sum((observed - simulated)^2) / sum((observed - mean(observed))^2))
            if length(observed) < 2
                nse = NaN;
                return;
            end
            numerator = sum((observed - simulated).^2);
            denominator = sum((observed - mean(observed)).^2);

            if denominator == 0
                nse = NaN;
            else
                nse = 1 - (numerator / denominator);
            end
        end

        % --- Example RMSE function ---
        function rmse = calculateRMSE(app,observed, simulated)
            % Calculate Root Mean Square Error with robust error handling

            % Input validation
            if isempty(observed) || isempty(simulated)
                rmse = NaN;
                return;
            end

            % Ensure both inputs are vectors of the same size
            observed = observed(:);
            simulated = simulated(:);

            if length(observed) ~= length(simulated)
                warning('Observed and simulated data have different lengths. Using common valid indices.');
                % Find common non-NaN indices
                valid_obs = ~isnan(observed);
                valid_sim = ~isnan(simulated);
                valid_idx = valid_obs & valid_sim;

                if sum(valid_idx) < 1
                    rmse = NaN;
                    return;
                end

                observed = observed(valid_idx);
                simulated = simulated(valid_idx);
            else
                % Remove NaN pairs
                valid_idx = ~isnan(observed) & ~isnan(simulated);
                if sum(valid_idx) < 1
                    rmse = NaN;
                    return;
                end
                observed = observed(valid_idx);
                simulated = simulated(valid_idx);
            end

            % Check if we have enough data points
            if length(observed) < 2
                rmse = NaN;
                return;
            end

            try
                % Calculate RMSE
                squared_errors = (observed - simulated).^2;
                mean_squared_error = mean(squared_errors, 'omitnan');
                rmse = sqrt(mean_squared_error);
            catch ME
                warning(ME.identifier,'Error calculating RMSE: %s', ME.message);
                rmse = NaN;
            end
        end


        function [features, target, valid_time] = createLaggedFeatures2D(app, gldas_vars, tws_data, time_data, lag_months, point_idx, include_current_month)
            % Create lagged features for a SINGLE point
            % IMPORTANT: Training and reconstruction MUST use the same include_current_month setting
            %
            % Inputs:
            %   gldas_vars: cell array where each variable is [n_time x n_points]
            %   tws_data: [n_time x n_points] or empty for prediction-only
            %   time_data: [n_time x 1] datetime vector
            %   lag_months: number of lag months (e.g., 2 for t-1, t-2)
            %   point_idx: scalar index of the point to extract features for
            %   include_current_month:
            %       false (training): use only lags (t-1, t-2) to predict TWSA(t)
            %       true (reconstruction): use current + lags (t, t-1, t-2) to predict TWSA(t)
            %       MUST BE CONSISTENT between training and reconstruction!
            %
            % Outputs:
            %   features: [n_samples x n_features] matrix (NaN-initialized)
            %   target: [n_samples x 1] vector (or empty if tws_data is empty)
            %   valid_time: [n_samples x 1] datetime vector

            if nargin < 7
                include_current_month = false; % Default: only lags for training
            end

            % Check input dimensions
            n_time = size(gldas_vars{1}, 1);
            n_vars = length(gldas_vars);

            % CRITICAL GUARD: Check if enough time points for lag
            if n_time <= lag_months
                warning('Point %d: Not enough time steps (%d) for lag %d. Returning empty.', ...
                    point_idx, n_time, lag_months);
                features = [];
                target = [];
                valid_time = [];
                return;
            end

            % Validate point index
            if point_idx < 1 || point_idx > size(gldas_vars{1}, 2)
                error('Point index %d is out of bounds (1-%d)', point_idx, size(gldas_vars{1}, 2));
            end

            % Number of features per variable
            if include_current_month
                features_per_var = lag_months + 1; % t, t-1, t-2, ...
            else
                features_per_var = lag_months;     % t-1, t-2, ...
            end

            total_features = n_vars * features_per_var;

            % CRITICAL FIX: Initialize with NaN, not zeros
            features = NaN(n_time - lag_months, total_features);

            if ~isempty(tws_data)
                target = NaN(n_time - lag_months, 1);
            else
                target = [];
            end

            % CRITICAL WARNING for reconstruction without current month
            if isempty(tws_data) && ~include_current_month
                warning(['Reconstruction mode without current month predictors: ', ...
                    'Early months will be missing and model may underperform. ', ...
                    'Ensure consistency with training mode.']);
            end

            % Create features for this specific point
            for t = (lag_months + 1):n_time
                feature_idx = 1;

                % For each variable
                for var_idx = 1:n_vars
                    % Feature order depends on include_current_month
                    if include_current_month
                        % Include current month (t) FIRST
                        if t <= size(gldas_vars{var_idx}, 1)
                            features(t - lag_months, feature_idx) = gldas_vars{var_idx}(t, point_idx);
                        end
                        feature_idx = feature_idx + 1;
                    end

                    % Then include lag months (t-1, t-2, ...)
                    for lag = 1:lag_months
                        time_idx = t - lag; % Previous month

                        if time_idx >= 1 && time_idx <= size(gldas_vars{var_idx}, 1)
                            features(t - lag_months, feature_idx) = gldas_vars{var_idx}(time_idx, point_idx);
                        end
                        feature_idx = feature_idx + 1;
                    end
                end

                % Target (current month TWSA for this point) - only for training
                if ~isempty(tws_data) && t <= size(tws_data, 1)
                    target(t - lag_months) = tws_data(t, point_idx);
                end
            end

            valid_time = time_data(lag_months + 1:end);

            % Remove any rows with NaN features
            nan_rows = any(isnan(features), 2);
            if any(nan_rows)
                fprintf('  Point %d: Removing %d rows with NaN features\n', point_idx, sum(nan_rows));
                features = features(~nan_rows, :);
                if ~isempty(target)
                    target = target(~nan_rows, :);
                end
                valid_time = valid_time(~nan_rows);
            end

            % Debug output - be explicit about what we're creating
            if ~isempty(target)
                if include_current_month
                    fprintf('  Point %d: TRAINING with current month + %d lags: %d samples × %d features\n', ...
                        point_idx, lag_months, size(features, 1), size(features, 2));
                else
                    fprintf('  Point %d: TRAINING with %d lags only: %d samples × %d features\n', ...
                        point_idx, lag_months, size(features, 1), size(features, 2));
                end
            else
                if include_current_month
                    fprintf('  Point %d: RECONSTRUCTION with current month + %d lags: %d samples × %d features\n', ...
                        point_idx, lag_months, size(features, 1), size(features, 2));
                else
                    fprintf('  Point %d: RECONSTRUCTION with %d lags only: %d samples × %d features\n', ...
                        point_idx, lag_months, size(features, 1), size(features, 2));
                end
            end
        end

        function saveReconstructedTWSToExcel2D(app, reconstructed_tws, time_data, point_names, reconstructionType, lat_masked, lon_masked, methodType)
            % Save reconstructed TWSA to Excel - FIXED VERSION for basin average

            % Check if methodType is provided
            if nargin < 8
                methodType = 'unknown';
            end

            % Determine method string for filename
            if strcmpi(methodType, 'RF')
                method_str = 'RF';
            elseif strcmpi(methodType, 'ANN') || strcmpi(methodType, 'ann')
                method_str = 'ANN';
            else
                method_str = upper(methodType);
            end

            % Get dimensions - FIXED: Check orientation
            [n_rows, n_cols] = size(reconstructed_tws);

            % For basin average, ensure we have the right orientation
            if strcmp(reconstructionType, 'basin_average')
                % reconstructed_tws should be Points × Time = 1 × Time
                % So it should have 1 row and n_time columns
                if n_rows == 1
                    % It's already 1 × Time (row vector)
                    n_time = n_cols;
                    % Transpose to Time × 1 for saving
                    basin_tws = reconstructed_tws';
                elseif n_cols == 1
                    % It's already Time × 1 (column vector)
                    n_time = n_rows;
                    basin_tws = reconstructed_tws;
                else
                    % Unexpected shape, try to fix
                    warning('Unexpected shape for basin average. Trying to reshape...');
                    basin_tws = reconstructed_tws(:);
                    n_time = length(basin_tws);
                end
            else
                % For all points, it should be Points × Time
                n_points = n_rows;
                n_time = n_cols;
            end

            % Ensure time_data has the right length
            if length(time_data) ~= n_time
                warning('Time data length (%d) does not match TWSA length (%d). Truncating...', ...
                    length(time_data), n_time);
                if length(time_data) > n_time
                    time_data = time_data(1:n_time);
                else
                    time_data = [time_data; NaT(n_time - length(time_data), 1)];
                end
            end

            if strcmp(reconstructionType, 'all_points')
                % For all points in the basin - create separate files

                % 1. Coordinates file
                coord_data = table();
                coord_data.Latitude = lat_masked(:);
                coord_data.Longitude = lon_masked(:);
                coord_data.PointName = point_names(:);
                coord_data.Mean_TWSA = mean(reconstructed_tws, 2, 'omitnan');  % Mean across time (columns)
                coord_data.Std_TWSA = std(reconstructed_tws, 0, 2, 'omitnan');  % Std across time
                coord_data.Min_TWSA = min(reconstructed_tws, [], 2);
                coord_data.Max_TWSA = max(reconstructed_tws, [], 2);

                coord_filename = sprintf('Reconstructed_TWSA_%s_AllPoints_Coordinates.xlsx', method_str);
                writetable(coord_data, coord_filename);

                % 2. Time series file (transpose to Time × Points)
                time_series_data = table();
                time_series_data.Time = time_data;
                time_series_data.Year = year(time_data);
                time_series_data.Month = month(time_data);

                % Transpose reconstructed_tws to Time × Points
                tws_transposed = reconstructed_tws';

                for point_idx = 1:n_points
                    time_series_data.(point_names{point_idx}) = tws_transposed(:, point_idx);
                end

                ts_filename = sprintf('Reconstructed_TWSA_%s_AllPoints_TimeSeries.xlsx', method_str);
                writetable(time_series_data, ts_filename);

                % 3. Summary statistics file
                summary_data = table();
                summary_data.Statistic = {'Mean'; 'Std'; 'Min'; 'Max'};
                for point_idx = 1:n_points
                    ts = reconstructed_tws(point_idx, :);  % Get row for this point
                    ts_valid = ts(~isnan(ts));

                    if ~isempty(ts_valid)
                        summary_data.(point_names{point_idx}) = [
                            mean(ts_valid);
                            std(ts_valid);
                            min(ts_valid);
                            max(ts_valid);
                            ];
                    else
                        summary_data.(point_names{point_idx}) = NaN(4, 1);
                    end
                end

                summary_filename = sprintf('Reconstructed_TWSA_%s_AllPoints_Statistics.xlsx', method_str);
                writetable(summary_data, summary_filename);

                fprintf('Reconstructed TWSA saved to 3 files:\n');
                fprintf('  1. %s (coordinates and statistics)\n', coord_filename);
                fprintf('  2. %s (time series data)\n', ts_filename);
                fprintf('  3. %s (summary statistics)\n', summary_filename);

            else
                % For basin average - FIXED VERSION
                basin_data = table();
                basin_data.Time = time_data;
                basin_data.Year = year(time_data);
                basin_data.Month = month(time_data);

                % Ensure basin_tws is a column vector with the right length
                if length(basin_tws) ~= length(time_data)
                    if length(basin_tws) > length(time_data)
                        basin_tws = basin_tws(1:length(time_data));
                    else
                        basin_tws = [basin_tws; NaN(length(time_data) - length(basin_tws), 1)];
                    end
                end

                basin_data.Basin_Average_TWSA = basin_tws;

                % Calculate season (simplified version)
                seasons = cell(size(time_data));
                months = month(time_data);
                for i = 1:length(months)
                    m = months(i);
                    % IMD seasons: winter DJF, pre-monsoon MAM, monsoon JJAS, post-monsoon ON
                    if m >= 3 && m <= 5
                        seasons{i} = 'Pre-monsoon (MAM)';
                    elseif m >= 6 && m <= 9
                        seasons{i} = 'Monsoon (JJAS)';
                    elseif m >= 10 && m <= 11
                        seasons{i} = 'Post-monsoon (ON)';
                    else
                        seasons{i} = 'Winter (DJF)';
                    end
                end
                basin_data.Season = seasons;
                basin_data.Quarter = ceil(month(time_data)/3);

                % Save main basin average data
                basin_filename = sprintf('Reconstructed_TWSA_%s_BasinAverage.xlsx', method_str);
                writetable(basin_data, basin_filename);

                % Create seasonal summary file
                unique_seasons = unique(seasons);
                seasonal_summary = table();
                seasonal_summary.Season = unique_seasons;
                seasonal_summary.Mean_TWSA = zeros(length(unique_seasons), 1);
                seasonal_summary.Std_TWSA = zeros(length(unique_seasons), 1);
                seasonal_summary.Min_TWSA = zeros(length(unique_seasons), 1);
                seasonal_summary.Max_TWSA = zeros(length(unique_seasons), 1);

                for s = 1:length(unique_seasons)
                    season_mask = strcmp(seasons, unique_seasons{s});
                    season_vals = basin_data.Basin_Average_TWSA(season_mask);
                    seasonal_summary.Mean_TWSA(s) = mean(season_vals, 'omitnan');
                    seasonal_summary.Std_TWSA(s) = std(season_vals, 'omitnan');
                    seasonal_summary.Min_TWSA(s) = min(season_vals, [], 'omitnan');
                    seasonal_summary.Max_TWSA(s) = max(season_vals, [], 'omitnan');
                end

                seasonal_filename = sprintf('Reconstructed_TWSA_%s_BasinAverage_Seasonal.xlsx', method_str);
                writetable(seasonal_summary, seasonal_filename);

                fprintf('Reconstructed TWSA saved to:\n');
                fprintf('  1. %s (time series data)\n', basin_filename);
                fprintf('  2. %s (seasonal statistics)\n', seasonal_filename);

                % Create annual summary if we have full years
                years = unique(year(time_data));
                if length(years) >= 2
                    annual_data = table();
                    annual_data.Year = years;
                    annual_data.Mean_TWSA = zeros(length(years), 1);
                    annual_data.Std_TWSA = zeros(length(years), 1);
                    annual_data.Min_TWSA = zeros(length(years), 1);
                    annual_data.Max_TWSA = zeros(length(years), 1);
                    annual_data.Trend = zeros(length(years), 1);

                    for y = 1:length(years)
                        year_mask = year(time_data) == years(y);
                        year_vals = basin_data.Basin_Average_TWSA(year_mask);
                        annual_data.Mean_TWSA(y) = mean(year_vals, 'omitnan');
                        annual_data.Std_TWSA(y) = std(year_vals, 'omitnan');
                        annual_data.Min_TWSA(y) = min(year_vals, [], 'omitnan');
                        annual_data.Max_TWSA(y) = max(year_vals, [], 'omitnan');

                        % Simple trend (difference from previous year)
                        if y > 1
                            annual_data.Trend(y) = annual_data.Mean_TWSA(y) - annual_data.Mean_TWSA(y-1);
                        end
                    end

                    annual_filename = sprintf('Reconstructed_TWSA_%s_BasinAverage_Annual.xlsx', method_str);
                    writetable(annual_data, annual_filename);

                    fprintf('  3. %s (annual statistics)\n', annual_filename);
                end
            end
        end


        function LoadCustomPlotDataButtonPushed(app, event)
            if isempty(app.SelectedRegionName) || isempty(app.SelectedRegionPolygon)
                uialert(app.UIFigure, 'Select a region first using "Select Polygon (Basin/Country/etc.)".', ...
                    'No Region Selected', 'Icon', 'warning');
                return;
            end

            [fname, fpath] = uigetfile({'*.nc', 'NetCDF Files (*.nc)'}, 'Select Dataset to Plot');
            if isequal(fname, 0)
                return;
            end
            fullPath = fullfile(fpath, fname);

            try
                info = ncinfo(fullPath);
                varNames = {info.Variables.Name};
            catch ME
                uialert(app.UIFigure, sprintf('Could not read file:\n%s', ME.message), 'Error', 'Icon', 'error');
                return;
            end

            chosenVar = app.showListPickerDialog(varNames, 'Select Variable', 'Which variable should be plotted?');
            if isempty(chosenVar)
                return;
            end

            [data, time, lat, lon, ~] = app.loadNetCDFData(fullPath, chosenVar, 'lat', 'lon', 'time');
            if isempty(data)
                return;
            end

            [clipped, clipTime, clipLat, ~] = app.extractBasinData(data, time, lat, lon, app.SelectedRegionPolygon, chosenVar);
            if isempty(clipped)
                return;
            end

            app.CustomPlotData = clipped;
            app.CustomPlotTime = clipTime;
            app.CustomPlotLat = clipLat;
            app.CustomPlotName = chosenVar;

            simpleMean = mean(clipped, 1, 'omitnan');
            weightedMean = app.weightedBasinMean(clipped, clipLat);

            f = figure('Name', sprintf('%s - %s', chosenVar, app.SelectedRegionName));
            ax = axes(f);
            plot(ax, clipTime, simpleMean, '--', 'LineWidth', 1, 'Color', [0.6 0.6 0.6]);
            hold(ax, 'on');
            plot(ax, clipTime, weightedMean, '-', 'LineWidth', 1.8, 'Color', [0.1 0.4 0.8]);
            legend(ax, {'Simple mean', 'Area-weighted mean'}, 'Location', 'best');
            title(ax, sprintf('%s over %s', chosenVar, app.SelectedRegionName), 'Interpreter', 'none');
            xlabel(ax, 'Time'); ylabel(ax, chosenVar, 'Interpreter', 'none');
            grid(ax, 'on');
        end
        function mapping = resolveGLDASVariableMapping(app, filepath)
            % Shows this file's actual variable names and lets you confirm
            % which one matches each GLDAS predictor role, instead of me
            % guessing. Soil Moisture allows picking several layers to sum
            % into one total. Asked once per exact file path, then
            % remembered for the rest of the session.
            if isempty(app.GLDASVariableMappingCache)
                app.GLDASVariableMappingCache = containers.Map();
            end
            if isKey(app.GLDASVariableMappingCache, filepath)
                mapping = app.GLDASVariableMappingCache(filepath);
                return;
            end

            info = ncinfo(filepath);
            allVars = {info.Variables.Name};
            [~, fname, fext] = fileparts(filepath);
            if ~isempty(app.ReconConfigOverride)
                % scripted run: the dialog's own defaults, without asking
                mapping = app.defaultGLDASMapping(allVars, filepath);
                app.GLDASVariableMappingCache(filepath) = mapping;
                return;
            end

            d = uifigure('Name', 'Map GLDAS Variables', 'Position', [400 50 480 680], 'WindowStyle', 'modal');
            d.CloseRequestFcn = @(src, evt) delete(src);
            uilabel(d, 'Text', sprintf('File: %s%s', fname, fext), 'Position', [20 640 440 20], 'FontWeight', 'bold');
            uilabel(d, 'Text', 'Confirm which variable in this file matches each role (asked once per file, then remembered):', ...
                'Position', [20 600 440 35]);

            uilabel(d, 'Text', 'Precipitation:', 'Position', [20 555 440 16]);
            ddP = uidropdown(d, 'Position', [20 532 440 22], 'Items', allVars);
            setDefaultValue(ddP, allVars, 'Rainf_f_tavg');

            uilabel(d, 'Text', 'Evapotranspiration:', 'Position', [20 495 440 16]);
            ddET = uidropdown(d, 'Position', [20 472 440 22], 'Items', allVars);
            setDefaultValue(ddET, allVars, 'Evap_tavg');

            uilabel(d, 'Text', 'Soil Moisture (select one, or several layers to sum into a total column value):', ...
                'Position', [20 435 440 16]);
            lbSM = uilistbox(d, 'Position', [20 370 440 60], 'Items', allVars, 'Multiselect', 'on');
            smGuessIdx = find(contains(lower(allVars), 'soilmoi'));
            % CLSM stores overlapping layers (SoilMoist_S 0-2 cm, _RZ root
            % zone, _P whole profile); summing them counts the same water
            % two or three times. Use the profile alone when it exists.
            pIdx = find(strcmpi(allVars, 'SoilMoist_P_inst'));
            if ~isempty(pIdx)
                smGuessIdx = pIdx;
            end
            if ~isempty(smGuessIdx)
                lbSM.Value = allVars(smGuessIdx);
            end

            uilabel(d, 'Text', 'Temperature:', 'Position', [20 330 440 16]);
            ddT = uidropdown(d, 'Position', [20 307 440 22], 'Items', allVars);
            setDefaultValue(ddT, allVars, 'Tair_f_inst');

            uilabel(d, 'Text', 'Wind Speed:', 'Position', [20 270 440 16]);
            ddWS = uidropdown(d, 'Position', [20 247 440 22], 'Items', allVars);
            setDefaultValue(ddWS, allVars, 'Wind_f_inst');

            uilabel(d, 'Text', 'Specific Humidity:', 'Position', [20 210 440 16]);
            ddSH = uidropdown(d, 'Position', [20 187 440 22], 'Items', allVars);
            setDefaultValue(ddSH, allVars, 'Qair_f_inst');

            uilabel(d, 'Text', 'Longwave Radiation:', 'Position', [20 150 440 16]);
            ddLW = uidropdown(d, 'Position', [20 127 440 22], 'Items', allVars);
            setDefaultValue(ddLW, allVars, 'LWdown_f_tavg');

            uilabel(d, 'Text', 'Shortwave Radiation:', 'Position', [20 90 440 16]);
            ddSW = uidropdown(d, 'Position', [20 67 440 22], 'Items', allVars);
            setDefaultValue(ddSW, allVars, 'SWdown_f_tavg');

            uibutton(d, 'push', 'Text', 'Confirm Mapping', ...
                'Position', [150 20 180 36], 'BackgroundColor', [0.2 0.6 0.3], ...
                'FontColor', 'white', 'FontWeight', 'bold', ...
                'ButtonPushedFcn', @(btn,event) okPressed());

            mapping = struct();
            uiwait(d);
            if isempty(fieldnames(mapping))
                error('TWS:MappingCancelled', 'GLDAS variable mapping was cancelled for %s.', filepath);
            end
            app.GLDASVariableMappingCache(filepath) = mapping;

            function setDefaultValue(dd, items, guess)
                idx = find(strcmpi(items, guess), 1);
                if ~isempty(idx)
                    dd.Value = items{idx};
                end
            end

            function okPressed()
                candidateMapping = struct();
                candidateMapping.P  = {ddP.Value};
                candidateMapping.ET = {ddET.Value};
                candidateMapping.SM = lbSM.Value;
                candidateMapping.T  = {ddT.Value};
                candidateMapping.WS = {ddWS.Value};
                candidateMapping.SH = {ddSH.Value};
                candidateMapping.LW = {ddLW.Value};
                candidateMapping.SW = {ddSW.Value};

                if isempty(candidateMapping.SM)
                    uialert(d, 'Select at least one variable for Soil Moisture.', 'Selection Required', 'Icon', 'warning');
                    return;
                end

                mapping = candidateMapping;
                delete(d);
            end
        end

        function [varData, varTime, varLat, varLon] = loadGLDASVariableByNames(app, filepath, varNameList, basinPolygon, label)
            % Reads (and sums, e.g. soil-moisture layers) the confirmed
            % variable names, clipped to the region. Only the region's
            % bounding box is read from disk.
            varData = []; varTime = []; varLat = []; varLon = [];
            for k = 1:length(varNameList)
                [dd, tt, la, lo] = app.loadBasinDataset(filepath, varNameList{k}, 'lat', 'lon', 'time', basinPolygon, ...
                    sprintf('%s %s', label, varNameList{k}));
                if isempty(dd)
                    error('TWS:GLDASVariableReadFailed', 'Could not read variable "%s" from %s', varNameList{k}, filepath);
                end
                if isempty(varData)
                    varData = dd; varTime = tt; varLat = la; varLon = lo;
                else
                    varData = varData + dd;
                end
            end
        end

        function out = alignToMonths(~, data, srcTime, tgtTime)
            % Places the columns of data (points x time) onto tgtTime by
            % calendar month. Months with no source value stay NaN.
            out = NaN(size(data, 1), numel(tgtTime));
            srcKey = year(srcTime(:)) * 12 + month(srcTime(:));
            tgtKey = year(tgtTime(:)) * 12 + month(tgtTime(:));
            [tf, loc] = ismember(tgtKey, srcKey);
            out(:, tf) = data(:, loc(tf));
        end

        function same = sameGrid(~, latA, lonA, latB, lonB)
            same = numel(latA) == numel(latB) && max(abs(latA(:) - latB(:)), [], 'omitnan') < 1e-6 ...
                && max(abs(lonA(:) - lonB(:)), [], 'omitnan') < 1e-6;
            if isempty(same), same = false; end
        end

        function varName = resolveSingleVariableName(app, filepath, cacheKey)
            % Same idea as resolveGLDASVariableMapping but for a file with
            % just one variable you need to pick (e.g. ERA5) - shows the
            % file's variable list once, remembers your pick.
            if isempty(app.GLDASVariableMappingCache)
                app.GLDASVariableMappingCache = containers.Map();
            end
            if isKey(app.GLDASVariableMappingCache, cacheKey)
                varName = app.GLDASVariableMappingCache(cacheKey);
                return;
            end
            info = ncinfo(filepath);
            allVars = {info.Variables.Name};
            varName = app.showListPickerDialog(allVars, 'Select Variable', ...
                sprintf('Which variable in %s should be used?', filepath));
            if ~isempty(varName)
                app.GLDASVariableMappingCache(cacheKey) = varName;
            end
        end


        function [mergedData, mergedTime] = mergeGLDASVersions(app, data20, time20, data21, time21, overlapChoice)
            % data20/data21: [n_points x n_time], already clipped to the
            % region. Produces one continuous series: pre-2000 from 2.0
            % only, post-2014 from 2.1 only, and the user's choice for
            % the 2000-2014 overlap.
            time20 = datetime(year(time20), month(time20), 1);
            time21 = datetime(year(time21), month(time21), 1);

            allTime = sort(union(time20, time21));
            n_points = size(data20, 1);
            mergedData = NaN(n_points, length(allTime));

            [lia20, loc20] = ismember(time20, allTime);
            mergedData(:, loc20(lia20)) = data20(:, lia20);

            isOverlap21 = ismember(time21, time20);

            switch overlapChoice
                case 'Prefer 2.0 (1948-2014 run)'
                    [lia21, loc21] = ismember(time21, allTime);
                    fillMask = lia21 & ~isOverlap21;
                    mergedData(:, loc21(fillMask)) = data21(:, fillMask);

                case 'Prefer 2.1 (2000-2024 run)'
                    [lia21, loc21] = ismember(time21, allTime);
                    mergedData(:, loc21(lia21)) = data21(:, lia21);

                otherwise % 'Average 2.0 and 2.1'
                    [lia21, loc21] = ismember(time21, allTime);
                    fillMask = lia21 & ~isOverlap21;
                    mergedData(:, loc21(fillMask)) = data21(:, fillMask);

                    overlapMonths = time20(ismember(time20, time21));
                    for k = 1:length(overlapMonths)
                        col20 = find(time20 == overlapMonths(k), 1);
                        col21 = find(time21 == overlapMonths(k), 1);
                        colOut = find(allTime == overlapMonths(k), 1);
                        mergedData(:, colOut) = (data20(:, col20) + data21(:, col21)) / 2;
                    end
            end

            mergedTime = allTime;
        end

        function [gldas_vars_out, gldas_var_names, out_lat, out_lon, out_time] = ...
                loadGLDASForReconstruction(app, basinPolygon, regionName, lsmChoice, overlapChoice)

            cacheKey = sprintf('%s_%s_%s', regionName, lsmChoice, overlapChoice);
            if ~isempty(app.GLDAS_Cache) && isfield(app.GLDAS_Cache, 'key') && strcmp(app.GLDAS_Cache.key, cacheKey)
                fprintf('Using cached GLDAS data for %s / %s / %s.\n', regionName, lsmChoice, overlapChoice);
                gldas_vars_out = app.GLDAS_Cache.vars;
                gldas_var_names = app.GLDAS_Cache.names;
                out_lat = app.GLDAS_Cache.lat;
                out_lon = app.GLDAS_Cache.lon;
                out_time = app.GLDAS_Cache.time;
                return;
            end

            paths = app.getGlobalDataPaths();
            gldas_var_names = {'P', 'ET', 'SM', 'T', 'WS', 'SH', 'LW', 'SW'};

            lsmList = {};
            if strcmpi(lsmChoice, 'Ensemble (NOAH+CLSM+VIC)')
                lsmList = {'NOAH', 'CLSM', 'VIC'};
            else
                lsmList = {lsmChoice};
            end

            n_vars = length(gldas_var_names);
            lsmMergedVars = cell(length(lsmList), n_vars);
            lsmLat = []; lsmLon = []; lsmTime = [];

            for L = 1:length(lsmList)
                lsm = lsmList{L};
                v20file = paths.(sprintf('GLDAS_%s_v20', lsm));
                v21file = paths.(sprintf('GLDAS_%s_v21', lsm));
                if strlength(v20file) == 0 || strlength(v21file) == 0 || ~isfile(v20file) || ~isfile(v21file)
                    error('TWS:GLDASMissing', ['GLDAS %s 2.0 and/or 2.1 file not found. Expected under one of:\n%s\n' ...
                        'e.g. GLDAS_%s\\GLDAS_%s_1948_2014_monthly.nc and GLDAS_%s_2000_2024_monthly.nc'], ...
                        lsm, strjoin(app.getDataRoots(), '\n'), lsm, lsm, lsm);
                end
                fprintf('Loading GLDAS %s (2.0: %s)\n', lsm, v20file);
                fprintf('Loading GLDAS %s (2.1: %s)\n', lsm, v21file);

                map20 = app.resolveGLDASVariableMapping(v20file);
                map21 = app.resolveGLDASVariableMapping(v21file);

                for v = 1:n_vars
                    role = gldas_var_names{v};

                    [clipped20, t20, cLat20, cLon20] = app.loadGLDASVariableByNames(v20file, map20.(role), basinPolygon, sprintf('%s v2.0', lsm));
                    [clipped21, t21, cLat21, cLon21] = app.loadGLDASVariableByNames(v21file, map21.(role), basinPolygon, sprintf('%s v2.1', lsm));

                    % 2.0 and 2.1 can be on different grids (e.g. 0.25 vs 1.0 deg)
                    if ~app.sameGrid(cLat20, cLon20, cLat21, cLon21)
                        clipped21 = app.regridToTargetGrid(clipped21, cLat21, cLon21, cLat20, cLon20);
                    end

                    [merged, mergedT] = app.mergeGLDASVersions(clipped20, t20, clipped21, t21, overlapChoice);

                    if isempty(lsmLat)
                        lsmLat = cLat20; lsmLon = cLon20;
                        lsmTime = (datetime(1948,1,1):calmonths(1):datetime(2024,12,1))';
                    end
                    % Put every LSM on the first LSM's grid and on one time axis
                    if ~app.sameGrid(cLat20, cLon20, lsmLat, lsmLon)
                        merged = app.regridToTargetGrid(merged, cLat20, cLon20, lsmLat, lsmLon);
                    end
                    lsmMergedVars{L, v} = app.alignToMonths(merged, mergedT, lsmTime);
                end
            end

            gldas_vars_out = cell(1, n_vars);
            for v = 1:n_vars
                stack = cat(3, lsmMergedVars{:, v});
                gldas_vars_out{v} = mean(stack, 3, 'omitnan');
            end

            out_lat = lsmLat;
            out_lon = lsmLon;
            out_time = lsmTime;

            app.GLDAS_Cache = struct('key', cacheKey, 'vars', {gldas_vars_out}, 'names', {gldas_var_names}, ...
                'lat', out_lat, 'lon', out_lon, 'time', out_time);
        end

        function dataOnTargetGrid = regridToTargetGrid(app, srcData, srcLat, srcLon, tgtLat, tgtLon)
            % Resamples srcData [n_src_points x n_time], at scattered
            % (srcLat,srcLon) points, onto the n_tgt_points locations
            % (tgtLat,tgtLon) - used to put GLDAS (its own native grid)
            % onto whichever GRACE product's grid is currently selected,
            % so every predictor lines up 1:1 with the points being
            % reconstructed. Rebuilds the interpolant every month rather
            % than caching it, since which points are NaN can change
            % month to month - slower but always correct.
            n_time = size(srcData, 2);
            n_tgt = length(tgtLat);
            dataOnTargetGrid = NaN(n_tgt, n_time);

            for t = 1:n_time
                col = srcData(:, t);
                valid = ~isnan(col) & ~isnan(srcLat(:)) & ~isnan(srcLon(:));
                if sum(valid) < 3
                    continue;
                end
                F = scatteredInterpolant(srcLon(valid), srcLat(valid), col(valid), 'linear', 'nearest');
                dataOnTargetGrid(:, t) = F(tgtLon(:), tgtLat(:));
            end
        end
        % Reconstruction
        function reconstructTWSWithMethod(app, reconstructionType, methodType)
            % reconstructionType: 'basin_average' or 'all_points'
            % methodType: 'RF' or 'ANN'
            % CORRECTED VERSION: fixes GFSC property typo, CSR/GSFC time-vector
            % misalignment, unwired IMD substitution, and output filename collisions.

            % ==================== SHOW CONFIGURATION POPUP ====================
            if isempty(app.ReconConfigOverride)
                config = app.showReconstructionConfigDialog(methodType);
            else
                config = app.defaultReconConfig(methodType, app.ReconConfigOverride);
            end
            if config.cancelled
                fprintf('Reconstruction cancelled by user.\n');
                return;
            end

            % The region chosen with "Select Polygon" (was undefined here before)
            basinPolygon = app.SelectedRegionPolygon;
            if isempty(basinPolygon)
                uialert(app.UIFigure, 'Select a region and load data before running the reconstruction.', ...
                    'No Region Selected', 'Icon', 'warning');
                return;
            end
            rng(app.RandomSeed, 'twister');
            outDir = app.resultsFolder(reconstructionType);   % results/<Basin_Average|All_Points>_<Region>

            try
                % ==================== BASIN MASKING ====================
                fprintf('Applying basin mask...\n');

                % Select GRACE product based on user choice.
                % FIX: property name is GFSCTWSData (not GSFCTWSData) per app properties.
                % FIX: product_time now tracks the TIME VECTOR matching whichever
                % product was selected, instead of always using JPLTWSTime.
                switch config.graceProduct
                    case 'JPL'
                        jpl_tws_masked = app.JPLTWSData;
                        lat_masked     = app.JPLTWSLat;
                        lon_masked     = app.JPLTWSLon;
                        product_time   = app.JPLTWSTime(:);
                    case 'CSR'
                        jpl_tws_masked = app.CSRTWSData;
                        lat_masked     = app.CSRTWSLat;
                        lon_masked     = app.CSRTWSLon;
                        product_time   = app.CSRTWSTime(:);
                    case 'GSFC'
                        jpl_tws_masked = app.GFSCTWSData;   % GFSC, matches app property
                        lat_masked     = app.GFSCTWSLat;
                        lon_masked     = app.GFSCTWSLon;
                        product_time   = app.GFSCTWSTime(:);
                    otherwise
                        error('Unknown GRACE product selected: %s', config.graceProduct);
                end

                % ==================== NEW: load GLDAS fresh for this region/LSM,
                % then regrid onto the SELECTED GRACE product's own grid ====================
                fprintf('\n=== LOADING GLDAS (%s) FOR SELECTED REGION ===\n', config.GldasLSM);
                [gldas_native_vars, gldas_var_names, gldas_native_lat, gldas_native_lon, gldas_native_time] = ...
                    app.loadGLDASForReconstruction(basinPolygon, app.SelectedRegionName, config.GldasLSM, config.GldasOverlapChoice);

                fprintf('Regridding GLDAS (%d native points) onto %s grid (%d points)...\n', ...
                    length(gldas_native_lat), config.graceProduct, length(lat_masked));
                gldas_data_vars = cell(1, length(gldas_native_vars));
                for v = 1:length(gldas_native_vars)
                    gldas_data_vars{v} = app.regridToTargetGrid(gldas_native_vars{v}, gldas_native_lat, gldas_native_lon, lat_masked, lon_masked);
                end

                % ==================== APPLY DATASET CHOICE ====================
                if strcmp(config.datasetChoice, 'IMD Precipitation + GLDAS')
                    fprintf('Substituting IMD observed precipitation for GLDAS precipitation.\n');
                    if ~isempty(app.IMDData)
                        imd_regridded = app.regridToTargetGrid(app.IMDData, app.IMDLat, app.IMDLon, lat_masked, lon_masked);
                        % IMD starts in 1901, GLDAS in 1948: match by calendar month
                        % (before, IMD columns were indexed with the GLDAS time mask).
                        gldas_data_vars{1} = app.alignToMonths(imd_regridded, app.IMDTime, gldas_native_time);
                    else
                        warning('IMD precipitation not loaded (app.IMDData is empty). Falling back to GLDAS.');
                    end
                elseif strcmp(config.datasetChoice, 'ERA5 Precipitation + GLDAS')
                    fprintf('Substituting ERA5 precipitation for GLDAS precipitation.\n');
                    paths = app.getGlobalDataPaths();
                    era5VarName = app.resolveSingleVariableName(paths.ERA5, paths.ERA5);
                    if isempty(era5VarName)
                        warning('No ERA5 variable selected. Falling back to GLDAS.');
                    else
                        [era5clip, era5t, era5clat, era5clon] = app.loadBasinDataset(paths.ERA5, era5VarName, 'latitude', 'longitude', 'valid_time', basinPolygon, 'ERA5 Precipitation');
                        if isempty(era5clip)
                            warning('Could not load ERA5 variable "%s". Falling back to GLDAS.', era5VarName);
                        else
                            era5grid = app.regridToTargetGrid(era5clip, era5clat, era5clon, lat_masked, lon_masked);
                            gldas_data_vars{1} = app.alignToMonths(era5grid, era5t, gldas_native_time);
                        end
                    end
                elseif strcmp(config.datasetChoice, 'Custom Dataset + GLDAS') && ~isempty(config.CustomFilePath)
                    fprintf('Substituting custom dataset for GLDAS %s...\n', gldas_var_names{config.CustomReplaceIdx});
                    [cclip, ctime, cclat, cclon] = app.loadBasinDataset(config.CustomFilePath, config.CustomVarName, 'lat', 'lon', 'time', basinPolygon, 'Custom Forcing Dataset');
                    if isempty(cclip)
                        warning('Could not load custom dataset. Falling back to GLDAS for this variable.');
                    else
                        cgrid = app.regridToTargetGrid(cclip, cclat, cclon, lat_masked, lon_masked);
                        gldas_data_vars{config.CustomReplaceIdx} = app.alignToMonths(cgrid, ctime, gldas_native_time);
                    end
                else
                    fprintf('Using GLDAS-only forcing (no substitution).\n');
                end

                gldas_vars_masked = gldas_data_vars;

                n_points_initial = size(jpl_tws_masked, 1);
                fprintf('Using already masked data. Points in basin: %d\n', n_points_initial);
                fprintf('Selected reconstruction type: %s\n', reconstructionType);
                fprintf('Selected method: %s\n', methodType);
                fprintf('Selected GRACE product: %s\n', config.graceProduct);
                fprintf('Selected forcing: %s\n', config.datasetChoice);

                % ==================== METHODOLOGICAL CHOICE ====================
                USE_CURRENT_MONTH_IN_FEATURES = config.useCurrentMonth;
                fprintf('\n=== METHODOLOGICAL SETTINGS ===\n');
                if USE_CURRENT_MONTH_IN_FEATURES
                    fprintf('Using Strategy B: Current month + lags as predictors\n');
                else
                    fprintf('Using Strategy A: Lags only as predictors (causal)\n');
                end

                % ==================== DATA PREPROCESSING ====================
                all_vals = jpl_tws_masked(:);
                nonnan = ~isnan(all_vals);
                if any(nonnan)
                    fprintf('Original %s data statistics:\n', config.graceProduct);
                    fprintf('  Min: %.4f, Max: %.4f, Mean: %.4f\n', ...
                        min(all_vals(nonnan)), max(all_vals(nonnan)), mean(all_vals(nonnan)));
                    fprintf('  Negative values percentage: %.2f%%\n', ...
                        sum(all_vals(nonnan) < 0) / numel(all_vals(nonnan)) * 100);
                else
                    fprintf('Original %s data is all NaN - aborting.\n', config.graceProduct);
                    return;
                end

                % FIX: use product_time (matches selected GRACE product) instead of
                % always reading app.JPLTWSTime regardless of selection.
                jpl_time = product_time;
                gldas_time = gldas_native_time(:);

                % ==================== PROCESS GRACE DATA (2002-2024) ====================
                fprintf('\n=== PROCESSING %s DATA (2002-2024) ===\n', config.graceProduct);

                jpl_start_year = 2002;
                jpl_end_year = 2024;
                jpl_mask = year(jpl_time) >= jpl_start_year & year(jpl_time) <= jpl_end_year;
                jpl_tws_filtered = jpl_tws_masked(:, jpl_mask);  % Points x Time
                jpl_time_filtered = jpl_time(jpl_mask);

                if isempty(jpl_time_filtered)
                    error('No %s timepoints found between %d and %d.', config.graceProduct, jpl_start_year, jpl_end_year);
                end

                jpl_years = year(jpl_time_filtered);
                jpl_months = month(jpl_time_filtered);
                [unique_pairs, ~, ic] = unique([jpl_years jpl_months], 'rows', 'stable');

                n_unique = size(unique_pairs, 1);
                jpl_tws_processed = zeros(size(jpl_tws_filtered, 1), n_unique);

                for k = 1:n_unique
                    idxs = find(ic == k);
                    jpl_tws_processed(:, k) = mean(jpl_tws_filtered(:, idxs), 2, 'omitnan');
                end

                jpl_time_processed = datetime(unique_pairs(:,1), unique_pairs(:,2), 1);

                fprintf('%s processed time range: %s to %s (%d months)\n', config.graceProduct, ...
                    datestr(min(jpl_time_processed), 'mmm yyyy'), ...
                    datestr(max(jpl_time_processed), 'mmm yyyy'), ...
                    length(jpl_time_processed));

                fprintf('Creating complete monthly series (Jan 2002 - Dec 2024)...\n');
                jpl_complete_months = (datetime(jpl_start_year,1,1):calmonths(1):datetime(jpl_end_year,12,1))';
                fprintf('Generated %d months (Jan %d - Dec %d)\n', length(jpl_complete_months), jpl_start_year, jpl_end_year);

                jpl_tws_complete = NaN(size(jpl_tws_processed, 1), length(jpl_complete_months));
                [lia, locb] = ismember(jpl_time_processed, jpl_complete_months);
                locb = locb(lia);
                jpl_tws_complete(:, locb) = jpl_tws_processed(:, lia);

                % FIX: real GRACE gaps (incl. the 2017-2018 inter-mission gap) are
                % no longer filled with fabricated climatology values. They stay
                % genuinely NaN here, exactly reflecting reality. createLaggedFeatures2D
                % only drops rows for NaN FEATURES, never for NaN targets, so these
                % months still get a feature row (needed so the model can later
                % PREDICT them) - the training/testing masks further below now
                % explicitly exclude any row where the target is NaN, so a real
                % gap month is never used as if it were an observed value.
                jpl_time_complete = jpl_complete_months;
                jpl_tws_final = jpl_tws_complete;

                all_vals2 = jpl_tws_final(:);
                nonnan2 = ~isnan(all_vals2);
                if any(nonnan2)
                    fprintf('%s data after processing: Min=%.4f, Max=%.4f, Mean=%.4f\n', config.graceProduct, ...
                        min(all_vals2(nonnan2)), max(all_vals2(nonnan2)), mean(all_vals2(nonnan2)));
                else
                    error('%s processed data is all NaN after filling.', config.graceProduct);
                end

                % ==================== PROCESS GLDAS DATA (1948-2024) ====================
                fprintf('\n=== PROCESSING GLDAS DATA (1948-2024) ===\n');

                gldas_start_year = 1948;
                gldas_end_year = 2024;
                gldas_mask = year(gldas_time) >= gldas_start_year & year(gldas_time) <= gldas_end_year;
                gldas_time_filtered = gldas_time(gldas_mask);

                if isempty(gldas_time_filtered)
                    error('No GLDAS timepoints found between %d and %d.', gldas_start_year, gldas_end_year);
                end

                gldas_vars_processed = cell(length(gldas_vars_masked), 1);

                for var_idx = 1:length(gldas_vars_masked)
                    fprintf('Processing variable %d/%d: %s\n', var_idx, length(gldas_vars_masked), gldas_var_names{var_idx});

                    var_data = gldas_vars_masked{var_idx};
                    var_filtered = var_data(:, gldas_mask);

                    gldas_years = year(gldas_time_filtered);
                    gldas_months = month(gldas_time_filtered);
                    [unique_pairs_g, ~, ic_g] = unique([gldas_years gldas_months], 'rows', 'stable');
                    n_unique_g = size(unique_pairs_g, 1);
                    var_processed = zeros(size(var_filtered,1), n_unique_g);

                    for k = 1:n_unique_g
                        idxs = find(ic_g == k);
                        var_processed(:, k) = mean(var_filtered(:, idxs), 2, 'omitnan');
                    end

                    gldas_time_processed = datetime(unique_pairs_g(:,1), unique_pairs_g(:,2), 1);

                    fprintf('  Processed time range: %s to %s (%d months)\n', ...
                        datestr(min(gldas_time_processed), 'mmm yyyy'), ...
                        datestr(max(gldas_time_processed), 'mmm yyyy'), ...
                        length(gldas_time_processed));

                    gldas_complete_months = (datetime(gldas_start_year,1,1):calmonths(1):datetime(gldas_end_year,12,1))';
                    fprintf('  Generated %d months (Jan %d - Dec %d)\n', length(gldas_complete_months), gldas_start_year, gldas_end_year);

                    var_complete = NaN(size(var_processed,1), length(gldas_complete_months));
                    [lia_g, locb_g] = ismember(gldas_time_processed, gldas_complete_months);
                    locb_g = locb_g(lia_g);
                    var_complete(:, locb_g) = var_processed(:, lia_g);

                    % Linear interpolation per point for GLDAS gaps (distinct from
                    % GRACE's climatological infilling above -- documented deliberately).
                    for p = 1:size(var_complete,1)
                        vals = var_complete(p,:);
                        nan_mask = isnan(vals);
                        if any(nan_mask) && sum(~nan_mask) >= 2
                            x = 1:length(vals);
                            vals(nan_mask) = interp1(x(~nan_mask), vals(~nan_mask), x(nan_mask), 'linear', 'extrap');
                            var_complete(p,:) = vals;
                        elseif all(nan_mask)
                            fprintf('  Warning: variable %s point %d has all NaN.\n', gldas_var_names{var_idx}, p);
                        end
                    end

                    gldas_vars_processed{var_idx} = var_complete;
                end

                gldas_time_complete = gldas_complete_months;
                gldas_vars_final = gldas_vars_processed;

                fprintf('GLDAS complete time series: %s to %s (%d months)\n', ...
                    datestr(min(gldas_time_complete), 'mmm yyyy'), ...
                    datestr(max(gldas_time_complete), 'mmm yyyy'), ...
                    length(gldas_time_complete));

                % ==================== CREATE ALIGNED DATASETS ====================
                fprintf('\n=== CREATING ALIGNED DATASETS ===\n');

                overlap_start = datetime(2003, 1, 1);
                overlap_end = datetime(2024, 12, 1);

                jpl_overlap_idx = jpl_time_complete >= overlap_start & jpl_time_complete <= overlap_end;
                gldas_overlap_idx = gldas_time_complete >= overlap_start & gldas_time_complete <= overlap_end;

                if ~any(jpl_overlap_idx)
                    error('No overlapping %s months found within %s - %s', config.graceProduct, datestr(overlap_start), datestr(overlap_end));
                end
                if ~any(gldas_overlap_idx)
                    error('No overlapping GLDAS months found within %s - %s', datestr(overlap_start), datestr(overlap_end));
                end

                jpl_overlap = jpl_tws_final(:, jpl_overlap_idx);
                gldas_overlap = cellfun(@(x) x(:, gldas_overlap_idx), gldas_vars_final, 'UniformOutput', false);
                overlap_time = jpl_time_complete(jpl_overlap_idx);

                n_points = size(jpl_overlap, 1);
                point_names = arrayfun(@(i) sprintf('Lat_%.3f_Lon_%.3f', ...
                    lat_masked(i), lon_masked(i)), 1:n_points, 'UniformOutput', false);

                if strcmp(reconstructionType, 'basin_average')
                    fprintf('Calculating AREA-WEIGHTED basin average across points...\n');
                    jpl_overlap = app.weightedBasinMean(jpl_overlap, lat_masked);
                    gldas_overlap = cellfun(@(x) app.weightedBasinMean(x, lat_masked), gldas_overlap, 'UniformOutput', false);
                    n_points = 1;
                    point_names = {'Basin_Average'};
                end

                fprintf('Data prepared: %d time steps, %d points\n', size(jpl_overlap, 2), n_points);

                % ==================== TRAINING PREPARATION ====================
                fprintf('\n=== PREPARING FOR MODEL TRAINING ===\n');

                lag_months = config.LagMonths;
                fprintf('Using %d lag month(s) as configured by user.\n', lag_months);
                jpl_overlap_t = jpl_overlap';
                gldas_overlap_t = cellfun(@(x) x', gldas_overlap, 'UniformOutput', false);

                models = cell(1, n_points);
                train_time_global = [];
                test_time_global = [];

                % ==================== NEW: shared setup for correlation pruning
                % and LSTM/BiLSTM sequence reshaping ====================
                n_vars_total = length(gldas_var_names);
                if USE_CURRENT_MONTH_IN_FEATURES
                    features_per_var = lag_months + 1;
                else
                    features_per_var = lag_months;
                end
                corr_threshold = config.CorrThreshold;
                colMask_by_point = cell(1, n_points); % which columns survive pruning, per point
                if USE_CURRENT_MONTH_IN_FEATURES
                    feature_lag_index = repmat(0:lag_months, 1, n_vars_total);
                else
                    feature_lag_index = repmat(1:lag_months, 1, n_vars_total);
                end

                % Output arrays live on the common monthly axis, so every
                % point writes into the same rows whatever its own NaN mask.
                ov_years = year(overlap_time);
                train_time_global = overlap_time(ov_years >= 2003 & ov_years <= 2020);
                test_time_global  = overlap_time(ov_years >= 2021 & ov_years <= 2024);
                y_pred_train_global = NaN(numel(train_time_global), n_points);
                y_pred_test_global  = NaN(numel(test_time_global), n_points);
                y_train_global      = NaN(numel(train_time_global), n_points);
                y_test_global       = NaN(numel(test_time_global), n_points);

                % ==================== POINT-WISE MODEL TRAINING ====================

                % ==================== POINT-WISE MODEL TRAINING ====================
                fprintf('\n=== POINT-WISE MODEL TRAINING (%s) ===\n', upper(methodType));

                for point_idx = 1:n_points
                    fprintf('\nTraining point %d/%d (%s)...\n', point_idx, n_points, point_names{point_idx});

                    [features_point, target_point, valid_time_point] = app.createLaggedFeatures2D( ...
                        gldas_overlap_t, jpl_overlap_t, overlap_time, lag_months, point_idx, USE_CURRENT_MONTH_IN_FEATURES);

                    if isempty(features_point) || isempty(target_point)
                        fprintf('  Warning: No valid features/target for point %d - skipping.\n', point_idx);
                        models{point_idx} = [];
                        continue;
                    end

                    valid_time_years = year(valid_time_point);
                    % FIX: a real GRACE gap month is now genuinely NaN in
                    % target_point (Step 2), so excluding ~isnan(target_point)
                    % keeps fabricated months out of both training and testing.
                    is_real_grace = ~isnan(target_point);
                    train_mask = valid_time_years >= 2003 & valid_time_years <= 2020 & is_real_grace;
                    test_mask = valid_time_years >= 2021 & valid_time_years <= 2024 & is_real_grace;

                    X_train_point = features_point(train_mask, :);
                    X_test_point = features_point(test_mask, :);
                    y_train_point = target_point(train_mask, :);
                    y_test_point = target_point(test_mask, :);

                    fprintf('  Training samples: %d, Testing samples: %d (gap months excluded)\n', ...
                        size(X_train_point, 1), size(X_test_point, 1));

                    % ==================== NEW: MULTICOLLINEARITY PRUNING ====================
                    % Decide, from this point's OWN training rows, which physical
                    % GLDAS variables are too highly correlated with another and
                    % should be excluded - independently per point, so 'all_points'
                    % prunes separately per grid cell while 'basin_average' prunes
                    % once. Whole variables are dropped together (every lag), so a
                    % kept variable's lag sequence stays intact for LSTM/BiLSTM.
                    if strcmpi(methodType, 'LSTM') || strcmpi(methodType, 'BiLSTM')
                        % Sequence models need each kept variable's full lag
                        % sequence, so pruning is done per variable here.
                        keepVarMask = app.selectUncorrelatedVariables(X_train_point, y_train_point, ...
                            n_vars_total, features_per_var, corr_threshold);
                        colMask = app.expandVarMaskToColumns(keepVarMask, features_per_var);
                    else
                        % RF/ANN: per-feature pruning as described in the manuscript
                        colMask = app.selectUncorrelatedFeatures(X_train_point, y_train_point, ...
                            feature_lag_index, corr_threshold);
                        keepVarMask = true(1, n_vars_total);
                    end
                    colMask_by_point{point_idx} = colMask;

                    if ~all(colMask)
                        fprintf('  Point %d: removed %d of %d features with |r| > %.2f\n', ...
                            point_idx, sum(~colMask), numel(colMask), corr_threshold);
                    end

                    X_train_point = X_train_point(:, colMask);
                    X_test_point  = X_test_point(:, colMask);
                    n_vars_point  = sum(keepVarMask);

                    [~, rowTrain] = ismember(valid_time_point(train_mask), train_time_global);
                    [~, rowTest]  = ismember(valid_time_point(test_mask), test_time_global);
                    y_train_global(rowTrain, point_idx) = y_train_point;
                    y_test_global(rowTest, point_idx) = y_test_point;

                    if size(X_train_point, 1) < 20
                        fprintf('  Warning: Insufficient training samples (%d) - skipping.\n', size(X_train_point, 1));
                        models{point_idx} = [];
                        continue;
                    end

                    % ==================== METHOD-SPECIFIC TRAINING ====================
                    if strcmpi(methodType, 'RF')
                        fprintf('  Training Random Forest...\n');

                        n_features = size(X_train_point, 2);
                        num_vars_to_sample = max(1, floor(sqrt(n_features)));

                        rf_model = TreeBagger(config.NTrees, X_train_point, y_train_point, ...
                            'Method', 'regression', ...
                            'MinLeafSize', config.MinLeafSize, ...
                            'MaxNumSplits', config.MaxNumSplits, ...
                            'NumPredictorsToSample', num_vars_to_sample, ...
                            'OOBPrediction', 'on', ...
                            'OOBPredictorImportance', 'on', ...
                            'Reproducible', true, ...
                            'InBagFraction', 0.8);

                        models{point_idx} = rf_model;

                        train_pred = predict(rf_model, X_train_point);
                        y_pred_train_global(rowTrain, point_idx) = train_pred;

                        if ~isempty(X_test_point)
                            test_pred = predict(rf_model, X_test_point);
                            y_pred_test_global(rowTest, point_idx) = test_pred;
                        end

                        oob_err = oobError(rf_model);
                        if ~isempty(oob_err)
                            fprintf('  Final OOB Error = %.4f\n', oob_err(end));
                        end

                    elseif strcmpi(methodType, 'ANN')
                        fprintf('  Training Neural Network...\n');

                        mu_X = mean(X_train_point, 1);
                        sigma_X = std(X_train_point, 0, 1);
                        sigma_X(sigma_X == 0) = 1;
                        X_train_norm = (X_train_point - mu_X) ./ sigma_X;

                        y_min = min(y_train_point);
                        y_max = max(y_train_point);
                        y_range = y_max - y_min;
                        if y_range == 0
                            y_range = 1;
                        end
                        y_train_norm = (y_train_point - y_min) / y_range;

                        hiddenLayerSize = config.HiddenLayers;
                        net = fitnet(hiddenLayerSize);
                        % Chronological split (manuscript/supplement): the last
                        % 20% of the training rows form the validation block.
                        net.divideFcn = 'divideblock';
                        net.divideMode = 'sample';
                        net.divideParam.trainRatio = 0.8;
                        net.divideParam.valRatio = 0.2;
                        net.divideParam.testRatio = 0;
                        net.trainParam.epochs = config.MaxEpochs;
                        net.trainParam.showWindow = false;
                        net.trainParam.max_fail = config.MaxFail;
                        net.trainParam.goal = 1e-5;
                        % Note: trainlm (Levenberg-Marquardt, MATLAB default for fitnet)
                        % does not use a learning rate; mu damping is used instead.

                        [net, tr] = train(net, X_train_norm', y_train_norm');

                        models{point_idx} = struct(...
                            'net', net, ...
                            'mu_X', mu_X, ...
                            'sigma_X', sigma_X, ...
                            'y_min', y_min, ...
                            'y_range', y_range, ...
                            'model_type', 'ann');

                        train_pred_norm = net(X_train_norm');
                        train_pred = (train_pred_norm' * y_range) + y_min;
                        y_pred_train_global(rowTrain, point_idx) = train_pred;

                        if ~isempty(X_test_point)
                            X_test_norm = (X_test_point - mu_X) ./ sigma_X;
                            test_pred_norm = net(X_test_norm');
                            test_pred = (test_pred_norm' * y_range) + y_min;
                            y_pred_test_global(rowTest, point_idx) = test_pred;
                        end

                        if exist('tr','var') && isfield(tr, 'best_perf')
                            fprintf('  Best validation performance = %.4f\n', tr.best_perf);
                        end

                    elseif strcmpi(methodType, 'LSTM') || strcmpi(methodType, 'BiLSTM')
                        fprintf('  Training %s...\n', methodType);

                        mu_X = mean(X_train_point, 1);
                        sigma_X = std(X_train_point, 0, 1);
                        sigma_X(sigma_X == 0) = 1;
                        X_train_norm = (X_train_point - mu_X) ./ sigma_X;

                        y_min = min(y_train_point);
                        y_max = max(y_train_point);
                        y_range = y_max - y_min;
                        if y_range == 0
                            y_range = 1;
                        end
                        y_train_norm = (y_train_point - y_min) / y_range;

                        XTrainSeq = app.buildSequenceCells(X_train_norm, n_vars_point, features_per_var);

                        if strcmpi(methodType, 'LSTM')
                            layers = [ ...
                                sequenceInputLayer(n_vars_point)
                                lstmLayer(config.HiddenUnits, 'OutputMode', 'last')
                                fullyConnectedLayer(1)
                                regressionLayer];
                        else
                            layers = [ ...
                                sequenceInputLayer(n_vars_point)
                                bilstmLayer(config.HiddenUnits, 'OutputMode', 'last')
                                fullyConnectedLayer(1)
                                regressionLayer];
                        end

                        options = trainingOptions('adam', ...
                            'MaxEpochs', config.MaxEpochs, ...
                            'MiniBatchSize', min(config.MiniBatchSize, size(X_train_point,1)), ...
                            'Shuffle', 'every-epoch', ...
                            'Verbose', false);

                        try
                            net = trainNetwork(XTrainSeq, y_train_norm, layers, options);
                        catch netErr
                            error('TWS:DeepLearningToolboxRequired', ...
                                'Training %s failed: %s\nThis method needs Deep Learning Toolbox (sequenceInputLayer/lstmLayer/bilstmLayer/trainNetwork). Install/license it, or choose RF or ANN instead.', ...
                                methodType, netErr.message);
                        end

                        models{point_idx} = struct( ...
                            'net', net, 'mu_X', mu_X, 'sigma_X', sigma_X, ...
                            'y_min', y_min, 'y_range', y_range, ...
                            'model_type', lower(methodType), ...
                            'n_vars', n_vars_point, 'features_per_var', features_per_var);

                        train_pred_norm = predict(net, XTrainSeq);
                        train_pred = train_pred_norm * y_range + y_min;
                        y_pred_train_global(rowTrain, point_idx) = train_pred;

                        if ~isempty(X_test_point)
                            X_test_norm = (X_test_point - mu_X) ./ sigma_X;
                            XTestSeq = app.buildSequenceCells(X_test_norm, n_vars_point, features_per_var);
                            test_pred_norm = predict(net, XTestSeq);
                            test_pred = test_pred_norm * y_range + y_min;
                            y_pred_test_global(rowTest, point_idx) = test_pred;
                        end

                    else
                        error('Unknown methodType: %s', methodType);
                    end

                    if mod(point_idx, 10) == 0
                        fprintf('Completed %d/%d points\n', point_idx, n_points);
                    end
                end

                % ==================== FEATURE IMPORTANCE ANALYSIS FOR ALL POINTS ====================
                fprintf('\n=== PERFORMING FEATURE IMPORTANCE ANALYSIS ===\n');

                if USE_CURRENT_MONTH_IN_FEATURES
                    feature_names = {};
                    for var_idx = 1:length(gldas_var_names)
                        feature_names{end+1} = sprintf('%s_t', gldas_var_names{var_idx});
                        for lag = 1:lag_months
                            feature_names{end+1} = sprintf('%s_lag%d', gldas_var_names{var_idx}, lag);
                        end
                    end
                else
                    feature_names = {};
                    for var_idx = 1:length(gldas_var_names)
                        for lag = 1:lag_months
                            feature_names{end+1} = sprintf('%s_lag%d', gldas_var_names{var_idx}, lag);
                        end
                    end
                end

                fprintf('Created %d feature names\n', length(feature_names));

                shap_results = struct();
                shap_results.shap_values = cell(1, n_points);
                shap_results.feature_importance = zeros(n_points, length(feature_names));
                shap_results.expected_value = zeros(1, n_points);
                shap_results.feature_names = feature_names;
                shap_results.point_names = point_names;
                shap_results.X_sample = cell(1, n_points);
                shap_results.colMask = cell(1, n_points);
                shap_results.is_shap = false(1, n_points);
                shap_results.perm_mean = NaN(n_points, length(feature_names));
                shap_results.perm_std = NaN(n_points, length(feature_names));

                if ~isempty(models) && n_points > 0
                    fprintf('\nPerforming feature importance / SHAP analysis...\n');
                    fprintf('Number of points to analyze: %d\n', n_points);

                    shap_method_used = '';
                    methods_seen = {};
                    rng(app.RandomSeed, 'twister');

                    for point_idx = 1:n_points
                        fprintf('  Analyzing point %d/%d (%s)...\n', point_idx, n_points, point_names{point_idx});

                        if isempty(models{point_idx})
                            fprintf('    No model for this point - skipping\n');
                            shap_results.feature_importance(point_idx, :) = NaN(1, length(feature_names));
                            shap_results.expected_value(point_idx) = NaN;
                            continue;
                        end

                        [features_point, target_point, valid_time_point] = app.createLaggedFeatures2D( ...
                            gldas_overlap_t, jpl_overlap_t, overlap_time, lag_months, point_idx, USE_CURRENT_MONTH_IN_FEATURES);

                        if isempty(features_point) || isempty(target_point)
                            fprintf('    No valid features/target for this point\n');
                            shap_results.feature_importance(point_idx, :) = NaN(1, length(feature_names));
                            shap_results.expected_value(point_idx) = NaN;
                            continue;
                        end

                        valid_time_years = year(valid_time_point);
                        % FIX: same gap-exclusion as training - a fabricated month
                        % is never treated as real data here either.
                        train_mask = valid_time_years >= 2003 & valid_time_years <= 2020 & ~isnan(target_point);

                        if sum(train_mask) < 10
                            fprintf('    Insufficient training samples (%d)\n', sum(train_mask));
                            shap_results.feature_importance(point_idx, :) = NaN(1, length(feature_names));
                            shap_results.expected_value(point_idx) = NaN;
                            continue;
                        end

                        X_train_point = features_point(train_mask, :);
                        y_train_point = target_point(train_mask);

                        % Apply the SAME per-point variable pruning used in training.
                        colMask = colMask_by_point{point_idx};
                        if isempty(colMask)
                            colMask = true(1, size(X_train_point, 2));
                        end
                        X_train_point = X_train_point(:, colMask);
                        n_vars_point = sum(colMask) / features_per_var;

                        try
                            predFcn = app.makePredictFcn(models{point_idx}, methodType, n_vars_point, features_per_var);

                            n_samples_use = min(50, size(X_train_point, 1));
                            sample_idx = randperm(size(X_train_point, 1), n_samples_use);
                            X_sample = X_train_point(sample_idx, :);

                            [importance_kept, shapvals_kept, baseline, method_used] = ...
                                app.computeShapOrFallback(predFcn, X_train_point, y_train_point, X_sample);

                            methods_seen{end+1} = method_used; %#ok<AGROW>
                            shap_method_used = strjoin(unique(methods_seen), '; ');

                            shap_results.feature_importance(point_idx, :) = NaN(1, length(feature_names));
                            shap_results.feature_importance(point_idx, colMask) = importance_kept;
                            shap_results.expected_value(point_idx) = baseline;
                            shap_results.shap_values{point_idx} = shapvals_kept;
                            shap_results.X_sample{point_idx} = X_sample;
                            shap_results.colMask{point_idx} = colMask;
                            shap_results.is_shap(point_idx) = startsWith(method_used, 'shapley');
                            [pm, ps] = app.permutationImportanceStats(predFcn, X_train_point, y_train_point, 5);
                            shap_results.perm_mean(point_idx, colMask) = pm;
                            shap_results.perm_std(point_idx, colMask) = ps;

                            kept_names = feature_names(colMask);
                            [sorted_imp, sorted_idx] = sort(importance_kept, 'descend');
                            fprintf('    [%s] Top 3 features: ', method_used);
                            for i = 1:min(3, length(sorted_idx))
                                fprintf('%s(%.3f) ', kept_names{sorted_idx(i)}, sorted_imp(i));
                            end
                            fprintf('\n');

                        catch err
                            fprintf('    Error analyzing point %d: %s\n', point_idx, err.message);
                            shap_results.feature_importance(point_idx, :) = NaN(1, length(feature_names));
                            shap_results.expected_value(point_idx) = NaN;
                        end
                    end

                    if ~isempty(shap_method_used)
                        fprintf('\nFeature-importance method used: %s\n', shap_method_used);
                    end

                    valid_points = sum(~isnan(shap_results.expected_value));
                    fprintf('\nFeature importance analysis completed for %d/%d points\n', valid_points, n_points);

                    if valid_points > 0
                        overall_importance = mean(shap_results.feature_importance, 1, 'omitnan');
                        [sorted_overall, sorted_idx] = sort(overall_importance, 'descend');

                        fprintf('\n=== OVERALL TOP 5 FEATURES (across all valid points) ===\n');
                        for i = 1:min(5, length(sorted_idx))
                            fprintf('  %d. %s: %.4f\n', i, feature_names{sorted_idx(i)}, sorted_overall(i));
                        end
                    end

                else
                    fprintf('No models available for feature importance analysis\n');
                end

                % ==================== SAVE FEATURE IMPORTANCE RESULTS ====================
                fprintf('\n=== SAVING FEATURE IMPORTANCE RESULTS ===\n');

                has_shap_results = ~isempty(shap_results) && ...
                    isfield(shap_results, 'feature_importance') && ...
                    any(~isnan(shap_results.feature_importance(:)));

                if has_shap_results
                    timestamp = datestr(now, 'yyyymmdd_HHMMSS');

                    main_results = cell(n_points + 2, length(feature_names) + 2);

                    main_results{1, 1} = 'Point';
                    for f = 1:length(feature_names)
                        main_results{1, f+1} = feature_names{f};
                    end
                    main_results{1, end} = 'Expected_Value';

                    valid_point_count = 0;
                    for p = 1:n_points
                        main_results{p+1, 1} = shap_results.point_names{p};

                        if any(~isnan(shap_results.feature_importance(p, :)))
                            valid_point_count = valid_point_count + 1;
                            for f = 1:length(feature_names)
                                main_results{p+1, f+1} = shap_results.feature_importance(p, f);
                            end
                            main_results{p+1, end} = shap_results.expected_value(p);
                        else
                            for f = 1:length(feature_names)
                                main_results{p+1, f+1} = NaN;
                            end
                            main_results{p+1, end} = NaN;
                        end
                    end

                    main_results{n_points+2, 1} = 'Overall_Average';
                    if valid_point_count > 0
                        for f = 1:length(feature_names)
                            col_vals = zeros(valid_point_count, 1);
                            idx = 1;
                            for p = 1:n_points
                                val = shap_results.feature_importance(p, f);
                                if ~isnan(val)
                                    col_vals(idx) = val;
                                    idx = idx + 1;
                                end
                            end
                            main_results{n_points+2, f+1} = mean(col_vals(1:idx-1));
                        end

                        exp_vals = shap_results.expected_value(~isnan(shap_results.expected_value));
                        main_results{n_points+2, end} = mean(exp_vals);
                    else
                        for f = 1:length(feature_names)
                            main_results{n_points+2, f+1} = NaN;
                        end
                        main_results{n_points+2, end} = NaN;
                    end

                    % FIX: filenames now include graceProduct and a sanitized dataset
                    % tag so different configurations no longer silently overwrite
                    % each other's output.
                    try
                        selectedBasin = app.SelectedRegionName;
                        datasetTag = strrep(config.datasetChoice, ' ', '');
                        filename = fullfile(outDir, sprintf('Feature_Importance_%s_%s_%s_%s_%s.xlsx', ...
                            reconstructionType, methodType, config.graceProduct, datasetTag, app.safeName(selectedBasin)));

                        writetable(cell2table(main_results(2:end, :), ...
                            'VariableNames', main_results(1, :)), filename, 'Sheet', 'Feature_Importance');

                        ranking_table = cell(length(feature_names) + 1, 4);
                        ranking_table{1, 1} = 'Rank';
                        ranking_table{1, 2} = 'Feature';
                        ranking_table{1, 3} = 'Overall_Importance';
                        ranking_table{1, 4} = 'Std_Across_Points';

                        if valid_point_count > 0
                            overall_imp = zeros(1, length(feature_names));
                            std_across = zeros(1, length(feature_names));

                            for f = 1:length(feature_names)
                                vals = [];
                                for p = 1:n_points
                                    val = shap_results.feature_importance(p, f);
                                    if ~isnan(val)
                                        vals = [vals; val];
                                    end
                                end

                                if ~isempty(vals)
                                    overall_imp(f) = mean(vals);
                                    std_across(f) = std(vals);
                                end
                            end

                            [sorted_imp, sorted_idx] = sort(overall_imp, 'descend');

                            for i = 1:length(sorted_idx)
                                f = sorted_idx(i);
                                ranking_table{i+1, 1} = i;
                                ranking_table{i+1, 2} = feature_names{f};
                                ranking_table{i+1, 3} = sorted_imp(i);
                                ranking_table{i+1, 4} = std_across(f);
                            end
                        end

                        writetable(cell2table(ranking_table(2:end, :), ...
                            'VariableNames', ranking_table(1, :)), filename, 'Sheet', 'Ranking');

                        metadata = cell(16, 2);
                        metadata{1,1} = 'Analysis Date'; metadata{1,2} = timestamp;
                        metadata{2,1} = 'Reconstruction Type'; metadata{2,2} = reconstructionType;
                        metadata{3,1} = 'Method'; metadata{3,2} = methodType;
                        metadata{4,1} = 'GRACE Product'; metadata{4,2} = config.graceProduct;
                        metadata{5,1} = 'Forcing Dataset'; metadata{5,2} = config.datasetChoice;
                        metadata{6,1} = 'Total Points'; metadata{6,2} = n_points;
                        metadata{7,1} = 'Valid Points Analyzed'; metadata{7,2} = valid_point_count;
                        metadata{8,1} = 'Lag Months'; metadata{8,2} = lag_months;
                        metadata{9,1} = 'Training Period'; metadata{9,2} = '2003-2020';
                        metadata{10,1} = 'Testing Period'; metadata{10,2} = '2021-2024';
                        metadata{11,1} = 'Feature Strategy';
                        if USE_CURRENT_MONTH_IN_FEATURES
                            metadata{11,2} = 'Current month + lags';
                        else
                            metadata{11,2} = 'Lags only (causal)';
                        end
                        metadata{12,1} = 'GLDAS Variables';
                        metadata{12,2} = strjoin(gldas_var_names, ', ');
                        metadata{13,1} = 'Features per variable';
                        if USE_CURRENT_MONTH_IN_FEATURES
                            metadata{13,2} = sprintf('t + %d lags', lag_months);
                        else
                            metadata{13,2} = sprintf('%d lags', lag_months);
                        end
                        metadata{14,1} = 'Total Features'; metadata{14,2} = length(feature_names);
                        metadata{15,1} = 'Importance Method'; metadata{15,2} = shap_method_used;
                        metadata{16,1} = 'Correlation Threshold'; metadata{16,2} = corr_threshold;

                        writetable(cell2table(metadata), filename, 'Sheet', 'Metadata');

                        if n_points > 1
                            summary_table = cell(6, 2);
                            summary_table{1,1} = 'Statistic'; summary_table{1,2} = 'Value';

                            if valid_point_count > 0
                                valid_data = shap_results.feature_importance(~all(isnan(shap_results.feature_importance), 2), :);
                                if size(valid_data, 1) > 1
                                    corr_matrix = corr(valid_data');
                                    avg_corr = mean(corr_matrix(:));
                                    summary_table{2,1} = 'Average Correlation Between Points';
                                    summary_table{2,2} = avg_corr;
                                end

                                feature_std = std(shap_results.feature_importance, 0, 1, 'omitnan');
                                avg_std = mean(feature_std);
                                summary_table{3,1} = 'Average Feature Std Across Points';
                                summary_table{3,2} = avg_std;

                                [min_std, min_idx] = min(feature_std);
                                summary_table{4,1} = 'Most Consistent Feature';
                                summary_table{4,2} = feature_names{min_idx};
                                summary_table{5,1} = 'Consistency Score (1/Std)';
                                summary_table{5,2} = 1/min_std;

                                if size(valid_data, 1) > 0
                                    top_features = zeros(1, size(valid_data, 1));
                                    for i = 1:size(valid_data, 1)
                                        [~, top_idx] = max(valid_data(i, :));
                                        top_features(i) = top_idx;
                                    end
                                    most_common_top = mode(top_features);
                                    summary_table{6,1} = 'Most Common Top Feature';
                                    summary_table{6,2} = feature_names{most_common_top};
                                end

                                writetable(cell2table(summary_table), filename, 'Sheet', 'Summary');
                            end
                        end

                        fprintf('Feature importance results saved to: %s\n', filename);

                    catch err
                        fprintf('Warning: Could not save to Excel: %s\n', err.message);

                        try
                            selectedBasin = app.SelectedRegionName;
                            datasetTag = strrep(config.datasetChoice, ' ', '');
                            csv_filename = fullfile(outDir, sprintf('Feature_Importance_%s_%s_%s_%s_%s.csv', ...
                                reconstructionType, methodType, config.graceProduct, datasetTag, app.safeName(selectedBasin)));

                            data_table = array2table(shap_results.feature_importance, ...
                                'VariableNames', feature_names, ...
                                'RowNames', shap_results.point_names);

                            data_table.ExpectedValue = shap_results.expected_value';

                            writetable(data_table, csv_filename, 'WriteRowNames', true);
                            fprintf('Results saved to CSV: %s\n', csv_filename);

                        catch csv_err
                            fprintf('Could not save to CSV either: %s\n', csv_err.message);
                        end
                    end

                else
                    fprintf('No valid feature importance results to save\n');
                end

                % ==================== FULL RECONSTRUCTION (1948-2024) ====================
                fprintf('\n=== FULL RECONSTRUCTION (1948-2024) ===\n');

                fprintf('GLDAS data for reconstruction: %s to %s (%d months)\n', ...
                    datestr(min(gldas_time_complete), 'mmm yyyy'), ...
                    datestr(max(gldas_time_complete), 'mmm yyyy'), ...
                    length(gldas_time_complete));

                if strcmp(reconstructionType, 'basin_average')
                    gldas_full_2d = cellfun(@(x) app.weightedBasinMean(x, lat_masked), gldas_vars_final, 'UniformOutput', false);
                    gldas_full_2d_t = cellfun(@(x) x', gldas_full_2d, 'UniformOutput', false);
                else
                    gldas_full_2d_t = cellfun(@(x) x', gldas_vars_final, 'UniformOutput', false);
                end

                reconstructed_tws = NaN(n_points, length(gldas_time_complete));

                fprintf('Reconstructing for %d time steps across %d points\n', ...
                    length(gldas_time_complete), n_points);
                fprintf('Reconstruction period: %s to %s\n', datestr(min(gldas_time_complete), 'mmm yyyy'), datestr(max(gldas_time_complete), 'mmm yyyy'));
                if USE_CURRENT_MONTH_IN_FEATURES
                    fprintf('Using current month + %d lags for reconstruction\n', lag_months);
                else
                    fprintf('Using %d lags only for reconstruction (causal)\n', lag_months);
                end

                for point_idx = 1:n_points
                    if ~isempty(models{point_idx})
                        fprintf('Reconstructing point %d/%d...\n', point_idx, n_points);

                        [full_features_point, ~, full_valid_time_point] = app.createLaggedFeatures2D( ...
                            gldas_full_2d_t, [], gldas_time_complete, lag_months, point_idx, USE_CURRENT_MONTH_IN_FEATURES);

                        if isempty(full_features_point)
                            fprintf('  Warning: No valid features for point %d - skipping.\n', point_idx);
                            continue;
                        end

                        % Apply the SAME per-point pruning used in training/SHAP.
                        colMask = colMask_by_point{point_idx};
                        if isempty(colMask)
                            colMask = true(1, size(full_features_point, 2));
                        end
                        full_features_point = full_features_point(:, colMask);
                        n_vars_point = sum(colMask) / features_per_var;

                        valid_full = ~any(isnan(full_features_point), 2);

                        if sum(valid_full) > 0
                            if strcmpi(methodType, 'RF')
                                preds = predict(models{point_idx}, full_features_point(valid_full, :));
                            elseif strcmpi(methodType, 'ANN')
                                mdl = models{point_idx};
                                X_full = full_features_point(valid_full, :);
                                X_full_norm = (X_full - mdl.mu_X) ./ mdl.sigma_X;
                                preds_norm = mdl.net(X_full_norm')';
                                preds = preds_norm * mdl.y_range + mdl.y_min;
                            elseif strcmpi(methodType, 'LSTM') || strcmpi(methodType, 'BiLSTM')
                                mdl = models{point_idx};
                                X_full = full_features_point(valid_full, :);
                                X_full_norm = (X_full - mdl.mu_X) ./ mdl.sigma_X;
                                seqFull = app.buildSequenceCells(X_full_norm, n_vars_point, features_per_var);
                                preds_norm = predict(mdl.net, seqFull);
                                preds = preds_norm * mdl.y_range + mdl.y_min;
                            else
                                preds = NaN(sum(valid_full), 1);
                            end

                            valid_times = full_valid_time_point(valid_full);
                            [lia, locb] = ismember(valid_times, gldas_time_complete);

                            if any(lia)
                                valid_indices = locb(lia);
                                reconstructed_tws(point_idx, valid_indices) = preds(lia)';
                            end
                        else
                            fprintf('  No valid feature rows for point %d\n', point_idx);
                        end
                    else
                        fprintf('  No model for point %d - leaving as NaN\n', point_idx);
                    end

                    if mod(point_idx, 10) == 0
                        fprintf('Reconstructed %d/%d points\n', point_idx, n_points);
                    end
                end

                rec_vals = reconstructed_tws(:);
                if any(~isnan(rec_vals))
                    fprintf('Reconstructed TWSA statistics: Min=%.4f, Max=%.4f, Mean=%.4f\n', ...
                        min(rec_vals(~isnan(rec_vals))), ...
                        max(rec_vals(~isnan(rec_vals))), ...
                        mean(rec_vals(~isnan(rec_vals))));
                else
                    fprintf('Warning: Reconstructed TWSA is all NaN.\n');
                end

                % ==================== POST-PROCESSING CHECK ====================
                reconstructed_min = min(rec_vals(~isnan(rec_vals)));
                if ~isempty(reconstructed_min) && reconstructed_min > 0
                    fprintf('Warning: All reconstructed values are positive. Applying bias correction using training residual mean...\n');

                    for point_idx = 1:n_points
                        if ~isempty(models{point_idx})
                            if ~all(isnan(y_train_global(:, point_idx))) && ~all(isnan(y_pred_train_global(:, point_idx)))
                                train_mean = mean(y_train_global(:, point_idx), 'omitnan');
                                train_pred_mean = mean(y_pred_train_global(:, point_idx), 'omitnan');
                                if ~isnan(train_mean) && ~isnan(train_pred_mean)
                                    bias = train_mean - train_pred_mean;
                                    reconstructed_tws(point_idx, :) = reconstructed_tws(point_idx, :) + bias;
                                end
                            end
                        end
                    end

                    rec_vals2 = reconstructed_tws(:);
                    fprintf('After bias correction: Min=%.4f, Max=%.4f\n', min(rec_vals2(~isnan(rec_vals2))), max(rec_vals2(~isnan(rec_vals2))));
                end

                % ==================== NEW: RESTORE REAL GRACE VALUES ====================
                % reconstructed_tws above is the model's prediction for every
                % month, including months where a genuine GRACE observation
                % already exists. This splices the real observations (jpl_tws_final,
                % never climatology-filled any more - see Step 2) back over the
                % model output, so the saved product uses the model ONLY for
                % genuinely missing months (pre-2002, or real gaps like 2017-2018).
                reconstructed_tws_model = reconstructed_tws; % pure model output, used for benchmarking
                fprintf('\nRestoring real %s observations over model predictions where available...\n', config.graceProduct);
                [lia_real, locb_real] = ismember(jpl_time_complete, gldas_time_complete);
                n_restored = 0;
                for c = find(lia_real)'
                    target_col = locb_real(c);
                    if strcmp(reconstructionType, 'basin_average')
                        real_vals = app.weightedBasinMean(jpl_tws_final(:, c), lat_masked);
                    else
                        real_vals = jpl_tws_final(:, c);
                    end
                    has_real = ~isnan(real_vals);
                    if any(has_real)
                        reconstructed_tws(has_real, target_col) = real_vals(has_real);
                        n_restored = n_restored + sum(has_real);
                    end
                end
                fprintf('Restored %d real observed values (model predictions kept for genuinely missing months only).\n', n_restored);

                % ==================== SAVE RESULTS ====================

                % ==================== SAVE RESULTS ====================
                fprintf('\n=== SAVING RESULTS ===\n');

                if length(gldas_time_complete) ~= size(reconstructed_tws, 2)
                    fprintf('Adjusting time vector to match data...\n');
                    min_length = min(length(gldas_time_complete), size(reconstructed_tws, 2));
                    full_valid_time = gldas_time_complete(1:min_length);
                    reconstructed_tws = reconstructed_tws(:, 1:min_length);
                    reconstructed_tws_model = reconstructed_tws_model(:, 1:min_length);
                else
                    full_valid_time = gldas_time_complete;
                end

                % FIX: filename tag now includes graceProduct and datasetChoice so
                % different configurations no longer overwrite each other's saved
                % reconstruction output.
                method_note = '';
                if USE_CURRENT_MONTH_IN_FEATURES
                    method_note = '_withCurrentMonth';
                end
                datasetTag = strrep(config.datasetChoice, ' ', '');
                full_method_tag = sprintf('%s_%s_%s%s', methodType, config.graceProduct, datasetTag, method_note);

                % Two products: model output only (use this to benchmark
                % against GRACE) and the GRACE-filled series (GRACE where
                % observed, model elsewhere).
                oldDir = cd(outDir);
                try
                    app.saveReconstructedTWSToExcel2D(reconstructed_tws_model, full_valid_time, point_names, ...
                        reconstructionType, lat_masked, lon_masked, [full_method_tag '_ModelOnly']);
                    app.saveReconstructedTWSToExcel2D(reconstructed_tws, full_valid_time, point_names, ...
                        reconstructionType, lat_masked, lon_masked, [full_method_tag '_GRACEfilled']);
                    fprintf('Reconstruction results saved (ModelOnly and GRACEfilled).\n');
                catch err
                    warning('TWS:SaveFailed', 'Saving the reconstruction failed: %s', err.message);
                end
                cd(oldDir);

                % ==================== DISPLAY RESULTS ====================
                train_rmse = [];
                test_rmse = [];
                train_corr = [];
                test_corr = [];

                if exist('y_train_global', 'var') && exist('y_pred_train_global', 'var')
                    train_rmse = zeros(1, n_points);
                    train_corr = zeros(1, n_points);
                    for p = 1:n_points
                        valid = ~isnan(y_train_global(:, p)) & ~isnan(y_pred_train_global(:, p));
                        if sum(valid) > 5
                            train_rmse(p) = sqrt(mean((y_train_global(valid, p) - y_pred_train_global(valid, p)).^2));
                            train_corr(p) = corr(y_train_global(valid, p), y_pred_train_global(valid, p));
                        else
                            train_rmse(p) = NaN;
                            train_corr(p) = NaN;
                        end
                    end
                end

                if exist('y_test_global', 'var') && exist('y_pred_test_global', 'var')
                    test_rmse = zeros(1, n_points);
                    test_corr = zeros(1, n_points);
                    for p = 1:n_points
                        valid = ~isnan(y_test_global(:, p)) & ~isnan(y_pred_test_global(:, p));
                        if sum(valid) > 5
                            test_rmse(p) = sqrt(mean((y_test_global(valid, p) - y_pred_test_global(valid, p)).^2));
                            test_corr(p) = corr(y_test_global(valid, p), y_pred_test_global(valid, p));
                        else
                            test_rmse(p) = NaN;
                            test_corr(p) = NaN;
                        end
                    end
                end

                fprintf('\n=== FINAL RESULTS ===\n');
                fprintf('Method: %s\n', upper(methodType));
                fprintf('GRACE Product: %s\n', config.graceProduct);
                fprintf('Forcing: %s\n', config.datasetChoice);
                fprintf('Reconstruction Type: %s\n', reconstructionType);
                if USE_CURRENT_MONTH_IN_FEATURES
                    fprintf('Feature Strategy: Current month + %d lags\n', lag_months);
                else
                    fprintf('Feature Strategy: %d lags only (causal)\n', lag_months);
                end
                if ~isempty(train_time_global)
                    fprintf('Training Period: %s to %s\n', datestr(min(train_time_global), 'mmm yyyy'), datestr(max(train_time_global), 'mmm yyyy'));
                end
                if ~isempty(test_time_global)
                    fprintf('Testing Period: %s to %s\n', datestr(min(test_time_global), 'mmm yyyy'), datestr(max(test_time_global), 'mmm yyyy'));
                end
                fprintf('Reconstruction Period: %s to %s\n', datestr(min(full_valid_time), 'mmm yyyy'), datestr(max(full_valid_time), 'mmm yyyy'));

                if ~isempty(train_rmse)
                    fprintf('Training RMSE: %.4f +/- %.4f\n', nanmean(train_rmse), nanstd(train_rmse));
                end
                if ~isempty(test_rmse)
                    fprintf('Testing RMSE: %.4f +/- %.4f\n', nanmean(test_rmse), nanstd(test_rmse));
                end
                if ~isempty(train_corr)
                    fprintf('Training Correlation: %.4f +/- %.4f\n', nanmean(train_corr), nanstd(train_corr));
                end
                if ~isempty(test_corr)
                    fprintf('Testing Correlation: %.4f +/- %.4f\n', nanmean(test_corr), nanstd(test_corr));
                end

                if exist('test_corr','var') && ~isempty(test_corr)
                    valid_test_corr = test_corr(~isnan(test_corr));
                    if ~isempty(valid_test_corr)
                        success_rate = sum(valid_test_corr > 0.3) / length(valid_test_corr) * 100;
                        fprintf('Success rate (testing correlation > 0.3): %.1f%%\n', success_rate);
                    end
                end

                % ==================== SAVE ONE RESULT FILE AND SHOW IT ====================
                R = struct();
                R.legacy = false;
                R.created = char(datetime('now', 'Format', 'yyyy-MM-dd HH:mm'));
                R.region = app.SelectedRegionName;
                R.polygon = basinPolygon;
                R.mode = reconstructionType;
                R.tag = app.resultTag(reconstructionType);
                R.method = upper(methodType);
                R.grace = config.graceProduct;
                R.forcing = config.datasetChoice;
                R.config = config;
                R.pointNames = point_names;
                if strcmp(reconstructionType, 'basin_average')
                    R.lat = mean(lat_masked); R.lon = mean(lon_masked);
                    obs = app.weightedBasinMean(jpl_tws_final, lat_masked);
                else
                    R.lat = lat_masked(:); R.lon = lon_masked(:);
                    obs = jpl_tws_final;
                end
                R.recon = struct('time', full_valid_time(:), 'model', reconstructed_tws_model, 'filled', reconstructed_tws, ...
                    'obsTime', jpl_time_complete(:), 'obs', obs, 'trainTime', train_time_global(:), 'testTime', test_time_global(:), ...
                    'metrics', struct('trainR', train_corr, 'trainRMSE', train_rmse, 'testR', test_corr, 'testRMSE', test_rmse));
                isS = shap_results.is_shap;
                R.shap = [];
                if any(isS)
                    vals = shap_results.shap_values;
                    vals(~isS) = {[]};
                    mabs = shap_results.feature_importance;
                    mabs(~isS, :) = NaN;
                    R.shap = struct('names', {feature_names}, 'values', {vals}, 'X', {shap_results.X_sample}, ...
                        'colMask', {shap_results.colMask}, 'meanAbs', mabs, 'expected', shap_results.expected_value, ...
                        'method', 'shapley (Statistics and Machine Learning Toolbox), 50 training months per point');
                end
                R.perm = struct('mean', shap_results.perm_mean, 'std', shap_results.perm_std, 'names', {feature_names}, ...
                    'nRep', 5, 'method', 'permutation importance, training period, increase in MSE, 5 shuffles');
                R.other = [];
                R.file = fullfile(outDir, sprintf('TWS100_result_%s_%s_%s_%s.mat', R.method, R.grace, ...
                    strrep(config.datasetChoice, ' ', ''), char(datetime('now', 'Format', 'yyyyMMdd_HHmmss'))));
                save(R.file, 'R', '-v7.3');
                app.LastResult = R;
                app.setStatus(sprintf('%s reconstruction, %s: test r = %.2f (mean of points). Saved in %s.', ...
                    R.method, strrep(R.tag, '_', ' '), mean(test_corr, 'omitnan'), outDir));
                try
                    app.showResults(R, 'reconstruction');
                catch MEshow
                    app.logError(MEshow, 'results window');
                    app.showMessage('warn', ...
                        sprintf('The reconstruction finished and was saved in %s, but the results window could not be drawn: %s. Use "Saved results..." to open it.', outDir, MEshow.message), ...
                        'Results saved, window not shown');
                end

            catch ME
                app.handleError(ME, 'Reconstruction');
            end
        end
        function wmean = weightedBasinMean(app, data, lat)
            % Area-weighted mean: weights each grid point by cos(latitude),
            % since a fixed-size lat/lon cell covers less real ground area
            % closer to the poles. data: [n_points x n_time]; lat: [n_points x 1].
            w = cosd(lat(:));
            w(w <= 0) = eps;
            wmean = NaN(1, size(data, 2));
            for t = 1:size(data, 2)
                col = data(:, t);
                valid = ~isnan(col);
                if any(valid)
                    wmean(t) = sum(col(valid) .* w(valid)) / sum(w(valid));
                end
            end
        end
        function result = showListPickerDialog(app, items, titleStr, promptStr)
            % Generic modal "pick one item from a dropdown" dialog, used
            % by pickRegionFromShapefile for every selection step (basin
            % name, country name, shapefile attribute field, or
            % shapefile attribute value). Returns the chosen item as
            % char, or '' if the user cancels.
            result = '';
            items = cellstr(items);
            if isempty(items)
                uialert(app.UIFigure, 'There is nothing to select from.', 'Nothing Found', 'Icon', 'warning');
                return;
            end

            d = uifigure('Name', titleStr, 'Position', [500 350 420 160], 'WindowStyle', 'modal');

            uilabel(d, 'Text', promptStr, 'Position', [20 108 380 22], 'FontWeight', 'bold');

            dd = uidropdown(d, 'Position', [20 72 380 26], ...
                'Items', items, 'Value', items{1});

            btnOK = uibutton(d, 'push', 'Text', 'OK', ...
                'Position', [240 20 160 32], 'BackgroundColor', [0.2 0.6 0.3], ...
                'FontColor', 'white', 'FontWeight', 'bold', ...
                'ButtonPushedFcn', @(btn,event) okPressed());
            btnCancel = uibutton(d, 'push', 'Text', 'Cancel', ...
                'Position', [20 20 160 32], ...
                'ButtonPushedFcn', @(btn,event) cancelPressed());

            uiwait(d);

            function okPressed()
                result = dd.Value;
                delete(d);
            end
            function cancelPressed()
                result = '';
                delete(d);
            end
        end

        function keepVarMask = selectUncorrelatedVariables(app, X, y, n_vars, features_per_var, corr_threshold)
            % Greedy multicollinearity pruning at the VARIABLE level (not
            % per-lag-column), using this point's own training rows only.
            % Of any two variables correlated above corr_threshold, the one
            % less correlated with the target is dropped entirely (all its
            % lags), so a kept variable's lag sequence always stays whole.
            keepVarMask = true(1, n_vars);
            if n_vars < 2 || size(X, 1) < 5
                return;
            end

            rep_cols = ((0:n_vars-1) * features_per_var) + 1;
            Xrep = X(:, rep_cols);

            C = corr(Xrep, 'rows', 'pairwise');
            r_target = abs(corr(Xrep, y, 'rows', 'pairwise'));
            r_target(isnan(r_target)) = 0;

            changed = true;
            while changed
                changed = false;
                active = find(keepVarMask);
                for ii = 1:length(active)
                    for jj = ii+1:length(active)
                        vi = active(ii);
                        vj = active(jj);
                        if ~keepVarMask(vi) || ~keepVarMask(vj)
                            continue;
                        end
                        if abs(C(vi, vj)) > corr_threshold
                            if r_target(vi) >= r_target(vj)
                                keepVarMask(vj) = false;
                            else
                                keepVarMask(vi) = false;
                            end
                            changed = true;
                        end
                    end
                end
            end
        end

        function colMask = expandVarMaskToColumns(app, keepVarMask, features_per_var)
            % Expands a per-variable keep/drop decision into a per-column
            % mask over the flattened lagged-feature matrix.
            n_vars = length(keepVarMask);
            colMask = false(1, n_vars * features_per_var);
            for v = 1:n_vars
                if keepVarMask(v)
                    colMask(((v-1)*features_per_var + 1):(v*features_per_var)) = true;
                end
            end
        end

        function seqCell = buildSequenceCells(app, X_flat, n_vars, features_per_var)
            % Reshapes a flat lagged-feature matrix (columns grouped per
            % variable, each group ordered [current month(optional), lag1,
            % lag2, ...] exactly as createLaggedFeatures2D builds it) into
            % a cell array of [n_vars x seq_len] sequences ordered oldest
            % month first, newest last - what sequenceInputLayer/lstmLayer/
            % bilstmLayer/trainNetwork require.
            n_samples = size(X_flat, 1);
            seqCell = cell(n_samples, 1);
            for s = 1:n_samples
                block = reshape(X_flat(s, :), features_per_var, n_vars);
                seqCell{s} = fliplr(block');
            end
        end

        function predFcn = makePredictFcn(app, model, methodType, n_vars_point, features_per_var)
            % Wraps any of the 4 trained model types behind one common
            % interface: predFcn(X) takes a [n_samples x n_features]
            % numeric matrix (already restricted to this point's surviving
            % variables) and returns predictions in original TWSA units.
            % This lets SHAP / permutation importance treat RF, ANN, LSTM
            % and BiLSTM identically.
            if strcmpi(methodType, 'RF')
                predFcn = @(X) predict(model, X);
            elseif strcmpi(methodType, 'ANN')
                predFcn = @(X) app.annPredictHelper(model, X);
            elseif strcmpi(methodType, 'LSTM') || strcmpi(methodType, 'BiLSTM')
                predFcn = @(X) app.seqPredictHelper(model, X, n_vars_point, features_per_var);
            else
                error('makePredictFcn: unknown methodType %s', methodType);
            end
        end

        function yp = annPredictHelper(app, mdl, X)
            Xn = (X - mdl.mu_X) ./ mdl.sigma_X;
            yp_n = mdl.net(Xn')';
            yp = yp_n * mdl.y_range + mdl.y_min;
        end

        function yp = seqPredictHelper(app, mdl, X, n_vars_point, features_per_var)
            Xn = (X - mdl.mu_X) ./ mdl.sigma_X;
            seqCell = app.buildSequenceCells(Xn, n_vars_point, features_per_var);
            yp_n = predict(mdl.net, seqCell);
            yp = yp_n * mdl.y_range + mdl.y_min;
        end

        function importance = permutationImportance(app, predFcn, X, y)
            % Model-agnostic importance: shuffle each predictor column,
            % re-predict, measure the increase in MSE vs. the unshuffled
            % baseline, averaged over a few shuffles. Works identically for
            % any model via predFcn, so it is a fair "suitable substitute"
            % for SHAP across RF/ANN/LSTM/BiLSTM.
            n_feat = size(X, 2);
            n_repeats = 3;
            importance = zeros(1, n_feat);

            base_pred = predFcn(X);
            base_err = mean((base_pred - y).^2, 'omitnan');

            for f = 1:n_feat
                errs = zeros(1, n_repeats);
                for r = 1:n_repeats
                    Xp = X;
                    perm = randperm(size(X, 1));
                    Xp(:, f) = Xp(perm, f);
                    pred_p = predFcn(Xp);
                    errs(r) = mean((pred_p - y).^2, 'omitnan');
                end
                importance(f) = max(0, mean(errs) - base_err);
            end
        end

        function [importance, shapvals, baseline, method_used] = computeShapOrFallback(app, predFcn, Xback, yback, Xquery)
            % Tries MATLAB's real Shapley-value explainer (Statistics and
            % Machine Learning Toolbox shapley(), R2021a+, used with a
            % black-box function handle so it works identically for all 4
            % methods). If shapley() is unavailable or errors for any
            % reason, falls back to permutation importance.
            n_feat = size(Xback, 2);
            n_query = size(Xquery, 1);
            shapvals = zeros(n_query, n_feat);
            baseline = mean(predFcn(Xback), 'omitnan');
            method_used = '';

            try
                varNames = matlab.lang.makeValidName( ...
                    arrayfun(@(k) sprintf('V%d', k), 1:n_feat, 'UniformOutput', false));
                backTbl = array2table(Xback, 'VariableNames', varNames);
                tblPredFcn = @(t) predFcn(table2array(t));

                explainer = shapley(tblPredFcn, backTbl);

                for q = 1:n_query
                    qTbl = array2table(Xquery(q, :), 'VariableNames', varNames);
                    explainer = fit(explainer, qTbl);
                    shapvals(q, :) = explainer.Shapley.Value';
                end

                importance = mean(abs(shapvals), 1, 'omitnan');
                baseline = explainer.Intercept;
                method_used = 'shapley (Statistics and Machine Learning Toolbox)';

            catch shapErr
                fprintf('    shapley() unavailable or failed (%s) - using permutation importance instead.\n', shapErr.message);

                importance = app.permutationImportance(predFcn, Xback, yback);
                shapvals = [];   % no Shapley values: never filled with copies of the importance
                baseline = mean(predFcn(Xback), 'omitnan');
                method_used = 'permutation importance (fallback)';
            end
        end
        function pickRegionFromShapefile(app, shpPath, attrField, regionType, dialogTitle)
            % Shared implementation behind the "Select Polygon
            % (Basin/Country/etc.)" button. Loads a shapefile, works out
            % (or asks) which attribute field identifies its features,
            % lets the user pick one feature, and stores the result on
            % the app (SelectedRegionName / SelectedRegionPolygon / ...)
            % for every plotting and data-loading function to use -
            % whether the shapefile is the bundled basin or country
            % shapefile, or one the user supplied themselves.
            try
                [S, shpInfo] = tws.readShapeLonLat(char(shpPath));
            catch ME
                uialert(app.UIFigure, ...
                    sprintf('Could not read shapefile:\n%s\n\n%s', shpPath, ME.message), ...
                    'Shapefile Error', 'Icon', 'error');
                return;
            end

            if isempty(S)
                uialert(app.UIFigure, 'The shapefile contains no features.', 'Shapefile Error', 'Icon', 'error');
                return;
            end

            % Work out which attribute field identifies each feature.
            % Basin/Country already know theirs; a user-supplied
            % shapefile needs to be asked (unless there is only one
            % usable field to begin with).
            if isempty(attrField)
                excludedFields = {'Geometry', 'BoundingBox', 'X', 'Y', 'Lon', 'Lat', 'Z', 'M'};
                candidateFields = setdiff(fieldnames(S), excludedFields, 'stable');

                if isempty(candidateFields)
                    uialert(app.UIFigure, 'No usable attribute fields were found in this shapefile.', ...
                        'Shapefile Error', 'Icon', 'error');
                    return;
                end

                if numel(S) > 1 && numel(candidateFields) > 1
                    attrField = app.showListPickerDialog(candidateFields, 'Select Attribute', ...
                        'Select the attribute field that identifies each feature:');
                    if isempty(attrField)
                        return; % cancelled
                    end
                else
                    attrField = candidateFields{1};
                end
            end

            if ~isfield(S, attrField)
                uialert(app.UIFigure, sprintf('Attribute "%s" was not found in the shapefile.', attrField), ...
                    'Shapefile Error', 'Icon', 'error');
                return;
            end

            try
                if numel(S) == 1
                    idx = 1;
                    regionName = strtrim(string(S(1).(attrField)));
                    if regionName == ""
                        regionName = "Feature 1";
                    end
                else
                    values = arrayfun(@(s) strtrim(string(s.(attrField))), S);
                    uniqueValues = sort(unique(values));

                    selectedValue = app.showListPickerDialog(cellstr(uniqueValues), dialogTitle, ...
                        sprintf('Select a %s:', regionType));
                    if isempty(selectedValue)
                        return; % cancelled
                    end

                    idx = find(values == string(selectedValue), 1, 'first');
                    regionName = string(selectedValue);
                end

                polygon = app.cleanPolygon([S(idx).X(:), S(idx).Y(:)]);
            catch ME
                uialert(app.UIFigure, ...
                    sprintf('Could not extract a polygon from this shapefile:\n%s', ME.message), ...
                    'Shapefile Error', 'Icon', 'error');
                return;
            end

            if isempty(polygon)
                uialert(app.UIFigure, 'The selected feature has no valid polygon geometry.', ...
                    'Shapefile Error', 'Icon', 'error');
                return;
            end

            app.SelectedRegionName      = char(regionName);
            app.SelectedRegionPolygon   = polygon;
            app.SelectedRegionType      = regionType;
            app.SelectedRegionAttribute = attrField;

            if strcmpi(regionType, 'Basin')
                % Keep legacy behaviour: a couple of overview plots read
                % app.Basins directly to draw the Godavari boundary.
                app.Basins = S;
            end

            app.setRegionLabel();
            note = '';
            if shpInfo.projected
                note = sprintf(' Coordinates converted from %s to longitude/latitude.', shpInfo.crs);
            end
            app.setStatus(sprintf('%s "%s" selected.%s Press Load data.', regionType, app.SelectedRegionName, note));
        end
        function validation1Clicked(app)
            % Delete dynamic axes if exists
            if ~isempty(app.DynamicAxes) && isvalid(app.DynamicAxes)
                delete(app.DynamicAxes);
                %app.DynamicAxes = []; % Clear the reference
            end

            % Main axes take the whole plot panel again
            app.layoutPlotPanel();
        end

        function createDynamicAxes(app)
            % Store original position ONLY if not already stored
            if isempty(app.MainAxesOriginalPosition)
                app.MainAxesOriginalPosition = app.UIAxes.Position;
                app.MainAxesOriginalUnits = app.UIAxes.Units;
            end

            % Ensure we have valid figure dimensions
            drawnow;

            % Convert to pixels for consistent calculations
            originalAxesUnits = app.UIAxes.Units;
            originalFigureUnits = app.UIFigure.Units;

            app.UIAxes.Units = 'pixels';
            app.UIFigure.Units = 'pixels';

            % Get current layout information
            figPos = getpixelposition(app.UIAxes.Parent);   % plot panel
            figWidth = figPos(3);
            currentMainPos = app.UIAxes.Position;

            % Calculate new positions
            padding = 15;
            availableSpace = figWidth - currentMainPos(1) - padding;

            % Split available space: 60% for main, 40% for dynamic
            mainWidth = round(availableSpace * 0.60);
            dynamicWidth = round(availableSpace * 0.40);

            % Enforce minimum sizes
            minMainWidth = 400;
            minDynamicWidth = 250;

            if mainWidth < minMainWidth
                mainWidth = minMainWidth;
                dynamicWidth = availableSpace - mainWidth - padding;
            end

            if dynamicWidth < minDynamicWidth
                dynamicWidth = minDynamicWidth;
                mainWidth = availableSpace - dynamicWidth - padding;
                if mainWidth < minMainWidth
                    mainWidth = minMainWidth;
                    totalNeeded = minMainWidth + minDynamicWidth + padding;
                    if availableSpace < totalNeeded
                        scale = availableSpace / totalNeeded;
                        mainWidth = round(minMainWidth * scale);
                        dynamicWidth = round(minDynamicWidth * scale);
                    end
                end
            end

            % Position main axes
            newMainPos = [currentMainPos(1), currentMainPos(2), mainWidth, currentMainPos(4)];
            app.UIAxes.Position = newMainPos;

            % Create or update dynamic axes
            xPos = currentMainPos(1) + mainWidth + padding;
            yPos = currentMainPos(2);
            axHeight = currentMainPos(4);

            if isempty(app.DynamicAxes) || ~isvalid(app.DynamicAxes)
                app.DynamicAxes = uiaxes(app.UIAxes.Parent);
            end

            app.DynamicAxes.Units = 'pixels';
            app.DynamicAxes.Position = [xPos, yPos, dynamicWidth, axHeight];
            app.DynamicAxes.Visible = 'on';
            app.DynamicAxes.Parent = app.UIAxes.Parent;

            % Configure dynamic axes appearance
            title(app.DynamicAxes, 'Validation Results');
            xlabel(app.DynamicAxes, 'Time');
            ylabel(app.DynamicAxes, 'Value');
            app.DynamicAxes.Box = 'on';

            % Restore original units
            app.UIAxes.Units = originalAxesUnits;
            app.UIFigure.Units = originalFigureUnits;
            app.layoutPlotPanel();      % final 60/40 split by outer boxes
        end
        % end
        %
        % methods (Access = private)



        function pr_seasonal_anom = computeIMDSeasonalAnomalies(app, IMD_masked, IMD_datetime)
            % computeIMDSeasonalAnomalies
            % -------------------------------------------------------------------------
            % Compute basin-averaged, seasonal precipitation anomalies (2002-2018)
            % Optimized version with vectorized operations
            %
            % INPUTS:
            %   IMD_masked   - Precipitation data masked to basin (lat×lon×time or pts×time)
            %   IMD_datetime - datetime vector for the time dimension
            %
            % OUTPUT:
            %   pr_seasonal_anom - Table with columns: Date, Year, Season, Anomaly
            % -------------------------------------------------------------------------

            try
                % --- Step 1: Compute basin mean (vectorized) ---
                IMD_basin_mean = mean(IMD_masked, 1, 'omitnan');
                IMD_basin_mean = squeeze(IMD_basin_mean); % Remove singleton dimensions

                % --- Step 2: Select period (2002-2024) ---
                startDate = datetime(2002,1,1);
                endDate   = datetime(2024,12,31);
                selIdx = IMD_datetime >= startDate & IMD_datetime <= endDate;
                IMD_sel = IMD_basin_mean(selIdx);
                time_sel = IMD_datetime(selIdx);

                % --- Step 3: Climatology (2004-2009) ---
                climIdx = time_sel >= datetime(2004,1,1) & time_sel <= datetime(2009,12,31);
                clim_mean = mean(IMD_sel(climIdx), 'omitnan');

                % --- Step 4: Anomalies ---
                IMD_anom = IMD_sel - clim_mean;

                % --- Step 5: Shift December to next year's January (vectorized) ---
                time_shifted = time_sel;
                dec_months = month(time_sel) == 12;
                time_shifted(dec_months) = dateshift(time_sel(dec_months), 'start', 'month', 1);

                % --- Step 6: Map to Seasons (vectorized) ---
                months = month(time_shifted);
                seasons = strings(size(months));

                % Vectorized season assignment
                seasons(ismember(months, [1, 12])) = "JAN";
                seasons(ismember(months, [2, 3, 4, 5])) = "MAY";
                seasons(ismember(months, [6, 7, 8])) = "AUG";
                seasons(ismember(months, [9, 10, 11])) = "NOV";

                years = year(time_shifted);

                % --- Step 7: Group by Year + Season ---
                T = table(years(:), seasons(:), IMD_anom(:), time_shifted(:), ...
                    'VariableNames', {'Year','Season','Anomaly','Time'});
                seasonalSummary = groupsummary(T, {'Year','Season'}, 'mean', 'Anomaly');

                % --- Step 8: Create chronological season date (vectorized) ---
                season_map = containers.Map({'JAN','MAY','AUG','NOV'}, [1, 5, 8, 11]);
                months_vector = zeros(height(seasonalSummary), 1);

                for i = 1:height(seasonalSummary)
                    months_vector(i) = season_map(seasonalSummary.Season{i});
                end

                seasonalSummary.Date = datetime(seasonalSummary.Year, months_vector, 1);

                % --- Step 9: Sort chronologically ---
                seasonalSummary = sortrows(seasonalSummary, 'Date');
                seasonalSummary.Date.Format = 'MM-yyyy';

                % --- Step 10: Final output table ---
                pr_seasonal_anom = table(seasonalSummary.Date, seasonalSummary.Year, ...
                    seasonalSummary.Season, seasonalSummary.mean_Anomaly, ...
                    'VariableNames', {'Date','Year','Season','Anomaly'});

            catch ME
                warning(ME.identifier,'Error in computeIMDSeasonalAnomalies: %s', ME.message);
                % Return empty table on error
                pr_seasonal_anom = table('Size', [0, 4], ...
                    'VariableTypes', {'datetime', 'double', 'string', 'double'}, ...
                    'VariableNames', {'Date', 'Year', 'Season', 'Anomaly'});
            end
        end





        function plotOnDynamicAxes(app, checkedTexts)
            % Groundwater (CGWB, GRACE GWSA), the water budget components and
            % precipitation on the validation axes; legend below the plot.
            if isempty(app.DynamicAxes) || ~isvalid(app.DynamicAxes)
                return;
            end
            ax = app.DynamicAxes;
            app.layoutPlotPanel();      % 60/40 split inside the plot panel
            if numel(ax.YAxis) > 1
                yyaxis(ax, 'right');
                cla(ax);
                ylabel(ax, '');
                ax.YAxis(2).Visible = 'off';
                yyaxis(ax, 'left');
            end
            cla(ax);
            legend(ax, 'off');
            colorbar(ax, 'off');
            title(ax, '');
            hold(ax, 'on');
            plotType = app.PlotTypeDropDown.Value;
            hasPlots = false;
            comps = checkedTexts(ismember(checkedTexts, {'TWSA', 'SMSA', 'SWEA', 'SWSA', 'GWSA'}));
            if any(strcmp(checkedTexts, 'CGWB'))
                hasPlots = plotCGWBData(app, plotType) || hasPlots;
            end
            if any(strcmp(checkedTexts, 'GRACE')) && ~any(strcmp(comps, 'GWSA'))
                hasPlots = plotGRACEData(app, plotType) || hasPlots;
            end
            if ~isempty(comps)
                hasPlots = app.plotBudget(plotType, comps) || hasPlots;
            end
            if any(ismember(checkedTexts, {'Precipitation', 'IMD'}))
                hasPlots = plotPrecipitationData(app, plotType) || hasPlots;
            end
            hold(ax, 'off');
            if hasPlots && strcmp(plotType, 'Temporal')
                grid(ax, 'on');
                xlabel(ax, 'Time (years)');
                ttl = sprintf('%s: groundwater', app.SelectedRegionName);
                if ~isempty(comps)
                    ttl = sprintf('%s: water budget', app.SelectedRegionName);
                end
                if ~isempty(app.GWSABudget) && (~isempty(comps) || any(strcmp(checkedTexts, 'GRACE')))
                    ttl = {ttl, sprintf('GRACE %s, GLDAS-2.1 %s', app.GWSABudget.grace, app.GWSABudget.lsm)};
                end
                title(ax, ttl, 'Interpreter', 'none');
                lg = legend(ax, 'show');
                app.styleLegend(lg, ax);
            elseif ~hasPlots
                legend(ax, 'off');
            end
            app.styleAxes(ax);
            app.layoutPlotPanel();   % room for the legend or colorbar below the plot
        end

        function loadCGWBWells(app, excelFile, basinPolygon)
            % CGWB wells: columns POMRB_yyyy (Jan), PREMON_yyyy (May),
            % MONSOON_yyyy (Aug), POMKH_yyyy (Nov) hold depth to water
            % level in m below ground. In-situ GWSA (mm):
            %   GWSA = -Sy * (d - mean d over 2004-2009) * 1000
            % so a falling water table (larger depth) gives a storage loss.
            w = tws.wellSource();
            if strlength(string(excelFile)) == 0 || ~isfile(excelFile)
                error('TWS:CGWBMissing', 'Well file for "%s" not found (%s). Choose another well source or see data/README.md.', ...
                    w.label, w.file);
            end
            T = tws.readWellTable(excelFile, w.filter);
            names = T.Properties.VariableNames;
            seasonKeys = {'POMRB', 'PREMON', 'MONSOON', 'POMKH'};
            seasonMonth = [1, 5, 8, 11];
            cols = []; t = datetime.empty(0, 1);
            for i = 1:numel(names)
                tok = regexp(names{i}, '^(POMRB|PREMON|MONSOON|POMKH)[_\s-]*(\d{4})$', 'tokens', 'once', 'ignorecase');
                if ~isempty(tok)
                    k = find(strcmpi(seasonKeys, tok{1}), 1);
                    cols(end+1) = i; %#ok<AGROW>
                    t(end+1, 1) = datetime(str2double(tok{2}), seasonMonth(k), 1); %#ok<AGROW>
                end
            end
            if isempty(cols)
                error('TWS:CGWBColumns', 'No POMRB/PREMON/MONSOON/POMKH_<year> columns found in %s.', excelFile);
            end
            [t, ord] = sort(t);
            cols = cols(ord);
            depth = T{:, cols};
            if iscell(depth)
                depth = str2double(depth);
            end

            latCol = find(strcmpi(names, 'LAT') | strcmpi(names, 'LATITUDE'), 1);
            lonCol = find(strcmpi(names, 'LON') | strcmpi(names, 'LONGITUDE'), 1);
            wLat = T{:, latCol};
            wLon = T{:, lonCol};
            inRegion = true(size(wLat));
            if ~isempty(basinPolygon)
                % bounding box first: the national table has ~29,000 wells
                inRegion = wLon >= min(basinPolygon(:,1)) & wLon <= max(basinPolygon(:,1)) & ...
                    wLat >= min(basinPolygon(:,2)) & wLat <= max(basinPolygon(:,2));
                inRegion(inRegion) = tws.inPolygonParts(wLon(inRegion), wLat(inRegion), basinPolygon);
            end
            if ~any(inRegion)
                app.LoadWarnings{end+1} = 'CGWB wells: none of the wells fall inside the selected region';
            end

            syCol = find(strcmpi(names, 'Sy') | strcmpi(names, 'Specific_Yield') | strcmpi(names, 'SpecificYield'), 1);
            Sy = repmat(app.CGWBSpecificYield, height(T), 1);
            if ~isempty(syCol)
                syVals = double(T{:, syCol});
                Sy(~isnan(syVals)) = syVals(~isnan(syVals));
            end

            baseIdx = year(t) >= 2004 & year(t) <= 2009;
            dRef = mean(depth(:, baseIdx), 2, 'omitnan');
            gwsa = -1000 * Sy .* (depth - dRef);

            app.CGWBData = T(inRegion, :);
            app.CGWBAnomalies = gwsa(inRegion, :);
            app.CGWBAvg = mean(app.CGWBAnomalies, 1, 'omitnan');
            app.CGWBLat = wLat(inRegion);
            app.CGWBLon = wLon(inRegion);
            app.CGWBTime = t;
            app.CGWBDepthMean = mean(depth(inRegion, :), 1, 'omitnan');
        end

        function polygon = cleanPolygon(~, polygon)
            % Keeps the NaN rows that separate the parts of a multipart
            % polygon (islands, enclaves) and drops only leading,
            % trailing and repeated NaN rows.
            isSep = any(isnan(polygon), 2);
            polygon(isSep, :) = NaN;
            keep = true(size(isSep));
            keep(2:end) = ~(isSep(2:end) & isSep(1:end-1));
            polygon = polygon(keep, :);
            while ~isempty(polygon) && any(isnan(polygon(1, :)))
                polygon(1, :) = [];
            end
            while ~isempty(polygon) && any(isnan(polygon(end, :)))
                polygon(end, :) = [];
            end
        end

        function success = plotCGWBData(app, plotType)
            success = false;
            try
                if isempty(app.CGWBAnomalies)
                    uialert(app.UIFigure, ...
                        sprintf('No CGWB well data inside %s. Load data first, or check the well file.', app.SelectedRegionName), ...
                        'CGWB', 'Icon', 'info');
                    return;
                end
                switch plotType
                    case 'Temporal'
                        % Values = Absolute: in-situ mean depth to water (m bgl,
                        % right axis, reversed). Anomaly: CGWB GWSA (mm) as the
                        % deviation from the long-term (or seasonal) mean, with
                        % positive and negative anomalies marked.
                        [mode, ~] = app.displayMode();
                        cc = [0.62, 0.482, 0.71];
                        tt = app.CGWBTime(:);
                        if strcmp(mode, 'none')
                            yyaxis(app.DynamicAxes, 'right');
                            plot(app.DynamicAxes, tt, app.CGWBDepthMean(:), '-s', 'Color', cc, 'MarkerSize', 4, ...
                                'LineWidth', 1.2, 'DisplayName', sprintf('CGWB depth to water, in situ (%d wells)', size(app.CGWBAnomalies, 1)));
                            ylabel(app.DynamicAxes, 'Depth to water (m bgl)');
                            app.DynamicAxes.YAxis(2).Direction = 'reverse';
                            app.DynamicAxes.YAxis(2).Visible = 'on';
                            yyaxis(app.DynamicAxes, 'left');
                            ylabel(app.DynamicAxes, 'GWSA (mm)');
                        else
                            gwa = app.anomalyByTime(app.CGWBAvg(:)', tt);
                            gwa = gwa(:);
                            plot(app.DynamicAxes, tt, gwa, '-', 'Color', cc, 'LineWidth', 1.5, 'DisplayName', 'GWSA CGWB (anomaly)', 'Tag', 'series');
                            pos = gwa >= 0;
                            neg = gwa < 0;
                            scatter(app.DynamicAxes, tt(pos), gwa(pos), 28, [0.17 0.45 0.80], 'filled', 'DisplayName', 'Positive anomaly');
                            scatter(app.DynamicAxes, tt(neg), gwa(neg), 28, [0.84 0.19 0.15], 'filled', 'DisplayName', 'Negative anomaly');
                            yline(app.DynamicAxes, 0, 'k:', 'HandleVisibility', 'off');
                            ylabel(app.DynamicAxes, 'GWSA anomaly (mm)');
                        end
                        success = true;
                    case 'Spatial'
                        % Trend per well in mm/yr (time in years)
                        tYears = years(app.CGWBTime(:) - min(app.CGWBTime));
                        numPoints = size(app.CGWBAnomalies, 1);
                        trendValues = NaN(numPoints, 1);
                        for i = 1:numPoints
                            y = app.CGWBAnomalies(i, :)';
                            validIdx = ~isnan(y);
                            if sum(validIdx) > 2
                                pfit = polyfit(tYears(validIdx), y(validIdx), 1);
                                trendValues(i) = pfit(1);
                            end
                        end

                        scatter(app.DynamicAxes, app.CGWBLon, app.CGWBLat, 40, trendValues, ...
                            'filled', 'MarkerEdgeColor', 'k', 'LineWidth', 0.5);
                        redBlueMap = [linspace(1,0,64)' zeros(64,1) linspace(0,1,64)'];
                        colormap(app.DynamicAxes, redBlueMap);
                        c = colorbar(app.DynamicAxes, 'southoutside');
                        c.Label.String = 'GWSA CGWB trend (mm/yr)';
                        maxAbs = max(abs(trendValues), [], 'omitnan');
                        if ~isempty(maxAbs) && maxAbs > 0
                            clim(app.DynamicAxes, [-maxAbs, maxAbs]);
                        end

                        basinPolygon = app.SelectedRegionPolygon;
                        hold(app.DynamicAxes, 'on');
                        if ~isempty(basinPolygon)
                            plot(app.DynamicAxes, basinPolygon(:,1), basinPolygon(:,2), ...
                                'k-', 'LineWidth', 2, 'DisplayName', app.SelectedRegionName);
                        end
                        hold(app.DynamicAxes, 'off');

                        xlabel(app.DynamicAxes, 'Longitude');
                        ylabel(app.DynamicAxes, 'Latitude');
                        title(app.DynamicAxes, 'CGWB GWSA trends');
                        grid(app.DynamicAxes, 'on');
                        axis(app.DynamicAxes, 'equal');
                        axis(app.DynamicAxes, 'tight');
                        success = true;
                end
            catch ME
                warning(ME.identifier, 'Failed to plot CGWB data: %s', ME.message);
            end
        end

        function success = plotGRACEData(app, plotType)
            % GRACE-derived GWSA, Eq. (3): GWSA = TWSA - SMSA - SWEA - SWSA
            % (computeGWSABudget). TWSA from the product chosen in "GWSA
            % from", storage terms from the model chosen in "Storage".
            success = false;
            if ~app.ensureGWSABudget()
                uialert(app.UIFigure, app.GWSAStatus, 'GWSA not available', 'Icon', 'warning');
                return;
            end
            B = app.GWSABudget;
            switch plotType
                case 'Temporal'
                    gw = B.basin.gwsa;
                    [mode, ~] = app.displayMode();
                    if ~strcmp(mode, 'none')
                        gw = app.anomalyByTime(gw, B.time);
                    end
                    plot(app.DynamicAxes, B.time, gw, '-', 'Color', [0 0 0], 'LineWidth', 2, ...
                        'DisplayName', app.budgetLabel('GWSA', B), 'Tag', 'series');
                    if any(strcmp({app.validation1.CheckedNodes.Text}, 'CGWB'))
                        % months of the CGWB campaigns (Jan, May, Aug, Nov)
                        sel = ismember(month(B.time), [1, 5, 8, 11]);
                        plot(app.DynamicAxes, B.time(sel), gw(sel), 'o', 'Color', [0 0 0], 'MarkerSize', 4, ...
                            'MarkerFaceColor', [1 1 1], 'DisplayName', 'GWSA GRACE in CGWB months');
                    end
                    ylabel(app.DynamicAxes, 'GWSA (mm)');
                    app.setStatus(app.GWSAStatus);
                    success = true;
                otherwise
                    success = app.plotBudget(plotType, {'GWSA'});
            end
        end

        function success = plotPrecipitationData(app, plotType)
            success = false;
            try
                switch plotType
                    case 'Temporal'

                        IMD_masked= app.IMDData;
                        latIMD= app.IMDLat;
                        lonIMD = app.IMDLon;

                        pr_seasonal_anom = computeIMDSeasonalAnomalies(app, IMD_masked, app.IMD_datetime);

                        % Make sure the target axes is active
                        axes(app.DynamicAxes);
                        hold(app.DynamicAxes, 'on');

                        xVals = pr_seasonal_anom.Date;
                        yVals = pr_seasonal_anom.Anomaly;

                        % Plot bars with different colors for positive and negative anomalies
                        for i = 1:length(xVals)
                            if yVals(i) >= 0
                                bar(app.DynamicAxes, xVals(i), yVals(i), ...
                                    'FaceColor', [0.627, 0.80, 0.91], 'EdgeColor', 'none', 'BarWidth', 75);
                            else
                                bar(app.DynamicAxes, xVals(i), yVals(i), ...
                                    'FaceColor', [0.949, 0.733, 0.733], 'EdgeColor', 'none', 'BarWidth', 75);
                            end
                        end

                        % Add zero reference line
                        yline(app.DynamicAxes, 0, 'k--', 'LineWidth', 1);

                        % Format axes for datetime
                        datetick(app.DynamicAxes, 'x', 'mmm-yyyy', 'keeplimits');
                        set(app.DynamicAxes, 'XTickLabelRotation', 45);
                        grid(app.DynamicAxes, 'on');

                        % Create legend manually
                        hPos = bar(app.DynamicAxes, NaT, 0, 'FaceColor', [0.627, 0.80, 0.91], 'EdgeColor', 'none', 'Visible', 'off');
                        hNeg = bar(app.DynamicAxes, NaT, 0, 'FaceColor', [0.949, 0.733, 0.733], 'EdgeColor', 'none', 'Visible', 'off');
                        legend(app.DynamicAxes, [hPos, hNeg], {'Positive', 'Negative'}, 'Location', 'best');

                        hold(app.DynamicAxes, 'off');
                        success = true;

                    case 'Spatial'
                        uialert(app.UIFigure, 'Please use other precipitation option', "Invalid Selection", "Icon", "error");
                end
            catch ME
                warning(ME.identifier,'Failed to plot Precipitation data: %s', ME.message);
            end
        end

        function readAndPlotSensitivityAnalysis(app, analysisType, methodType)
            % Read Excel file and create tornado plot for sensitivity analysis
            % based on the analysis type and method type

            try
                selectedBasin = app.SelectedRegionName;
                % Determine the file path based on analysis type and method type
                if strcmpi(methodType, 'RF')
                    method_str = 'RF';
                elseif strcmpi(methodType, 'ANN') || strcmpi(methodType, 'ann')
                    method_str = 'ANN';
                else
                    method_str = upper(methodType);
                end

                % Construct filename based on analysis type and method
                if strcmp(analysisType, 'basin_average')
                    plotTitle = sprintf('Sensitivity Analysis - Basin Average (%s)', method_str);
                    plotType = 'basin_average';
                else
                    plotTitle = sprintf('Sensitivity Analysis - All Points (%s)', method_str);
                    plotType = 'all_points';
                end
                % Writer: Feature_Importance_<type>_<method>_<GRACE>_<forcing>_<region>.xlsx
                % Older runs: Feature_Importance_<type>_<method>_<region>.xlsx
                hits = dir(sprintf('Feature_Importance_%s_%s_*_%s.xlsx', analysisType, method_str, selectedBasin));
                if isempty(hits)
                    hits = dir(sprintf('Feature_Importance_%s_%s_%s.xlsx', analysisType, method_str, selectedBasin));
                end
                if isempty(hits)
                    filename = sprintf('Feature_Importance_%s_%s_*_%s.xlsx', analysisType, method_str, selectedBasin);
                else
                    [~, newest] = max([hits.datenum]);
                    filename = fullfile(hits(newest).folder, hits(newest).name);
                    fprintf('Reading feature importance from %s\n', filename);
                end

                % Check if file exists
                if ~isfile(filename)
                    error('Sensitivity analysis file not found: %s', filename);
                end

                % Read the Feature_Importance sheet from Excel file
                % =================================================
                % First, get the sheet names to check if 'Feature_Importance' exists
                [~, sheetNames] = xlsfinfo(filename);

                if ~any(strcmp(sheetNames, 'Feature_Importance'))
                    error('Feature_Importance sheet not found in file: %s', filename);
                end

                % Read the Feature_Importance sheet
                % Use detectImportOptions to better handle the data structure
                opts = detectImportOptions(filename, 'Sheet', 'Feature_Importance');

                % Read the table from the Feature_Importance sheet
                data = readtable(filename, opts);

                % Display the column names for debugging
                fprintf('Available columns in Feature_Importance sheet:\n');
                disp(data.Properties.VariableNames);

                % Check if we have the expected columns
                if ~any(strcmp(data.Properties.VariableNames, 'Point')) || ...
                        ~any(strcmp(data.Properties.VariableNames, 'Expected_Value'))
                    warning('Expected columns not found. Using first column as Point names.');
                end
                % =================================================

                % Process the data based on analysis type
                if strcmp(plotType, 'basin_average')
                    % For basin_average: Filter out Overall_Average and get basin data
                    if any(strcmp(data.Properties.VariableNames, 'Point'))
                        % Find Basin_Average row
                        basinRowIdx = strcmp(data.Point, 'Basin_Average');
                        overallRowIdx = strcmp(data.Point, 'Overall_Average');

                        if any(basinRowIdx)
                            % Extract Basin_Average data
                            pointNames = {'Basin_Average'};
                            featureData = data{basinRowIdx, 2:end-1}; % Exclude Point and Expected_Value
                            expectedValue = data{basinRowIdx, 'Expected_Value'};

                            % Get feature names (exclude Point and Expected_Value)
                            allVars = data.Properties.VariableNames;
                            featureNames = allVars(2:end-1); % Exclude first (Point) and last (Expected_Value)
                        else
                            error('Basin_Average row not found in Feature_Importance sheet');
                        end
                    else
                        % Fallback: use first row as basin data
                        pointNames = {'Basin_Average'};
                        featureData = data{1, 1:end-1}; % First row, all columns except last
                        expectedValue = data{1, end}; % Last column is Expected_Value
                        featureNames = data.Properties.VariableNames(1:end-1);
                    end

                else
                    % For all_points: Filter out Overall_Average
                    if any(strcmp(data.Properties.VariableNames, 'Point'))
                        % Filter out Overall_Average
                        validRows = ~strcmp(data.Point, 'Overall_Average');
                        pointNames = data.Point(validRows);

                        % Extract feature data (all columns except Point and Expected_Value)
                        featureColumns = ~strcmp(data.Properties.VariableNames, 'Point') & ...
                            ~strcmp(data.Properties.VariableNames, 'Expected_Value');
                        featureData = data{validRows, featureColumns};

                        % Get expected values
                        expectedValues = data{validRows, 'Expected_Value'};

                        % Get feature names
                        allVars = data.Properties.VariableNames;
                        featureNames = allVars(featureColumns);
                    else
                        % Fallback: use all rows except last (Overall_Average)
                        % and last column is Expected_Value
                        validRows = 1:height(data)-1; % Exclude last row (Overall_Average)
                        pointNames = arrayfun(@(x) sprintf('Point_%d', x), 1:length(validRows), 'UniformOutput', false)';
                        featureData = data{validRows, 1:end-1}; % All columns except last
                        expectedValues = data{validRows, end}; % Last column
                        featureNames = data.Properties.VariableNames(1:end-1);
                    end
                end

                % Ensure featureData is numeric
                if ~isnumeric(featureData)
                    featureData = table2array(featureData);
                end

                % Display data summary for debugging
                fprintf('\nData Summary for %s analysis:\n', plotType);
                fprintf('Number of points: %d\n', length(pointNames));
                fprintf('Number of features: %d\n', length(featureNames));
                fprintf('Feature data size: %d x %d\n', size(featureData, 1), size(featureData, 2));
                fprintf('First few feature names:\n');
                disp(featureNames(1:min(5, length(featureNames))));

                % Store data in app for plotting
                app.SensitivityData = struct();
                app.SensitivityData.pointNames = pointNames;
                app.SensitivityData.featureData = featureData;
                app.SensitivityData.featureNames = featureNames;
                app.SensitivityData.plotTitle = plotTitle;
                app.SensitivityData.plotType = plotType;

                if strcmp(plotType, 'basin_average')
                    app.SensitivityData.expectedValue = expectedValue;
                else
                    app.SensitivityData.expectedValues = expectedValues;
                end
                app.SensitivityData.currentPointIndex = 1;
                app.SensitivityData.totalPoints = length(pointNames);

                % Create appropriate plot based on analysis type
                if strcmp(plotType, 'basin_average')
                    % Create tornado plot directly
                    createTornadoPlot(app);
                else
                    % Create interactive plot with navigation controls
                    createInteractiveTornadoPlot(app);
                end

                fprintf('Sensitivity analysis plot created for: %s (%s)\n', analysisType, method_str);

            catch ME
                errorMsg = sprintf('Error reading sensitivity analysis file: %s', ME.message);
                uialert(app.UIFigure, errorMsg, 'File Read Error');
                app.logError(ME, errorMsg);
                throw(MException('TWS:handled', '%s', errorMsg));
            end
        end

        function createTornadoPlot(app)
            % Create tornado plot for single point (basin_average case) with enhanced visualization

            try
                data = app.SensitivityData;

                % Create a new figure
                fig = figure('Name', data.plotTitle, ...
                    'NumberTitle', 'off', ...
                    'Position', [100, 50, 1200, 700]);

                % For single point, use the feature data directly
                featureValues = data.featureData(1, :); % Single row for basin_average

                % Calculate absolute values for sorting
                absValues = abs(featureValues);

                % Sort features by absolute value (descending)
                [sortedAbsValues, sortIdx] = sort(absValues, 'descend');
                sortedValues = featureValues(sortIdx);
                sortedFeatureNames = data.featureNames(sortIdx);

                % Clean feature names (remove underscores and capitalize)
                cleanFeatureNames = cell(size(sortedFeatureNames));
                for i = 1:length(sortedFeatureNames)
                    name = sortedFeatureNames{i};
                    % Replace underscores with spaces
                    name = strrep(name, '_', ' ');
                    % Capitalize first letter of each word
                    nameParts = split(name);
                    for j = 1:length(nameParts)
                        if ~isempty(nameParts{j})
                            nameParts{j} = [upper(nameParts{j}(1)), lower(nameParts{j}(2:end))];
                        end
                    end
                    cleanFeatureNames{i} = strjoin(nameParts);
                end

                % Create main tornado plot (full figure)
                ax = axes('Parent', fig, 'Position', [0.15, 0.15, 0.75, 0.75]);

                % Determine how many features to show (top 20 or all if less)
                if length(sortedValues) > 20
                    topN = 20;
                    barhValues = sortedValues(1:topN);
                    barhFeatures = cleanFeatureNames(1:topN);
                    y = 1:topN;
                else
                    barhValues = sortedValues;
                    barhFeatures = cleanFeatureNames;
                    topN = length(sortedValues);
                    y = 1:topN;
                end

                % Create gradient colors from deep to light (blue gradient)
                colors = zeros(length(barhValues), 3);

                % Calculate normalized importance (0 to 1)
                if max(sortedAbsValues) > 0
                    normValues = sortedAbsValues(1:topN) / max(sortedAbsValues(1:topN));
                else
                    normValues = ones(1, topN);
                end

                % Create blue gradient (darker for higher importance)
                for i = 1:length(barhValues)
                    if barhValues(i) >= 0
                        % Blue gradient: darker blue for higher importance
                        intensity = 0.2 + 0.6 * normValues(i);  % 0.2 to 0.8
                        colors(i, :) = [0, 0.4 * intensity, intensity];
                    else
                        % For negative values
                        colors(i, :) = [0.8, 0.2, 0.2];
                    end
                end

                % Create horizontal bars (SHAP-style, positive only)
                positiveIdx = barhValues > 0;
                if any(positiveIdx)
                    posY = y(positiveIdx);
                    posValues = barhValues(positiveIdx);
                    posColors = colors(positiveIdx, :);
                    posFeatures = barhFeatures(positiveIdx);

                    h = barh(ax, posY, posValues);
                    h.FaceColor = 'flat';
                    h.CData = posColors;
                    h.EdgeColor = [0.2, 0.2, 0.4];
                    h.LineWidth = 0.8;

                    % Update y labels for positive features only
                    set(ax, 'YTick', posY, 'YTickLabel', posFeatures);
                else
                    h = barh(ax, y, barhValues);
                    h.FaceColor = 'flat';
                    h.CData = colors;
                    h.EdgeColor = [0.2, 0.2, 0.4];
                    h.LineWidth = 0.8;

                    set(ax, 'YTick', y, 'YTickLabel', barhFeatures);
                end

                ylabel(ax, 'Features', 'FontSize', 11, 'FontWeight', 'bold');
                xlabel(ax, 'Feature Importance Value', 'FontSize', 11, 'FontWeight', 'bold');
                % title(ax, sprintf('Tornado Plot - %s', data.pointNames{1}), ...
                %     'FontSize', 12, 'FontWeight', 'bold');

                % Set Y-axis properties
                set(ax, 'YDir', 'reverse'); % Highest values at top
                set(ax, 'FontSize', 10);
                grid(ax, 'on');
                grid(ax, 'minor');

                % Set x-axis to start at 0 (no negative part)
                xlim(ax, [0, max(barhValues) * 1.15]);

                % Add value labels
                for i = 1:length(posY)
                    value = posValues(i);
                    textPos = value + max(posValues) * 0.005;
                    text(ax, textPos, posY(i), sprintf('%.4f', value), ...
                        'FontSize', 9, ...
                        'VerticalAlignment', 'middle', ...
                        'HorizontalAlignment', 'left', ...
                        'BackgroundColor', [1, 1, 1, 0.7], ...
                        'EdgeColor', 'none', ...
                        'Margin', 1, ...
                        'FontWeight', 'bold');
                end

                % Beautify the axes
                ax.Box = 'on';
                ax.LineWidth = 1.5;
                ax.TickLength = [0.01, 0.01];
                ax.XGrid = 'on';
                ax.GridAlpha = 0.3;
                ax.GridLineStyle = '--';

                % % Add color bar
                % if any(positiveIdx)
                %     colormap(ax, winter(256));
                %     c = colorbar(ax, 'Location', 'eastoutside');
                %     c.Label.String = 'Relative Importance';
                %     c.Label.FontSize = 10;
                %     c.Label.FontWeight = 'bold';
                %     c.Ticks = [0, 0.25, 0.5, 0.75, 1];
                %     c.TickLabels = {'Low', '', 'Medium', '', 'High'};
                % end

                % % Add statistics panel on the right
                % statsPanel = uipanel('Parent', fig, ...
                %     'Title', 'Statistics', ...
                %     'Position', [0.75, 0.15, 0.22, 0.75], ...
                %     'FontSize', 11, ...
                %     'FontWeight', 'bold', ...
                %     'BackgroundColor', [0.95, 0.95, 0.95]);
                %
                % % Prepare statistics text
                % statsText = {
                %     sprintf('Point: %s', data.pointNames{1});
                %     sprintf('Expected Value: %.4f', data.expectedValue);
                %     sprintf('Total Features: %d', length(data.featureNames));
                %     '';
                %     'Most Important Feature:';
                %     sprintf('  %s: %.4f', cleanFeatureNames{1}, sortedValues(1));
                %     '';
                %     'Top 5 Features:';
                %     sprintf('  1. %s: %.4f', cleanFeatureNames{1}, sortedValues(1));
                %     sprintf('  2. %s: %.4f', cleanFeatureNames{2}, sortedValues(2));
                %     sprintf('  3. %s: %.4f', cleanFeatureNames{3}, sortedValues(3));
                %     sprintf('  4. %s: %.4f', cleanFeatureNames{4}, sortedValues(4));
                %     sprintf('  5. %s: %.4f', cleanFeatureNames{5}, sortedValues(5));
                %     '';
                %     'Summary Statistics:';
                %     sprintf('  Average: %.4f', mean(featureValues));
                %     sprintf('  Maximum: %.4f', max(featureValues));
                %     sprintf('  Minimum: %.4f', min(featureValues));
                %     sprintf('  Std Dev: %.4f', std(featureValues));
                % };
                %
                % uicontrol('Parent', statsPanel, ...
                %     'Style', 'text', ...
                %     'String', statsText, ...
                %     'Position', [10, 10, 200, 500], ...
                %     'FontSize', 9, ...
                %     'HorizontalAlignment', 'left', ...
                %     'BackgroundColor', [0.95, 0.95, 0.95]);
                %
                % Add main title
                annotation(fig, 'textbox', [0.05, 0.88, 0.9, 0.1], ...
                    'String', data.plotTitle, ...
                    'FontSize', 14, ...
                    'FontWeight', 'bold', ...
                    'HorizontalAlignment', 'center', ...
                    'VerticalAlignment', 'middle', ...
                    'EdgeColor', 'none', ...
                    'BackgroundColor', 'none');

                % Display in command window
                fprintf('\n=== Basin Average Sensitivity Analysis ===\n');
                fprintf('Point: %s\n', data.pointNames{1});
                fprintf('Expected Value: %.4f\n', data.expectedValue);
                fprintf('Top 5 Features:\n');
                for i = 1:min(5, topN)
                    fprintf('  %d. %s: %.4f\n', i, barhFeatures{i}, barhValues(i));
                end

            catch ME
                errorMsg = sprintf('Error creating tornado plot: %s', ME.message);
                uialert(app.UIFigure, errorMsg, 'Plot Error');
                app.logError(ME, errorMsg);
                throw(MException('TWS:handled', '%s', errorMsg));
            end
        end

        function createInteractiveTornadoPlot(app)
            % Create tornado plot with navigation buttons for all_points case

            try
                data = app.SensitivityData;

                % Create a new figure with navigation buttons
                fig = figure('Name', data.plotTitle, ...
                    'NumberTitle', 'off', ...
                    'Position', [100, 50, 1400, 800]); % Larger figure

                % Create axes first (this is the main plot area)
                ax = axes('Parent', fig, 'Position', [0.12, 0.25, 0.75, 0.65]);

                % Create navigation panel at the bottom
                navPanel = uipanel('Parent', fig, ...
                    'Title', 'Point Navigation', ...
                    'Position', [0.05, 0.02, 0.9, 0.15], ...
                    'FontSize', 11, ...
                    'FontWeight', 'bold', ...
                    'BackgroundColor', [0.95, 0.95, 0.95], ...
                    'BorderType', 'etchedin');

                % Create navigation controls with better layout
                prevBtn = uicontrol('Parent', navPanel, ...
                    'Style', 'pushbutton', ...
                    'String', '⏪ Previous', ...
                    'Position', [20, 45, 100, 30], ...
                    'FontSize', 10, ...
                    'FontWeight', 'bold', ...
                    'BackgroundColor', [0.3, 0.6, 0.9], ...
                    'ForegroundColor', 'white');

                % Point number edit field with label
                uicontrol('Parent', navPanel, ...
                    'Style', 'text', ...
                    'String', 'Point Number:', ...
                    'Position', [120, 45, 100, 25], ...
                    'FontSize', 10, ...
                    'FontWeight', 'bold', ...
                    'HorizontalAlignment', 'right', ...
                    'BackgroundColor', [0.95, 0.95, 0.95]);

                pointEdit = uicontrol('Parent', navPanel, ...
                    'Style', 'edit', ...
                    'String', '1', ...
                    'Position', [235, 45, 60, 25], ...
                    'FontSize', 10, ...
                    'FontWeight', 'bold', ...
                    'HorizontalAlignment', 'center', ...
                    'BackgroundColor', 'white');

                uicontrol('Parent', navPanel, ...
                    'Style', 'text', ...
                    'String', sprintf('of %d', data.totalPoints), ...
                    'Position', [300, 45, 60, 25], ...
                    'FontSize', 10, ...
                    'FontWeight', 'bold', ...
                    'HorizontalAlignment', 'left', ...
                    'BackgroundColor', [0.95, 0.95, 0.95]);

                % Dropdown for point selection
                uicontrol('Parent', navPanel, ...
                    'Style', 'text', ...
                    'String', 'Select Point:', ...
                    'Position', [350, 45, 100, 25], ...
                    'FontSize', 10, ...
                    'FontWeight', 'bold', ...
                    'HorizontalAlignment', 'right', ...
                    'BackgroundColor', [0.95, 0.95, 0.95]);

                pointDropdown = uicontrol('Parent', navPanel, ...
                    'Style', 'popupmenu', ...
                    'String', data.pointNames, ...
                    'Position', [465, 45, 200, 25], ...
                    'FontSize', 9, ...
                    'BackgroundColor', 'white');

                nextBtn = uicontrol('Parent', navPanel, ...
                    'Style', 'pushbutton', ...
                    'String', 'Next ⏩', ...
                    'Position', [680, 45, 100, 30], ...
                    'FontSize', 10, ...
                    'FontWeight', 'bold', ...
                    'BackgroundColor', [0.3, 0.6, 0.9], ...
                    'ForegroundColor', 'white');

                % Point info display (current point and expected value)
                pointInfo = uicontrol('Parent', navPanel, ...
                    'Style', 'text', ...
                    'String', sprintf('Point 1/%d', data.totalPoints), ...
                    'Position', [800, 45, 350, 25], ...
                    'FontSize', 10, ...
                    'FontWeight', 'bold', ...
                    'HorizontalAlignment', 'left', ...
                    'BackgroundColor', [0.95, 0.95, 0.95]);

                % Instructions label
                uicontrol('Parent', navPanel, ...
                    'Style', 'text', ...
                    'String', 'Use buttons, dropdown, or type point number to navigate', ...
                    'Position', [20, 75, 600, 20], ...
                    'FontSize', 9, ...%'FontStyle', 'italic', ...
                    'ForegroundColor', [0.4, 0.4, 0.4], ...
                    'HorizontalAlignment', 'left', ...
                    'BackgroundColor', [0.95, 0.95, 0.95]);

                % Store all handles in app structure
                app.SensitivityNavHandles = struct();
                app.SensitivityNavHandles.figure = fig;
                app.SensitivityNavHandles.axes = ax;
                app.SensitivityNavHandles.prevBtn = prevBtn;
                app.SensitivityNavHandles.nextBtn = nextBtn;
                app.SensitivityNavHandles.pointEdit = pointEdit;
                app.SensitivityNavHandles.pointDropdown = pointDropdown;
                app.SensitivityNavHandles.pointInfo = pointInfo;
                app.SensitivityNavHandles.expectedText = pointInfo; % For backward compatibility

                % Set callbacks with direct function definitions
                set(prevBtn, 'Callback', @(src, event) navigatePointCallback(app, -1));
                set(nextBtn, 'Callback', @(src, event) navigatePointCallback(app, 1));
                set(pointEdit, 'Callback', @(src, event) selectPointFromNumberCallback(app, src));
                set(pointDropdown, 'Callback', @(src, event) selectPointFromDropdownCallback(app, src));

                % Plot initial point (first point)
                updatePointPlot(app, 1);

                % Add a title to the figure
                annotation(fig, 'textbox', [0.05, 0.88, 0.9, 0.1], ...
                    'String', data.plotTitle, ...
                    'FontSize', 14, ...
                    'FontWeight', 'bold', ...
                    'HorizontalAlignment', 'center', ...
                    'VerticalAlignment', 'middle', ...
                    'EdgeColor', 'none', ...
                    'BackgroundColor', 'none');

            catch ME
                errorMsg = sprintf('Error creating interactive plot: %s', ME.message);
                uialert(app.UIFigure, errorMsg, 'Plot Error');
                app.logError(ME, errorMsg);
                throw(MException('TWS:handled', '%s', errorMsg));
            end
        end

        function navigatePointCallback(app, direction)
            % Navigate to next/previous point
            try
                % Get current point index from the edit field
                currentIndex = str2double(app.SensitivityNavHandles.pointEdit.String);
                if isnan(currentIndex)
                    currentIndex = 1;
                end

                % Calculate new index
                newIndex = currentIndex + direction;

                % Get total points
                data = app.SensitivityData;

                % Check bounds and wrap around
                if newIndex < 1
                    newIndex = data.totalPoints;  % Wrap to last point
                elseif newIndex > data.totalPoints
                    newIndex = 1;  % Wrap to first point
                end

                % Update current point index in app
                app.SensitivityData.currentPointIndex = newIndex;

                % Update navigation controls
                app.SensitivityNavHandles.pointDropdown.Value = newIndex;
                app.SensitivityNavHandles.pointEdit.String = num2str(newIndex);

                % Update plot
                updatePointPlot(app, newIndex);

            catch ME
                errorMsg = sprintf('Error navigating to point: %s', ME.message);
                uialert(app.UIFigure, errorMsg, 'Navigation Error');
            end
        end

        function selectPointFromDropdownCallback(app, src)
            % Select point from dropdown
            try
                newIndex = src.Value;

                % Get total points from app data
                data = app.SensitivityData;

                if newIndex >= 1 && newIndex <= data.totalPoints
                    % Update current point index in app
                    app.SensitivityData.currentPointIndex = newIndex;

                    % Update navigation controls
                    app.SensitivityNavHandles.pointEdit.String = num2str(newIndex);

                    % Update plot
                    updatePointPlot(app, newIndex);
                end

            catch ME
                errorMsg = sprintf('Error selecting point from dropdown: %s', ME.message);
                uialert(app.UIFigure, errorMsg, 'Selection Error');
            end
        end

        function selectPointFromNumberCallback(app, src)
            % Select point from number input
            try
                pointNum = str2double(src.String);

                % Get data from app
                data = app.SensitivityData;

                % Check if valid number
                if isnan(pointNum)
                    src.String = num2str(data.currentPointIndex);
                    return;
                end

                % Check bounds
                pointNum = round(pointNum);
                if pointNum < 1
                    pointNum = 1;
                elseif pointNum > data.totalPoints
                    pointNum = data.totalPoints;
                end

                src.String = num2str(pointNum);

                % Update current point index in app
                app.SensitivityData.currentPointIndex = pointNum;

                app.SensitivityNavHandles.pointDropdown.Value = pointNum;

                updatePointPlot(app, pointNum);

            catch ME
                errorMsg = sprintf('Error selecting point from number: %s', ME.message);
                uialert(app.UIFigure, errorMsg, 'Selection Error');
            end
        end

        function updatePointPlot(app, pointIndex)
            % Update plot for current point with enhanced visualization
            try
                data = app.SensitivityData;

                % Get current point data
                pointName = data.pointNames{pointIndex};
                featureValues = data.featureData(pointIndex, :);

                % Get expected value if available
                if isfield(data, 'expectedValues')
                    expectedValue = data.expectedValues(pointIndex);
                elseif isfield(data, 'expectedValue')
                    expectedValue = data.expectedValue;
                else
                    expectedValue = NaN;
                end

                % Calculate absolute values for sorting
                absValues = abs(featureValues);

                % Sort features by absolute value (descending)
                [sortedAbsValues, sortIdx] = sort(absValues, 'descend');
                sortedValues = featureValues(sortIdx);
                sortedFeatureNames = data.featureNames(sortIdx);

                % Clean feature names (remove underscores and capitalize)
                cleanFeatureNames = cell(size(sortedFeatureNames));
                for i = 1:length(sortedFeatureNames)
                    name = sortedFeatureNames{i};
                    % Replace underscores with spaces
                    name = strrep(name, '_', ' ');
                    % Capitalize first letter of each word
                    nameParts = split(name);
                    for j = 1:length(nameParts)
                        if ~isempty(nameParts{j})
                            nameParts{j} = [upper(nameParts{j}(1)), lower(nameParts{j}(2:end))];
                        end
                    end
                    cleanFeatureNames{i} = strjoin(nameParts);
                end

                % Clear and update plot
                ax = app.SensitivityNavHandles.axes;
                cla(ax);
                hold(ax, 'on');

                % Show top 20 features
                topN = min(20, length(sortedValues));
                barhValues = sortedValues(1:topN);
                barhFeatures = cleanFeatureNames(1:topN);
                y = 1:topN;

                % Create gradient colors from deep to light (blue gradient for positive)
                % We'll use a gradient from dark blue to light blue based on rank
                colors = zeros(length(barhValues), 3);

                % Calculate normalized importance (0 to 1)
                if max(sortedAbsValues) > 0
                    normValues = sortedAbsValues(1:topN) / max(sortedAbsValues(1:topN));
                else
                    normValues = ones(1, topN);
                end

                % Create blue gradient (darker for higher importance)
                for i = 1:length(barhValues)
                    if barhValues(i) >= 0
                        % Blue gradient: darker blue for higher importance
                        intensity = 0.2 + 0.6 * normValues(i);  % 0.2 to 0.8
                        colors(i, :) = [0, 0.4 * intensity, intensity];
                    else
                        % For negative values (shouldn't exist in SHAP style, but keep as backup)
                        colors(i, :) = [0.8, 0.2, 0.2]; % Red as fallback
                    end
                end

                % Create horizontal bars (only positive values for SHAP style)
                % Filter only positive values for SHAP-style tornado plot
                positiveIdx = barhValues > 0;
                if any(positiveIdx)
                    posY = y(positiveIdx);
                    posValues = barhValues(positiveIdx);
                    posColors = colors(positiveIdx, :);
                    posFeatures = barhFeatures(positiveIdx);

                    h = barh(ax, posY, posValues);
                    h.FaceColor = 'flat';
                    h.CData = posColors;
                    h.EdgeColor = [0.2, 0.2, 0.4]; % Dark blue edges
                    h.LineWidth = 0.8;

                    % Update y labels for positive features only
                    set(ax, 'YTick', posY, 'YTickLabel', posFeatures);
                else
                    % If all values are negative (unlikely in SHAP), plot all
                    h = barh(ax, y, barhValues);
                    h.FaceColor = 'flat';
                    h.CData = colors;
                    h.EdgeColor = [0.2, 0.2, 0.4];
                    h.LineWidth = 0.8;

                    set(ax, 'YTick', y, 'YTickLabel', barhFeatures);
                end

                ylabel(ax, 'Features', 'FontSize', 11, 'FontWeight', 'bold');
                xlabel(ax, 'Feature Importance Value', 'FontSize', 11, 'FontWeight', 'bold');
                % title(ax, sprintf('Tornado Plot - %s', pointName), ...
                %     'FontSize', 12, 'FontWeight', 'bold');

                % Set Y-axis properties
                set(ax, 'YDir', 'reverse'); % Highest values at top
                set(ax, 'FontSize', 10);
                grid(ax, 'on');
                grid(ax, 'minor');

                % Set x-axis to start at 0 (no negative part)
                xlim(ax, [0, max(barhValues) * 1.15]);

                % Remove x-axis negative ticks
                ax.XTick(ax.XTick < 0) = [];

                % Add value labels inside or at the end of bars
                for i = 1:length(posY)
                    value = posValues(i);
                    % Position label at the end of the bar with slight offset
                    textPos = value + max(posValues) * 0.005;
                    text(ax, textPos, posY(i), sprintf('%.4f', value), ...
                        'FontSize', 9, ...
                        'VerticalAlignment', 'middle', ...
                        'HorizontalAlignment', 'left', ...
                        'BackgroundColor', [1, 1, 1, 0.7], ... % Semi-transparent white
                        'EdgeColor', 'none', ...
                        'Margin', 1, ...
                        'FontWeight', 'bold');
                end

                % Add a subtle vertical grid for better readability
                ax.XGrid = 'on';
                ax.GridAlpha = 0.3;
                ax.GridLineStyle = '--';

                % Beautify the axes
                ax.Box = 'on';
                ax.LineWidth = 1.5;
                ax.TickLength = [0.01, 0.01];

                % % Add color bar to show importance gradient
                % if any(positiveIdx)
                %     colormap(ax, winter(256)); % Blue gradient colormap
                %     c = colorbar(ax, 'Location', 'eastoutside');
                %     c.Label.String = 'Relative Importance';
                %     c.Label.FontSize = 10;
                %     c.Label.FontWeight = 'bold';
                %     c.Ticks = [0, 0.25, 0.5, 0.75, 1];
                %     c.TickLabels = {'Low', '', 'Medium', '', 'High'};
                % end

                hold(ax, 'off');

                % Update expected value display if available
                if isfield(app.SensitivityNavHandles, 'expectedText')
                    app.SensitivityNavHandles.expectedText.String = sprintf('Expected Value: %.4f', expectedValue);
                end

                % Update point info in navigation panel
                if isfield(app.SensitivityNavHandles, 'pointInfo')
                    app.SensitivityNavHandles.pointInfo.String = ...
                        sprintf('Point %d/%d | Expected Value: %.4f', pointIndex, data.totalPoints, expectedValue);
                end

                % Display in command window
                fprintf('\n=== Point %d/%d: %s ===\n', pointIndex, data.totalPoints, pointName);
                fprintf('Expected Value: %.4f\n', expectedValue);
                fprintf('Top 5 Features:\n');
                for i = 1:min(5, topN)
                    fprintf('  %d. %s: %.4f\n', i, cleanFeatureNames{i}, sortedValues(i));
                end

                % Force redraw
                drawnow;

            catch ME
                errorMsg = sprintf('Error updating plot for point %d: %s', pointIndex, ME.message);
                uialert(app.UIFigure, errorMsg, 'Plot Update Error');
            end
        end

        % ================= v2: options panel, display modes, uncertainty =================
        function ensureOptionsPanel(app)
            % Connects the designed interface once (see initLayout).
            if isfield(app.OptsUI, 'Panel') && isvalid(app.OptsUI.Panel)
                return;
            end
            app.ensurePath();
            app.initLayout();
            app.updateSliderRange();
        end

        function setStatus(app, msg)
            if isfield(app.OptsUI, 'Status') && isvalid(app.OptsUI.Status)
                app.OptsUI.Status.Text = msg;
            end
        end

        function onOptionChanged(app)
            if ~isempty(app.validation1.CheckedNodes) && app.hasData()
                app.doValidation([]);
            else
                app.updateAllPlots();
            end
        end

        function [mode, base] = displayMode(app)
            % mode: 'none' | 'longterm' | 'seasonal'; base: [y1 y2] or []
            mode = 'none';
            base = [];
            if ~isfield(app.OptsUI, 'Mode') || ~isvalid(app.OptsUI.Mode)
                return;
            end
            switch app.OptsUI.Mode.Value
                case 'Anomaly (long-term mean)'
                    mode = 'longterm';
                case 'Anomaly (seasonal)'
                    mode = 'seasonal';
            end
            tok = regexp(app.OptsUI.Base.Value, '(\d{4})\D+(\d{4})', 'tokens', 'once');
            if ~isempty(tok)
                base = sort(str2double(tok));
            end
        end

        function y = anomalyByTime(app, y, t)
            % Anomaly of y [rows x time] on datetime axis t, following the
            % Values option. Standard definition: deviation from the mean of
            % the baseline years (full record when no baseline is given).
            [mode, base] = app.displayMode();
            if strcmp(mode, 'none') || isempty(y) || all(isnan(y(:)))
                return;
            end
            try
                y = tws.anomaly(y, t, mode, base);
            catch
                y = tws.anomaly(y, t, mode, []);
                app.setStatus(sprintf('No data in the baseline %d-%d for one series; its full record was used.', base(1), base(end)));
            end
        end

        function REC = prepSeries(app, REC, name)
            % Applies the Values option to one plotted group [min; max; mean]
            % (all rows share the reference of the mean row, so the range
            % stays around its line) and records the series for the
            % "Mean of selected" line.
            if isempty(REC)
                return;
            end
            n = size(REC, 2);
            if all(isnan(REC(end, :)))
                app.setStatus(sprintf('%s has no data for %s (outside its coverage, or the file is missing: see Load report).', ...
                    char(string(name)), app.SelectedRegionName));
            end
            if n == app.NMonths
                t = datetime(1901, 1, 1) + calmonths(0:n-1);
            elseif n == app.NYears
                t = datetime(1901:1900+n, 7, 1);
            else
                t = [];
            end
            m = REC(end, :);
            [mode, ~] = app.displayMode();
            if ~strcmp(mode, 'none')
                if isempty(t)
                    ref = repmat(mean(m, 'omitnan'), 1, n);   % decadal bins
                else
                    ref = m - app.anomalyByTime(m, t);
                end
                REC = REC - ref;
            end
            app.SelSeries{end+1} = REC(end, :);
            app.SelNames{end+1} = char(string(name));
        end

        function runs = contiguousRuns(~, mask)
            d = diff([0, mask(:)', 0]);
            runs = [find(d == 1)', find(d == -1)' - 1];
        end

        function plotSelectionMean(app, x)
            % Mean (bold black) and min-max range of all checked series.
            if ~isfield(app.OptsUI, 'Mean') || ~isvalid(app.OptsUI.Mean) || ~app.OptsUI.Mean.Value
                return;
            end
            if numel(app.SelSeries) < 2
                app.setStatus('Mean of selected: check two or more TWSA series.');
                return;
            end
            n = min(cellfun(@numel, app.SelSeries));
            Y = cell2mat(cellfun(@(s) s(1:n), app.SelSeries(:), 'UniformOutput', false));
            x = x(x >= 1 & x <= n);
            if isempty(x)
                return;
            end
            if numel(app.UIAxes.YAxis) > 1
                yyaxis(app.UIAxes, 'left');
            end
            hold(app.UIAxes, 'on');
            lo = min(Y(:, x), [], 1, 'omitnan');
            hi = max(Y(:, x), [], 1, 'omitnan');
            nAv = sum(~isnan(Y(:, x)), 1);
            mu = mean(Y(:, x), 1, 'omitnan');
            % The mean and range are shown only where two or more series overlap
            mu(nAv < 2) = NaN;
            lo(nAv < 2) = NaN;
            hi(nAv < 2) = NaN;
            runs = app.contiguousRuns(~isnan(lo) & ~isnan(hi));
            for k = 1:size(runs, 1)
                ii = runs(k, 1):runs(k, 2);
                h = fill(app.UIAxes, [x(ii), fliplr(x(ii))], [hi(ii), fliplr(lo(ii))], [0.4 0.4 0.4], ...
                    'FaceAlpha', 0.15, 'EdgeColor', 'none', 'DisplayName', 'Range of selected');
                if k > 1
                    h.HandleVisibility = 'off';
                end
            end
            plot(app.UIAxes, x, mu, 'k-', 'LineWidth', 2.5, ...
                'DisplayName', sprintf('Mean of %d selected', size(Y, 1)));
            app.setStatus(sprintf('Mean of selected: %s.', strjoin(app.SelNames, ', ')));
        end

        function drawUncertaintyBand(app, x)
            % Ensemble band of the last GRACE-REC run on the main axes.
            if ~isfield(app.OptsUI, 'Unc') || ~isvalid(app.OptsUI.Unc) || ~app.OptsUI.Unc.Value
                return;
            end
            R = app.UncertaintyResult;
            if isempty(R)
                app.setStatus('Uncertainty: press "Run method" first.');
                return;
            end
            if ~strcmp(app.TimescaleDropDown.Value, 'Monthly')
                app.setStatus('The uncertainty band is drawn on the Monthly time scale.');
                return;
            end
            mn = R.mn(:)';
            md = R.summary.med;
            A = app.anomalyByTime(md, tws.mnToDate(mn));
            ref = md - A;
            lo = R.summary.lo - ref;
            hi = R.summary.hi - ref;
            keep = ismember(mn, x) & ~isnan(lo) & ~isnan(hi);
            if ~any(keep)
                return;
            end
            if numel(app.UIAxes.YAxis) > 1
                yyaxis(app.UIAxes, 'left');
            end
            hold(app.UIAxes, 'on');
            c = [0.85 0.33 0.10];
            runs = app.contiguousRuns(keep);
            for k = 1:size(runs, 1)
                ii = runs(k, 1):runs(k, 2);
                h = fill(app.UIAxes, [mn(ii), fliplr(mn(ii))], [hi(ii), fliplr(lo(ii))], c, ...
                    'FaceAlpha', 0.2, 'EdgeColor', 'none', ...
                    'DisplayName', sprintf('%s %g%% band', R.label, R.summary.ci));
                if k > 1
                    h.HandleVisibility = 'off';
                end
            end
            plot(app.UIAxes, mn(keep), A(keep), '-', 'Color', c, 'LineWidth', 1.2, ...
                'DisplayName', sprintf('%s ensemble median', R.label));
            app.setStatus(sprintf(['%s band: deseasonalised anomaly (%s). Compare with Values = Anomaly (seasonal). ' ...
                'Trend %d-%d: %.2f mm/yr (%g%% CI %.2f to %.2f).'], R.label, R.inputs, R.trendYears(1), R.trendYears(2), ...
                R.summary.trendMed, R.summary.ci, R.summary.trendLo, R.summary.trendHi));
        end

        function updateSliderRange(app)
            % Slider limits follow the months covered by the loaded data,
            % so the axis extends past 2025 when the files do. Month index
            % 1 = Jan 1901 throughout the app.
            mns = [];
            mc = metaclass(app);
            names = {mc.PropertyList.Name};
            names = names(endsWith(names, 'MN'));
            for k = 1:numel(names)
                try
                    v = app.(names{k});
                catch
                    continue;
                end
                if isnumeric(v) && ~isempty(v) && any(~isnan(v(:)))
                    mns = [mns, min(v(:)), max(v(:))]; %#ok<AGROW>
                end
            end
            if ~isempty(app.CGWBTime)
                mns = [mns, tws.monthIndex(app.CGWBTime([1 end]))'];
            end
            xk = fieldnames(app.Extra);
            for k = 1:numel(xk)
                v = app.Extra.(xk{k}).MN;
                if ~isempty(v)
                    mns = [mns, min(v(:)), max(v(:))]; %#ok<AGROW>
                end
            end
            if isempty(mns)
                lo = 1;
                hi = 1500;
            else
                lo = max(1, min(mns));
                hi = max(mns);
            end
            app.DataStartMN = lo;
            app.DataEndMN = hi;
            app.NMonths = max(1500, 12 * ceil(hi / 12));
            app.NYears = app.NMonths / 12;
            app.DataEndDate = datetime(1901, 1, 1) + calmonths(app.NMonths - 1);
            y1 = year(tws.mnToDate(lo));
            y2 = year(tws.mnToDate(hi));
            span = y2 - y1;
            if span > 40
                step = 10;
            elseif span > 15
                step = 5;
            elseif span > 6
                step = 2;
            else
                step = 1;
            end
            yrs = ceil(y1 / step) * step : step : y2;
            ticks = (yrs - 1901) * 12 + 1;
            keepT = ticks >= lo & ticks <= hi;
            s = app.TimeSpan19012025Slider;
            s.Limits = [lo hi];
            s.Step = 1;
            s.MajorTicks = ticks(keepT);
            s.MajorTickLabels = cellstr(string(yrs(keepT)));
            s.MinorTicks = [];
            s.Value = [lo hi];
            app.updateSliderLabels(s.Value);
        end

        function updateSliderLabels(app, v)
            if nargin < 2
                v = app.TimeSpan19012025Slider.Value;
            end
            v = max(round(v), 1);
            app.selectedStartTime = char(string(tws.mnToDate(v(1)), 'MMM yyyy'));
            app.selectedEndTime = char(string(tws.mnToDate(v(2)), 'MMM yyyy'));
            app.TimeSpan19012025SliderLabel.Text = {'Time span'; app.selectedStartTime; app.selectedEndTime};
        end

        function idx = sliderYearIdx(app)
            % Slider positions are month indices; Annual and Decadal plots
            % index years (1 = 1901).
            v = round(app.TimeSpan19012025Slider.Value);
            idx = floor((max(v, 1) - 1) / 12) + 1;
        end

        function addReport(app, S)
            keys = {'name', 'file', 'var', 'units', 'ok', 'msg', 'tStart', 'tEnd', 'nPoints', 'gainApplied', 'status', 'scale', 'id', ...
                'varUsed', 'unitsFile', 'unitsSource', 'unitStatus', 'unitNote', 'unitsOut', 'quantity'};
            defs = {'', "", '', '', false, '', NaT, NaT, 0, false, '', 1, '', '', '', '', '', '', '', ''};
            r = struct();
            for k = 1:numel(keys)
                if isfield(S, keys{k})
                    r.(keys{k}) = S.(keys{k});
                else
                    r.(keys{k}) = defs{k};
                end
            end
            if isempty(app.LoadReport)
                app.LoadReport = r;
            else
                app.LoadReport(end+1) = r;
            end
        end

        function showLoadSummary(app, regionName)
            % Checks that the variables the app needs were found and tells
            % the user what is missing, in plain words.
            hasP = ~isempty(app.IMDData) || ~isempty(app.ERA5Data) || ~isempty(app.GPCPData);
            hasG = ~isempty(app.JPLTWSData) || ~isempty(app.CSRTWSData) || ~isempty(app.GFSCTWSData);
            hasW = ~isempty(app.CGWBAnomalies);
            hasL = ~isempty(app.GLDAS_SMData);
            yn = {'MISSING', 'yes'};
            R = app.LoadReport;
            nOk = 0;
            late = {};
            if ~isempty(R)
                nOk = nnz([R.ok]);
                for k = 1:numel(R)
                    if R(k).ok && ~isnat(R(k).tEnd) && R(k).tEnd > datetime(2025, 12, 31)
                        late{end+1} = sprintf('%s (to %s)', R(k).name, string(R(k).tEnd, 'MMM yyyy')); %#ok<AGROW>
                    end
                end
            end
            lines = {
                sprintf('Region: %s', regionName)
                sprintf('Time axis: %s to %s', string(tws.mnToDate(app.DataStartMN), 'MMM yyyy'), string(tws.mnToDate(app.DataEndMN), 'MMM yyyy'))
                sprintf('Precipitation (IMD/ERA5/GPCP): %s', yn{hasP + 1})
                sprintf('GRACE TWSA (JPL/CSR/GSFC): %s', yn{hasG + 1})
                sprintf('GLDAS storage for GRACE GWSA: %s', yn{hasL + 1})
                sprintf('Groundwater in situ (CGWB wells): %s', yn{hasW + 1})
                sprintf('Datasets loaded: %d of %d', nOk, numel(R))};
            if ~isempty(R)
                nc = nnz(ismember(string({R.status}), ["units unconfirmed", "variable unconfirmed"]));
                if nc > 0
                    lines{end+1} = sprintf(['%d dataset(s) not used because their variable or units could not be ' ...
                        'confirmed from the metadata: open Load report and use "Confirm variable / units".'], nc);
                end
            end
            if ~isempty(late)
                lines{end+1} = sprintf('Data after 2025: %s', strjoin(late, ', '));
            end
            if ~isempty(app.LoadWarnings)
                lines{end+1} = sprintf('%d item(s) skipped. Press "Load report" for details.', numel(app.LoadWarnings));
            end
            if hasP && hasG && isempty(app.LoadWarnings)
                icon = 'success';
            else
                icon = 'warning';
            end
            app.setStatus(sprintf('%s: %d of %d datasets, %s to %s.', regionName, nOk, numel(R), ...
                string(tws.mnToDate(app.DataStartMN), 'MMM yyyy'), string(tws.mnToDate(app.DataEndMN), 'MMM yyyy')));
            uialert(app.UIFigure, strjoin(lines, newline), 'Data loaded', 'Icon', icon);
        end

        function showLoadReport(app)
            % Table of every file read: status, period, points, the variable
            % used, the units found in the file, where the units came from,
            % the conversion applied and the message. Rows whose variable
            % or units could not be confirmed are red and can be confirmed
            % with the button below the table (the choice is saved in
            % config/user_datasets.json and the dataset is read again).
            R = app.LoadReport;
            if isempty(R)
                uialert(app.UIFigure, 'Nothing has been loaded yet. Select a region and press Load Data.', ...
                    'Load report', 'Icon', 'info');
                return;
            end
            n = numel(R);
            ds = strings(n, 1); st = ds; t1 = ds; t2 = ds; vr = ds; uf = ds; us = ds; cv = ds; ms = ds; np = zeros(n, 1);
            for k = 1:n
                ds(k) = string(R(k).name);
                if R(k).ok
                    st(k) = "loaded";
                elseif ~isempty(R(k).status)
                    st(k) = string(R(k).status);
                else
                    st(k) = "NOT loaded";
                end
                if ~isnat(R(k).tStart)
                    t1(k) = string(R(k).tStart, 'MMM yyyy');
                    t2(k) = string(R(k).tEnd, 'MMM yyyy');
                end
                vr(k) = string(R(k).varUsed);
                if vr(k) == "", vr(k) = string(R(k).var); end
                uf(k) = string(R(k).unitsFile);
                us(k) = string(R(k).unitsSource);
                cv(k) = string(R(k).unitNote);
                ms(k) = string(R(k).msg);
                np(k) = R(k).nPoints;
            end
            T = table(ds, st, t1, t2, np, vr, uf, us, cv, ms, ...
                'VariableNames', {'Dataset', 'Status', 'From', 'To', 'Points', 'Variable', 'Units in file', ...
                'Units from', 'Conversion', 'Message'});
            f = uifigure('Name', sprintf('Load report: %s', app.CurrentBasin), 'Position', [120 140 1240 500]);
            g = uigridlayout(f, [2 3], 'RowHeight', {'1x', 34}, 'ColumnWidth', {'1x', 260, 120});
            uit = uitable(g, 'Data', T, 'ColumnWidth', {170, 110, 70, 70, 50, 110, 110, 70, 230, 'auto'}, ...
                'SelectionType', 'row');
            uit.Layout.Row = 1; uit.Layout.Column = [1 3];
            bad = find(~[R.ok]);
            if ~isempty(bad)
                addStyle(uit, uistyle('FontColor', [0.75 0 0]), 'row', bad);
            end
            need = find(ismember(st, ["units unconfirmed", "variable unconfirmed"]))';
            lbl = uilabel(g, 'Text', sprintf('%d loaded, %d not loaded, %d need confirmation.', nnz([R.ok]), ...
                nnz(~[R.ok]), numel(need)));
            lbl.Layout.Row = 2; lbl.Layout.Column = 1;
            b = uibutton(g, 'push', 'Text', 'Confirm variable / units...', 'Enable', matlab.lang.OnOffSwitchState(~isempty(need)), ...
                'Tooltip', 'Select a red row, then confirm which variable and units to use for it', ...
                'ButtonPushedFcn', @(~, ~) confirmSel());
            b.Layout.Row = 2; b.Layout.Column = 2;
            b2 = uibutton(g, 'push', 'Text', 'Inspect file', 'ButtonPushedFcn', @(~, ~) inspectSel());
            b2.Layout.Row = 2; b2.Layout.Column = 3;
            function k = selRow()
                k = [];
                if ~isempty(uit.Selection), k = uit.Selection(1); end
            end
            function confirmSel()
                k = selRow();
                if isempty(k) && numel(need) == 1, k = need; end
                if isempty(k)
                    uialert(f, 'Select a row first.', 'Confirm', 'Icon', 'info');
                    return;
                end
                app.confirmFromReport(k);
                delete(f);
                app.showLoadReport();
            end
            function inspectSel()
                k = selRow();
                if isempty(k) || strlength(string(R(k).file)) == 0 || ~isfile(R(k).file)
                    uialert(f, 'Select a row whose file was found.', 'Inspect', 'Icon', 'info');
                    return;
                end
                app.inspectFileDialog(char(R(k).file));
            end
        end

        function names = checkedLeafTexts(~, tree)
            names = {};
            nodes = tree.CheckedNodes;
            for i = 1:numel(nodes)
                if isempty(nodes(i).Children)
                    names{end+1} = nodes(i).Text; %#ok<AGROW>
                end
            end
        end

        function [tw, t, la, lo, name] = selectedTWSA(app)
            % GRACE TWSA (mm) of the product chosen in "GWSA from". "Mean of
            % GRACE" puts CSR and GSFC on the JPL points and averages the
            % products available in each month.
            src = 'JPL';
            if isfield(app.OptsUI, 'GWSrc') && isvalid(app.OptsUI.GWSrc)
                src = app.OptsUI.GWSrc.Value;
            end
            P = struct('name', {'JPL', 'CSR', 'GSFC'}, ...
                'data', {app.JPLTWSData, app.CSRTWSData, app.GFSCTWSData}, ...
                'time', {app.JPLTWSTime, app.CSRTWSTime, app.GFSCTWSTime}, ...
                'lat', {app.JPLTWSLat, app.CSRTWSLat, app.GFSCTWSLat}, ...
                'lon', {app.JPLTWSLon, app.CSRTWSLon, app.GFSCTWSLon});
            has = ~cellfun(@isempty, {P.data});
            if ~any(has)
                error('TWS:noGRACE', 'No GRACE product is loaded.');
            end
            if ~strcmp(src, 'Mean of GRACE')
                k = find(strcmp({P.name}, src), 1);
                if ~has(k)
                    k = find(has, 1);
                    app.setStatus(sprintf('%s is not loaded; %s is used instead.', src, P(k).name));
                end
                tw = P(k).data;
                t = dateshift(P(k).time(:), 'start', 'month');
                la = P(k).lat;
                lo = P(k).lon;
                name = P(k).name;
                return;
            end
            ks = find(has);
            k0 = ks(1);
            la = P(k0).lat;
            lo = P(k0).lon;
            allT = [];
            for k = ks
                allT = [allT; dateshift(P(k).time(:), 'start', 'month')]; %#ok<AGROW>
            end
            t = unique(allT);
            S = zeros(numel(la), numel(t));
            N = S;
            for k = ks
                X = app.alignToMonths(P(k).data, dateshift(P(k).time(:), 'start', 'month'), t);
                if k ~= k0
                    X = app.regridToTargetGrid(X, P(k).lat, P(k).lon, la, lo);
                end
                ok = ~isnan(X);
                S(ok) = S(ok) + X(ok);
                N = N + ok;
            end
            tw = S ./ N;
            tw(N == 0) = NaN;
            name = sprintf('mean of %s', strjoin({P(ks).name}, '/'));
        end

        function [P, t, name] = basinPrecip(app)
            % Basin precipitation (mm/month): mean of the checked products,
            % IMD when none is checked.
            C = struct('key', {'imd', 'era5', 'gpcp'}, ...
                'data', {app.IMDData, app.ERA5Data, app.GPCPData}, ...
                'lat', {app.IMDLat, app.ERA5Lat, app.GPCPLat}, ...
                'time', {app.IMDTime, app.ERA5Time, app.GPCPTime});
            loaded = ~cellfun(@isempty, {C.data});
            checked = lower(strtrim(app.checkedLeafTexts(app.Precipitation)));
            use = loaded & ismember({C.key}, checked);
            if ~any(use)
                use = loaded & strcmp({C.key}, 'imd');
            end
            if ~any(use)
                use = loaded;
            end
            P = []; t = []; name = '';
            if ~any(use)
                return;
            end
            ks = find(use);
            ser = struct('mn', {}, 'y', {});
            for k = ks
                tk = dateshift(C(k).time(:), 'start', 'month');
                ser(end+1) = struct('mn', tws.monthIndex(tk)', 'y', app.weightedBasinMean(C(k).data, C(k).lat)); %#ok<AGROW>
            end
            M = tws.seriesMean(ser, min([ser.mn]):max([ser.mn]));
            P = M.mean;
            t = tws.mnToDate(M.mn);
            name = upper(strjoin({C(ks).key}, '+'));
        end

        function [T, t] = basinTemperature(app)
            % GLDAS NOAH air temperature (degC), basin mean. GLDAS 2.0
            % (1948-2014) and 2.1 (2000 onward) are joined; 2.1 is used in
            % the overlap. Read on demand and cached per region.
            if ~isempty(app.TairCache) && strcmp(app.TairCache.region, app.SelectedRegionName)
                T = app.TairCache.T;
                t = app.TairCache.t;
                return;
            end
            paths = app.getGlobalDataPaths();
            files = {paths.GLDAS_NOAH_v20, paths.GLDAS_NOAH_v21};
            ser = struct('mn', {}, 'y', {});
            for k = 1:2
                if strlength(string(files{k})) == 0
                    continue;
                end
                [d, ~, la, ~, mn, S] = tws.loadBasinDataset(files{k}, 'Tair_f_inst', 'lat', 'lon', 'time', ...
                    app.SelectedRegionPolygon, sprintf('GLDAS NOAH air temperature (file %d)', k));
                app.addReport(S);
                if S.ok
                    ser(end+1) = struct('mn', mn, 'y', app.weightedBasinMean(d, la) - 273.15); %#ok<AGROW>
                end
            end
            if isempty(ser)
                error('TWS:noTair', 'GLDAS air temperature (Tair_f_inst) could not be read from the GLDAS NOAH files.');
            end
            mnAx = min([ser.mn]):max([ser.mn]);
            T = NaN(1, numel(mnAx));
            for k = 1:numel(ser)
                [tf, loc] = ismember(ser(k).mn, mnAx);
                T(loc(tf)) = ser(k).y(tf);
            end
            t = tws.mnToDate(mnAx);
            app.TairCache = struct('region', app.SelectedRegionName, 'T', T, 't', t);
        end

        function runUncertainty(app)
            % GRACE-REC method (Humphrey and Gudmundsson 2019, ESSD 11,
            % 1153-1170): a linear water store driven by precipitation, with
            % a temperature-dependent residence time, calibrated against
            % deseasonalised and detrended GRACE TWSA (MCMC over a, b, beta).
            % A spatial autoregressive error model adds correlated residuals,
            % giving 100 ensemble members, a 90% band and a trend distribution.
            if isempty(app.SelectedRegionPolygon) || (isempty(app.JPLTWSData) && isempty(app.CSRTWSData) && isempty(app.GFSCTWSData))
                uialert(app.UIFigure, 'Load data for a region first. The method needs GRACE TWSA and precipitation.', ...
                    'Uncertainty', 'Icon', 'warning');
                return;
            end
            d = uiprogressdlg(app.UIFigure, 'Title', 'GRACE-REC uncertainty', 'Message', 'Preparing inputs...', 'Indeterminate', 'on');
            try
                [P, tP, pName] = app.basinPrecip();
                if isempty(P)
                    error('TWS:noP', 'No precipitation product is loaded (IMD, ERA5 or GPCP).');
                end
                d.Message = 'Reading GLDAS air temperature (first run per region only)...';
                [T, tT] = app.basinTemperature();
                [tw, tG, gLat, gLon, gName] = app.selectedTWSA();
                obsB = app.weightedBasinMean(tw, gLat);
                t0 = max(min(tP), min(tT));
                t1 = min(max(tP), max(tT));
                if t1 < t0 + calmonths(60)
                    error('TWS:overlap', 'Precipitation and temperature overlap for less than five years.');
                end
                tAx = (t0:calmonths(1):t1)';
                Pb = app.alignToMonths(P, tP, tAx);
                Tb = app.alignToMonths(T, tT, tAx);
                Ob = app.alignToMonths(obsB, tG, tAx);
                if nnz(~isnan(Ob)) < 36
                    error('TWS:fewGRACE', 'Fewer than 36 GRACE months fall inside %s to %s.', ...
                        string(t0, 'MMM yyyy'), string(t1, 'MMM yyyy'));
                end
                gy = year(tAx(~isnan(Ob)));
                opts = struct('calYears', [min(gy) max(gy)], 'nSamples', 100, ...
                    'trendYears', [year(tAx(1)) year(tAx(end))], 'ci', 90);
                d.Message = sprintf('Calibrating on %s, %d-%d, and building 100 members...', gName, opts.calYears);
                rng(app.RandomSeed);
                c = mean(app.SelectedRegionPolygon, 1, 'omitnan');
                R = tws.grecRun(Pb, Tb, Ob, c(2), c(1), tAx, opts);
                R.label = 'GRACE-REC';
                R.inputs = sprintf('P: %s, T: GLDAS, GRACE: %s', pName, gName);
                R.trendYears = opts.trendYears;
                R.calYears = opts.calYears;
                R.summaryGRACE = tws.ensembleSummary(R.sar.basin, tAx, opts.calYears, opts.ci);
                R.obsDeseas = tws.anomaly(Ob, tAx, 'seasonal', opts.calYears);
                R.rf = [];
                if ~isempty(app.ThisStudyRFData)
                    d.Message = 'SAR error ensemble for This Study RF_G...';
                    try
                        tR = dateshift(app.ThisStudyRFTime(:), 'start', 'month');
                        tAx2 = (min(tR):calmonths(1):max(tR))';
                        pred = app.alignToMonths(app.ThisStudyRFData, tR, tAx2);
                        obsG = app.alignToMonths(tw, tG, tAx2);
                        obsG = tws.regridPoints(obsG, gLat, gLon, app.ThisStudyRFLat, app.ThisStudyRFLon);
                        R.rf = tws.reconUncertainty(pred, obsG, app.ThisStudyRFLat, app.ThisStudyRFLon, tAx2, ...
                            struct('nMembers', 100, 'trendYears', [year(tAx2(1)) year(tAx2(end))]));
                    catch ME2
                        app.setStatus(sprintf('RF_G ensemble skipped: %s', ME2.message));
                    end
                end
                app.UncertaintyResult = R;
            catch ME
                delete(d);
                uialert(app.UIFigure, sprintf('The uncertainty method could not run: %s', ME.message), ...
                    'Uncertainty', 'Icon', 'error');
                return;
            end
            delete(d);
            app.OptsUI.Unc.Value = true;
            app.showUncertaintyPanel();
            app.onOptionChanged();
        end

        function showUncertaintyPanel(app)
            R = app.UncertaintyResult;
            if isempty(R)
                return;
            end
            C = R.calib{1};
            f = uifigure('Name', 'Uncertainty and trends: GRACE-REC method', 'Position', [120 120 760 640]);
            g = uigridlayout(f, [3 1]);
            g.RowHeight = {70, 190, '1x'};
            uilabel(g, 'WordWrap', 'on', 'Text', sprintf([ ...
                'Method: Humphrey and Gudmundsson (2019), ESSD 11, 1153-1170. %s.\n' ...
                'Calibration %d-%d: a = %.2f, b = %.2f (residence time tau = a + b*TZ months), beta = %.3f, r = %.2f.\n' ...
                'Band: %g%% central interval of %d members (parameter samples plus SAR residuals: phi = %.2f, sigma = %.1f mm).'], ...
                R.inputs, R.calYears, C.best(1), C.best(2), C.best(3), C.r, R.summary.ci, size(R.sar.basin, 1), ...
                mean(R.sar.phi), mean(R.sar.sigEps)));
            V = @(S) string(cellfun(@(v) char(string(v)), S.table.Value, 'UniformOutput', false));
            Tb = table(string(R.summary.table.Quantity), V(R.summary), V(R.summaryGRACE), ...
                'VariableNames', {'Quantity', 'GRACE-REC, full period', 'GRACE-REC, GRACE period'});
            if ~isempty(R.rf)
                Tb.('This Study RF_G (SAR errors)') = V(R.rf.summary);
            end
            uitable(g, 'Data', Tb, 'ColumnWidth', 'auto');
            ax = uiaxes(g);
            hold(ax, 'on');
            ty = year(R.time) + (month(R.time) - 0.5) / 12;
            ty = ty(:)';
            c = [0.85 0.33 0.10];
            ok = ~isnan(R.summary.lo) & ~isnan(R.summary.hi);
            runs = app.contiguousRuns(ok);
            for k = 1:size(runs, 1)
                ii = runs(k, 1):runs(k, 2);
                h = fill(ax, [ty(ii), fliplr(ty(ii))], [R.summary.hi(ii), fliplr(R.summary.lo(ii))], c, ...
                    'FaceAlpha', 0.25, 'EdgeColor', 'none', 'DisplayName', sprintf('%g%% band', R.summary.ci));
                if k > 1
                    h.HandleVisibility = 'off';
                end
            end
            plot(ax, ty, R.summary.med, '-', 'Color', c, 'LineWidth', 1.2, 'DisplayName', 'Ensemble median');
            plot(ax, ty, R.obsDeseas, 'k.', 'MarkerSize', 8, 'DisplayName', 'GRACE (deseasonalised)');
            xlabel(ax, 'Year');
            ylabel(ax, 'TWSA anomaly (mm)');
            title(ax, sprintf('%s, basin mean', app.CurrentBasin));
            legend(ax, 'Location', 'southoutside', 'Orientation', 'horizontal');
            grid(ax, 'on');
            box(ax, 'on');
        end

        % ================= v3: dataset registry, data folder, layout =================

        function C = theme(~)
            % Colours and fonts used by the interface (plots keep Times New Roman).
            C.navy   = [0.110 0.208 0.341];
            C.accent = [0.000 0.400 0.690];
            C.accent2 = [0.106 0.553 0.412];
            C.side   = [0.949 0.957 0.969];
            C.bg     = [1 1 1];
            C.text   = [0.15 0.17 0.20];
            C.muted  = [0.40 0.43 0.48];
            C.line   = [0.82 0.85 0.89];
            if ispc
                C.font = 'Segoe UI';
            else
                C.font = 'Helvetica';
            end
            C.plotFont = 'Times New Roman';
        end

        function ensurePath(~)
            % The package lives in <app folder>/src/+tws (older copies: <app folder>/+tws).
            % The standalone application carries it inside the package.
            if isdeployed || ~isempty(which('tws.registry'))
                return;
            end
            appDir = fileparts(mfilename('fullpath'));
            if isempty(appDir) || ~isfolder(appDir)
                appDir = fileparts(which('TWS100'));
            end
            if isempty(appDir)
                appDir = pwd;
            end
            if isfolder(fullfile(appDir, 'src', '+tws'))
                addpath(fullfile(appDir, 'src'));
            elseif isfolder(fullfile(appDir, '+tws'))
                addpath(appDir);
            end
            if isempty(which('tws.registry'))
                error('TWS:package', ['The TWS100 function package (src/+tws) was not found next to TWS100.mlapp (%s). ' ...
                    'Download the whole repository, not the .mlapp alone.'], appDir);
            end
        end

        function styleButton(app, b, kind)
            C = app.theme();
            b.FontName = C.font;
            b.FontSize = 12;
            switch kind
                case 'primary'
                    b.BackgroundColor = C.accent;
                    b.FontColor = [1 1 1];
                    b.FontWeight = 'bold';
                case 'go'
                    b.BackgroundColor = C.accent2;
                    b.FontColor = [1 1 1];
                    b.FontWeight = 'bold';
                otherwise
                    b.BackgroundColor = [1 1 1];
                    b.FontColor = C.text;
                    b.FontWeight = 'normal';
            end
        end

        function layoutPlotPanel(app)
            % Main axes fill the plot panel; with the validation side axes
            % the panel is split 60/40, as createDynamicAxes does.
            if ~isfield(app.UI, 'PlotPanel') || ~isvalid(app.UI.PlotPanel)
                return;
            end
            p = getpixelposition(app.UI.PlotPanel);
            w = max(p(3) - 20, 200);
            h = max(p(4) - 16, 150);
            full = [10 8 w h];
            app.UIAxes.Units = 'pixels';
            if ~isempty(app.DynamicAxes) && isvalid(app.DynamicAxes) && strcmp(app.DynamicAxes.Visible, 'on')
                pad = 15;
                mw = round((w - pad) * 0.60);
                app.placeAxes(app.UIAxes, [full(1) full(2) mw h]);
                app.DynamicAxes.Units = 'pixels';
                app.placeAxes(app.DynamicAxes, [full(1) + mw + pad, full(2), w - mw - pad, h]);
            else
                app.placeAxes(app.UIAxes, full);
            end
            app.MainAxesOriginalPosition = full;
            app.MainAxesOriginalUnits = 'pixels';
        end

        function k = plotFontScale(app)
            % Font scale of the plots: the plot panel size relative to the
            % original axes (1231 x 734 px), limited to 0.7-1.3, so labels
            % stay in proportion on small and large screens.
            k = 1;
            if isfield(app.UI, 'PlotPanel') && isvalid(app.UI.PlotPanel)
                p = getpixelposition(app.UI.PlotPanel);
                k = min(p(3) / 1231, p(4) / 734) * 1.15;
            end
            k = min(max(k, 0.7), 1.3);
        end

        function updateDataLabel(app)
            if ~isfield(app.UI, 'DataLbl') || ~isvalid(app.UI.DataLbl)
                return;
            end
            r = tws.dataRoots(app.DataRootOverride);
            p = app.getGlobalDataPaths();
            hit = '';
            for k = 1:numel(r)
                if p.JPL ~= "" && startsWith(lower(char(p.JPL)), lower(r{k}))
                    hit = r{k};
                    break;
                end
            end
            if isempty(hit)
                app.UI.DataLbl.Text = 'Data folder: not found. Use "Data folder..." or see data/README.md.';
                app.UI.DataLbl.FontColor = [0.75 0.1 0.1];
            else
                app.UI.DataLbl.Text = ['Data folder: ' hit];
                app.UI.DataLbl.FontColor = app.theme().muted;
            end
            app.UI.DataLbl.Tooltip = strjoin(r, newline);
        end

        function setRegionLabel(app)
            if ~isfield(app.UI, 'RegionLbl') || ~isvalid(app.UI.RegionLbl)
                return;
            end
            if isempty(app.SelectedRegionName)
                app.UI.RegionLbl.Text = 'No region selected';
                app.UI.RegionInfo.Text = 'No region selected yet.';
                return;
            end
            app.UI.RegionLbl.Text = sprintf('%s: %s', app.SelectedRegionType, app.SelectedRegionName);
            P = app.SelectedRegionPolygon;
            app.UI.RegionInfo.Text = sprintf('%s "%s"\n%.2f to %.2f E, %.2f to %.2f N', app.SelectedRegionType, ...
                app.SelectedRegionName, min(P(:, 1)), max(P(:, 1)), min(P(:, 2)), max(P(:, 2)));
            app.UI.RegionInfo.Tooltip = char(app.RegionLayer);
        end

        function refreshWellList(app)
            if ~isfield(app.UI, 'Wells') || ~isvalid(app.UI.Wells)
                return;
            end
            R = tws.registry();
            if isempty(R.wells)
                app.UI.Wells.Items = {'(no well file defined)'};
                return;
            end
            app.UI.Wells.Items = {R.wells.label};
            app.UI.Wells.ItemsData = {R.wells.id};
            w = tws.wellSource();
            app.UI.Wells.Value = w.id;
        end

        function onWellSourceChanged(app, id)
            if isempty(app.UI.Wells.ItemsData)
                app.showMessage('warn', 'No well file is defined in config/datasets.json.');
                return;
            end
            tws.wellSource(id);
            app.CGWBData = []; app.CGWBAnomalies = []; app.CGWBAvg = [];
            app.setStatus('Well source changed. Press Load data to read it for the region.');
        end

        function chooseDataFolder(app)
            start = app.DataRootOverride;
            if strlength(string(start)) == 0
                start = pwd;
            end
            d = uigetdir(char(start), 'Folder that holds the TWS100 data (GRACE, Precipitation, ...)');
            figure(app.UIFigure);
            if isequal(d, 0)
                return;
            end
            app.DataRootOverride = string(d);
            tws.setDataRoot(d);
            app.updateDataLabel();
            app.showDataCheck();
            if app.hasData()
                app.showMessage('step', 'Data folder changed. Press "Load data" again to read the datasets from the new folder.');
            else
                app.showNextStep();
            end
        end

        function showDataCheck(app)
            T = tws.checkData(app.DataRootOverride, false);
            f = uifigure('Name', 'TWS100 data check', 'Position', [140 120 1100 560]);
            g = uigridlayout(f, [2 1], 'RowHeight', {44, '1x'});
            r = tws.dataRoots(app.DataRootOverride);
            nMiss = nnz(strcmp(T.Status, 'MISSING') & strcmp(T.ReadByApp, 'yes'));
            uilabel(g, 'WordWrap', 'on', 'FontName', app.theme().font, 'Text', sprintf( ...
                '%d of %d entries found; %d file(s) read by the app are missing. First data folder searched: %s', ...
                nnz(strcmp(T.Status, 'found')), height(T), nMiss, strjoin(r(1:min(1, end)), '')));
            uit = uitable(g, 'Data', T(:, {'Kind', 'Id', 'Label', 'Group', 'ReadByApp', 'Status', 'SizeMB', 'Path'}), ...
                'ColumnWidth', {70, 130, 250, 90, 70, 70, 60, 'auto'});
            bad = find(strcmp(T.Status, 'MISSING'));
            if ~isempty(bad)
                addStyle(uit, uistyle('FontColor', [0.75 0 0]), 'row', bad);
            end
        end

        function [d, t, la, lo, mn] = loadEntry(app, e, polygon)
            % Reads one registry entry for the region, converting water
            % depths to mm (units attribute, or the registry units when the
            % file has none). Records the outcome in the load report.
            file = tws.resolveDataset(e, app.DataRootOverride);
            opts = struct('applyGain', logical(e.applyGain) && app.ApplyJPLScaleFactor, ...
                'toMM', true, 'units', e.units, 'forceUnits', e.unitsOverride, 'quantity', app.quantityOf(e));
            [d, t, la, lo, mn, S] = tws.loadBasinDataset(file, e.var, e.lat, e.lon, e.time, polygon, e.label, opts);
            S.id = e.id;
            if file == ""
                S.file = string(e.file);
            end
            app.addReport(S);
            if ~S.ok
                app.LoadWarnings{end+1} = S.msg;
                fprintf('[TWS100] %s\n', S.msg);
            end
            if ~isempty(t)
                t = t(:);
            end
        end

        function loadRegistryDatasets(app, polygon, dlg)
            % Every dataset with load = true in config/datasets.json (and
            % config/user_datasets.json). Entries with an app property
            % prefix fill those properties, so all existing plots and
            % analyses use them; other entries are kept in app.Extra and
            % get a node in their group's tree.
            R = tws.registry();
            E = R.datasets([R.datasets.load]);
            app.Extra = struct();
            n = numel(E);
            for k = 1:n
                e = E(k);
                if nargin > 2 && isvalid(dlg)
                    dlg.Message = sprintf('Reading %s (%d of %d)...', e.label, k, n);
                    dlg.Value = k / (n + 2);
                end
                [d, t, la, lo, mn] = app.loadEntry(e, polygon);
                if ~isempty(e.prop)
                    try
                        app.([e.prop 'Data']) = d;
                        app.([e.prop 'Time']) = t;
                        app.([e.prop 'Lat']) = la;
                        app.([e.prop 'Lon']) = lo;
                        app.([e.prop 'MN']) = mn;
                        continue;
                    catch ME
                        app.LoadWarnings{end+1} = sprintf('%s: app property %s not found (%s); kept as an extra dataset.', ...
                            e.id, e.prop, ME.message);
                    end
                end
                key = matlab.lang.makeValidName(e.id);
                app.Extra.(key) = struct('id', e.id, 'label', e.label, 'group', e.group, 'node', e.node, ...
                    'Data', d, 'Time', t, 'Lat', la, 'Lon', lo, 'MN', mn);
            end
            app.syncExtraNodes();
        end

        function parent = groupParentNode(app, group)
            switch lower(group)
                case 'grace'
                    parent = app.GRACETWSANode;
                case 'reconstruction'
                    parent = app.Previous_TWSANode;
                case 'this_study'
                    parent = app.ThisStudyNode;
                case 'precipitation'
                    parent = app.PrecipitationNode;
                otherwise
                    parent = [];
            end
        end

        function syncExtraNodes(app)
            % Adds a tree node for every extra dataset (one without an app
            % property), just above "Provide_data" in its group.
            keys = fieldnames(app.Extra);
            for k = 1:numel(keys)
                x = app.Extra.(keys{k});
                parent = app.groupParentNode(x.group);
                if isempty(parent)
                    continue;
                end
                txt = x.node;
                if isempty(txt)
                    txt = x.id;
                end
                kids = parent.Children;
                if any(strcmp({kids.Text}, txt))
                    continue;
                end
                n = uitreenode(parent, 'Text', txt, 'NodeData', x.id);
                pd = kids(strcmp({kids.Text}, 'Provide_data'));
                if ~isempty(pd)
                    try
                        move(n, pd(1), 'before');
                    catch
                    end
                end
            end
        end

        function x = extraByNode(app, rawName)
            x = [];
            keys = fieldnames(app.Extra);
            for k = 1:numel(keys)
                e = app.Extra.(keys{k});
                if strcmp(e.node, rawName) || strcmp(e.id, rawName)
                    x = e;
                    return;
                end
            end
        end

        function REC = extraREC(app, rawName, scale, decadeStarts, tEnd, startYr, agg)
            % [min; max; mean] rows (all equal) of an extra dataset on the
            % axis of the current time scale, built like the single-product
            % reconstructions (L21, D23, M25): basin mean on the monthly
            % axis, then calendar-year or decade means. AGG = 'precip'
            % follows the precipitation plots instead: annual sums and
            % decadal mean annual totals (monthly mean x 12).
            if nargin < 7, agg = 'mean'; end
            REC = [];
            x = app.extraByNode(rawName);
            if isempty(x) || isempty(x.Data)
                if ~isempty(x)
                    app.setStatus(sprintf('%s has no data for this region.', x.label));
                end
                return;
            end
            m = NaN(1, app.NMonths);
            ok = x.MN >= 1 & x.MN <= app.NMonths;
            ba = app.weightedBasinMean(x.Data, x.Lat);
            m(x.MN(ok)) = ba(ok);
            switch scale
                case 'Monthly'
                    s = m;
                case 'Annual'
                    s = NaN(1, app.NYears);
                    for y = 1:app.NYears
                        v = m((y - 1) * 12 + 1 : y * 12);
                        if any(~isnan(v))
                            if strcmp(agg, 'precip')
                                s(y) = sum(v, 'omitnan');
                            else
                                s(y) = mean(v, 'omitnan');
                            end
                        end
                    end
                otherwise
                    s = NaN(1, numel(decadeStarts));
                    for i = 1:numel(decadeStarts)
                        y1 = decadeStarts(i);
                        y2 = min(y1 + 9, tEnd);
                        a = max((y1 - startYr) * 12 + 1, 1);
                        b = min((y2 - startYr + 1) * 12, numel(m));
                        v = m(a:b);
                        if any(~isnan(v))
                            s(i) = mean(v, 'omitnan');
                            if strcmp(agg, 'precip')
                                s(i) = s(i) * 12;
                            end
                        end
                    end
            end
            REC = repmat(s, 3, 1);
        end

        function c = extraColor(app, rawName)
            % Fixed colour per extra dataset, from its position in the list.
            pal = [0.55 0.34 0.64; 0.13 0.55 0.13; 0.80 0.47 0.65; 0.30 0.30 0.70; ...
                0.65 0.50 0.05; 0.00 0.55 0.55; 0.60 0.20 0.20];
            keys = fieldnames(app.Extra);
            k = 1;
            for i = 1:numel(keys)
                if strcmp(app.Extra.(keys{i}).node, rawName)
                    k = i;
                    break;
                end
            end
            c = pal(mod(k - 1, size(pal, 1)) + 1, :);
        end

        function handled = handleProvideData(app, tree)
            % "Provide_data" nodes: add the user's own file to that group.
            handled = false;
            nodes = tree.CheckedNodes;
            if isempty(nodes)
                return;
            end
            hit = nodes(strcmp({nodes.Text}, 'Provide_data'));
            if isempty(hit)
                return;
            end
            handled = true;
            rest = nodes(~strcmp({nodes.Text}, 'Provide_data'));
            if isempty(rest)
                rest = [];
            end
            tree.CheckedNodes = rest;
            if any(nodes == hit(1).Parent)
                % the whole group was ticked: plot it, do not open the dialog
                handled = false;
                return;
            end
            parentText = hit(1).Parent.Text;
            switch parentText
                case 'GRACE TWSA'
                    app.addDatasetDialog('grace');
                case 'Previous_TWSA'
                    app.addDatasetDialog('reconstruction');
                case 'Precipitation'
                    app.addDatasetDialog('precipitation');
                case 'Groundwater'
                    app.addWellFileDialog();
                otherwise
                    app.addDatasetDialog('reconstruction');
            end
        end

        function addDatasetDialog(app, group)
            % Registers a NetCDF file in config/user_datasets.json, so it is
            % loaded with the other datasets from now on. The variable and
            % the units are proposed from the file's metadata and confirmed
            % by the user before the entry is saved.
            [fn, fp] = uigetfile({'*.nc;*.nc4', 'NetCDF (*.nc, *.nc4)'}, sprintf('NetCDF file to add to %s', group));
            figure(app.UIFigure);
            if isequal(fn, 0)
                return;
            end
            file = fullfile(fp, fn);
            [~, base] = fileparts(fn);
            e = struct('id', ['USER_' matlab.lang.makeValidName(base)], 'label', base, 'group', group, ...
                'node', matlab.lang.makeValidName(base), 'prop', '', 'file', file, 'patterns', {{}}, ...
                'var', '', 'lat', '', 'lon', '', 'time', '', 'units', '', 'unitsOverride', '', ...
                'applyGain', false, 'load', true, 'reference', base, 'quantity', app.quantityOf(group), ...
                'note', 'Added from the app (Provide_data); variable and units confirmed in the metadata dialog.');
            e = app.confirmDatasetDialog(e, true);
            if isempty(e)
                return;
            end
            try
                tws.addUserEntry('datasets', e);
            catch ME
                uialert(app.UIFigure, ME.message, 'Add dataset', 'Icon', 'error');
                return;
            end
            msg = sprintf('%s was added to config/user_datasets.json.', e.label);
            if ~isempty(app.SelectedRegionPolygon) && ~isempty(app.LoadReport)
                R = tws.registry(true);
                ee = R.datasets(strcmp({R.datasets.id}, e.id));
                [d, t, la, lo, mn] = app.loadEntry(ee, app.SelectedRegionPolygon);
                app.Extra.(matlab.lang.makeValidName(ee.id)) = struct('id', ee.id, 'label', ee.label, ...
                    'group', ee.group, 'node', ee.node, 'Data', d, 'Time', t, 'Lat', la, 'Lon', lo, 'MN', mn);
                app.syncExtraNodes();
                app.updateSliderRange();
                msg = sprintf('%s It was read for %s: %s', msg, app.SelectedRegionName, app.LoadReport(end).msg);
            end
            uialert(app.UIFigure, msg, 'Add dataset', 'Icon', 'success');
        end

        function q = quantityOf(~, groupOrEntry)
            % Physical quantity expected for a dataset group (used to pick
            % the variable and to check its units).
            if isstruct(groupOrEntry)
                if isfield(groupOrEntry, 'quantity') && ~isempty(groupOrEntry.quantity)
                    q = char(groupOrEntry.quantity);
                    return;
                end
                g = groupOrEntry.group;
            else
                g = groupOrEntry;
            end
            switch lower(char(g))
                case {'grace', 'reconstruction', 'this_study', 'previous_twsa', 'tws'}
                    q = 'tws';
                case 'precipitation'
                    q = 'precipitation';
                otherwise
                    q = '';
            end
        end

        function e = confirmDatasetDialog(app, e, isNew)
            % Shows the file's variables with their metadata, the variable
            % TWS100 identified and how its units would be converted, and
            % lets the user confirm or change both. Returns the updated
            % registry entry, or [] if cancelled. Nothing is guessed: if the
            % units are missing or not recognised, the user must pick them.
            file = char(e.file);
            if ~isfile(file)
                file = char(tws.resolveDataset(e, app.DataRootOverride));
            end
            try
                M = tws.ncInspect(file);
            catch ME
                uialert(app.UIFigure, sprintf('Could not read the metadata of %s:\n%s', file, ME.message), ...
                    'Dataset metadata', 'Icon', 'error');
                e = [];
                return;
            end
            q = app.quantityOf(e);
            [vBest, conf, C] = tws.identifyVariable(M, q);
            if ~isempty(e.var) && any(M.vars.Name == string(e.var))
                vBest = char(e.var); conf = 'set in the dataset list';
            end
            C = app.theme();
            d = uifigure('Name', 'Dataset metadata', 'Position', [180 120 980 600], 'WindowStyle', 'modal', 'Color', C.bg);
            g = uigridlayout(d, [7 4], 'RowHeight', {44, '1x', 22, 26, 26, 48, 34}, 'ColumnWidth', {150, '1x', 150, '1x'}, ...
                'Padding', [14 12 14 12], 'RowSpacing', 6);
            hdr = uilabel(g, 'Text', sprintf('%s\n%s, %.1f MB; lat "%s", lon "%s", time "%s" (%s); %s', file, M.format, M.sizeMB, ...
                M.lat, M.lon, M.time, M.timeUnits, timeText(M)), 'FontName', C.font, 'FontSize', 11, 'WordWrap', 'on');
            hdr.Layout.Row = 1; hdr.Layout.Column = [1 4];
            V = M.vars(:, {'Name', 'Dimensions', 'Size', 'Datatype', 'Units', 'LongName', 'StandardName', 'FillValue', 'ScaleFactor', 'AddOffset', 'Role'});
            t = uitable(g, 'Data', V, 'ColumnWidth', {130, 120, 100, 60, 90, 'auto', 120, 70, 60, 60, 120}, 'FontName', C.font);
            t.Layout.Row = 2; t.Layout.Column = [1 4];
            dataVars = cellstr(M.vars.Name(startsWith(M.vars.Role, ["data", "field"])));
            if isempty(dataVars), dataVars = cellstr(M.vars.Name); end
            if isempty(vBest), vBest = dataVars{1}; end
            info = uilabel(g, 'Text', '', 'FontName', C.font, 'FontSize', 11, 'FontWeight', 'bold');
            info.Layout.Row = 3; info.Layout.Column = [1 4];
            l = uilabel(g, 'Text', 'Variable', 'FontName', C.font); l.Layout.Row = 4; l.Layout.Column = 1;
            ddV = uidropdown(g, 'Items', dataVars, 'Value', vBest, 'FontName', C.font);
            ddV.Layout.Row = 4; ddV.Layout.Column = 2;
            l = uilabel(g, 'Text', 'Quantity', 'FontName', C.font); l.Layout.Row = 4; l.Layout.Column = 3;
            qItems = {'tws', 'precipitation', 'soil_moisture', 'swe', 'runoff', 'evapotranspiration', 'temperature', 'other'};
            if isempty(q), q = 'other'; end
            ddQ = uidropdown(g, 'Items', qItems, 'Value', q, 'FontName', C.font);
            ddQ.Layout.Row = 4; ddQ.Layout.Column = 4;
            l = uilabel(g, 'Text', 'Units to use', 'FontName', C.font); l.Layout.Row = 5; l.Layout.Column = 1;
            uItems = {'(as in file)', 'mm', 'cm', 'm', 'kg m-2', 'mm/month', 'mm/day', 'kg m-2 s-1', 'K', 'degC'};
            ddU = uidropdown(g, 'Items', uItems, 'Value', '(as in file)', 'FontName', C.font);
            if ~isempty(e.unitsOverride) && any(strcmp(uItems, e.unitsOverride)), ddU.Value = e.unitsOverride; end
            ddU.Layout.Row = 5; ddU.Layout.Column = 2;
            if isNew
                l = uilabel(g, 'Text', 'Short name (tree)', 'FontName', C.font); l.Layout.Row = 5; l.Layout.Column = 3;
                edN = uieditfield(g, 'text', 'Value', e.node, 'FontName', C.font);
                edN.Layout.Row = 5; edN.Layout.Column = 4;
            end
            note = uilabel(g, 'Text', '', 'FontName', C.font, 'FontSize', 11, 'WordWrap', 'on');
            note.Layout.Row = 6; note.Layout.Column = [1 4];
            bOK = uibutton(g, 'push', 'Text', 'Use this variable and units', 'FontName', C.font);
            app.styleButton(bOK, 'go');
            bOK.Layout.Row = 7; bOK.Layout.Column = [3 4];
            bX = uibutton(g, 'push', 'Text', 'Cancel', 'FontName', C.font, 'ButtonPushedFcn', @(~, ~) delete(d));
            app.styleButton(bX, 'plain');
            bX.Layout.Row = 7; bX.Layout.Column = 2;
            ok = false;
            ddV.ValueChangedFcn = @(~, ~) refreshNote();
            ddQ.ValueChangedFcn = @(~, ~) refreshNote();
            ddU.ValueChangedFcn = @(~, ~) refreshNote();
            bOK.ButtonPushedFcn = @(~, ~) accept();
            refreshNote();
            info.Text = sprintf('Identified variable for "%s": %s (%s).', q, vBest, conf);
            uiwait(d);
            if ~ok
                e = [];
            end

            function refreshNote()
                k = find(M.vars.Name == string(ddV.Value), 1);
                fu = char(M.vars.Units(k));
                u = fu;
                if ~strcmp(ddU.Value, '(as in file)'), u = ddU.Value; end
                qq = ddQ.Value; if strcmp(qq, 'other'), qq = ''; end
                U = tws.unitInfo(u, qq);
                txt = sprintf('Units in file: "%s". Interpretation: %s.', fu, U.note);
                if U.ok
                    bOK.Enable = 'on';
                    note.FontColor = [0 0.4 0];
                else
                    bOK.Enable = 'off';
                    note.FontColor = [0.75 0 0];
                    txt = [txt ' Choose the units this variable is stored in.'];
                end
                if ~isempty(M.vars.LongName(k)) && strlength(M.vars.LongName(k)) > 0
                    txt = sprintf('%s  long_name: %s.', txt, M.vars.LongName(k));
                end
                note.Text = txt;
            end

            function accept()
                e.var = ddV.Value;
                e.lat = M.lat; e.lon = M.lon; e.time = M.time;
                qq = ddQ.Value; if strcmp(qq, 'other'), qq = ''; end
                e.quantity = qq;
                if ~strcmp(ddU.Value, '(as in file)')
                    e.unitsOverride = ddU.Value;
                end
                if isNew
                    e.node = matlab.lang.makeValidName(edN.Value);
                    e.id = ['USER_' e.node];
                    e.label = edN.Value;
                end
                ok = true;
                delete(d);
            end

            function s = timeText(M)
                if isnat(M.tStart)
                    s = 'time not decoded';
                else
                    s = sprintf('%s to %s, %d steps', string(M.tStart, 'MMM yyyy'), string(M.tEnd, 'MMM yyyy'), M.nTime);
                end
                if ~isempty(M.warnings)
                    s = sprintf('%s. Warnings: %s', s, strjoin(M.warnings, ' '));
                end
            end
        end

        function inspectFileDialog(app, file)
            % Metadata viewer for any NetCDF file, read with tws.ncInspect.
            % For each gridded variable it shows how TWS100 interprets the
            % units, and which variable it would pick for TWS and for
            % precipitation.
            if isempty(file)
                start = '';
                r = tws.dataRoots(app.DataRootOverride);
                if ~isempty(r), start = r{1}; end
                [fn, fp] = uigetfile({'*.nc;*.nc4', 'NetCDF (*.nc, *.nc4)'}, 'NetCDF file to inspect', start);
                figure(app.UIFigure);
                if isequal(fn, 0), return; end
                file = fullfile(fp, fn);
            end
            try
                M = tws.ncInspect(file);
            catch ME
                uialert(app.UIFigure, sprintf('Could not read %s:\n%s', file, ME.message), 'Inspect NetCDF', 'Icon', 'error');
                return;
            end
            C = app.theme();
            V = M.vars;
            interp = strings(height(V), 1);
            for k = 1:height(V)
                if startsWith(V.Role(k), ["data", "field"])
                    U = tws.unitInfo(V.Units(k), '');
                    interp(k) = U.note;
                end
            end
            T = [V(:, {'Name', 'Role', 'Dimensions', 'Size', 'Datatype', 'Units'}), table(interp, 'VariableNames', {'TWS100 units'}), ...
                V(:, {'LongName', 'StandardName', 'FillValue', 'MissingValue', 'ScaleFactor', 'AddOffset', 'Deflate', 'Chunking'})];
            [vt, ct] = tws.identifyVariable(M, 'tws');
            [vp, cp] = tws.identifyVariable(M, 'precipitation');
            f = uifigure('Name', ['Inspect NetCDF: ' char(M.file)], 'Position', [120 100 1180 620], 'Color', C.bg);
            g = uigridlayout(f, [3 1], 'RowHeight', {78, '1x', 48}, 'Padding', [12 10 12 10]);
            if isnat(M.tStart), tt = 'time not decoded'; else, tt = sprintf('%s to %s (%d steps, %s)', ...
                    string(M.tStart, 'MMM yyyy'), string(M.tEnd, 'MMM yyyy'), M.nTime, M.timeUnits); end
            head = sprintf(['%s\nFormat %s, %.1f MB, %d variables. Coordinates: lat "%s" (%g..%g), lon "%s" (%g..%g), ' ...
                'grid %g x %g deg. Time "%s": %s.'], M.file, M.format, M.sizeMB, height(V), M.lat, M.latRange, ...
                M.lon, M.lonRange, M.step, M.time, tt);
            uilabel(g, 'Text', head, 'FontName', C.font, 'FontSize', 11, 'WordWrap', 'on');
            uitable(g, 'Data', T, 'FontName', C.font, 'ColumnWidth', {130, 120, 120, 100, 60, 90, 170, 'auto', 110, 70, 70, 60, 60, 50, 90});
            foot = sprintf('As TWS: %s (%s confidence).  As precipitation: %s (%s confidence).', ...
                orNone(vt), ct, orNone(vp), cp);
            if ~isempty(M.warnings)
                foot = sprintf('%s  Warnings: %s', foot, strjoin(M.warnings, ' '));
            end
            uilabel(g, 'Text', foot, 'FontName', C.font, 'FontSize', 11, 'WordWrap', 'on', 'FontColor', C.navy);
            function s = orNone(v)
                if isempty(v), s = 'none'; else, s = ['"' v '"']; end
            end
        end

        function confirmFromReport(app, k)
            % Opens the metadata dialog for load-report row K (a registry
            % dataset whose variable or units need confirming) and saves
            % the choice in config/user_datasets.json.
            r = app.LoadReport(k);
            R = tws.registry(true);
            i = find(strcmp({R.datasets.id}, r.id), 1);
            if isempty(i)
                uialert(app.UIFigure, 'This row is not a dataset from the dataset list.', 'Confirm', 'Icon', 'info');
                return;
            end
            e = R.datasets(i);
            if ~isfield(e, 'quantity') || isempty(e.quantity), e.quantity = app.quantityOf(e); end
            e2 = app.confirmDatasetDialog(e, false);
            if isempty(e2), return; end
            e2 = rmfield(e2, intersect(fieldnames(e2), {'user'}));
            tws.addUserEntry('datasets', e2);
            [d, t, la, lo, mn] = app.loadEntry(e2, app.SelectedRegionPolygon);
            if ~isempty(e2.prop)
                app.([e2.prop 'Data']) = d; app.([e2.prop 'Time']) = t; app.([e2.prop 'Lat']) = la;
                app.([e2.prop 'Lon']) = lo; app.([e2.prop 'MN']) = mn;
            else
                app.Extra.(matlab.lang.makeValidName(e2.id)) = struct('id', e2.id, 'label', e2.label, ...
                    'group', e2.group, 'node', e2.node, 'Data', d, 'Time', t, 'Lat', la, 'Lon', lo, 'MN', mn);
                app.syncExtraNodes();
            end
            app.setStatus(app.LoadReport(end).msg);
        end

        function addWellFileDialog(app)
            [fn, fp] = uigetfile({'*.xlsx;*.xls;*.csv', 'Well table (*.xlsx, *.csv)'}, ...
                'Well table with LAT, LON and POMRB/PREMON/MONSOON/POMKH_<year> columns');
            figure(app.UIFigure);
            if isequal(fn, 0)
                return;
            end
            [~, base] = fileparts(fn);
            e = struct('id', ['USER_' matlab.lang.makeValidName(base)], 'label', ['User wells: ' fn], ...
                'file', fullfile(fp, fn), 'patterns', {{}}, 'filter', '', 'default', false, ...
                'reference', 'User supplied', 'redistribution', '');
            tws.addUserEntry('wells', e);
            tws.registry(true);
            tws.wellSource(e.id);
            app.refreshWellList();
            uialert(app.UIFigure, sprintf('%s is now the well source. Press Load data to read it.', fn), ...
                'Add well table', 'Icon', 'success');
        end

        function selectRegionDialog(app)
            % Region from any boundary layer in config/datasets.json, or
            % from the user's own shapefile.
            R = tws.registry();
            B = R.boundaries;
            items = {};
            files = {};
            for k = 1:numel(B)
                p = tws.resolveDataset(B(k), app.DataRootOverride);
                if p ~= ""
                    items{end+1} = sprintf('%s: %s', B(k).type, B(k).label); %#ok<AGROW>
                    files{end+1} = k; %#ok<AGROW>
                end
            end
            items{end+1} = 'Your own shapefile...';
            choice = app.showListPickerDialog(items, 'Select region', 'Boundary layer:');
            if isempty(choice)
                return;
            end
            i = find(strcmp(items, choice), 1);
            if i == numel(items)
                [file, folder] = uigetfile({'*.shp', 'Shapefile (*.shp)'}, 'Select a shapefile');
                figure(app.UIFigure);
                if isequal(file, 0)
                    return;
                end
                app.RegionLayer = fullfile(folder, file);
                app.pickRegionFromShapefile(fullfile(folder, file), '', 'Region', 'Select feature');
                return;
            end
            b = B(files{i});
            app.RegionLayer = b.label;
            app.pickRegionFromShapefile(tws.resolveDataset(b, app.DataRootOverride), b.field, b.type, ...
                sprintf('Select %s', lower(b.type)));
        end

        function keepXTicks(app)
            % Remember the year ticks of the time axis. Plotting precipitation
            % on the right y-axis can reset the tick positions while keeping
            % the labels, which shifts the year labels (seen with ERA5).
            app.UI.XTicks = {app.UIAxes.XTick, app.UIAxes.XTickLabel};
        end

        function restoreXTicks(app)
            if isfield(app.UI, 'XTicks') && ~isempty(app.UI.XTicks{1})
                app.UIAxes.XTick = app.UI.XTicks{1};
                app.UIAxes.XTickLabel = app.UI.XTicks{2};
            end
        end

        function s = niceStep(~, raw)
            % Round a tick step to 1, 2 or 5 times a power of ten.
            if ~(raw > 0) || ~isfinite(raw)
                s = 1;
                return;
            end
            p = 10^floor(log10(raw));
            f = raw / p;
            if f <= 1, s = p; elseif f <= 2, s = 2*p; elseif f <= 5, s = 5*p; else, s = 10*p; end
        end

        % ================= v4: workflow state, guards, messages, error log =================

        function initLayout(app)
            % The interface is designed in App Designer (Design View). This
            % only connects the designed components to the names used by
            % the rest of the code, fills the lists that depend on the data
            % folder, and fits the window to the screen.
            f = app.UIFigure;
            try
                ss = get(groot, 'ScreenSize');
                W = max(1100, min(1560, round(ss(3) * 0.94)));
                H = max(700, min(940, round(ss(4) * 0.86)));
                f.Position = [max(1, round((ss(3) - W) / 2)), max(40, round((ss(4) - H) / 2)), W, H];
            catch
            end
            app.UI.Root = app.RootGrid;
            app.UI.Title = app.TitleLabel;
            app.UI.Subtitle = app.SubtitleLabel;
            app.UI.RegionLbl = app.RegionLabel;
            app.UI.Side = app.SideGrid;
            app.UI.RegionInfo = app.RegionInfoLabel;
            app.UI.DataFolderBtn = app.DataFolderButton;
            app.UI.CheckBtn = app.CheckDataButton;
            app.UI.Wells = app.WellsDropDown;
            app.UI.InspectBtn = app.InspectNetCDFButton;
            app.UI.DataLbl = app.DataInfoLabel;
            app.UI.Main = app.MainGrid;
            app.UI.PlotPanel = app.PlotPanel;
            app.UI.ProvideHint = app.ProvideHintLabel;
            app.UI.Trees = app.TreesGrid;
            app.UI.Steps = {app.Step1Heading, app.Step2Heading, app.Step3Heading, app.Step4Heading, app.Step5Heading};
            app.UI.StepText = {'1  REGION', '2  DATA', '3  VIEW', '4  ANALYSIS', '5  EXPORT'};
            app.OptsUI.Panel = app.SideGrid;
            app.OptsUI.Report = app.LoadReportButton;
            app.OptsUI.Mode = app.ValuesDropDown;
            app.OptsUI.Base = app.BaselineEditField;
            app.OptsUI.Mean = app.MeanRangeCheckBox;
            app.OptsUI.GWSrc = app.GWSAfromDropDown;
            app.OptsUI.Unc = app.UncertaintyCheckBox;
            app.OptsUI.RunUnc = app.RunGRACERECButton;
            app.OptsUI.Status = app.StatusLabel;
            app.refreshWellList();
            app.updateDataLabel();
            trees = {app.This_Study, app.RTWSA, app.TWSA, app.Precipitation, app.validation1, app.Trend, app.evalution_metrices};
            for k = 1:numel(trees)
                try
                    expand(trees{k}, 'all');
                catch
                end
            end
            app.MainAxesOriginalPosition = [];
            drawnow limitrate;
            app.layoutPlotPanel();
        end

        % ---------- workflow state ----------

        function tf = hasRegion(app)
            tf = ~isempty(app.SelectedRegionName) && ~isempty(app.SelectedRegionPolygon);
        end

        function tf = hasData(app)
            % Data count as loaded once a load finished for the region that
            % is selected now.
            tf = ~isempty(app.CurrentBasin) && ~isempty(app.LoadReport);
        end

        function tf = hasPlot(app)
            % True when the main axes show at least one plotted dataset.
            tf = false;
            if isempty(app.UIAxes) || ~isvalid(app.UIAxes)
                return;
            end
            tf = ~isempty(app.SelNames);
            if ~tf
                tf = ~isempty(findobj(app.UIAxes, 'Type', 'line', '-or', 'Type', 'image', '-or', 'Type', 'surface', ...
                    '-or', 'Type', 'patch', '-or', 'Type', 'contour', '-or', 'Type', 'scatter', '-or', 'Type', 'bar', ...
                    '-or', 'Type', 'area', '-or', 'Type', 'errorbar'));
            end
        end

        function n = nChecked(~, tree)
            % Number of checked leaf datasets in a checkbox tree.
            n = 0;
            c = tree.CheckedNodes;
            for k = 1:numel(c)
                if isempty(c(k).Children)
                    n = n + 1;
                end
            end
        end

        function tf = anySeriesChecked(app)
            trees = {app.This_Study, app.RTWSA, app.TWSA, app.Precipitation};
            tf = false;
            for k = 1:numel(trees)
                if app.nChecked(trees{k}) > 0
                    tf = true;
                    return;
                end
            end
        end

        function ok = checkPrerequisites(app, label, need)
            % Checks what an action needs before it runs. need is a cell
            % array of: 'region' (a region is selected), 'data' (data are
            % loaded for it), 'plot' (something is plotted), 'unc' (the
            % GRACE-REC method has been run). Tells the user the next step
            % when something is missing.
            ok = true;
            if any(strcmp(need, 'region')) || any(strcmp(need, 'data'))
                if ~app.hasRegion()
                    app.showMessage('warn', sprintf(['%s needs a region. Step 1: press "Select region..." and choose ' ...
                        'a river basin, sub-basin, country or your own shapefile.'], label), label);
                    ok = false;
                    return;
                end
            end
            if any(strcmp(need, 'data')) && ~app.hasData()
                app.showMessage('warn', sprintf(['%s needs loaded data. Step 2: press "Load data" to read the ' ...
                    'datasets for %s.'], label, app.SelectedRegionName), label);
                ok = false;
                return;
            end
            if any(strcmp(need, 'plot')) && ~app.hasPlot()
                if ~app.hasData()
                    nxt = 'Select a region and load data first (steps 1 and 2), then tick a dataset below the plot.';
                else
                    nxt = 'Tick at least one dataset in the panels below the plot (for example GRACE / GRACE-FO > JPL).';
                end
                app.showMessage('warn', sprintf('%s needs a plot. %s', label, nxt), label);
                ok = false;
                return;
            end
            if any(strcmp(need, 'unc')) && isempty(app.UncertaintyResult)
                app.showMessage('warn', sprintf('%s needs a GRACE-REC run. Step 4: press "Run GRACE-REC method" first.', label), label);
                ok = false;
            end
        end

        function ok = runAction(app, label, need, fcn)
            % Runs one user action. Checks its prerequisites, refuses to
            % start while a long task is running, catches any error, writes
            % the details to the log and explains the problem in plain
            % language. need: see checkPrerequisites; 'long' marks a task
            % that runs for a while (loading, reconstruction, GRACE-REC).
            ok = false;
            if app.Busy
                app.showMessage('warn', sprintf('%s is still running. Wait until it has finished, then try "%s" again.', ...
                    app.BusyLabel, label));
                return;
            end
            if ~app.checkPrerequisites(label, need)
                app.updateControlStates();
                return;
            end
            long = any(strcmp(need, 'long'));
            if long
                app.setBusy(label);
            end
            try
                fcn();
                ok = true;
            catch ME
                app.handleError(ME, label);
            end
            if long
                app.setBusy('');
            end
            app.updateControlStates();
        end

        function setBusy(app, label)
            % Marks a long task as running (label) or finished (''); the
            % actions that would interfere are disabled meanwhile.
            app.Busy = ~isempty(label);
            app.BusyLabel = label;
            if app.Busy
                app.setStatus(sprintf('%s is running...', label));
            end
            app.updateControlStates();
            drawnow limitrate;
        end

        function updateControlStates(app)
            % Enables each control only when what it needs is available,
            % and marks the workflow steps that are done.
            if ~isfield(app.UI, 'Steps') || isempty(app.UIFigure) || ~isvalid(app.UIFigure)
                return;
            end
            onoff = @(tf) matlab.lang.OnOffSwitchState(logical(tf));
            idle = ~app.Busy;
            region = app.hasRegion();
            data = app.hasData();
            plotted = app.hasPlot();
            app.SelectPolygonBasinCountryetcButton.Enable = onoff(idle);
            app.DataFolderButton.Enable = onoff(idle);
            app.CheckDataButton.Enable = onoff(idle);
            app.WellsDropDown.Enable = onoff(idle);
            app.InspectNetCDFButton.Enable = onoff(idle);
            app.LoadDataButton.Enable = onoff(idle && region);
            if region
                app.LoadDataButton.Tooltip = sprintf('Read every dataset in config/datasets.json for %s', app.SelectedRegionName);
            else
                app.LoadDataButton.Tooltip = 'Select a region first (step 1)';
            end
            app.LoadReportButton.Enable = onoff(~isempty(app.LoadReport));
            app.RunGRACERECButton.Enable = onoff(idle && data);
            app.ResultsButton.Enable = onoff(idle && ~isempty(app.SelectedRegionName));
            if data
                app.RunGRACERECButton.Tooltip = 'Calibrate GRACE-REC on the loaded data and build a 100-member ensemble';
            else
                app.RunGRACERECButton.Tooltip = 'Load data first (step 2)';
            end
            app.UncertaintyCheckBox.Enable = onoff(~isempty(app.UncertaintyResult));
            if isempty(app.UncertaintyResult)
                app.UncertaintyCheckBox.Tooltip = 'Available after "Run GRACE-REC method" (step 4)';
            else
                app.UncertaintyCheckBox.Tooltip = 'Show the ensemble band of the last run (Humphrey and Gudmundsson 2019, ESSD 11, 1153)';
            end
            app.ExportPlotButton.Enable = onoff(idle && plotted);
            if plotted
                app.ExportPlotButton.Tooltip = 'Save the current plot as PNG, JPG or PDF';
            else
                app.ExportPlotButton.Tooltip = 'Plot at least one dataset first';
            end
            done = [region, data, plotted, ~isempty(app.UncertaintyResult), false];
            current = find(~done(1:3), 1);
            C = app.theme();
            for k = 1:5
                h = app.UI.Steps{k};
                if done(k)
                    h.Text = [app.UI.StepText{k} '  ' char(10003)];
                    h.FontColor = C.accent2;
                elseif ~isempty(current) && k == current
                    h.Text = [app.UI.StepText{k} '  ' char(9664)];
                    h.FontColor = C.accent;
                else
                    h.Text = app.UI.StepText{k};
                    h.FontColor = C.navy;
                end
            end
        end

        function showNextStep(app)
            % Status line: what to do next, from the current state.
            if app.Busy
                return;
            end
            if ~app.hasRegion()
                app.showMessage('step', 'Step 1 of 3: press "Select region..." to choose a river basin, country or your own shapefile.');
            elseif ~app.hasData()
                app.showMessage('step', sprintf('Step 2 of 3: press "Load data" to read the datasets for %s.', app.SelectedRegionName));
            elseif ~app.hasPlot()
                app.showMessage('step', ['Step 3 of 3: tick datasets in the panels below the plot ' ...
                    '(for example GRACE / GRACE-FO > JPL).']);
            end
        end

        % ---------- messages and error log ----------

        function showMessage(app, kind, msg, dialogTitle)
            % One place for messages. kind: 'info', 'step', 'success',
            % 'warn' or 'error'. The status line always shows the message;
            % with a dialog title, warnings and errors also open a dialog.
            C = app.theme();
            switch kind
                case 'success'
                    col = C.accent2; pre = '';
                case 'warn'
                    col = [0.72 0.42 0.00]; pre = 'Note: ';
                case 'error'
                    col = [0.75 0.10 0.10]; pre = 'Problem: ';
                case 'step'
                    col = C.accent; pre = '';
                otherwise
                    col = C.muted; pre = '';
            end
            if isfield(app.OptsUI, 'Status') && isvalid(app.OptsUI.Status)
                app.OptsUI.Status.Text = [pre msg];
                app.OptsUI.Status.FontColor = col;
            end
            if any(strcmp(kind, {'warn', 'error'}))
                app.writeLog(upper(kind), msg);
            end
            if nargin >= 4 && ~isempty(dialogTitle) && ~isempty(app.UIFigure) && isvalid(app.UIFigure)
                icons = struct('info', 'info', 'step', 'info', 'success', 'success', 'warn', 'warning', 'error', 'error');
                uialert(app.UIFigure, msg, dialogTitle, 'Icon', icons.(kind));
            end
        end

        function f = logFile(~)
            % <app folder>/logs/TWS100_log.txt, or the MATLAB preferences
            % folder when the app folder is read-only.
            persistent file
            if ~isempty(file)
                f = file;
                return;
            end
            appDir = fileparts(which('TWS100'));
            if isdeployed
                appDir = tws.userRoot();
            end
            f = '';
            if ~isempty(appDir)
                d = fullfile(appDir, 'logs');
                if ~isfolder(d)
                    [ok, ~] = mkdir(d);
                else
                    ok = true;
                end
                if ok
                    f = fullfile(d, 'TWS100_log.txt');
                    fid = fopen(f, 'a');
                    if fid < 0
                        f = '';
                    else
                        fclose(fid);
                    end
                end
            end
            if isempty(f)
                f = fullfile(prefdir, 'TWS100_log.txt');
            end
            file = f;
        end

        function writeLog(app, level, msg)
            try
                fid = fopen(app.logFile(), 'a');
                if fid < 0
                    return;
                end
                fprintf(fid, '%s  %-7s %s\n', char(datetime('now', 'Format', 'yyyy-MM-dd HH:mm:ss')), level, msg);
                fclose(fid);
            catch
            end
        end

        function f = logError(app, ME, label)
            % Writes the full error report and the app state to the log.
            f = app.logFile();
            try
                fid = fopen(f, 'a');
                if fid < 0
                    return;
                end
                c = onCleanup(@() fclose(fid));
                fprintf(fid, '\n%s  ERROR   %s\n', char(datetime('now', 'Format', 'yyyy-MM-dd HH:mm:ss')), label);
                fprintf(fid, 'Region: %s | data loaded: %d | plot type: %s | time scale: %s | MATLAB %s\n', ...
                    char(string(app.SelectedRegionName)), app.hasData(), app.PlotTypeDropDown.Value, ...
                    app.TimescaleDropDown.Value, version);
                fprintf(fid, 'Checked: %s\n', strjoin(app.checkedNames(), ', '));
                fprintf(fid, '%s\n', getReport(ME, 'extended', 'hyperlinks', 'off'));
            catch
            end
        end

        function c = checkedNames(app)
            c = {};
            trees = {app.This_Study, app.RTWSA, app.TWSA, app.Precipitation, app.validation1, app.Trend, app.evalution_metrices};
            for k = 1:numel(trees)
                n = trees{k}.CheckedNodes;
                for j = 1:numel(n)
                    c{end+1} = n(j).Text; %#ok<AGROW>
                end
            end
        end

        function [msg, fix] = explainError(~, ME)
            % Plain-language reason and remedy for an error.
            raw = regexprep(ME.message, '<[^>]*>', '');
            raw = strtrim(strtok(raw, newline));
            id = ME.identifier;
            fix = 'Try again. If the problem repeats, send the log file to the TWS100 developers.';
            msg = raw;
            if startsWith(id, 'TWS:package')
                fix = 'Keep TWS100.mlapp in the project folder next to the src folder (download the whole repository).';
            elseif contains(id, 'nomem', 'IgnoreCase', true) || contains(raw, 'out of memory', 'IgnoreCase', true)
                msg = 'MATLAB ran out of memory.';
                fix = 'Choose a smaller region or a shorter period, or close other programs and try again.';
            elseif contains(raw, 'Limits must be') || contains(id, 'ylim') || contains(id, 'xlim')
                msg = 'The axis limits could not be set: the selected series have no valid values in this time window.';
                fix = 'Widen the time span with the slider, or tick another dataset.';
            elseif startsWith(id, 'MATLAB:imagesci:netcdf') || contains(raw, 'NetCDF', 'IgnoreCase', true)
                msg = sprintf('A NetCDF file could not be read (%s).', raw);
                fix = 'Use "Inspect NetCDF..." (step 2) to check the variables, dimensions and units of the file.';
            elseif contains(id, 'shaperead') || contains(raw, 'shapefile', 'IgnoreCase', true)
                msg = sprintf('The shapefile could not be read (%s).', raw);
                fix = 'Keep the .shp, .shx and .dbf files of the shapefile together in one folder.';
            elseif contains(raw, 'not found', 'IgnoreCase', true) || contains(raw, 'does not exist', 'IgnoreCase', true) ...
                    || contains(raw, 'Unable to find', 'IgnoreCase', true) || contains(raw, 'could not be found', 'IgnoreCase', true) ...
                    || contains(raw, 'No such file', 'IgnoreCase', true) || strcmp(id, 'MATLAB:load:couldNotReadFile')
                msg = sprintf('A required file is missing (%s).', raw);
                fix = 'Set the data folder with "Data folder..." and use "Check data" (step 2) to list the missing files.';
            elseif strcmp(id, 'MATLAB:UndefinedFunction') || strcmp(id, 'MATLAB:license:checkouterror')
                msg = sprintf('A MATLAB function or toolbox is not available (%s).', raw);
                fix = 'Install the toolbox named in the README (Mapping, Statistics and Machine Learning, Deep Learning) and restart TWS100.';
            elseif any(strcmp(id, {'MATLAB:badsubscript', 'MATLAB:index:outOfBounds', 'MATLAB:dimagree', ...
                    'MATLAB:sizeDimensionsMustMatch', 'MATLAB:catenate:dimensionMismatch', 'MATLAB:subsassigndimmismatch'}))
                msg = 'The selected datasets do not overlap in time or space for this region and period.';
                fix = 'Open "Load report" (step 2) to see which datasets loaded and their periods, then choose datasets that overlap.';
            end
        end

        function handleError(app, ME, label)
            % Logs the error and tells the user what went wrong and what to
            % do, without a stack trace.
            f = app.logError(ME, label);
            if strcmp(ME.identifier, 'TWS:handled')
                % The message was already shown where the error occurred.
                app.showMessage('error', sprintf('%s did not finish. Details are in the log file.', label));
                return;
            end
            [msg, fix] = app.explainError(ME);
            app.showMessage('error', sprintf('%s did not finish: %s', label, msg));
            if ~isempty(app.UIFigure) && isvalid(app.UIFigure)
                uialert(app.UIFigure, sprintf('%s did not finish.\n\n%s\n\nWhat to do: %s\n\nDetails were written to the log file:\n%s', ...
                    label, msg, fix, f), label, 'Icon', 'error');
            end
        end

        function changed = discardStaleData(app)
            % A new region was selected after data were loaded: the data in
            % memory belong to the old region and are cleared, so they are
            % never plotted under the new region's name. changed: data were
            % cleared (the message says so).
            changed = false;
            if isempty(app.CurrentBasin) || isequal(app.LoadedPolygon, app.SelectedRegionPolygon)
                return;
            end
            changed = true;
            old = app.CurrentBasin;
            app.clearBasinData();
            app.LoadReport = [];
            app.LoadWarnings = {};
            app.UncertaintyResult = [];
            app.TairCache = [];
            app.CGWBDepthMean = [];
            app.LoadedPolygon = [];
            % 3.2 state of the old region: GWSA budget, trends, last result
            app.GWSABudget = [];
            app.GWSAStatus = '';
            app.StorageSets = struct();
            app.StoragePolygon = [];
            app.TrendResults = [];
            app.LastResult = [];
            if ~isempty(app.ResultsWin) && isfield(app.ResultsWin, 'fig') && isvalid(app.ResultsWin.fig)
                delete(app.ResultsWin.fig);
            end
            app.ResultsWin = [];
            if isfield(app.OptsUI, 'Unc') && isvalid(app.OptsUI.Unc)
                app.OptsUI.Unc.Value = false;
            end
            app.updateAllPlots();
            app.showMessage('step', sprintf(['Region changed from %s to %s; the data of %s were cleared. ' ...
                'Step 2: press "Load data".'], old, app.SelectedRegionName, old));
        end

        % ---------- guarded handlers of the tree panels ----------

        function onSeriesTreeChanged(app, tree)
            % Datasets ticked before loading are kept and plotted after the
            % load; nothing is drawn yet.
            if app.handleProvideData(tree)
                return;
            end
            if ~app.hasData()
                if isempty(tree.CheckedNodes)
                    app.showNextStep();
                elseif ~app.hasRegion()
                    app.showMessage('step', ['Your selection is kept. Step 1: press "Select region...", then ' ...
                        '"Load data"; the ticked datasets are plotted after loading.']);
                else
                    app.showMessage('step', sprintf(['Your selection is kept. Step 2: press "Load data" for %s; ' ...
                        'the ticked datasets are plotted after loading.'], app.SelectedRegionName));
                end
                return;
            end
            app.updateAllPlots();
            if app.hasPlot()
                app.showMessage('info', sprintf('%s: %s.', app.SelectedRegionName, app.plotSummary()));
            else
                app.showNextStep();
            end
        end

        function s = plotSummary(app)
            n = numel(app.SelNames);
            if n == 0
                s = sprintf('%s plot', lower(app.PlotTypeDropDown.Value));
            elseif n == 1
                s = sprintf('1 series plotted (%s)', app.SelNames{1});
            else
                s = sprintf('%d series plotted', n);
            end
        end

        function redraw(app)
            % Redraw after a change of view; tells the user the next step
            % when nothing can be drawn yet.
            app.updateAllPlots();
            if app.hasPlot()
                app.showMessage('info', sprintf('%s: %s, %s.', app.SelectedRegionName, app.plotSummary(), ...
                    lower(app.TimescaleDropDown.Value)));
            else
                app.showNextStep();
            end
        end

        function uncheckAll(~, tree)
            tree.CheckedNodes = [];
        end

        function updateAllPlots(app)
            % Redraws the main plot from the current selection. An error is
            % logged and explained; the axes are left empty, not half drawn.
            app.ensureOptionsPanel();
            if ~app.hasData()
                % Nothing is loaded yet: keep the ticked selection, show a
                % short instruction on empty axes and do not call the plot code.
                app.SelSeries = {};
                app.SelNames = {};
                try
                    cla(app.UIAxes, 'reset');
                    app.UIAxes.FontName = 'Times New Roman';
                    C = app.theme();
                    text(app.UIAxes, 0.5, 0.5, {'No data loaded yet.', 'Select a region and press Load data; the ticked datasets are plotted here.'}, ...
                        'Units', 'normalized', 'HorizontalAlignment', 'center', 'FontName', 'Times New Roman', ...
                        'FontSize', 12, 'Color', C.muted);
                    app.UIAxes.XTick = []; app.UIAxes.YTick = [];
                catch
                end
                app.updateControlStates();
                return;
            end
            try
                app.drawPlots();
                app.finishMainPlot();
            catch ME
                try
                    cla(app.UIAxes, 'reset');
                    title(app.UIAxes, 'The plot could not be drawn (see the message below the panels).');
                catch
                end
                app.handleError(ME, 'Drawing the plot');
            end
            app.updateControlStates();
        end

        function lim = validLimits(~, lim)
            % Axis limits that MATLAB accepts: finite and increasing.
            lim = double(lim(:)');
            if numel(lim) ~= 2 || any(~isfinite(lim))
                f = lim(isfinite(lim));
                if isempty(f)
                    lim = [0 1];
                    return;
                end
                lim = [min(f) max(f)];
            end
            if lim(2) <= lim(1)
                d = max(abs(lim(1)) * 0.05, 0.5);
                lim = [lim(1) - d, lim(1) + d];
            end
        end

        function doLoadData(app, event)
            % Reads every dataset for the selected region (Load data).
            % value = app.LoadDataButton.Value;
            % Get screen size [x y width height]
            % screenSize = get(0,'ScreenSize');
            %
            % % Design size (from your UIFigure in Design View)
            % designWidth = 1212;
            % designHeight = 764;
            %
            % % Compute scale factor relative to screen size
            % scale = min(screenSize(3)/designWidth, screenSize(4)/designHeight);
            %
            % % Apply new scaled size (use 85% of available screen for safety)
            % newWidth = round(designWidth * scale* 0.85);%* 0.85
            % newHeight = round(designHeight * scale* 0.85);
            %
            % % Update UIFigure size
            % app.UIFigure.Position = [50 50 newWidth newHeight];
            %
            % % Center the app
            % movegui(app.UIFigure, 'onscreen');


            % Set auto-resize behavior
            %app.UIFigure.AutoResizeChildren = 'on';

            % % Set normalized units for axes to make them responsive
            % app.UIAxes.Units = 'normalized';
            % app.UIAxes.Position = [0.1 0.25 0.85 0.75]; % Adjust as needed
            % This function loads all required datasets into the app properties
            % Ensure to set the correct paths and variable names for each dataset
            % Path settings (update these paths as needed)
            try
                pathsShp = app.getGlobalDataPaths();
                shapefilePath = pathsShp.BasinShp;

                % Load the basin shapefile only if no region shapefile is
                % already held (pickRegionFromShapefile stores it).
                if isempty(app.Basins)
                    app.Basins = shaperead(char(shapefilePath));
                end

            catch ME
                warning(ME.identifier, 'Shapefile is not available at %s. Message: %s', ...
                    shapefilePath, ME.message);
            end
            % value = app.LoadDataButton.Value;
            % Load Data Button callback


            % Clear existing data first (except basin shapefile)
            app.clearBasinData();

            % Get the selected region (basin / country / custom shapefile feature)
            selectedBasin = app.SelectedRegionName;
            basinPolygon  = app.SelectedRegionPolygon;

            if isempty(selectedBasin) || isempty(basinPolygon)
                uialert(app.UIFigure, ...
                    'Choose a region first with "Select region..." (river basin, sub-basin, country or your own shapefile).', ...
                    'No Region Selected', 'Icon', 'warning');
                return;
            end

            app.LoadWarnings = {};
            app.LoadReport = [];
            app.TairCache = [];
            app.UncertaintyResult = [];
            app.CGWBDepthMean = [];

            % Create progress dialog
            d = uiprogressdlg(app.UIFigure, 'Title', 'Loading data', ...
                'Message', sprintf('Loading data for %s...', selectedBasin), 'Value', 0);

            try
                % ==================== ALL GRIDDED DATASETS ====================
                % One loop over config/datasets.json (plus user additions):
                % precipitation, GRACE, published reconstructions and This
                % Study. Each file is read for the region's bounding box,
                % clipped to the polygon and converted to mm. Missing files
                % and regions outside a dataset's domain are reported in the
                % load report; they do not stop the load.
                paths = app.getGlobalDataPaths();
                app.loadRegistryDatasets(basinPolygon, d);

                % Time axes for the plotting helpers come from the loaded,
                % clipped data, so they always match the data columns.
                app.IMD_datetime = app.IMDTime;
                app.JPL_datetime = app.JPLTWSTime;

                % ==================== GLDAS STORAGE COMPONENTS (Eq. 3) ====================
                d.Message = sprintf('Loading GLDAS-2.1 %s storage (soil moisture, snow, surface runoff) and computing GWSA...', app.storageSource());
                d.Value = 0.92;
                app.StorageSets = struct();
                app.StoragePolygon = basinPolygon;
                app.GWSABudget = [];
                app.TrendResults = [];
                app.LastResult = [];
                app.GLDAS_SMData = []; app.GLDAS_SWEData = []; app.GLDAS_SWSData = [];
                app.GLDAS_SMLat = []; app.GLDAS_SMLon = []; app.GLDAS_SMTime = []; app.GLDAS_datetime = [];
                okG = app.computeGWSABudget();
                app.addReport(struct('name', 'GWSA = TWSA - SMSA - SWEA - SWSA', 'var', 'GRACE TWSA; GLDAS-2.1 SM, SWE_inst, Qs_acc', ...
                    'units', 'mm', 'ok', okG, 'msg', app.GWSAStatus, 'status', app.ternary(okG, 'computed', 'not computed')));
                if ~okG
                    app.LoadWarnings{end+1} = app.GWSAStatus;
                end

                % ==================== CGWB DATA ====================
                d.Message = 'Loading groundwater wells...';
                d.Value = 0.97;
                try
                    app.loadCGWBWells(paths.CGWB, basinPolygon);
                    nW = size(app.CGWBAnomalies, 1);
                    wsrc = tws.wellSource();
                    st = 'loaded';
                    if nW == 0, st = 'no coverage'; end
                    app.addReport(struct('name', wsrc.label, 'file', string(paths.CGWB), 'var', 'depth to water', ...
                        'units', 'm bgl', 'ok', nW > 0, 'msg', sprintf('%s: %d wells in region', wsrc.label, nW), ...
                        'tStart', app.CGWBTime(1), 'tEnd', app.CGWBTime(end), 'nPoints', nW, 'status', st, 'id', wsrc.id));
                catch ME2
                    app.LoadWarnings{end+1} = sprintf('CGWB wells: %s', ME2.message);
                    app.addReport(struct('name', 'Groundwater wells', 'file', string(paths.CGWB), 'ok', false, ...
                        'msg', sprintf('Groundwater wells: %s', ME2.message), 'status', 'missing file'));
                    app.CGWBData = [];
                    app.CGWBAnomalies = [];
                    app.CGWBAvg = [];
                    app.CGWBLat = [];
                    app.CGWBLon = [];
                    app.CGWBTime = [];
                end

                % ==================== CLEANUP AND FINALIZATION ====================
                close(d); % Close progress dialog
                % Force garbage collection
                pause(0.1);
                % Store selected basin name for reference
                app.CurrentBasin = selectedBasin;
                app.LoadedPolygon = basinPolygon;

                % Enable analysis buttons if needed
                if ~isempty(app.IMDData)
                    % Enable other buttons in your GUI
                    % app.AnalysisButton.Enable = 'on';
                    % app.PlotButton.Enable = 'on';
                end

                app.updateSliderRange();
                app.setRegionLabel();
                if app.anySeriesChecked()
                    app.updateAllPlots();
                end
                app.showLoadSummary(selectedBasin);

            catch ME
                % Close progress dialog if it exists
                if exist('d', 'var') && isvalid(d)
                    close(d);
                end

                app.handleError(ME, 'Load data');

                % Clear any partially loaded data
                app.clearBasinData();
            end


        end

        function doExportPlot(app, event)
            % Saves the main plot to a file (Export plot).
            % Get the button value (useful if it's a toggle button)
            value = app.ExportPlotButton.Value;

            % Only export if button is "pressed" (true)
            if value
                % Ask user where to save the plot
                if isempty(app.ExportRequest)
                    [file, path] = uiputfile({'*.png'; '*.jpg'; '*.pdf'}, 'Save Plot As', app.defaultExportName());
                else
                    [path, file, ext] = fileparts(app.ExportRequest{1});
                    file = [file ext];
                end

                % Check if user canceled
                if isequal(file,0) || isequal(path,0)
                    % Reset button value if canceled
                    app.ExportPlotButton.Value = false;
                    return;
                end

                % Full path to save
                filename = fullfile(path, file);

                % ========= Ask user for figure size =========
                prompt = {'Enter figure width (inches):','Enter figure height (inches):'};
                dlgtitle = 'Figure Size';
                dims = [1 35];
                definput = {'6','4'};  % default size
                if isempty(app.ExportRequest)
                    answer = inputdlg(prompt, dlgtitle, dims, definput);
                else
                    answer = {num2str(app.ExportRequest{2}), num2str(app.ExportRequest{3})};
                end

                % If user cancels input dialog
                if isempty(answer)
                    app.ExportPlotButton.Value = false;
                    return;
                end

                % Convert input to numeric
                widthInches  = str2double(answer{1});
                heightInches = str2double(answer{2});

                if isnan(widthInches) || isnan(heightInches) || widthInches<=0 || heightInches<=0
                    uialert(app.UIFigure, "Invalid figure size entered.", 'Input Error', 'Icon', 'error');
                    app.ExportPlotButton.Value = false;
                    return;
                end

                % ========= Figure export with DPI fallback =========
                % Get the figure containing the UIAxes
                fig = ancestor(app.UIAxes, 'figure');

                % Store original figure settings
                originalUnits = fig.PaperUnits;
                originalPos = fig.PaperPosition;

                % Set units to inches and adjust figure size
                fig.PaperUnits = 'inches';
                fig.PaperPosition = [0 0 widthInches heightInches];

                % DPI fallback list
                dpiList = [600, 300, 150];
                success = false;
                lastError = '';

                for dpi = dpiList
                    try
                        exportgraphics(app.exportTarget(), filename, 'Resolution', dpi, 'BackgroundColor', 'white');
                        success = true;
                        break; % stop trying if successful
                    catch ME
                        lastError = ME.message;
                        % Try the next DPI
                    end
                end

                if success
                    uialert(app.UIFigure, ...
                        sprintf("Plot saved successfully!\nSize: %.1f x %.1f in @ %d DPI", ...
                        widthInches, heightInches, dpi), ...
                        'Success', 'Icon', 'success');
                else
                    uialert(app.UIFigure, ...
                        sprintf("Failed to export plot at all tested resolutions.\nLast error:\n%s", lastError), ...
                        "Export Error");
                end

                % Restore original figure settings
                fig.PaperUnits = originalUnits;
                fig.PaperPosition = originalPos;

                % Reset the button value after saving
                app.ExportPlotButton.Value = false;
            end


        end


        function doEvaluation(app, event)
            % Evaluation metrics and sensitivity analysis.
            % Only run evaluation metrics if sensitivity analysis is NOT checked
            if ~any(app.evalution_metrices.CheckedNodes == app.SensitivityAnalysisNode)
                % --- Get selected evaluation metrics ---
                checkedNodes = app.evalution_metrices.CheckedNodes;

                % Remove previous evaluation metric annotations
                allText = findobj(app.UIAxes, 'Type', 'text');
                for i = 1:length(allText)
                    if contains(allText(i).String, 'CC:') || contains(allText(i).String, 'NSE:') || ...
                            contains(allText(i).String, 'RMSE:') || contains(allText(i).String, 'Evaluation:')
                        delete(allText(i));
                    end
                end

                % If no metrics are checked, exit silently
                if isempty(checkedNodes)
                    return;
                end

                % --- Get all line objects from the axes ---
                lineObjects = findobj(app.UIAxes, 'Type', 'line', '-and', 'LineStyle', '-');
                if isempty(lineObjects)
                    app.showMessage('warn', 'No time series lines found on the plot. Please plot some data first.', 'Info');
                    return;
                end

                % Check if we have at least 2 datasets
                if length(lineObjects) < 2
                    app.showMessage('warn', 'Evaluation metrics require at least 2 datasets for comparison. Please plot more datasets.', 'Info');
                    return;
                end

                % --- Let user choose reference dataset if more than 2 ---
                if length(lineObjects) > 2
                    datasetNames = {};
                    for i = 1:length(lineObjects)
                        name = lineObjects(i).DisplayName;
                        if isempty(name)
                            name = sprintf('Dataset %d', i);
                        end
                        datasetNames{end+1} = name;
                    end

                    [selection, ok] = listdlg('ListString', datasetNames, ...
                        'Name', 'Select Reference Dataset', ...
                        'PromptString', 'Choose the reference dataset (observed data):', ...
                        'SelectionMode', 'single', ...
                        'ListSize', [300 150]);

                    if ~ok
                        return;
                    end

                    referenceIdx = selection;
                    comparisonIndices = setdiff(1:length(lineObjects), referenceIdx);
                else
                    % With exactly 2 datasets, use first as reference
                    referenceIdx = 1;
                    comparisonIndices = 2;
                end

                hold(app.UIAxes, 'on');

                % --- Get the selected metrics ---
                selectedMetrics = {};
                for i = 1:length(checkedNodes)
                    if isempty(checkedNodes(i).Children)
                        metricName = lower(strtrim(checkedNodes(i).Text));
                        selectedMetrics{end+1} = metricName;
                    end
                end

                % --- Calculate metrics ---
                referenceLine = lineObjects(referenceIdx);
                referenceName = referenceLine.DisplayName;
                if isempty(referenceName)
                    referenceName = sprintf('Dataset %d', referenceIdx);
                end

                results = {};

                for i = 1:length(comparisonIndices)
                    compIdx = comparisonIndices(i);
                    compLine = lineObjects(compIdx);
                    compName = compLine.DisplayName;
                    if isempty(compName)
                        compName = sprintf('Dataset %d', compIdx);
                    end

                    % Get data
                    y_obs = referenceLine.YData;
                    y_sim = compLine.YData;

                    % Align data
                    [y_obs_aligned, y_sim_aligned] = alignData(app, referenceLine.XData, y_obs, compLine.XData, y_sim);

                    if length(y_obs_aligned) < 2
                        continue;
                    end

                    % Calculate metrics
                    metrics = struct();
                    for k = 1:length(selectedMetrics)
                        switch selectedMetrics{k}
                            case 'cc'
                                metrics.CC = calculateCorrelationCoefficient(app, y_obs_aligned, y_sim_aligned);
                            case 'nse'
                                metrics.NSE = calculateNSE(app, y_obs_aligned, y_sim_aligned);
                            case 'rmse'
                                metrics.RMSE = calculateRMSE(app, y_obs_aligned, y_sim_aligned);
                        end
                    end

                    results{end+1} = struct(...
                        'Reference', referenceName, ...
                        'Comparison', compName, ...
                        'Color', compLine.Color, ...
                        'Metrics', metrics, ...
                        'N', length(y_obs_aligned));
                end

                % --- Display results ---
                if ~isempty(results)
                    yRange = range(app.UIAxes.YLim);
                    xRange = range(app.UIAxes.XLim);
                    textX = min(app.UIAxes.XLim) + 0.02 * xRange;
                    textY = max(app.UIAxes.YLim) - 0.05 * yRange;

                    % Title with reference dataset
                    text(app.UIAxes, textX, textY, sprintf('Evaluation Metrics (Reference: %s):', referenceName), ...
                        'Color', 'k', 'FontSize', 12, 'FontWeight', 'bold', ...
                        'BackgroundColor', 'white', 'EdgeColor', 'k', ...
                        'Margin', 2, 'VerticalAlignment', 'bottom');

                    % Display each comparison result
                    for i = 1:length(results)
                        result = results{i};
                        textY = textY - 0.08 * yRange;

                        metricStr = sprintf('%s: ', result.Comparison);
                        metricParts = {};

                        if isfield(result.Metrics, 'CC')
                            metricParts{end+1} = sprintf('CC=%.3f', result.Metrics.CC);
                        end
                        if isfield(result.Metrics, 'NSE')
                            metricParts{end+1} = sprintf('NSE=%.3f', result.Metrics.NSE);
                        end
                        if isfield(result.Metrics, 'RMSE')
                            metricParts{end+1} = sprintf('RMSE=%.3f', result.Metrics.RMSE);
                        end

                        metricStr = [metricStr strjoin(metricParts, ', ')];
                        metricStr = [metricStr sprintf(' (n=%d)', result.N)];

                        text(app.UIAxes, textX, textY, metricStr, ...
                            'Color', result.Color, 'FontSize', 10, 'FontWeight', 'bold', ...
                            'BackgroundColor', 'white', 'EdgeColor', result.Color, ...
                            'Margin', 2, 'VerticalAlignment', 'bottom');
                    end
                end
                hold(app.UIAxes, 'off');
            end
            if any(app.evalution_metrices.CheckedNodes == app.SensitivityAnalysisNode)
                % Reads saved SHAP and permutation results of the region (MAT,
                % or older XLSX/CSV tables) and plots them by method.
                app.openSavedResults('sensitivity');
            end
        end

        function doValidation(app, event)
            % Validation against in-situ wells and GRACE groundwater.
            if app.handleProvideData(app.validation1)
                return;
            end
            app.updateAllPlots();
            % if ~ismember(app.SensitivityAnalysisNode, app.validation1.CheckedNodes)
            % --- Step 1: Get checked nodes ---
            checkedNodes = app.validation1.CheckedNodes;
            if isempty(checkedNodes)
                checkedTexts = {};
            elseif isa(checkedNodes, 'matlab.ui.container.TreeNode')
                checkedTexts = {checkedNodes.Text};
            elseif iscell(checkedNodes)
                checkedTexts = cellfun(@(n) n.Text, checkedNodes, 'UniformOutput', false);
            else
                checkedTexts = {};
            end

            % --- Step 2: Handle dynamic axes based on checked state ---
            if isempty(checkedTexts)  % Nothing selected - remove dynamic axes
                validation1Clicked(app);
            else  % Something selected - create/show dynamic axes
                createDynamicAxes(app);
                plotOnDynamicAxes(app, checkedTexts);
            end

            if ~isempty(app.checkedTrendMethods())
                app.doTrend([]);
            end
            app.styleAxes(app.UIAxes);
            app.styleAxes(app.DynamicAxes);
            drawnow;
        end

        function doThisStudy(app, event)
            % This Study tree: plots the ticked series; "Reconstruction" starts a new reconstruction.
            if any(app.This_Study.CheckedNodes == app.ReconstructionNode) && ~app.hasData()
                c = app.This_Study.CheckedNodes;
                % untick Reconstruction (and a parent node that would tick it again)
                keep = c(arrayfun(@(n) n ~= app.ReconstructionNode && ~isequal(n, app.ReconstructionNode.Parent), c));
                if isempty(keep)
                    keep = [];
                end
                app.This_Study.CheckedNodes = keep;
                app.checkPrerequisites('Reconstruction', {'data'});
                return;
            end
            app.onSeriesTreeChanged(app.This_Study);
            if any(app.This_Study.CheckedNodes == app.ReconstructionNode)
                app.setBusy('Reconstruction');
                busy = onCleanup(@() app.setBusy(''));
                disp('Reconstruction tab is selected.');


                choice = questdlg({sprintf('Region: %s', app.SelectedRegionName), '', ...
                    'Basin average: one model for the area-weighted mean series of the region.', ...
                    'All points: one model per GRACE grid point; the spatial dimension is kept.'}, ...
                    'Reconstruction mode', 'Basin average', 'All points', 'Cancel', 'Basin average');
                if isempty(choice) || strcmp(choice, 'Cancel')
                    return;
                end
                choice2 = app.showListPickerDialog({'RF', 'ANN', 'LSTM', 'BiLSTM'}, ...
                    'Reconstruction Method', 'Select reconstruction method:');
                if isempty(choice2)
                    return;
                end
                switch choice
                    case 'Basin average'
                        app.reconstructTWSWithMethod('basin_average', choice2);
                    case 'All points'
                        app.reconstructTWSWithMethod('all_points', choice2);
                end
            end
        end

        function drawPlots(app)
            % Draws the main plot from the current selection (called through updateAllPlots).
            % % Get dropdown selection
            screenSize = get(0,'ScreenSize');

            % Design size (from your UIFigure in Design View)
            designWidth = 1212;
            designHeight = 764;

            % Compute scale factor relative to screen size
            scale = app.plotFontScale();   % was screen size / design size
            %
            % % Apply new scaled size (use 85% of available screen for safety)
            % newWidth = round(designWidth * scale* 0.85);% * 0.85
            % newHeight = round(designHeight * scale* 0.85);
            %
            % % Update UIFigure size
            % app.UIFigure.Position = [50 50 newWidth newHeight];
            app.ensureOptionsPanel();
            app.SelSeries = {};
            app.SelNames = {};
            cla(app.UIAxes, 'reset');
            legendItems = {};
            plotType = app.PlotTypeDropDown.Value;  % 'Temporal' or 'Spatial'


            switch plotType

                case 'Temporal'
                    % ===== Temporal Plot =====

                    timescales = app.TimescaleDropDown.Value;
                    switch timescales
                        %case 'Daily'
                        case 'Monthly'
                            cla(app.UIAxes, 'reset');
                            hold(app.UIAxes,'on'); % clear axes before plotting anything
                            % Define the starting and ending dates for the slider scale
                            startDate = datetime(1901, 1, 1); % Start date (01-1901)
                            endDate = app.DataEndDate;  % End date (12-2025)
                            % Generate all months between the start and end dates
                            allTimeDates = startDate:calmonths(1):endDate;
                            % Get selected time range from slider
                            sIdx = round(app.TimeSpan19012025Slider.Value(1));
                            eIdx = round(app.TimeSpan19012025Slider.Value(2));
                            sIdx = max(sIdx,1);
                            eIdx = min(eIdx, numel(allTimeDates));
                            selectedTimeRange = allTimeDates(sIdx:eIdx);
                            x = sIdx:eIdx;
                            % Get start & end years of current visible time range
                            tStart = year(selectedTimeRange(1));
                            tEnd   = year(selectedTimeRange(end));
                            xlim(app.UIAxes, app.validLimits([sIdx eIdx]));
                            % Calculate total span in years
                            spanYears = tEnd - tStart;

                            % Choose a step size dynamically (prevent overlap)
                            if spanYears > 40
                                step = 10;   % e.g., large range → coarser ticks
                            elseif spanYears > 20
                                step = 5;
                            elseif spanYears > 10
                                step = 2;
                            else
                                step = 1;    % short range → finer ticks
                            end

                            % Define ticks
                            tickYears = tStart:step:tEnd;

                            % % Axis ticks every 2 years
                            % tickYears = year(selectedTimeRange(1)) : 2 : year(selectedTimeRange(end));
                            xt = datetime(tickYears, 1, 1);
                            % Convert datetime to indices relative to allTimeDates
                            [~, idxTicks] = ismember(xt, allTimeDates);
                            % Apply ticks and labels
                            app.UIAxes.XTick = idxTicks;
                            app.UIAxes.XTickLabel = cellstr(datestr(xt, 'yyyy'));
                            app.keepXTicks();
                            % Set axis limits (numeric)
                            xlim(app.UIAxes, app.validLimits([sIdx eIdx]));
                            timescales = app.TimescaleDropDown.Value;
                            legendItems = {};

                            %% ==================== RECONSTRUCTED TREE ====================
                            selectedNodes = app.RTWSA.CheckedNodes;
                            % Colors for different reconstructions (normalized keys)
                            colors = struct('hg19', [0.0 0.60 0.50], ...   % teal
                                'p25',[0.95 0.60 0.20], ...  % golden orange
                                'l21',       [0.35 0.70 0.90], ...  % light blue
                                'd23',     [0.90 0.10 0.15], ...  % red
                                'm25',   [0.60 0.40 0.20]);     % brown

                            for i = 1:numel(selectedNodes)
                                % Skip parent nodes
                                if ~isempty(selectedNodes(i).Children), continue; end

                                rawName = strtrim(selectedNodes(i).Text); % clean up
                                nodeKey = lower(rawName); % normalize to lowercase

                                REC = [];
                                switch nodeKey
                                    %% HUMPHREY (6 datasets)
                                    case 'hg19'
                                        Hp_REC = NaN(6,app.NMonths);
                                        Hp_REC(1,[app.Hp_GERECMN]) = app.weightedBasinMean(app.Hp_GERECData, app.Hp_GERECLat);
                                        Hp_REC(2,[app.Hp_GGRECMN]) = app.weightedBasinMean(app.Hp_GGRECData, app.Hp_GGRECLat);
                                        Hp_REC(3,[app.Hp_GMRECMN]) = app.weightedBasinMean(app.Hp_GMRECData, app.Hp_GMRECLat);
                                        Hp_REC(4,[app.Hp_JERECMN]) = app.weightedBasinMean(app.Hp_JERECData, app.Hp_JERECLat);
                                        Hp_REC(5,[app.Hp_JGRECMN]) = app.weightedBasinMean(app.Hp_JGRECData, app.Hp_JGRECLat);
                                        Hp_REC(6,[app.Hp_JMRECMN]) = app.weightedBasinMean(app.Hp_JMRECData, app.Hp_JMRECLat);

                                        REC = [
                                            min(Hp_REC, [], 1,'omitnan');
                                            max(Hp_REC, [], 1,'omitnan');
                                            mean(Hp_REC, 1,'omitnan')
                                            ];

                                        %% PALAZZOLI (4 datasets)
                                    case 'p25'
                                        Pl_REC = NaN(4,app.NMonths);
                                        Pl_REC(1,[app.PalazzoliLSTMMN])        = app.weightedBasinMean(app.PalazzoliLSTMData, app.PalazzoliLSTMLat);
                                        Pl_REC(2,[app.PalazzoliLSTMnoLCSIFMN]) = app.weightedBasinMean(app.PalazzoliLSTMnoLCSIFData, app.PalazzoliLSTMnoLCSIFLat);
                                        Pl_REC(3,[app.PalazzoliBiLSTMMN])      = app.weightedBasinMean(app.PalazzoliBiLSTMData, app.PalazzoliBiLSTMLat);
                                        Pl_REC(4,[app.PalazzoliBiLSTMnoLCSIFMN]) = app.weightedBasinMean(app.PalazzoliBiLSTMnoLCSIFData, app.PalazzoliBiLSTMnoLCSIFLat);

                                        REC = [
                                            min(Pl_REC, [], 1,'omitnan');
                                            max(Pl_REC, [], 1,'omitnan');
                                            mean(Pl_REC, 1,'omitnan')
                                            ];

                                        %% LI (single)
                                    case 'l21'
                                        Li_BA = app.weightedBasinMean(app.LiRECData, app.LiRECLat);
                                        Li_REC = NaN(1,app.NMonths);
                                        Li_REC(1,[app.LiRECMN]) = Li_BA;
                                        REC = repmat(Li_REC,3,1);

                                        %% DENG (single)
                                    case 'd23'
                                        Deng_BA = app.weightedBasinMean(app.DengRECData, app.DengRECLat);
                                        Deng_REC = NaN(1,app.NMonths);
                                        Deng_REC(1,[app.DengRECMN]) = Deng_BA;
                                        REC = repmat(Deng_REC,3,1);

                                        %% MANDAL (single)
                                    case 'm25'
                                        Mandal_BA = app.weightedBasinMean(app.MandalRECData, app.MandalRECLat);
                                        Mandal_REC = NaN(1,app.NMonths);
                                        Mandal_REC(1,[app.MandalRECMN]) = Mandal_BA;
                                        REC = repmat(Mandal_REC,3,1);
                                end

                                if isempty(REC)
                                    REC = app.extraREC(rawName, 'Monthly', [], [], []);
                                    if ~isempty(REC) && isvarname(nodeKey) && ~isfield(colors, nodeKey), colors.(nodeKey) = app.extraColor(rawName); end
                                end
                                if isempty(REC), continue; end
                                REC = app.prepSeries(REC, rawName);
                                % Pick color safely
                                if isfield(colors,nodeKey)
                                    c = colors.(nodeKey);
                                else
                                    c = [0.5 0.5 0.5];
                                end

                                % Fill band (flat since single dataset)
                                hold(app.UIAxes, 'on');  % Hold once at the beginning

                                if strcmp(nodeKey, 'hg19') || strcmp(nodeKey, 'p25')
                                    % Plot filled area
                                    fill(app.UIAxes, [x fliplr(x)], [REC(2, x) fliplr(REC(1, x))],c, 'FaceAlpha', 0.2, 'EdgeColor', 'none','DisplayName', strcat(rawName," Range"));
                                end

                                % Plot main line
                                plot(app.UIAxes, x, REC(3, x), 'Color', c, 'LineWidth',1.5,'LineStyle','--','DisplayName', strcat(rawName));

                            end


                            % Get selected GRACE datasets
                            selectedNodes = app.TWSA.CheckedNodes;
                            hold(app.UIAxes,'on');
                            % Colors for GRACE datasets (normalized keys)
                            colors = struct( ...
                                'jpl',  [0.2 0.2 0.2], ...  % dark gray
                                'csr',  [0.5 0.5 0.5], ...  % medium gray
                                'gsfc', [0.8 0.8 0.8]);     % light gray
                            markers= struct( ...
                                'jpl',  "o", ...  % dark gray
                                'csr',  "+", ...  % medium gray
                                'gsfc', '*' );     % light gray

                            for i = 1:numel(selectedNodes)
                                % Skip non-leaf nodes
                                if ~isempty(selectedNodes(i).Children), continue; end

                                rawName = strtrim(selectedNodes(i).Text);  % remove spaces
                                nodeKey = lower(rawName);

                                REC = [];
                                switch nodeKey
                                    case 'jpl'
                                        JPL_BA = app.weightedBasinMean(app.JPLTWSData, app.JPLTWSLat);
                                        REC = NaN(3,app.NMonths);
                                        REC(:,app.JPLTWSMN) = [JPL_BA; JPL_BA; JPL_BA];

                                    case 'csr'
                                        CSR_BA = app.weightedBasinMean(app.CSRTWSData, app.CSRTWSLat);
                                        REC = NaN(3,app.NMonths);
                                        REC(:,app.CSRTWSMN) = [CSR_BA; CSR_BA; CSR_BA];

                                    case 'gsfc'
                                        GSFC_BA = app.weightedBasinMean(app.GFSCTWSData, app.GFSCTWSLat);
                                        REC = NaN(3,app.NMonths);
                                        REC(:,app.GFSCTWSMN) = [GSFC_BA; GSFC_BA; GSFC_BA];

                                    otherwise
                                        REC = app.extraREC(rawName, 'Monthly', [], [], []);
                                        if ~isempty(REC) && isvarname(nodeKey) && ~isfield(colors, nodeKey), colors.(nodeKey) = app.extraColor(rawName); end

                                end

                                if isempty(REC), continue; end
                                REC = app.prepSeries(REC, rawName);
                                eIdx = min(eIdx, size(REC,2));
                                x = sIdx:eIdx;

                                % Choose dataset color (fallback if missing)
                                if isfield(colors, nodeKey)
                                    c = colors.(nodeKey);
                                else
                                    c = [0.5 0.5 0.5];
                                end

                                if isfield(markers, nodeKey)
                                    d = markers.(nodeKey);
                                else
                                    d = 'square';
                                end

                                plot(app.UIAxes, x, REC(3,x), 'Color', c, 'LineWidth', 2,'Marker',d, 'DisplayName', strcat(upper(nodeKey)));%," TWSA"
                            end

                            % Use one of these values: '+' | 'o' | '*' | '.' | 'x' | 'square' | 'diamond' | 'v' | '^' | '>' | '<' | 'pentagram' |
                            % 'hexagram' | '|' | '_' | 'none'.
                            %% ==================== THIS STUDY TREE ====================
                            selectedNodes = app.This_Study.CheckedNodes;
                            hold(app.UIAxes,'on');
                            % Colors for each of your models
                            colors = struct( ...
                                'rf_imd',     [0.0 0.45 0.70], ...   % strong blue
                                'ann_g',      [0.85 0.33 0.10], ...  % bright orange
                                'ann_imd',     [0.93 0.69 0.13], ...  % yellow
                                'rf_g',       [0.49 0.18 0.56]);     % purple

                            for i = 1:numel(selectedNodes)
                                % Skip parent nodes
                                if ~isempty(selectedNodes(i).Children), continue; end

                                rawName = strtrim(selectedNodes(i).Text); % "Best", "ANN", etc.
                                nodeKey = lower(rawName);                 % normalize to lowercase

                                REC = [];
                                switch nodeKey
                                    %% BEST
                                    case 'rf_imd'
                                        Best_BA = app.weightedBasinMean(app.ThisStudyBestData, app.ThisStudyBestLat);
                                        Best_REC = NaN(1,app.NMonths);
                                        Best_REC(1,[app.ThisStudyBestMN]) = Best_BA;
                                        REC = repmat(Best_REC,3,1);

                                        %% ANN
                                    case 'ann_g'
                                        ANN_BA = app.weightedBasinMean(app.ThisStudyANNData, app.ThisStudyANNLat);
                                        ANN_REC = NaN(1,app.NMonths);
                                        ANN_REC(1,[app.ThisStudyANNMN]) = ANN_BA;
                                        REC = repmat(ANN_REC,3,1);

                                        %% LSTM
                                    case 'ann_imd'
                                        LSTM_BA = app.weightedBasinMean(app.ThisStudyLSTMData, app.ThisStudyLSTMLat);
                                        LSTM_REC = NaN(1,app.NMonths);
                                        LSTM_REC(1,[app.ThisStudyLSTMMN]) = LSTM_BA;
                                        REC = repmat(LSTM_REC,3,1);

                                        %% RF
                                    case 'rf_g'
                                        RF_BA = app.weightedBasinMean(app.ThisStudyRFData, app.ThisStudyRFLat);
                                        RF_REC = NaN(1,app.NMonths);
                                        RF_REC(1,[app.ThisStudyRFMN]) = RF_BA;
                                        REC = repmat(RF_REC,3,1);
                                end

                                if isempty(REC)
                                    REC = app.extraREC(rawName, 'Monthly', [], [], []);
                                    if ~isempty(REC) && isvarname(nodeKey) && ~isfield(colors, nodeKey), colors.(nodeKey) = app.extraColor(rawName); end
                                end
                                if isempty(REC), continue; end
                                REC = app.prepSeries(REC, rawName);
                                % Pick dataset color safely
                                if isfield(colors,nodeKey)
                                    c = colors.(nodeKey);
                                else
                                    c = [0.5 0.5 0.5]; % fallback gray
                                end

                                % Fill band (flat since single dataset)
                                % fill(app.UIAxes, [x fliplr(x)], [REC(2,x) fliplr(REC(1,x))], ...
                                %     c, 'FaceAlpha',0.2, 'EdgeColor','none');
                                hold(app.UIAxes,'on');

                                % Mean line
                                plot(app.UIAxes, x, REC(3,x), 'Color', c, 'LineWidth',1.5,'DisplayName', strcat(rawName));%," RTWSA"

                            end
                            % Axes settings
                            grid(app.UIAxes,'on');
                            app.UIAxes.FontName = 'Times New Roman';
                            app.UIAxes.FontSize = 14;
                            app.UIAxes.XLabel.String = 'Time (Years)';
                            app.UIAxes.XLabel.FontName = 'Times New Roman';
                            app.UIAxes.XLabel.FontWeight = 'bold';
                            app.UIAxes.XLabel.FontSize = 18;
                            app.UIAxes.YLabel.String = '(R)TWSA (mm)';   % left axis label
                            app.UIAxes.YLabel.FontName = 'Times New Roman';
                            app.UIAxes.YLabel.FontWeight = 'bold';
                            app.UIAxes.YLabel.FontSize = 18;
                            % Lyticks = 0:round(max(REC,2)/5):max(REC,2);   % adjust step as needed
                            % app.UIAxes.YTick = Lyticks;
                            hold(app.UIAxes,'off');
                            %% ==================== PRECIPITATION (inverted, on right axis, with gap to TWS) ====================
                            selectedNodes = app.Precipitation.CheckedNodes;
                            yyaxis(app.UIAxes,'right');
                            yl = ylabel(app.UIAxes,'Precipitation (mm)');  % get handle
                            yl.FontSize = 18;
                            yl.FontName = 'Times New Roman';
                            yl.FontWeight = 'bold';
                            set(app.UIAxes,'YDir','reverse');  % invert the axis so bars grow downward
                            app.UIAxes.YAxis(2).Visible = 'off';  % shown again below if precipitation is plotted

                            precipData = []; precipLabels = {};
                            for i = 1:numel(selectedNodes)
                                if ~isempty(selectedNodes(i).Children), continue; end
                                rawName = strtrim(selectedNodes(i).Text);
                                nodeKey = lower(rawName);
                                clear data

                                switch nodeKey
                                    case 'imd'
                                        % IMD (already in mm monthly)
                                        app.IMD_BA = app.weightedBasinMean(app.IMDData, app.IMDLat);
                                        data = NaN(1,app.NMonths); data(1,app.IMDMN) = app.IMD_BA;

                                    case 'gpcp'
                                        % GPCP (mm/month)
                                        app.GPCP_BA = app.weightedBasinMean(app.GPCPData, app.GPCPLat);
                                        data = NaN(1,app.NMonths); data(1,app.GPCPMN) = app.GPCP_BA;

                                    case 'era5'
                                        % ERA5 'tp' is meters; convert to mm
                                        app.ERA5_BA = app.weightedBasinMean(app.ERA5Data, app.ERA5Lat);
                                        data = NaN(1,app.NMonths); data(1,app.ERA5MN) = app.ERA5_BA;
                                    otherwise
                                        Rx = app.extraREC(rawName, 'Monthly', [], [], [], 'precip');
                                        if ~isempty(Rx), data = Rx(3, :); end
                                end

                                if exist('data','var')
                                    precipData   = [precipData; data];    %#ok<AGROW>
                                    precipLabels = [precipLabels; nodeKey]; %#ok<AGROW>
                                end
                            end

                            if ~isempty(precipData)
                                app.UIAxes.YAxis(2).Visible = 'on';
                                % What’s selected?
                                nSel      = size(precipData,1);
                                hasIMD    = any(strcmpi(precipLabels,'imd'));
                                % Stats in window
                                p_min  = min(precipData(:,x),[],1,'omitnan');
                                p_max  = max(precipData(:,x),[],1,'omitnan');
                                p_mean = mean(precipData(:,x),1,'omitnan');
                                Pmax   = max(p_max,[],'omitnan');

                                % ---- Plot according to selection rules ----
                                if nSel == 1
                                    % Only one dataset selected
                                    ydata = precipData(1,x);
                                    if strcmpi(precipLabels{1},'imd')
                                        hold(app.UIAxes,'on');
                                        % IMD as open circles (inverted)
                                        bar(app.UIAxes, x, ydata, 0.4, 'FaceColor','none','EdgeColor',[0.2 0.7 0.9],'LineWidth',1.2, 'DisplayName','IMD Precip');
                                        plot(app.UIAxes, x, ydata, 'o', 'Color','k', 'MarkerFaceColor','w','MarkerSize',4,'DisplayName','IMD Precip');
                                    elseif strcmpi(precipLabels{1},'gpcp')
                                        bar(app.UIAxes, x, ydata, 0.4, 'FaceColor','none','EdgeColor',[0.2 0.7 0.9],'LineWidth',1.2, 'DisplayName','GPCP Precip');
                                    else % ERA5
                                        bar(app.UIAxes, x, ydata, 0.4, 'FaceColor','none','EdgeColor',[0.2 0.7 0.9],'LineWidth',1.2, 'DisplayName','ERA5 Precip');
                                    end
                                elseif nSel == 2
                                    % Multiple selected
                                    % (Only IMD points + whiskers + hollow mean bar in blue tones)
                                    % Hollow mean bar (blue edge)
                                    hold(app.UIAxes,'on');
                                    bar(app.UIAxes, x, p_mean, 0.45, 'FaceColor','none','EdgeColor',[0.2 0.7 0.9],'LineWidth',1.2, 'DisplayName','Mean Precip');
                                    % Whiskers (min–max) behind mean
                                    legendAdded = false;  % flag to ensure legend appears only once

                                    for k = 1:numel(x)
                                        if ~legendAdded
                                            % First whisker line with legend
                                            line(app.UIAxes, [x(k) x(k)], [p_max(k) p_min(k)],'Color',[0.35 0.35 0.35], 'LineWidth',1.0,'LineStyle','-', 'Marker','none', 'DisplayName','Precip Range');
                                            legendAdded = true;  % next lines won’t have legend
                                        else
                                            % Other lines: no legend
                                            line(app.UIAxes, [x(k) x(k)], [p_max(k) p_min(k)],'Color',[0.35 0.35 0.35], 'LineWidth',1.0,'LineStyle','-', 'Marker','none', 'HandleVisibility','off');
                                        end
                                    end

                                    if hasIMD
                                        % Plot IMD as “o” markers
                                        j = find(strcmpi(precipLabels,'imd'),1);
                                        plot(app.UIAxes, x, precipData(j,x), 'o', 'Color','k', 'MarkerFaceColor','w','MarkerSize',4,'DisplayName','IMD Precip');
                                    end
                                else
                                    hold(app.UIAxes,'on');
                                    bar(app.UIAxes, x, p_mean, 0.45, 'FaceColor','none','EdgeColor',[0.2 0.7 0.9],'LineWidth',1.2, 'DisplayName','Mean Precip');
                                    j = find(strcmpi(precipLabels,'imd'),1);
                                    plot(app.UIAxes, x, precipData(j,x), 'o', 'Color','k', 'MarkerFaceColor','w','MarkerSize',4,'DisplayName','IMD Precip');
                                    legendAdded = false;  % flag to ensure legend appears only once

                                    for k = 1:numel(x)
                                        if ~legendAdded
                                            % First whisker line with legend
                                            line(app.UIAxes, [x(k) x(k)], [p_max(k) p_min(k)],'Color',[0.35 0.35 0.35], 'LineWidth',1.0,'LineStyle','-', 'Marker','none', 'DisplayName','Precip Range');
                                            legendAdded = true;  % next lines won’t have legend
                                        else
                                            % Other lines: no legend
                                            line(app.UIAxes, [x(k) x(k)], [p_max(k) p_min(k)],'Color',[0.35 0.35 0.35], 'LineWidth',1.0,'LineStyle','-', 'Marker','none', 'HandleVisibility','off');
                                        end
                                    end


                                end

                                % ---------- Dynamic Axis coordination (TWSA + Precip Gap) ----------
                                yyaxis(app.UIAxes,'left');

                                % Collect ALL TWSA data from plotted series in the selected window
                                allTWSA = [];
                                h = findall(app.UIAxes,'Type','Line'); % get plotted lines
                                for k = 1:numel(h)
                                    ydata = h(k).YData;
                                    xdata = h(k).XData;
                                    % only keep values within the sIdx:eIdx window
                                    mask = (xdata >= sIdx & xdata <= eIdx);
                                    if any(mask)
                                        allTWSA = [allTWSA, ydata(mask)];
                                    end
                                end

                                if ~isempty(allTWSA)
                                    % Dynamic limits based on selected time window
                                    twsMin = min(allTWSA, [], 'omitnan');
                                    twsMax = max(allTWSA, [], 'omitnan');

                                    % Add padding for readability
                                    pad = 0.15 * (twsMax - twsMin);
                                    twsLimits = [twsMin , twsMax + pad];

                                    % Apply limits to left axis
                                    ylim(app.UIAxes, app.validLimits(twsLimits));

                                    % Dynamic ticks
                                    step = app.niceStep((twsMax - twsMin) / 5);
                                    app.UIAxes.YTick = (ceil(twsMin/step):floor(twsMax/step)) * step;

                                    % -------- Right axis (precipitation, inverted, with gap) --------
                                    yyaxis(app.UIAxes,'right');
                                    Pmax = max(p_max,[],'omitnan');   % already computed from precip data
                                    gap  = 1.2 * (twsLimits(2) - twsLimits(1)); % proportional gap
                                    ylim(app.UIAxes, app.validLimits([0 Pmax + gap]));
                                    yticks(app.UIAxes, 0:app.niceStep(Pmax/5):Pmax);
                                end

                            end

                            app.restoreXTicks();
                            app.plotSelectionMean(x);
                            app.drawUncertaintyBand(x);
                            % Ensure grid and axis font
                            grid(app.UIAxes, 'on');
                            app.UIAxes.FontName = 'Times New Roman';
                            app.UIAxes.FontSize = 18* scale;

                            % Axis labels
                            app.UIAxes.XLabel.String = 'Time (Years)';
                            app.UIAxes.XLabel.FontName = 'Times New Roman';
                            app.UIAxes.XLabel.FontWeight = 'bold';
                            app.UIAxes.XLabel.FontSize = 18* scale;
                            % Create legend AFTER plotting
                            lg = legend(app.UIAxes, 'show');
                            % Legend configuration
                            % if exist('newWidth','var') && ~isempty(newWidth)
                            lg.NumColumns =9;% min(9, floor(newWidth/150));
                            % else
                            %     lg.NumColumns = 3; % fallback
                            % end
                            lg.Location    = 'southoutside';
                            lg.Orientation = 'horizontal';
                            lg.Box         = 'on';
                            lg.Interpreter = 'none';
                            lg.AutoUpdate  = 'off';
                            lg.FontName    = 'Times New Roman';
                            lg.FontWeight  = 'bold';

                            if exist('scale','var') && ~isempty(scale)
                                lg.FontSize = 10* scale;
                            else
                                lg.FontSize = 12; % fallback
                            end

                            hold(app.UIAxes, 'off');

                        case 'Annual'
                            cla(app.UIAxes, 'reset');
                            hold(app.UIAxes,'on'); % clear axes before plotting anything
                            % Define the starting and ending years for the slider scale
                            startYr = 1901;
                            endYr = year(app.DataEndDate);
                            allYrs = startYr:endYr;
                            % Get selected time range from slider (months -> years)
                            yIdx = app.sliderYearIdx();
                            sIdx = yIdx(1);
                            eIdx = yIdx(2);
                            sIdx = max(sIdx,1);
                            eIdx = min(eIdx, numel(allYrs));
                            selectedTimeRange = allYrs(sIdx:eIdx);
                            x = sIdx:eIdx;
                            % Get start & end years of current visible time range
                            tStart = selectedTimeRange(1);
                            tEnd   = selectedTimeRange(end);

                            % Calculate total span in years
                            spanYrs = tEnd - tStart;

                            % Choose a step size dynamically (prevent overlap)
                            if spanYrs > 40
                                step = 10;   % e.g., large range → coarser ticks
                            elseif spanYrs > 20
                                step = 5;
                            elseif spanYrs > 10
                                step = 2;
                            else
                                step = 1;    % short range → finer ticks
                            end

                            % Define ticks
                            tickYrs = tStart:step:tEnd;

                            % Apply ticks and labels
                            app.UIAxes.XTick = find(ismember(allYrs, tickYrs));
                            app.UIAxes.XTickLabel = cellstr(num2str(tickYrs'));
                            app.keepXTicks();

                            % Set axis limits (numeric)
                            xlim(app.UIAxes, app.validLimits([sIdx eIdx]));
                            timescales = app.TimescaleDropDown.Value;
                            legendItems = {};
                            %% ==================== RECONSTRUCTED TREE ====================
                            selectedNodes = app.RTWSA.CheckedNodes;
                            % Colors for different reconstructions (normalized keys)
                            colors = struct('hg19', [0.0 0.60 0.50], ...   % teal
                                'p25',[0.95 0.60 0.20], ...  % golden orange
                                'l21',       [0.35 0.70 0.90], ...  % light blue
                                'd23',     [0.90 0.10 0.15], ...  % red
                                'm25',   [0.60 0.40 0.20]);     % brown

                            for i = 1:numel(selectedNodes)
                                % Skip parent nodes
                                if ~isempty(selectedNodes(i).Children), continue; end

                                rawName = strtrim(selectedNodes(i).Text); % clean up
                                nodeKey = lower(rawName); % normalize to lowercase

                                REC = [];
                                switch nodeKey
                                    %% HUMPHREY (6 datasets)
                                    case 'hg19'
                                        Hp_REC = NaN(6,app.NMonths);
                                        Hp_REC(1,[app.Hp_GERECMN]) = app.weightedBasinMean(app.Hp_GERECData, app.Hp_GERECLat);
                                        Hp_REC(2,[app.Hp_GGRECMN]) = app.weightedBasinMean(app.Hp_GGRECData, app.Hp_GGRECLat);
                                        Hp_REC(3,[app.Hp_GMRECMN]) = app.weightedBasinMean(app.Hp_GMRECData, app.Hp_GMRECLat);
                                        Hp_REC(4,[app.Hp_JERECMN]) = app.weightedBasinMean(app.Hp_JERECData, app.Hp_JERECLat);
                                        Hp_REC(5,[app.Hp_JGRECMN]) = app.weightedBasinMean(app.Hp_JGRECData, app.Hp_JGRECLat);
                                        Hp_REC(6,[app.Hp_JMRECMN]) = app.weightedBasinMean(app.Hp_JMRECData, app.Hp_JMRECLat);

                                        % Convert monthly to annual mean - handle partial years
                                        Hp_REC_annual = NaN(6,app.NYears);
                                        for datasetIdx = 1:6
                                            monthly_data = Hp_REC(datasetIdx,:);
                                            for yrIdx = 1:app.NYears
                                                start_month = (yrIdx-1)*12 + 1;
                                                end_month = yrIdx*12;
                                                % Only calculate if we have data for this year
                                                year_data = monthly_data(start_month:end_month);
                                                if any(~isnan(year_data))
                                                    Hp_REC_annual(datasetIdx,yrIdx) = mean(year_data, 'omitnan');
                                                end
                                            end
                                        end

                                        REC = [
                                            min(Hp_REC_annual, [], 1,'omitnan');
                                            max(Hp_REC_annual, [], 1,'omitnan');
                                            mean(Hp_REC_annual, 1,'omitnan')
                                            ];

                                        %% PALAZZOLI (4 datasets)
                                    case 'p25'
                                        Pl_REC = NaN(4,app.NMonths);
                                        Pl_REC(1,[app.PalazzoliLSTMMN])        = app.weightedBasinMean(app.PalazzoliLSTMData, app.PalazzoliLSTMLat);
                                        Pl_REC(2,[app.PalazzoliLSTMnoLCSIFMN]) = app.weightedBasinMean(app.PalazzoliLSTMnoLCSIFData, app.PalazzoliLSTMnoLCSIFLat);
                                        Pl_REC(3,[app.PalazzoliBiLSTMMN])      = app.weightedBasinMean(app.PalazzoliBiLSTMData, app.PalazzoliBiLSTMLat);
                                        Pl_REC(4,[app.PalazzoliBiLSTMnoLCSIFMN]) = app.weightedBasinMean(app.PalazzoliBiLSTMnoLCSIFData, app.PalazzoliBiLSTMnoLCSIFLat);

                                        % Convert monthly to annual mean - handle partial years
                                        Pl_REC_annual = NaN(4,app.NYears);
                                        for datasetIdx = 1:4
                                            monthly_data = Pl_REC(datasetIdx,:);
                                            for yrIdx = 1:app.NYears
                                                start_month = (yrIdx-1)*12 + 1;
                                                end_month = yrIdx*12;
                                                % Only calculate if we have data for this year
                                                year_data = monthly_data(start_month:end_month);
                                                if any(~isnan(year_data))
                                                    Pl_REC_annual(datasetIdx,yrIdx) = mean(year_data, 'omitnan');
                                                end
                                            end
                                        end

                                        REC = [
                                            min(Pl_REC_annual, [], 1,'omitnan');
                                            max(Pl_REC_annual, [], 1,'omitnan');
                                            mean(Pl_REC_annual, 1,'omitnan')
                                            ];

                                        %% LI (single)
                                    case 'l21'
                                        Li_BA = app.weightedBasinMean(app.LiRECData, app.LiRECLat);
                                        Li_REC = NaN(1,app.NMonths);
                                        Li_REC(1,[app.LiRECMN]) = Li_BA;

                                        % Convert monthly to annual mean - handle partial years
                                        Li_REC_annual = NaN(1,app.NYears);
                                        monthly_data = Li_REC(1,:);
                                        for yrIdx = 1:app.NYears
                                            start_month = (yrIdx-1)*12 + 1;
                                            end_month = yrIdx*12;
                                            % Only calculate if we have data for this year
                                            year_data = monthly_data(start_month:end_month);
                                            if any(~isnan(year_data))
                                                Li_REC_annual(1,yrIdx) = mean(year_data, 'omitnan');
                                            end
                                        end
                                        REC = repmat(Li_REC_annual,3,1);

                                        %% DENG (single)
                                    case 'd23'
                                        Deng_BA = app.weightedBasinMean(app.DengRECData, app.DengRECLat);
                                        Deng_REC = NaN(1,app.NMonths);
                                        Deng_REC(1,[app.DengRECMN]) = Deng_BA;

                                        % Convert monthly to annual mean - handle partial years
                                        Deng_REC_annual = NaN(1,app.NYears);
                                        monthly_data = Deng_REC(1,:);
                                        for yrIdx = 1:app.NYears
                                            start_month = (yrIdx-1)*12 + 1;
                                            end_month = yrIdx*12;
                                            % Only calculate if we have data for this year
                                            year_data = monthly_data(start_month:end_month);
                                            if any(~isnan(year_data))
                                                Deng_REC_annual(1,yrIdx) = mean(year_data, 'omitnan');
                                            end
                                        end
                                        REC = repmat(Deng_REC_annual,3,1);

                                        %% MANDAL (single)
                                    case 'm25'
                                        Mandal_BA = app.weightedBasinMean(app.MandalRECData, app.MandalRECLat);
                                        Mandal_REC = NaN(1,app.NMonths);
                                        Mandal_REC(1,[app.MandalRECMN]) = Mandal_BA;

                                        % Convert monthly to annual mean - handle partial years
                                        Mandal_REC_annual = NaN(1,app.NYears);
                                        monthly_data = Mandal_REC(1,:);
                                        for yrIdx = 1:app.NYears
                                            start_month = (yrIdx-1)*12 + 1;
                                            end_month = yrIdx*12;
                                            % Only calculate if we have data for this year
                                            year_data = monthly_data(start_month:end_month);
                                            if any(~isnan(year_data))
                                                Mandal_REC_annual(1,yrIdx) = mean(year_data, 'omitnan');
                                            end
                                        end
                                        REC = repmat(Mandal_REC_annual,3,1);
                                end

                                if isempty(REC)
                                    REC = app.extraREC(rawName, 'Annual', [], [], []);
                                    if ~isempty(REC) && isvarname(nodeKey) && ~isfield(colors, nodeKey), colors.(nodeKey) = app.extraColor(rawName); end
                                end
                                if isempty(REC), continue; end
                                REC = app.prepSeries(REC, rawName);
                                % Pick color safely
                                if isfield(colors,nodeKey)
                                    c = colors.(nodeKey);
                                else
                                    c = [0.5 0.5 0.5];
                                end

                                % Fill band (flat since single dataset)
                                hold(app.UIAxes, 'on');

                                if strcmp(nodeKey, 'hg19') || strcmp(nodeKey, 'p25')
                                    % Plot filled area
                                    fill(app.UIAxes, [x fliplr(x)], [REC(2, x) fliplr(REC(1, x))],c, 'FaceAlpha', 0.2, 'EdgeColor', 'none','DisplayName', strcat(rawName," Range"));
                                end

                                % Plot main line
                                plot(app.UIAxes, x, REC(3, x), 'Color', c, 'LineWidth',1.5,'LineStyle','--','DisplayName', strcat(rawName));

                            end

                            % Get selected GRACE datasets
                            selectedNodes = app.TWSA.CheckedNodes;
                            hold(app.UIAxes,'on');
                            % Colors for GRACE datasets (normalized keys)
                            colors = struct( ...
                                'jpl',  [0.2 0.2 0.2], ...  % dark gray
                                'csr',  [0.5 0.5 0.5], ...  % medium gray
                                'gsfc', [0.8 0.8 0.8]);     % light gray
                            markers= struct( ...
                                'jpl',  "o", ...  % dark gray
                                'csr',  "+", ...  % medium gray
                                'gsfc', '*' );     % light gray

                            for i = 1:numel(selectedNodes)
                                % Skip non-leaf nodes
                                if ~isempty(selectedNodes(i).Children), continue; end

                                rawName = strtrim(selectedNodes(i).Text);  % remove spaces
                                nodeKey = lower(rawName);
                                REC = [];
                                switch nodeKey
                                    case 'jpl'
                                        JPL_BA = app.weightedBasinMean(app.JPLTWSData, app.JPLTWSLat);
                                        JPL_TWSA = NaN(1,app.NMonths);
                                        JPL_TWSA(1,[app.JPLTWSMN]) = JPL_BA;
                                        % Convert monthly to annual mean - handle partial years
                                        JPL_annual = NaN(1,app.NYears);
                                        for yrIdx = 1:app.NYears
                                            start_month = (yrIdx-1)*12 + 1;
                                            end_month = yrIdx*12;
                                            % Only calculate if we have data for this year
                                            year_data = JPL_TWSA(start_month:end_month);
                                            if any(~isnan(year_data))
                                                JPL_annual(1,yrIdx) = mean(year_data, 'omitnan');
                                            end
                                        end
                                        REC = repmat(JPL_annual,3,1);

                                    case 'csr'
                                        CSR_BA = app.weightedBasinMean(app.CSRTWSData, app.CSRTWSLat);
                                        CSR_TWSA = NaN(1,app.NMonths);
                                        CSR_TWSA(1,[app.CSRTWSMN]) = CSR_BA;
                                        % Convert monthly to annual mean - handle partial years
                                        CSR_annual = NaN(1,app.NYears);
                                        for yrIdx = 1:app.NYears
                                            start_month = (yrIdx-1)*12 + 1;
                                            end_month = yrIdx*12;
                                            % Only calculate if we have data for this year
                                            year_data = CSR_TWSA(start_month:end_month);
                                            if any(~isnan(year_data))
                                                CSR_annual(1,yrIdx) = mean(year_data, 'omitnan');
                                            end
                                        end
                                        REC = repmat(CSR_annual,3,1);

                                    case 'gsfc'
                                        GSFC_BA = app.weightedBasinMean(app.GFSCTWSData, app.GFSCTWSLat);
                                        GSFC_TWSA = NaN(1,app.NMonths);
                                        GSFC_TWSA(1,[app.GFSCTWSMN]) = GSFC_BA;
                                        % Convert monthly to annual mean - handle partial years
                                        GSFC_annual = NaN(1,app.NYears);
                                        for yrIdx = 1:app.NYears
                                            start_month = (yrIdx-1)*12 + 1;
                                            end_month = yrIdx*12;
                                            % Only calculate if we have data for this year
                                            year_data = GSFC_TWSA(start_month:end_month);
                                            if any(~isnan(year_data))
                                                GSFC_annual(1,yrIdx) = mean(year_data, 'omitnan');
                                            end
                                        end
                                        REC = repmat(GSFC_annual,3,1);

                                    otherwise
                                        REC = app.extraREC(rawName, 'Annual', [], [], []);
                                        if ~isempty(REC) && isvarname(nodeKey) && ~isfield(colors, nodeKey), colors.(nodeKey) = app.extraColor(rawName); end

                                end

                                if isempty(REC), continue; end
                                REC = app.prepSeries(REC, rawName);
                                eIdx_plot = min(eIdx, size(REC,2));
                                x_plot = sIdx:eIdx_plot;

                                % Choose dataset color (fallback if missing)
                                if isfield(colors, nodeKey)
                                    c = colors.(nodeKey);
                                else
                                    c = [0.5 0.5 0.5];
                                end

                                if isfield(markers, nodeKey)
                                    d = markers.(nodeKey);
                                else
                                    d = 'square';
                                end

                                plot(app.UIAxes, x_plot, REC(3,x_plot), 'Color', c, 'LineWidth', 2,'Marker',d, 'DisplayName', strcat(upper(nodeKey)));
                            end

                            %% ==================== THIS STUDY TREE ====================
                            selectedNodes = app.This_Study.CheckedNodes;
                            hold(app.UIAxes,'on');
                            % Colors for each of your models
                            colors = struct( ...
                                'rf_imd',     [0.0 0.45 0.70], ...   % strong blue
                                'ann_g',      [0.85 0.33 0.10], ...  % bright orange
                                'ann_imd',     [0.93 0.69 0.13], ...  % yellow
                                'rf_g',       [0.49 0.18 0.56]);     % purple

                            for i = 1:numel(selectedNodes)
                                % Skip parent nodes
                                if ~isempty(selectedNodes(i).Children), continue; end

                                rawName = strtrim(selectedNodes(i).Text); % "Best", "ANN", etc.
                                nodeKey = lower(rawName);                 % normalize to lowercase

                                REC = [];
                                switch nodeKey
                                    %% BEST
                                    case 'rf_imd'
                                        Best_BA = app.weightedBasinMean(app.ThisStudyBestData, app.ThisStudyBestLat);
                                        Best_REC = NaN(1,app.NMonths);
                                        Best_REC(1,[app.ThisStudyBestMN]) = Best_BA;
                                        % Convert monthly to annual mean - handle partial years
                                        Best_annual = NaN(1,app.NYears);
                                        monthly_data = Best_REC(1,:);
                                        for yrIdx = 1:app.NYears
                                            start_month = (yrIdx-1)*12 + 1;
                                            end_month = yrIdx*12;
                                            % Only calculate if we have data for this year
                                            year_data = monthly_data(start_month:end_month);
                                            if any(~isnan(year_data))
                                                Best_annual(1,yrIdx) = mean(year_data, 'omitnan');
                                            end
                                        end
                                        REC = repmat(Best_annual,3,1);

                                        %% ANN
                                    case 'ann_g'
                                        ANN_BA = app.weightedBasinMean(app.ThisStudyANNData, app.ThisStudyANNLat);
                                        ANN_REC = NaN(1,app.NMonths);
                                        ANN_REC(1,[app.ThisStudyANNMN]) = ANN_BA;
                                        % Convert monthly to annual mean - handle partial years
                                        ANN_annual = NaN(1,app.NYears);
                                        monthly_data = ANN_REC(1,:);
                                        for yrIdx = 1:app.NYears
                                            start_month = (yrIdx-1)*12 + 1;
                                            end_month = yrIdx*12;
                                            % Only calculate if we have data for this year
                                            year_data = monthly_data(start_month:end_month);
                                            if any(~isnan(year_data))
                                                ANN_annual(1,yrIdx) = mean(year_data, 'omitnan');
                                            end
                                        end
                                        REC = repmat(ANN_annual,3,1);

                                        %% LSTM
                                    case 'ann_imd'
                                        LSTM_BA = app.weightedBasinMean(app.ThisStudyLSTMData, app.ThisStudyLSTMLat);
                                        LSTM_REC = NaN(1,app.NMonths);
                                        LSTM_REC(1,[app.ThisStudyLSTMMN]) = LSTM_BA;
                                        % Convert monthly to annual mean - handle partial years
                                        LSTM_annual = NaN(1,app.NYears);
                                        monthly_data = LSTM_REC(1,:);
                                        for yrIdx = 1:app.NYears
                                            start_month = (yrIdx-1)*12 + 1;
                                            end_month = yrIdx*12;
                                            % Only calculate if we have data for this year
                                            year_data = monthly_data(start_month:end_month);
                                            if any(~isnan(year_data))
                                                LSTM_annual(1,yrIdx) = mean(year_data, 'omitnan');
                                            end
                                        end
                                        REC = repmat(LSTM_annual,3,1);

                                        %% RF
                                    case 'rf_g'
                                        RF_BA = app.weightedBasinMean(app.ThisStudyRFData, app.ThisStudyRFLat);
                                        RF_REC = NaN(1,app.NMonths);
                                        RF_REC(1,[app.ThisStudyRFMN]) = RF_BA;
                                        % Convert monthly to annual mean - handle partial years
                                        RF_annual = NaN(1,app.NYears);
                                        monthly_data = RF_REC(1,:);
                                        for yrIdx = 1:app.NYears
                                            start_month = (yrIdx-1)*12 + 1;
                                            end_month = yrIdx*12;
                                            % Only calculate if we have data for this year
                                            year_data = monthly_data(start_month:end_month);
                                            if any(~isnan(year_data))
                                                RF_annual(1,yrIdx) = mean(year_data, 'omitnan');
                                            end
                                        end
                                        REC = repmat(RF_annual,3,1);
                                end

                                if isempty(REC)
                                    REC = app.extraREC(rawName, 'Annual', [], [], []);
                                    if ~isempty(REC) && isvarname(nodeKey) && ~isfield(colors, nodeKey), colors.(nodeKey) = app.extraColor(rawName); end
                                end
                                if isempty(REC), continue; end
                                REC = app.prepSeries(REC, rawName);
                                % Pick dataset color safely
                                if isfield(colors,nodeKey)
                                    c = colors.(nodeKey);
                                else
                                    c = [0.5 0.5 0.5]; % fallback gray
                                end

                                hold(app.UIAxes,'on');

                                % Mean line
                                plot(app.UIAxes, x, REC(3,x), 'Color', c, 'LineWidth',1.5,'DisplayName', strcat(rawName));

                            end

                            % Axes settings
                            grid(app.UIAxes,'on');
                            app.UIAxes.FontName = 'Times New Roman';
                            app.UIAxes.FontSize = 14;
                            app.UIAxes.XLabel.String = 'Time (Years)';
                            app.UIAxes.XLabel.FontName = 'Times New Roman';
                            app.UIAxes.XLabel.FontWeight = 'bold';
                            app.UIAxes.XLabel.FontSize = 18;
                            app.UIAxes.YLabel.String = '(R)TWSA (mm)';   % left axis label
                            app.UIAxes.YLabel.FontName = 'Times New Roman';
                            app.UIAxes.YLabel.FontWeight = 'bold';
                            app.UIAxes.YLabel.FontSize = 18;

                            hold(app.UIAxes,'off');

                            %% ==================== PRECIPITATION (inverted, on right axis, with gap to TWS) ====================
                            selectedNodes = app.Precipitation.CheckedNodes;
                            yyaxis(app.UIAxes,'right');
                            yl = ylabel(app.UIAxes,'Precipitation (mm)');  % get handle
                            yl.FontSize = 18;
                            yl.FontName = 'Times New Roman';
                            yl.FontWeight = 'bold';
                            set(app.UIAxes,'YDir','reverse');  % invert the axis so bars grow downward
                            app.UIAxes.YAxis(2).Visible = 'off';  % shown again below if precipitation is plotted

                            precipData = []; precipLabels = {};
                            for i = 1:numel(selectedNodes)
                                if ~isempty(selectedNodes(i).Children), continue; end
                                rawName = strtrim(selectedNodes(i).Text);
                                nodeKey = lower(rawName);
                                clear data

                                switch nodeKey
                                    case 'imd'
                                        % IMD (already in mm monthly) - convert to annual sum
                                        app.IMD_BA = app.weightedBasinMean(app.IMDData, app.IMDLat);
                                        data_monthly = NaN(1,app.NMonths); data_monthly(1,app.IMDMN) = app.IMD_BA;
                                        % Convert to annual sum - handle partial years
                                        data = NaN(1,app.NYears);
                                        for yrIdx = 1:app.NYears
                                            start_month = (yrIdx-1)*12 + 1;
                                            end_month = yrIdx*12;
                                            % Only calculate if we have data for this year
                                            year_data = data_monthly(1,start_month:end_month);
                                            if any(~isnan(year_data))
                                                data(1,yrIdx) = sum(year_data, 'omitnan');
                                            end
                                        end

                                    case 'gpcp'
                                        % GPCP (mm/month) - convert to annual sum
                                        app.GPCP_BA = app.weightedBasinMean(app.GPCPData, app.GPCPLat);
                                        data_monthly = NaN(1,app.NMonths); data_monthly(1,app.GPCPMN) = app.GPCP_BA;
                                        % Convert to annual sum - handle partial years
                                        data = NaN(1,app.NYears);
                                        for yrIdx = 1:app.NYears
                                            start_month = (yrIdx-1)*12 + 1;
                                            end_month = yrIdx*12;
                                            % Only calculate if we have data for this year
                                            year_data = data_monthly(1,start_month:end_month);
                                            if any(~isnan(year_data))
                                                data(1,yrIdx) = sum(year_data, 'omitnan');
                                            end
                                        end

                                    case 'era5'
                                        % ERA5 'tp' is meters; convert to mm and then annual sum
                                        app.ERA5_BA = app.weightedBasinMean(app.ERA5Data, app.ERA5Lat);
                                        data_monthly = NaN(1,app.NMonths); data_monthly(1,app.ERA5MN) = app.ERA5_BA;
                                        % Convert to annual sum - handle partial years
                                        data = NaN(1,app.NYears);
                                        for yrIdx = 1:app.NYears
                                            start_month = (yrIdx-1)*12 + 1;
                                            end_month = yrIdx*12;
                                            % Only calculate if we have data for this year
                                            year_data = data_monthly(1,start_month:end_month);
                                            if any(~isnan(year_data))
                                                data(1,yrIdx) = sum(year_data, 'omitnan');
                                            end
                                        end
                                    otherwise
                                        Rx = app.extraREC(rawName, 'Annual', [], [], [], 'precip');
                                        if ~isempty(Rx), data = Rx(3, :); end
                                end

                                if exist('data','var')
                                    precipData   = [precipData; data];    %#ok<AGROW>
                                    precipLabels = [precipLabels; nodeKey]; %#ok<AGROW>
                                end
                            end

                            if ~isempty(precipData)
                                app.UIAxes.YAxis(2).Visible = 'on';
                                % What's selected?
                                nSel      = size(precipData,1);
                                hasIMD    = any(strcmpi(precipLabels,'imd'));
                                % Stats in window
                                p_min  = min(precipData(:,x),[],1,'omitnan');
                                p_max  = max(precipData(:,x),[],1,'omitnan');
                                p_mean = mean(precipData(:,x),1,'omitnan');
                                Pmax   = max(p_max,[],'omitnan');

                                % ---- Plot according to selection rules ----
                                if nSel == 1
                                    % Only one dataset selected
                                    ydata = precipData(1,x);
                                    if strcmpi(precipLabels{1},'imd')
                                        hold(app.UIAxes,'on');
                                        % IMD as open circles (inverted)
                                        bar(app.UIAxes, x, ydata, 0.4, 'FaceColor','none','EdgeColor',[0.2 0.7 0.9],'LineWidth',1.2, 'DisplayName','IMD Precip');
                                        plot(app.UIAxes, x, ydata, 'o', 'Color','k', 'MarkerFaceColor','w','MarkerSize',4,'DisplayName','IMD Precip');
                                    elseif strcmpi(precipLabels{1},'gpcp')
                                        bar(app.UIAxes, x, ydata, 0.4, 'FaceColor','none','EdgeColor',[0.2 0.7 0.9],'LineWidth',1.2, 'DisplayName','GPCP Precip');
                                    else % ERA5
                                        bar(app.UIAxes, x, ydata, 0.4, 'FaceColor','none','EdgeColor',[0.2 0.7 0.9],'LineWidth',1.2, 'DisplayName','ERA5 Precip');
                                    end
                                elseif nSel == 2
                                    % Multiple selected
                                    hold(app.UIAxes,'on');
                                    bar(app.UIAxes, x, p_mean, 0.45, 'FaceColor','none','EdgeColor',[0.2 0.7 0.9],'LineWidth',1.2, 'DisplayName','Mean Precip');
                                    % Whiskers (min-max) behind mean
                                    legendAdded = false;

                                    for k = 1:numel(x)
                                        if ~legendAdded
                                            line(app.UIAxes, [x(k) x(k)], [p_max(k) p_min(k)],'Color',[0.35 0.35 0.35], 'LineWidth',1.0,'LineStyle','-', 'Marker','none', 'DisplayName','Precip Range');
                                            legendAdded = true;
                                        else
                                            line(app.UIAxes, [x(k) x(k)], [p_max(k) p_min(k)],'Color',[0.35 0.35 0.35], 'LineWidth',1.0,'LineStyle','-', 'Marker','none', 'HandleVisibility','off');
                                        end
                                    end

                                    if hasIMD
                                        j = find(strcmpi(precipLabels,'imd'),1);
                                        plot(app.UIAxes, x, precipData(j,x), 'o', 'Color','k', 'MarkerFaceColor','w','MarkerSize',4,'DisplayName','IMD Precip');
                                    end
                                else
                                    hold(app.UIAxes,'on');
                                    bar(app.UIAxes, x, p_mean, 0.45, 'FaceColor','none','EdgeColor',[0.2 0.7 0.9],'LineWidth',1.2, 'DisplayName','Mean Precip');
                                    j = find(strcmpi(precipLabels,'imd'),1);
                                    plot(app.UIAxes, x, precipData(j,x), 'o', 'Color','k', 'MarkerFaceColor','w','MarkerSize',4,'DisplayName','IMD Precip');
                                    legendAdded = false;

                                    for k = 1:numel(x)
                                        if ~legendAdded
                                            line(app.UIAxes, [x(k) x(k)], [p_max(k) p_min(k)],'Color',[0.35 0.35 0.35], 'LineWidth',1.0,'LineStyle','-', 'Marker','none', 'DisplayName','Precip Range');
                                            legendAdded = true;
                                        else
                                            line(app.UIAxes, [x(k) x(k)], [p_max(k) p_min(k)],'Color',[0.35 0.35 0.35], 'LineWidth',1.0,'LineStyle','-', 'Marker','none', 'HandleVisibility','off');
                                        end
                                    end
                                end

                                % ---------- Dynamic Axis coordination (TWSA + Precip Gap) ----------
                                yyaxis(app.UIAxes,'left');

                                % Collect ALL TWSA data from plotted series in the selected window
                                allTWSA = [];
                                h = findall(app.UIAxes,'Type','Line'); % get plotted lines
                                for k = 1:numel(h)
                                    ydata = h(k).YData;
                                    xdata = h(k).XData;
                                    % only keep values within the sIdx:eIdx window
                                    mask = (xdata >= sIdx & xdata <= eIdx);
                                    if any(mask)
                                        allTWSA = [allTWSA, ydata(mask)];
                                    end
                                end

                                if ~isempty(allTWSA)
                                    % Dynamic limits based on selected time window
                                    twsMin = min(allTWSA, [], 'omitnan');
                                    twsMax = max(allTWSA, [], 'omitnan');
                                    disp(twsMax)
                                    % Add padding for readability
                                    %pad = 0.15 * (twsMax - twsMin);
                                    twsLimits = [twsMin , twsMax];% + pad];


                                    % Apply limits to left axis
                                    ylim(app.UIAxes, app.validLimits(twsLimits));

                                    % Dynamic ticks
                                    step = app.niceStep((twsMax - twsMin) / 5);
                                    app.UIAxes.YTick = (ceil(twsMin/step):floor(twsMax/step)) * step;

                                    % -------- Right axis (precipitation, inverted, with gap) --------
                                    yyaxis(app.UIAxes,'right');
                                    Pmax = max(p_max,[],'omitnan');
                                    gap  = 1.2 * (twsLimits(2) - twsLimits(1)); % proportional gap
                                    ylim(app.UIAxes, app.validLimits([0 Pmax + gap]));
                                    yticks(app.UIAxes, 0:app.niceStep(Pmax/5):Pmax);
                                end
                            end
                            app.restoreXTicks();
                            app.plotSelectionMean(x);
                            app.drawUncertaintyBand(x);
                            % Ensure grid and axis font
                            grid(app.UIAxes, 'on');
                            app.UIAxes.FontName = 'Times New Roman';
                            app.UIAxes.FontSize = 18* scale;;

                            % Axis labels
                            app.UIAxes.XLabel.String = 'Time (Years)';
                            app.UIAxes.XLabel.FontName = 'Times New Roman';
                            app.UIAxes.XLabel.FontWeight = 'bold';
                            app.UIAxes.XLabel.FontSize = 18* scale;;
                            % Create legend AFTER plotting
                            lg = legend(app.UIAxes, 'show');
                            % Legend configuration
                            % if exist('newWidth','var') && ~isempty(newWidth)
                            %     lg.NumColumns = min(9, floor(newWidth/150));
                            % else
                            lg.NumColumns = 9; % fallback
                            % end
                            lg.Location    = 'southoutside';
                            lg.Orientation = 'horizontal';
                            lg.Box         = 'on';
                            lg.Interpreter = 'none';
                            lg.AutoUpdate  = 'off';
                            lg.FontName    = 'Times New Roman';
                            lg.FontWeight  = 'bold';

                            if exist('scale','var') && ~isempty(scale)
                                lg.FontSize = 10* scale;
                            else
                                lg.FontSize = 12; % fallback
                            end

                            hold(app.UIAxes, 'off');
                        case 'Decadal'
                            cla(app.UIAxes, 'reset');
                            hold(app.UIAxes,'on'); % clear axes before plotting anything
                            % Define the starting and ending years for the slider scale
                            startYr = 1901;
                            endYr = year(app.DataEndDate);
                            allYrs = startYr:endYr;
                            % Get selected time range from slider (months -> years)
                            yIdx = app.sliderYearIdx();
                            sIdx = yIdx(1);
                            eIdx = yIdx(2);
                            sIdx = max(sIdx,1);
                            eIdx = min(eIdx, numel(allYrs));
                            selectedTimeRange = allYrs(sIdx:eIdx);

                            % Calculate decadal bins for the selected time range
                            tStart = selectedTimeRange(1);
                            tEnd = selectedTimeRange(end);

                            % Create decade bins (1901-1910, 1911-1920, etc.)
                            decadeStarts = floor(tStart/10)*10+1:10:floor(tEnd/10)*10+1;
                            if isempty(decadeStarts)
                                decadeStarts = tStart;
                            end

                            % Calculate decade centers for plotting
                            decadeCenters = decadeStarts + 4.5; % Middle of the decade
                            x = 1:numel(decadeStarts);

                            % Apply ticks and labels
                            app.UIAxes.XTick = x;
                            decadeLabels = cell(1, numel(decadeStarts));
                            for i = 1:numel(decadeStarts)
                                decadeEnd = min(decadeStarts(i) + 9, tEnd);
                                decadeLabels{i} = sprintf('%d-%d', decadeStarts(i), decadeEnd);
                            end
                            app.UIAxes.XTickLabel = decadeLabels;
                            app.keepXTicks();

                            % Set axis limits
                            xlim(app.UIAxes, app.validLimits([0.5 numel(decadeStarts)+0.5]));

                            timescales = app.TimescaleDropDown.Value;
                            legendItems = {};

                            %% ==================== RECONSTRUCTED TREE ====================
                            selectedNodes = app.RTWSA.CheckedNodes;
                            % Colors for different reconstructions (normalized keys)
                            colors = struct('hg19', [0.0 0.60 0.50], ...   % teal
                                'p25',[0.95 0.60 0.20], ...  % golden orange
                                'l21',       [0.35 0.70 0.90], ...  % light blue
                                'd23',     [0.90 0.10 0.15], ...  % red
                                'm25',   [0.60 0.40 0.20]);     % brown

                            for i = 1:numel(selectedNodes)
                                % Skip parent nodes
                                if ~isempty(selectedNodes(i).Children), continue; end

                                rawName = strtrim(selectedNodes(i).Text); % clean up
                                nodeKey = lower(rawName); % normalize to lowercase

                                REC = [];
                                switch nodeKey
                                    %% HUMPHREY (6 datasets)
                                    case 'hg19'
                                        Hp_REC = NaN(6,app.NMonths);
                                        Hp_REC(1,[app.Hp_GERECMN]) = app.weightedBasinMean(app.Hp_GERECData, app.Hp_GERECLat);
                                        Hp_REC(2,[app.Hp_GGRECMN]) = app.weightedBasinMean(app.Hp_GGRECData, app.Hp_GGRECLat);
                                        Hp_REC(3,[app.Hp_GMRECMN]) = app.weightedBasinMean(app.Hp_GMRECData, app.Hp_GMRECLat);
                                        Hp_REC(4,[app.Hp_JERECMN]) = app.weightedBasinMean(app.Hp_JERECData, app.Hp_JERECLat);
                                        Hp_REC(5,[app.Hp_JGRECMN]) = app.weightedBasinMean(app.Hp_JGRECData, app.Hp_JGRECLat);
                                        Hp_REC(6,[app.Hp_JMRECMN]) = app.weightedBasinMean(app.Hp_JMRECData, app.Hp_JMRECLat);

                                        % Convert monthly to decadal mean
                                        Hp_REC_decadal = NaN(6, numel(decadeStarts));
                                        for datasetIdx = 1:6
                                            monthly_data = Hp_REC(datasetIdx,:);
                                            for decadeIdx = 1:numel(decadeStarts)
                                                startYear = decadeStarts(decadeIdx);
                                                endYear = min(startYear + 9, tEnd);
                                                % Convert years to month indices
                                                startMonth = (startYear - startYr) * 12 + 1;
                                                endMonth = (endYear - startYr + 1) * 12;
                                                % Ensure we don't exceed data bounds
                                                startMonth = max(startMonth, 1);
                                                endMonth = min(endMonth, length(monthly_data));

                                                decade_data = monthly_data(startMonth:endMonth);
                                                if any(~isnan(decade_data))
                                                    Hp_REC_decadal(datasetIdx,decadeIdx) = mean(decade_data, 'omitnan');
                                                end
                                            end
                                        end

                                        REC = [
                                            min(Hp_REC_decadal, [], 1,'omitnan');
                                            max(Hp_REC_decadal, [], 1,'omitnan');
                                            mean(Hp_REC_decadal, 1,'omitnan')
                                            ];

                                        %% PALAZZOLI (4 datasets)
                                    case 'p25'
                                        Pl_REC = NaN(4,app.NMonths);
                                        Pl_REC(1,[app.PalazzoliLSTMMN])        = app.weightedBasinMean(app.PalazzoliLSTMData, app.PalazzoliLSTMLat);
                                        Pl_REC(2,[app.PalazzoliLSTMnoLCSIFMN]) = app.weightedBasinMean(app.PalazzoliLSTMnoLCSIFData, app.PalazzoliLSTMnoLCSIFLat);
                                        Pl_REC(3,[app.PalazzoliBiLSTMMN])      = app.weightedBasinMean(app.PalazzoliBiLSTMData, app.PalazzoliBiLSTMLat);
                                        Pl_REC(4,[app.PalazzoliBiLSTMnoLCSIFMN]) = app.weightedBasinMean(app.PalazzoliBiLSTMnoLCSIFData, app.PalazzoliBiLSTMnoLCSIFLat);

                                        % Convert monthly to decadal mean
                                        Pl_REC_decadal = NaN(4, numel(decadeStarts));
                                        for datasetIdx = 1:4
                                            monthly_data = Pl_REC(datasetIdx,:);
                                            for decadeIdx = 1:numel(decadeStarts)
                                                startYear = decadeStarts(decadeIdx);
                                                endYear = min(startYear + 9, tEnd);
                                                % Convert years to month indices
                                                startMonth = (startYear - startYr) * 12 + 1;
                                                endMonth = (endYear - startYr + 1) * 12;
                                                % Ensure we don't exceed data bounds
                                                startMonth = max(startMonth, 1);
                                                endMonth = min(endMonth, length(monthly_data));

                                                decade_data = monthly_data(startMonth:endMonth);
                                                if any(~isnan(decade_data))
                                                    Pl_REC_decadal(datasetIdx,decadeIdx) = mean(decade_data, 'omitnan');
                                                end
                                            end
                                        end

                                        REC = [
                                            min(Pl_REC_decadal, [], 1,'omitnan');
                                            max(Pl_REC_decadal, [], 1,'omitnan');
                                            mean(Pl_REC_decadal, 1,'omitnan')
                                            ];

                                        %% LI (single)
                                    case 'l21'
                                        Li_BA = app.weightedBasinMean(app.LiRECData, app.LiRECLat);
                                        Li_REC = NaN(1,app.NMonths);
                                        Li_REC(1,[app.LiRECMN]) = Li_BA;

                                        % Convert monthly to decadal mean
                                        Li_REC_decadal = NaN(1, numel(decadeStarts));
                                        monthly_data = Li_REC(1,:);
                                        for decadeIdx = 1:numel(decadeStarts)
                                            startYear = decadeStarts(decadeIdx);
                                            endYear = min(startYear + 9, tEnd);
                                            % Convert years to month indices
                                            startMonth = (startYear - startYr) * 12 + 1;
                                            endMonth = (endYear - startYr + 1) * 12;
                                            % Ensure we don't exceed data bounds
                                            startMonth = max(startMonth, 1);
                                            endMonth = min(endMonth, length(monthly_data));

                                            decade_data = monthly_data(startMonth:endMonth);
                                            if any(~isnan(decade_data))
                                                Li_REC_decadal(1,decadeIdx) = mean(decade_data, 'omitnan');
                                            end
                                        end
                                        REC = repmat(Li_REC_decadal,3,1);

                                        %% DENG (single)
                                    case 'd23'
                                        Deng_BA = app.weightedBasinMean(app.DengRECData, app.DengRECLat);
                                        Deng_REC = NaN(1,app.NMonths);
                                        Deng_REC(1,[app.DengRECMN]) = Deng_BA;

                                        % Convert monthly to decadal mean
                                        Deng_REC_decadal = NaN(1, numel(decadeStarts));
                                        monthly_data = Deng_REC(1,:);
                                        for decadeIdx = 1:numel(decadeStarts)
                                            startYear = decadeStarts(decadeIdx);
                                            endYear = min(startYear + 9, tEnd);
                                            % Convert years to month indices
                                            startMonth = (startYear - startYr) * 12 + 1;
                                            endMonth = (endYear - startYr + 1) * 12;
                                            % Ensure we don't exceed data bounds
                                            startMonth = max(startMonth, 1);
                                            endMonth = min(endMonth, length(monthly_data));

                                            decade_data = monthly_data(startMonth:endMonth);
                                            if any(~isnan(decade_data))
                                                Deng_REC_decadal(1,decadeIdx) = mean(decade_data, 'omitnan');
                                            end
                                        end
                                        REC = repmat(Deng_REC_decadal,3,1);

                                        %% MANDAL (single)
                                    case 'm25'
                                        Mandal_BA = app.weightedBasinMean(app.MandalRECData, app.MandalRECLat);
                                        Mandal_REC = NaN(1,app.NMonths);
                                        Mandal_REC(1,[app.MandalRECMN]) = Mandal_BA;

                                        % Convert monthly to decadal mean
                                        Mandal_REC_decadal = NaN(1, numel(decadeStarts));
                                        monthly_data = Mandal_REC(1,:);
                                        for decadeIdx = 1:numel(decadeStarts)
                                            startYear = decadeStarts(decadeIdx);
                                            endYear = min(startYear + 9, tEnd);
                                            % Convert years to month indices
                                            startMonth = (startYear - startYr) * 12 + 1;
                                            endMonth = (endYear - startYr + 1) * 12;
                                            % Ensure we don't exceed data bounds
                                            startMonth = max(startMonth, 1);
                                            endMonth = min(endMonth, length(monthly_data));

                                            decade_data = monthly_data(startMonth:endMonth);
                                            if any(~isnan(decade_data))
                                                Mandal_REC_decadal(1,decadeIdx) = mean(decade_data, 'omitnan');
                                            end
                                        end
                                        REC = repmat(Mandal_REC_decadal,3,1);
                                end

                                if isempty(REC)
                                    REC = app.extraREC(rawName, 'Decadal', decadeStarts, tEnd, startYr);
                                    if ~isempty(REC) && isvarname(nodeKey) && ~isfield(colors, nodeKey), colors.(nodeKey) = app.extraColor(rawName); end
                                end
                                if isempty(REC), continue; end
                                REC = app.prepSeries(REC, rawName);
                                % Pick color safely
                                if isfield(colors,nodeKey)
                                    c = colors.(nodeKey);
                                else
                                    c = [0.5 0.5 0.5];
                                end

                                % Fill band (flat since single dataset)
                                hold(app.UIAxes, 'on');

                                if strcmp(nodeKey, 'hg19') || strcmp(nodeKey, 'p25')
                                    % Plot filled area
                                    fill(app.UIAxes, [x fliplr(x)], [REC(2, x) fliplr(REC(1, x))],c, 'FaceAlpha', 0.2, 'EdgeColor', 'none','DisplayName', strcat(rawName," Range"));
                                end

                                % Plot main line
                                plot(app.UIAxes, x, REC(3, x), 'Color', c, 'LineWidth',1.5,'LineStyle','--','DisplayName', strcat(rawName));

                            end

                            % Get selected GRACE datasets
                            selectedNodes = app.TWSA.CheckedNodes;
                            hold(app.UIAxes,'on');
                            % Colors for GRACE datasets (normalized keys)
                            colors = struct( ...
                                'jpl',  [0.2 0.2 0.2], ...  % dark gray
                                'csr',  [0.5 0.5 0.5], ...  % medium gray
                                'gsfc', [0.8 0.8 0.8]);     % light gray
                            markers= struct( ...
                                'jpl',  "o", ...  % dark gray
                                'csr',  "+", ...  % medium gray
                                'gsfc', '*' );     % light gray

                            for i = 1:numel(selectedNodes)
                                % Skip non-leaf nodes
                                if ~isempty(selectedNodes(i).Children), continue; end

                                rawName = strtrim(selectedNodes(i).Text);  % remove spaces
                                nodeKey = lower(rawName);
                                REC = [];
                                switch nodeKey
                                    case 'jpl'
                                        JPL_BA = app.weightedBasinMean(app.JPLTWSData, app.JPLTWSLat);
                                        JPL_TWSA = NaN(1,app.NMonths);
                                        JPL_TWSA(1,[app.JPLTWSMN]) = JPL_BA;
                                        % Convert monthly to decadal mean
                                        JPL_decadal = NaN(1, numel(decadeStarts));
                                        monthly_data = JPL_TWSA(1,:);
                                        for decadeIdx = 1:numel(decadeStarts)
                                            startYear = decadeStarts(decadeIdx);
                                            endYear = min(startYear + 9, tEnd);
                                            % Convert years to month indices
                                            startMonth = (startYear - startYr) * 12 + 1;
                                            endMonth = (endYear - startYr + 1) * 12;
                                            % Ensure we don't exceed data bounds
                                            startMonth = max(startMonth, 1);
                                            endMonth = min(endMonth, length(monthly_data));

                                            decade_data = monthly_data(startMonth:endMonth);
                                            if any(~isnan(decade_data))
                                                JPL_decadal(1,decadeIdx) = mean(decade_data, 'omitnan');
                                            end
                                        end
                                        REC = repmat(JPL_decadal,3,1);

                                    case 'csr'
                                        CSR_BA = app.weightedBasinMean(app.CSRTWSData, app.CSRTWSLat);
                                        CSR_TWSA = NaN(1,app.NMonths);
                                        CSR_TWSA(1,[app.CSRTWSMN]) = CSR_BA;
                                        % Convert monthly to decadal mean
                                        CSR_decadal = NaN(1, numel(decadeStarts));
                                        monthly_data = CSR_TWSA(1,:);
                                        for decadeIdx = 1:numel(decadeStarts)
                                            startYear = decadeStarts(decadeIdx);
                                            endYear = min(startYear + 9, tEnd);
                                            % Convert years to month indices
                                            startMonth = (startYear - startYr) * 12 + 1;
                                            endMonth = (endYear - startYr + 1) * 12;
                                            % Ensure we don't exceed data bounds
                                            startMonth = max(startMonth, 1);
                                            endMonth = min(endMonth, length(monthly_data));

                                            decade_data = monthly_data(startMonth:endMonth);
                                            if any(~isnan(decade_data))
                                                CSR_decadal(1,decadeIdx) = mean(decade_data, 'omitnan');
                                            end
                                        end
                                        REC = repmat(CSR_decadal,3,1);

                                    case 'gsfc'
                                        GSFC_BA = app.weightedBasinMean(app.GFSCTWSData, app.GFSCTWSLat);
                                        GSFC_TWSA = NaN(1,app.NMonths);
                                        GSFC_TWSA(1,[app.GFSCTWSMN]) = GSFC_BA;
                                        % Convert monthly to decadal mean
                                        GSFC_decadal = NaN(1, numel(decadeStarts));
                                        monthly_data = GSFC_TWSA(1,:);
                                        for decadeIdx = 1:numel(decadeStarts)
                                            startYear = decadeStarts(decadeIdx);
                                            endYear = min(startYear + 9, tEnd);
                                            % Convert years to month indices
                                            startMonth = (startYear - startYr) * 12 + 1;
                                            endMonth = (endYear - startYr + 1) * 12;
                                            % Ensure we don't exceed data bounds
                                            startMonth = max(startMonth, 1);
                                            endMonth = min(endMonth, length(monthly_data));

                                            decade_data = monthly_data(startMonth:endMonth);
                                            if any(~isnan(decade_data))
                                                GSFC_decadal(1,decadeIdx) = mean(decade_data, 'omitnan');
                                            end
                                        end
                                        REC = repmat(GSFC_decadal,3,1);

                                    otherwise
                                        REC = app.extraREC(rawName, 'Decadal', decadeStarts, tEnd, startYr);
                                        if ~isempty(REC) && isvarname(nodeKey) && ~isfield(colors, nodeKey), colors.(nodeKey) = app.extraColor(rawName); end

                                end

                                if isempty(REC), continue; end
                                REC = app.prepSeries(REC, rawName);
                                x_plot = 1:size(REC,2);

                                % Choose dataset color (fallback if missing)
                                if isfield(colors, nodeKey)
                                    c = colors.(nodeKey);
                                else
                                    c = [0.5 0.5 0.5];
                                end

                                if isfield(markers, nodeKey)
                                    d = markers.(nodeKey);
                                else
                                    d = 'square';
                                end

                                plot(app.UIAxes, x_plot, REC(3,x_plot), 'Color', c, 'LineWidth', 2,'Marker',d, 'DisplayName', strcat(upper(nodeKey)));
                            end

                            %% ==================== THIS STUDY TREE ====================
                            selectedNodes = app.This_Study.CheckedNodes;
                            hold(app.UIAxes,'on');
                            % Colors for each of your models
                            colors = struct( ...
                                'rf_imd',     [0.0 0.45 0.70], ...   % strong blue
                                'ann_g',      [0.85 0.33 0.10], ...  % bright orange
                                'ann_imd',     [0.93 0.69 0.13], ...  % yellow
                                'rf_g',       [0.49 0.18 0.56]);     % purple

                            for i = 1:numel(selectedNodes)
                                % Skip parent nodes
                                if ~isempty(selectedNodes(i).Children), continue; end

                                rawName = strtrim(selectedNodes(i).Text); % "Best", "ANN", etc.
                                nodeKey = lower(rawName);                 % normalize to lowercase

                                REC = [];
                                switch nodeKey
                                    %% BEST
                                    case 'rf_imd'
                                        Best_BA = app.weightedBasinMean(app.ThisStudyBestData, app.ThisStudyBestLat);
                                        Best_REC = NaN(1,app.NMonths);
                                        Best_REC(1,[app.ThisStudyBestMN]) = Best_BA;
                                        % Convert monthly to decadal mean
                                        Best_decadal = NaN(1, numel(decadeStarts));
                                        monthly_data = Best_REC(1,:);
                                        for decadeIdx = 1:numel(decadeStarts)
                                            startYear = decadeStarts(decadeIdx);
                                            endYear = min(startYear + 9, tEnd);
                                            % Convert years to month indices
                                            startMonth = (startYear - startYr) * 12 + 1;
                                            endMonth = (endYear - startYr + 1) * 12;
                                            % Ensure we don't exceed data bounds
                                            startMonth = max(startMonth, 1);
                                            endMonth = min(endMonth, length(monthly_data));

                                            decade_data = monthly_data(startMonth:endMonth);
                                            if any(~isnan(decade_data))
                                                Best_decadal(1,decadeIdx) = mean(decade_data, 'omitnan');
                                            end
                                        end
                                        REC = repmat(Best_decadal,3,1);

                                        %% ANN
                                    case 'ann_g'
                                        ANN_BA = app.weightedBasinMean(app.ThisStudyANNData, app.ThisStudyANNLat);
                                        ANN_REC = NaN(1,app.NMonths);
                                        ANN_REC(1,[app.ThisStudyANNMN]) = ANN_BA;
                                        % Convert monthly to decadal mean
                                        ANN_decadal = NaN(1, numel(decadeStarts));
                                        monthly_data = ANN_REC(1,:);
                                        for decadeIdx = 1:numel(decadeStarts)
                                            startYear = decadeStarts(decadeIdx);
                                            endYear = min(startYear + 9, tEnd);
                                            % Convert years to month indices
                                            startMonth = (startYear - startYr) * 12 + 1;
                                            endMonth = (endYear - startYr + 1) * 12;
                                            % Ensure we don't exceed data bounds
                                            startMonth = max(startMonth, 1);
                                            endMonth = min(endMonth, length(monthly_data));

                                            decade_data = monthly_data(startMonth:endMonth);
                                            if any(~isnan(decade_data))
                                                ANN_decadal(1,decadeIdx) = mean(decade_data, 'omitnan');
                                            end
                                        end
                                        REC = repmat(ANN_decadal,3,1);

                                        %% LSTM
                                    case 'ann_imd'
                                        LSTM_BA = app.weightedBasinMean(app.ThisStudyLSTMData, app.ThisStudyLSTMLat);
                                        LSTM_REC = NaN(1,app.NMonths);
                                        LSTM_REC(1,[app.ThisStudyLSTMMN]) = LSTM_BA;
                                        % Convert monthly to decadal mean
                                        LSTM_decadal = NaN(1, numel(decadeStarts));
                                        monthly_data = LSTM_REC(1,:);
                                        for decadeIdx = 1:numel(decadeStarts)
                                            startYear = decadeStarts(decadeIdx);
                                            endYear = min(startYear + 9, tEnd);
                                            % Convert years to month indices
                                            startMonth = (startYear - startYr) * 12 + 1;
                                            endMonth = (endYear - startYr + 1) * 12;
                                            % Ensure we don't exceed data bounds
                                            startMonth = max(startMonth, 1);
                                            endMonth = min(endMonth, length(monthly_data));

                                            decade_data = monthly_data(startMonth:endMonth);
                                            if any(~isnan(decade_data))
                                                LSTM_decadal(1,decadeIdx) = mean(decade_data, 'omitnan');
                                            end
                                        end
                                        REC = repmat(LSTM_decadal,3,1);

                                        %% RF
                                    case 'rf_g'
                                        RF_BA = app.weightedBasinMean(app.ThisStudyRFData, app.ThisStudyRFLat);
                                        RF_REC = NaN(1,app.NMonths);
                                        RF_REC(1,[app.ThisStudyRFMN]) = RF_BA;
                                        % Convert monthly to decadal mean
                                        RF_decadal = NaN(1, numel(decadeStarts));
                                        monthly_data = RF_REC(1,:);
                                        for decadeIdx = 1:numel(decadeStarts)
                                            startYear = decadeStarts(decadeIdx);
                                            endYear = min(startYear + 9, tEnd);
                                            % Convert years to month indices
                                            startMonth = (startYear - startYr) * 12 + 1;
                                            endMonth = (endYear - startYr + 1) * 12;
                                            % Ensure we don't exceed data bounds
                                            startMonth = max(startMonth, 1);
                                            endMonth = min(endMonth, length(monthly_data));

                                            decade_data = monthly_data(startMonth:endMonth);
                                            if any(~isnan(decade_data))
                                                RF_decadal(1,decadeIdx) = mean(decade_data, 'omitnan');
                                            end
                                        end
                                        REC = repmat(RF_decadal,3,1);
                                end

                                if isempty(REC)
                                    REC = app.extraREC(rawName, 'Decadal', decadeStarts, tEnd, startYr);
                                    if ~isempty(REC) && isvarname(nodeKey) && ~isfield(colors, nodeKey), colors.(nodeKey) = app.extraColor(rawName); end
                                end
                                if isempty(REC), continue; end
                                REC = app.prepSeries(REC, rawName);
                                % Pick dataset color safely
                                if isfield(colors,nodeKey)
                                    c = colors.(nodeKey);
                                else
                                    c = [0.5 0.5 0.5]; % fallback gray
                                end

                                hold(app.UIAxes,'on');

                                % Mean line
                                plot(app.UIAxes, x, REC(3,x), 'Color', c, 'LineWidth',1.5,'DisplayName', strcat(rawName));

                            end

                            % Axes settings
                            grid(app.UIAxes,'on');
                            app.UIAxes.FontName = 'Times New Roman';
                            app.UIAxes.FontSize = 14;
                            app.UIAxes.XLabel.String = 'Time (Decades)';
                            app.UIAxes.XLabel.FontName = 'Times New Roman';
                            app.UIAxes.XLabel.FontWeight = 'bold';
                            app.UIAxes.XLabel.FontSize = 18;
                            app.UIAxes.YLabel.String = '(R)TWSA (mm)';   % left axis label
                            app.UIAxes.YLabel.FontName = 'Times New Roman';
                            app.UIAxes.YLabel.FontWeight = 'bold';
                            app.UIAxes.YLabel.FontSize = 18;

                            hold(app.UIAxes,'off');

                            %% ==================== PRECIPITATION (inverted, on right axis, with gap to TWS) ====================
                            selectedNodes = app.Precipitation.CheckedNodes;
                            yyaxis(app.UIAxes,'right');
                            yl = ylabel(app.UIAxes,'Precipitation (mm)');  % get handle
                            yl.FontSize = 18;
                            yl.FontName = 'Times New Roman';
                            yl.FontWeight = 'bold';
                            set(app.UIAxes,'YDir','reverse');  % invert the axis so bars grow downward
                            app.UIAxes.YAxis(2).Visible = 'off';  % shown again below if precipitation is plotted

                            precipData = []; precipLabels = {};
                            for i = 1:numel(selectedNodes)
                                if ~isempty(selectedNodes(i).Children), continue; end
                                rawName = strtrim(selectedNodes(i).Text);
                                nodeKey = lower(rawName);
                                clear data

                                switch nodeKey
                                    case 'imd'
                                        % IMD (already in mm monthly) - convert to decadal mean annual precipitation
                                        app.IMD_BA = app.weightedBasinMean(app.IMDData, app.IMDLat);
                                        data_monthly = NaN(1,app.NMonths); data_monthly(1,app.IMDMN) = app.IMD_BA;
                                        % Convert to decadal mean annual precipitation
                                        data = NaN(1, numel(decadeStarts));
                                        for decadeIdx = 1:numel(decadeStarts)
                                            startYear = decadeStarts(decadeIdx);
                                            endYear = min(startYear + 9, tEnd);
                                            % Convert years to month indices
                                            startMonth = (startYear - startYr) * 12 + 1;
                                            endMonth = (endYear - startYr + 1) * 12;
                                            % Ensure we don't exceed data bounds
                                            startMonth = max(startMonth, 1);
                                            endMonth = min(endMonth, length(data_monthly));

                                            decade_data = data_monthly(1,startMonth:endMonth);
                                            if any(~isnan(decade_data))
                                                % Calculate mean annual precipitation for the decade
                                                data(1,decadeIdx) = mean(decade_data, 'omitnan') * 12; % Convert monthly mean to annual equivalent
                                            end
                                        end

                                    case 'gpcp'
                                        % GPCP (mm/month) - convert to decadal mean annual precipitation
                                        app.GPCP_BA = app.weightedBasinMean(app.GPCPData, app.GPCPLat);
                                        data_monthly = NaN(1,app.NMonths); data_monthly(1,app.GPCPMN) = app.GPCP_BA;
                                        % Convert to decadal mean annual precipitation
                                        data = NaN(1, numel(decadeStarts));
                                        for decadeIdx = 1:numel(decadeStarts)
                                            startYear = decadeStarts(decadeIdx);
                                            endYear = min(startYear + 9, tEnd);
                                            % Convert years to month indices
                                            startMonth = (startYear - startYr) * 12 + 1;
                                            endMonth = (endYear - startYr + 1) * 12;
                                            % Ensure we don't exceed data bounds
                                            startMonth = max(startMonth, 1);
                                            endMonth = min(endMonth, length(data_monthly));

                                            decade_data = data_monthly(1,startMonth:endMonth);
                                            if any(~isnan(decade_data))
                                                % Calculate mean annual precipitation for the decade
                                                data(1,decadeIdx) = mean(decade_data, 'omitnan') * 12; % Convert monthly mean to annual equivalent
                                            end
                                        end

                                    case 'era5'
                                        % ERA5 'tp' is meters; convert to mm and then decadal mean annual precipitation
                                        app.ERA5_BA = app.weightedBasinMean(app.ERA5Data, app.ERA5Lat);
                                        data_monthly = NaN(1,app.NMonths); data_monthly(1,app.ERA5MN) = app.ERA5_BA;
                                        % Convert to decadal mean annual precipitation
                                        data = NaN(1, numel(decadeStarts));
                                        for decadeIdx = 1:numel(decadeStarts)
                                            startYear = decadeStarts(decadeIdx);
                                            endYear = min(startYear + 9, tEnd);
                                            % Convert years to month indices
                                            startMonth = (startYear - startYr) * 12 + 1;
                                            endMonth = (endYear - startYr + 1) * 12;
                                            % Ensure we don't exceed data bounds
                                            startMonth = max(startMonth, 1);
                                            endMonth = min(endMonth, length(data_monthly));

                                            decade_data = data_monthly(1,startMonth:endMonth);
                                            if any(~isnan(decade_data))
                                                % Calculate mean annual precipitation for the decade
                                                data(1,decadeIdx) = mean(decade_data, 'omitnan') * 12; % Convert monthly mean to annual equivalent
                                            end
                                        end
                                    otherwise
                                        Rx = app.extraREC(rawName, 'Decadal', decadeStarts, tEnd, startYr, 'precip');
                                        if ~isempty(Rx), data = Rx(3, :); end
                                end

                                if exist('data','var')
                                    precipData   = [precipData; data];    %#ok<AGROW>
                                    precipLabels = [precipLabels; nodeKey]; %#ok<AGROW>
                                end
                            end

                            if ~isempty(precipData)
                                app.UIAxes.YAxis(2).Visible = 'on';
                                % What's selected?
                                nSel      = size(precipData,1);
                                hasIMD    = any(strcmpi(precipLabels,'imd'));
                                % Stats in window
                                p_min  = min(precipData(:,x),[],1,'omitnan');
                                p_max  = max(precipData(:,x),[],1,'omitnan');
                                p_mean = mean(precipData(:,x),1,'omitnan');
                                Pmax   = max(p_max,[],'omitnan');

                                % ---- Plot according to selection rules ----
                                if nSel == 1
                                    % Only one dataset selected
                                    ydata = precipData(1,x);
                                    if strcmpi(precipLabels{1},'imd')
                                        hold(app.UIAxes,'on');
                                        % IMD as open circles (inverted)
                                        bar(app.UIAxes, x, ydata, 0.4, 'FaceColor','none','EdgeColor',[0.2 0.7 0.9],'LineWidth',1.2, 'DisplayName','IMD Precip');
                                        plot(app.UIAxes, x, ydata, 'o', 'Color','k', 'MarkerFaceColor','w','MarkerSize',4,'DisplayName','IMD Precip');
                                    elseif strcmpi(precipLabels{1},'gpcp')
                                        bar(app.UIAxes, x, ydata, 0.4, 'FaceColor','none','EdgeColor',[0.2 0.7 0.9],'LineWidth',1.2, 'DisplayName','GPCP Precip');
                                    else % ERA5
                                        bar(app.UIAxes, x, ydata, 0.4, 'FaceColor','none','EdgeColor',[0.2 0.7 0.9],'LineWidth',1.2, 'DisplayName','ERA5 Precip');
                                    end
                                elseif nSel == 2
                                    % Multiple selected
                                    hold(app.UIAxes,'on');
                                    bar(app.UIAxes, x, p_mean, 0.45, 'FaceColor','none','EdgeColor',[0.2 0.7 0.9],'LineWidth',1.2, 'DisplayName','Mean Precip');
                                    % Whiskers (min-max) behind mean
                                    legendAdded = false;

                                    for k = 1:numel(x)
                                        if ~legendAdded
                                            line(app.UIAxes, [x(k) x(k)], [p_max(k) p_min(k)],'Color',[0.35 0.35 0.35], 'LineWidth',1.0,'LineStyle','-', 'Marker','none', 'DisplayName','Precip Range');
                                            legendAdded = true;
                                        else
                                            line(app.UIAxes, [x(k) x(k)], [p_max(k) p_min(k)],'Color',[0.35 0.35 0.35], 'LineWidth',1.0,'LineStyle','-', 'Marker','none', 'HandleVisibility','off');
                                        end
                                    end

                                    if hasIMD
                                        j = find(strcmpi(precipLabels,'imd'),1);
                                        plot(app.UIAxes, x, precipData(j,x), 'o', 'Color','k', 'MarkerFaceColor','w','MarkerSize',4,'DisplayName','IMD Precip');
                                    end
                                else
                                    hold(app.UIAxes,'on');
                                    bar(app.UIAxes, x, p_mean, 0.45, 'FaceColor','none','EdgeColor',[0.2 0.7 0.9],'LineWidth',1.2, 'DisplayName','Mean Precip');
                                    j = find(strcmpi(precipLabels,'imd'),1);
                                    plot(app.UIAxes, x, precipData(j,x), 'o', 'Color','k', 'MarkerFaceColor','w','MarkerSize',4,'DisplayName','IMD Precip');
                                    legendAdded = false;

                                    for k = 1:numel(x)
                                        if ~legendAdded
                                            line(app.UIAxes, [x(k) x(k)], [p_max(k) p_min(k)],'Color',[0.35 0.35 0.35], 'LineWidth',1.0,'LineStyle','-', 'Marker','none', 'DisplayName','Precip Range');
                                            legendAdded = true;
                                        else
                                            line(app.UIAxes, [x(k) x(k)], [p_max(k) p_min(k)],'Color',[0.35 0.35 0.35], 'LineWidth',1.0,'LineStyle','-', 'Marker','none', 'HandleVisibility','off');
                                        end
                                    end
                                end

                                % ---------- Dynamic Axis coordination (TWSA + Precip Gap) ----------
                                yyaxis(app.UIAxes,'left');

                                % Collect ALL TWSA data from plotted series in the selected window
                                allTWSA = [];
                                h = findall(app.UIAxes,'Type','Line'); % get plotted lines
                                for k = 1:numel(h)
                                    ydata = h(k).YData;
                                    xdata = h(k).XData;
                                    % only keep values within the x window
                                    mask = (xdata >= min(x) & xdata <= max(x));
                                    if any(mask)
                                        allTWSA = [allTWSA, ydata(mask)];
                                    end
                                end

                                if ~isempty(allTWSA)
                                    % Dynamic limits based on selected time window
                                    twsMin = min(allTWSA, [], 'omitnan');
                                    twsMax = max(allTWSA, [], 'omitnan');
                                    % Add padding for readability
                                    pad = 0.15 * (twsMax - twsMin);
                                    twsLimits = [twsMin - pad, twsMax + pad];

                                    % Apply limits to left axis
                                    ylim(app.UIAxes, app.validLimits(twsLimits));

                                    % Dynamic ticks
                                    step = app.niceStep((twsMax - twsMin) / 5);
                                    app.UIAxes.YTick = (ceil(twsMin/step):floor(twsMax/step)) * step;

                                    % -------- Right axis (precipitation, inverted, with gap) --------
                                    yyaxis(app.UIAxes,'right');
                                    Pmax = max(p_max,[],'omitnan');
                                    gap  = 1.2 * (twsLimits(2) - twsLimits(1)); % proportional gap
                                    ylim(app.UIAxes, app.validLimits([0 Pmax + gap]));
                                    yticks(app.UIAxes, 0:app.niceStep(Pmax/5):Pmax);
                                end
                            end

                            app.restoreXTicks();
                            app.plotSelectionMean(x);
                            app.drawUncertaintyBand(x);
                            % Ensure grid and axis font
                            grid(app.UIAxes, 'on');
                            app.UIAxes.FontName = 'Times New Roman';
                            app.UIAxes.FontSize = 18* scale;;

                            % Axis labels
                            app.UIAxes.XLabel.String = 'Time (Decades)';
                            app.UIAxes.XLabel.FontName = 'Times New Roman';
                            app.UIAxes.XLabel.FontWeight = 'bold';
                            app.UIAxes.XLabel.FontSize = 18* scale;;

                            % Create legend AFTER plotting
                            lg = legend(app.UIAxes, 'show');
                            % Legend configuration
                            lg.NumColumns = 9; % fallback
                            lg.Location    = 'southoutside';
                            lg.Orientation = 'horizontal';
                            lg.Box         = 'on';
                            lg.Interpreter = 'none';
                            lg.AutoUpdate  = 'off';
                            lg.FontName    = 'Times New Roman';
                            lg.FontWeight  = 'bold';

                            if exist('scale','var') && ~isempty(scale)
                                lg.FontSize = 10* scale;
                            else
                                lg.FontSize = 12; % fallback
                            end

                            hold(app.UIAxes, 'off');

                    end

                case 'Spatial'
                    %% ==================== INITIALIZE ====================
                    cla(app.UIAxes,'reset');
                    hold(app.UIAxes,'on');

                    % Time axis (master monthly line: Jan-1901 ... Dec-2025)
                    startDate   = datetime(1901,1,1);
                    endDate     = app.DataEndDate;
                    allTimeDates = startDate:calmonths(1):endDate;  % length = 1500

                    % Slider-selected window
                    sIdx = round(app.TimeSpan19012025Slider.Value(1));
                    eIdx = round(app.TimeSpan19012025Slider.Value(2));
                    sIdx = max(sIdx,1);
                    eIdx = min(eIdx, numel(allTimeDates));

                    % Numeric time in **years** from window start (used for slopes in mm/yr)
                    winDates = allTimeDates(sIdx:eIdx);
                    t = years(winDates - winDates(1));  % column t has units of years
                    x= sIdx:eIdx;
                    % Retrieve the selected basin
                    selectedBasin = app.SelectedRegionName;
                    % Load shapefile data
                    basins = app.Basins;

                    % Find the polygon corresponding to the selected basin
                    basinPolygon = app.SelectedRegionPolygon;

                    % if isempty(basinPolygon)
                    %     uialert(app.UIFigure, ...
                    %         {'Please select a basin.', ...
                    %          'If selected, please ensure the selected', ...
                    %          'basin is available in the shapefile.'}, ...
                    %         'Warning', 'Icon','warning');
                    %     return;  % <<< Stop execution here
                    % end
                    % ==================== SELECTION VALIDATION ====================
                    % Collect all selected leaf nodes across all categories
                    selectedRTWSA = app.RTWSA.CheckedNodes;
                    selectedTWSA  = app.TWSA.CheckedNodes;
                    selectedThis  = app.This_Study.CheckedNodes;

                    % Combine only leaf nodes (no parents)
                    allSelected = [selectedRTWSA(~arrayfun(@(n) ~isempty(n.Children), selectedRTWSA)); ...
                        selectedTWSA(~arrayfun(@(n) ~isempty(n.Children), selectedTWSA)); ...
                        selectedThis(~arrayfun(@(n) ~isempty(n.Children), selectedThis))];

                    % Check how many datasets are selected
                    if numel(allSelected) > 1
                        uialert(app.UIFigure, ...
                            {'Spatial plots are available for one dataset at a time.', ...
                            'Please select only one dataset and try again.'}, ...
                            'Multiple Selections Detected', ...
                            'Icon', 'warning');
                        return;  % <<< Stop execution before any plotting
                    end

                    %% ==================== RECONSTRUCTED TREE ====================
                    selectedNodes = app.RTWSA.CheckedNodes;
                    for i = 1:numel(selectedNodes)
                        % Skip parent nodes
                        if ~isempty(selectedNodes(i).Children), continue; end
                        rawName = strtrim(selectedNodes(i).Text); % clean up
                        nodeKey = lower(rawName); % normalize to lowercase
                        switch nodeKey
                            %% HUMPHREY (6 datasets)
                            case 'hg19'
                                cla(app.UIAxes);
                                Hp_GERECmasked = app.Hp_GERECData;
                                latHp_GEREC = app.Hp_GERECLat;
                                lonHp_GEREC = app.Hp_GERECLon;
                                Hp_GEREC = NaN(size(latHp_GEREC,1), app.NMonths);
                                Hp_GEREC(:,[app.Hp_GERECMN])= Hp_GERECmasked;
                                Hp_GERECmean=mean(Hp_GEREC(:,x),2,'omitnan');
                                plotSpatialBasinMap(app, lonHp_GEREC, latHp_GEREC, Hp_GERECmean, basinPolygon, ...
                                    'Humphrey Basin Mean (selected timespan)');

                                %% PALAZZOLI (LSTM)
                            case 'p25'
                                % --- 1. Apply basin mask with coordinates ---
                                Pl_RECmasked =app.PalazzoliLSTMData;
                                latPl_REC=app.PalazzoliLSTMLat;
                                lonPl_REC=app.PalazzoliLSTMLon;

                                % Allocate container
                                Pl_REC = NaN(size(latPl_REC,1), app.NMonths);
                                Pl_REC(:,[app.PalazzoliLSTMMN]) = Pl_RECmasked;   % already in mm (converted at load)

                                % Basin mean for selected time indices (x from slider)
                                Pl_RECmean = mean(Pl_REC(:,x),2,'omitnan');

                                plotSpatialBasinMap(app, lonPl_REC, latPl_REC, Pl_RECmean, basinPolygon, ...
                                    'Palazzoli Basin Mean (selected timespan)');
                                %% LI (single)
                            case 'l21'
                                % --- 1. Apply basin mask to Li data ---
                                Li_RECmasked = app.LiRECData;
                                latLi_REC = app.LiRECLat;
                                lonLi_REC = app.LiRECLon;
                                % Allocate container (like Hp_GEREC)
                                Li_REC = NaN(size(latLi_REC,1), app.NMonths);
                                Li_REC(:,[app.LiRECMN]) = Li_RECmasked;

                                % Basin mean across selected time indices (x is from slider)
                                Li_RECmean = mean(Li_REC(:,x),2,'omitnan');

                                plotSpatialBasinMap(app, lonLi_REC, latLi_REC, Li_RECmean, basinPolygon, ...
                                    'Li Basin Mean (selected timespan)');

                                %% DENG (single)
                            case 'd23'
                                % --- 1. Apply basin mask with coordinates ---
                                Deng_RECmasked = app.DengRECData;
                                latDeng_REC = app.DengRECLat;
                                lonDeng_REC = app.DengRECLon;

                                % Allocate container (similar to Li/Hp)
                                Deng_REC = NaN(size(latDeng_REC,1), app.NMonths);
                                Deng_REC(:,[app.DengRECMN]) = Deng_RECmasked;

                                % Basin mean across selected time indices (x is from slider)
                                Deng_RECmean = mean(Deng_REC(:,x),2,'omitnan');
                                plotSpatialBasinMap(app, lonDeng_REC, latDeng_REC, Deng_RECmean, basinPolygon, ...
                                    'Deng Basin Mean (selected timespan)');

                                %
                                %% MANDAL (single)
                            case 'm25'
                                % --- 1. Apply basin mask with coordinates ---
                                Mandal_RECmasked = app.MandalRECData;
                                latMandal_REC = app.MandalRECLat;
                                lonMandal_REC = app.MandalRECLon;
                                % Allocate container (same style as hp/li/deng)
                                Mandal_REC = NaN(size(latMandal_REC,1), app.NMonths);
                                Mandal_REC(:,[app.MandalRECMN]) = Mandal_RECmasked;

                                % Basin mean for selected time indices (x from slider)
                                Mandal_RECmean = mean(Mandal_REC(:,x),2,'omitnan');
                                % Plot spatial map
                                plotSpatialBasinMap(app, lonMandal_REC, latMandal_REC, Mandal_RECmean, basinPolygon, ...
                                    'Mandal Basin Mean (selected timespan)');

                        end
                    end
                    % Get selected GRACE datasets
                    selectedNodes = app.TWSA.CheckedNodes;
                    hold(app.UIAxes,'on');
                    for i = 1:numel(selectedNodes)
                        % Skip non-leaf nodes
                        if ~isempty(selectedNodes(i).Children), continue; end

                        rawName = strtrim(selectedNodes(i).Text);  % remove spaces
                        nodeKey = lower(rawName);
                        switch nodeKey
                            %% JPL (mascon)
                            case 'jpl'
                                JPL_masked = app.JPLTWSData;
                                latJPL = app.JPLTWSLat;
                                lonJPL = app.JPLTWSLon;


                                JPL_REC = NaN(size(latJPL,1), app.NMonths);
                                JPL_REC(:,app.JPLTWSMN) = JPL_masked;

                                JPLmean = mean(JPL_REC(:,x),2,'omitnan');

                                % Interpolation + plotting
                                plotSpatialBasinMap(app, lonJPL, latJPL, JPLmean, basinPolygon, ...
                                    'JPL Mascon Basin Mean (selected timespan)');

                                %% CSR (mascon)
                            case 'csr'
                                CSR_masked = app.CSRTWSData;
                                latCSR = app.CSRTWSLat;
                                lonCSR = app.CSRTWSLon;
                                CSR_REC = NaN(size(latCSR,1), app.NMonths);
                                CSR_REC(:,app.CSRTWSMN) = CSR_masked;

                                CSRmean = mean(CSR_REC(:,x),2,'omitnan');

                                % Interpolation + plotting
                                plotSpatialBasinMap(app, lonCSR, latCSR, CSRmean, basinPolygon, ...
                                    'CSR Mascon Basin Mean (selected timespan)');

                                %% GSFC (mascon)
                            case 'gsfc'
                                GSFC_masked = app.GFSCTWSData;
                                latGSFC = app.GFSCTWSLat;
                                lonGSFC = app.GFSCTWSLon;
                                GSFC_REC = NaN(size(latGSFC,1), app.NMonths);
                                GSFC_REC(:,app.GFSCTWSMN) = GSFC_masked;

                                GSFCmean = mean(GSFC_REC(:,x),2,'omitnan');

                                % Interpolation + plotting
                                plotSpatialBasinMap(app, lonGSFC, latGSFC, GSFCmean, basinPolygon, ...
                                    'GSFC Mascon Basin Mean (selected timespan)');
                        end
                    end
                    selectedNodes = app.This_Study.CheckedNodes;
                    hold(app.UIAxes,'on');

                    for i = 1:numel(selectedNodes)
                        % Skip parent nodes
                        if ~isempty(selectedNodes(i).Children), continue; end

                        rawName = strtrim(selectedNodes(i).Text); % "Best", "ANN", etc.
                        nodeKey = lower(rawName);                 % normalize to lowercase
                        switch nodeKey
                            %% BEST
                            case 'rf_imd'
                                Best_masked = app.ThisStudyBestData;
                                latBest = app.ThisStudyBestLat;
                                lonBest = app.ThisStudyBestLon;

                                Best_REC = NaN(size(latBest,1), app.NMonths);
                                Best_REC(:,app.ThisStudyBestMN) = Best_masked;

                                BestMean = mean(Best_REC(:,x),2,'omitnan');

                                % Plot spatial map
                                plotSpatialBasinMap(app, lonBest, latBest, BestMean, basinPolygon, ...
                                    'BEST Basin Mean (selected timespan)');

                                %% ANN
                            case 'ann_g'
                                ANN_masked = app.ThisStudyANNData;
                                latANN = app.ThisStudyANNLat;
                                lonANN = app.ThisStudyANNLon;


                                ANN_REC = NaN(size(latANN,1), app.NMonths);
                                ANN_REC(:,app.ThisStudyANNMN) = ANN_masked;

                                ANNMean = mean(ANN_REC(:,x),2,'omitnan');

                                % Plot spatial map
                                plotSpatialBasinMap(app, lonANN, latANN, ANNMean, basinPolygon, ...
                                    'ANN Basin Mean (selected timespan)');

                                %% LSTM
                            case 'ann_imd'
                                LSTM_masked = app.ThisStudyLSTMData;
                                latLSTM = app.ThisStudyLSTMLat;
                                lonLSTM = app.ThisStudyLSTMLon;

                                LSTM_REC = NaN(size(latLSTM,1), app.NMonths);
                                LSTM_REC(:,app.ThisStudyLSTMMN) = LSTM_masked;

                                LSTMMean = mean(LSTM_REC(:,x),2,'omitnan');

                                % Plot spatial map
                                plotSpatialBasinMap(app, lonLSTM, latLSTM, LSTMMean, basinPolygon, ...
                                    'LSTM Basin Mean (selected timespan)');

                                %% RF
                            case 'rf_g'
                                RF_masked = app.ThisStudyRFData;
                                latRF = app.ThisStudyRFLat;
                                lonRF = app.ThisStudyRFLon;

                                RF_REC = NaN(size(latRF,1), app.NMonths);
                                RF_REC(:,app.ThisStudyRFMN) = RF_masked;

                                RFMean = mean(RF_REC(:,x),2,'omitnan');

                                % Plot spatial map
                                plotSpatialBasinMap(app, lonRF, latRF, RFMean, basinPolygon, ...
                                    'RF Basin Mean (selected timespan)');
                        end
                    end
                case 'Regional Mean'
                    cla(app.UIAxes, 'reset');
                    hold(app.UIAxes, 'on');

                    % Check if more than one dataset is selected
                    totalSelected = 0;

                    % Count selected nodes from all sections
                    selectedNodesRTWSA = app.RTWSA.CheckedNodes;
                    for i = 1:numel(selectedNodesRTWSA)
                        if isempty(selectedNodesRTWSA(i).Children)
                            totalSelected = totalSelected + 1;
                        end
                    end

                    selectedNodesTWSA = app.TWSA.CheckedNodes;
                    for i = 1:numel(selectedNodesTWSA)
                        if isempty(selectedNodesTWSA(i).Children)
                            totalSelected = totalSelected + 1;
                        end
                    end

                    selectedNodesThisStudy = app.This_Study.CheckedNodes;
                    for i = 1:numel(selectedNodesThisStudy)
                        if isempty(selectedNodesThisStudy(i).Children)
                            totalSelected = totalSelected + 1;
                        end
                    end

                    % If more than one dataset selected, show warning and return
                    if totalSelected > 1
                        uialert(app.UIFigure, ...
                            'Please check only one dataset at a time for Regional Mean plot.', ...
                            'Multiple Datasets Selected', 'Icon', 'warning');
                        hold(app.UIAxes, 'off');
                        return;
                    end

                    % Define the starting and ending dates for the slider scale
                    startDate = datetime(1901, 1, 1); % Start date (01-1901)
                    endDate = app.DataEndDate;  % End date (12-2025)
                    % Generate all months between the start and end dates
                    allTimeDates = startDate:calmonths(1):endDate;
                    % Get selected time range from slider
                    sIdx = round(app.TimeSpan19012025Slider.Value(1));
                    eIdx = round(app.TimeSpan19012025Slider.Value(2));
                    sIdx = max(sIdx,1);
                    eIdx = min(eIdx, numel(allTimeDates));
                    selectedTimeRange = allTimeDates(sIdx:eIdx);
                    x = sIdx:eIdx;
                    % Get start & end years of current visible time range
                    tStart = year(selectedTimeRange(1));
                    tEnd   = year(selectedTimeRange(end));
                    xlim(app.UIAxes, app.validLimits([sIdx eIdx]));
                    % Calculate total span in years
                    spanYears = tEnd - tStart;

                    % Choose a step size dynamically (prevent overlap)
                    if spanYears > 40
                        step = 10;   % e.g., large range → coarser ticks
                    elseif spanYears > 20
                        step = 5;
                    elseif spanYears > 10
                        step = 2;
                    else
                        step = 1;    % short range → finer ticks
                    end

                    % Define ticks
                    tickYears = tStart:step:tEnd;

                    % % Axis ticks every 2 years
                    % tickYears = year(selectedTimeRange(1)) : 2 : year(selectedTimeRange(end));
                    xt = datetime(tickYears, 1, 1);
                    % Convert datetime to indices relative to allTimeDates
                    [~, idxTicks] = ismember(xt, allTimeDates);
                    % Apply ticks and labels
                    app.UIAxes.XTick = idxTicks;
                    app.UIAxes.XTickLabel = cellstr(datestr(xt, 'yyyy'));

                    % Initialize variables for regional plot
                    regionalData = [];
                    regionalLats = [];
                    datasetName = '';

                    %% ==================== PROCESS RECONSTRUCTED TREE DATA ====================
                    selectedNodes = app.RTWSA.CheckedNodes;
                    for i = 1:numel(selectedNodes)
                        if ~isempty(selectedNodes(i).Children), continue; end

                        rawName = strtrim(selectedNodes(i).Text);
                        nodeKey = lower(rawName);

                        switch nodeKey
                            %% HUMPHREY (6 datasets)
                            case 'hg19'
                                Hp_GERECmasked = app.Hp_GERECData;
                                latHp_GEREC = app.Hp_GERECLat;
                                lonHp_GEREC = app.Hp_GERECLon;

                                if ~isempty(Hp_GERECmasked)
                                    % Create full timeline container
                                    Hp_GEREC = NaN(size(latHp_GEREC,1), app.NMonths);
                                    Hp_GEREC(:, app.Hp_GERECMN) = Hp_GERECmasked;

                                    % Extract selected time range
                                    Hp_GEREC_selected = Hp_GEREC(:, x);

                                    % Group by latitude and compute regional mean (latitude-time matrix)
                                    [uniqueLats, ~, idx] = unique(latHp_GEREC);
                                    regionalMeanData = zeros(length(uniqueLats), length(x));

                                    for j = 1:length(uniqueLats)
                                        latMask = (latHp_GEREC == uniqueLats(j));
                                        % Average over all points at this latitude (regional mean)
                                        regionalMeanData(j, :) = mean(Hp_GEREC_selected(latMask, :), 1, 'omitnan');
                                    end

                                    regionalData = regionalMeanData;
                                    regionalLats = uniqueLats;
                                    datasetName = 'Humphrey et al. 2019';
                                end

                                %% PALAZZOLI (LSTM)
                            case 'p25'
                                Pl_RECmasked =app.PalazzoliLSTMData;
                                latPl_REC=app.PalazzoliLSTMLat;
                                lonPl_REC=app.PalazzoliLSTMLon;
                                if ~isempty(Pl_RECmasked)
                                    Pl_REC = NaN(size(latPl_REC,1), app.NMonths);
                                    Pl_REC(:, app.PalazzoliLSTMMN) = Pl_RECmasked;

                                    Pl_REC_selected = Pl_REC(:, x);

                                    [uniqueLats, ~, idx] = unique(latPl_REC);
                                    regionalMeanData = zeros(length(uniqueLats), length(x));

                                    for j = 1:length(uniqueLats)
                                        latMask = (latPl_REC == uniqueLats(j));
                                        regionalMeanData(j, :) = mean(Pl_REC_selected(latMask, :), 1, 'omitnan');
                                    end

                                    regionalData = regionalMeanData;
                                    regionalLats = uniqueLats;
                                    datasetName = 'Palazzoli et al. 2025';
                                end

                                %% LI (single)
                            case 'l21'
                                Li_RECmasked = app.LiRECData;
                                latLi_REC = app.LiRECLat;
                                lonLi_REC = app.LiRECLon;
                                if ~isempty(Li_RECmasked)
                                    Li_REC = NaN(size(latLi_REC,1), app.NMonths);
                                    Li_REC(:, app.LiRECMN) = Li_RECmasked;

                                    Li_REC_selected = Li_REC(:, x);

                                    [uniqueLats, ~, idx] = unique(latLi_REC);
                                    regionalMeanData = zeros(length(uniqueLats), length(x));

                                    for j = 1:length(uniqueLats)
                                        latMask = (latLi_REC == uniqueLats(j));
                                        regionalMeanData(j, :) = mean(Li_REC_selected(latMask, :), 1, 'omitnan');
                                    end

                                    regionalData = regionalMeanData;
                                    regionalLats = uniqueLats;
                                    datasetName = 'Li et al. 2021';
                                end

                                %% DENG (single)
                            case 'd23'
                                Deng_RECmasked = app.DengRECData;
                                latDeng_REC = app.DengRECLat;
                                lonDeng_REC = app.DengRECLon;

                                if ~isempty(Deng_RECmasked)
                                    Deng_REC = NaN(size(latDeng_REC,1), app.NMonths);
                                    Deng_REC(:, app.DengRECMN) = Deng_RECmasked;

                                    Deng_REC_selected = Deng_REC(:, x);

                                    [uniqueLats, ~, idx] = unique(latDeng_REC);
                                    regionalMeanData = zeros(length(uniqueLats), length(x));

                                    for j = 1:length(uniqueLats)
                                        latMask = (latDeng_REC == uniqueLats(j));
                                        regionalMeanData(j, :) = mean(Deng_REC_selected(latMask, :), 1, 'omitnan');
                                    end

                                    regionalData = regionalMeanData;
                                    regionalLats = uniqueLats;
                                    datasetName = 'Deng et al. 2023';
                                end

                                %% MANDAL (single)
                            case 'm25'
                                Mandal_RECmasked = app.MandalRECData;
                                latMandal_REC = app.MandalRECLat;
                                lonMandal_REC = app.MandalRECLon;
                                if ~isempty(Mandal_RECmasked)
                                    Mandal_REC = NaN(size(latMandal_REC,1), app.NMonths);
                                    Mandal_REC(:, app.MandalRECMN) = Mandal_RECmasked;

                                    Mandal_REC_selected = Mandal_REC(:, x);

                                    [uniqueLats, ~, idx] = unique(latMandal_REC);
                                    regionalMeanData = zeros(length(uniqueLats), length(x));

                                    for j = 1:length(uniqueLats)
                                        latMask = (latMandal_REC == uniqueLats(j));
                                        regionalMeanData(j, :) = mean(Mandal_REC_selected(latMask, :), 1, 'omitnan');
                                    end

                                    regionalData = regionalMeanData;
                                    regionalLats = uniqueLats;
                                    datasetName = 'Mandal et al. 2025';
                                end
                        end

                        if ~isempty(regionalData)
                            break; % Only process first selected dataset
                        end
                    end

                    %% ==================== PROCESS GRACE DATA ====================
                    if isempty(regionalData)
                        selectedNodes = app.TWSA.CheckedNodes;
                        for i = 1:numel(selectedNodes)
                            if ~isempty(selectedNodes(i).Children), continue; end

                            rawName = strtrim(selectedNodes(i).Text);
                            nodeKey = lower(rawName);

                            switch nodeKey
                                %% JPL (mascon)
                                case 'jpl'
                                    JPL_masked = app.JPLTWSData;
                                    latJPL = app.JPLTWSLat;
                                    lonJPL = app.JPLTWSLon;
                                    if ~isempty(JPL_masked)
                                        JPL_REC = NaN(size(latJPL,1), app.NMonths);
                                        JPL_REC(:, app.JPLTWSMN) = JPL_masked;

                                        JPL_selected = JPL_REC(:, x);

                                        [uniqueLats, ~, idx] = unique(latJPL);
                                        regionalMeanData = zeros(length(uniqueLats), length(x));

                                        for j = 1:length(uniqueLats)
                                            latMask = (latJPL == uniqueLats(j));
                                            regionalMeanData(j, :) = mean(JPL_selected(latMask, :), 1, 'omitnan');
                                        end

                                        regionalData = regionalMeanData;
                                        regionalLats = uniqueLats;
                                        datasetName = 'JPL Mascon';
                                    end

                                    %% CSR (mascon)
                                case 'csr'
                                    CSR_masked = app.CSRTWSData;
                                    latCSR = app.CSRTWSLat;
                                    lonCSR = app.CSRTWSLon;

                                    if ~isempty(CSR_masked)
                                        CSR_REC = NaN(size(latCSR,1), app.NMonths);
                                        CSR_REC(:, app.CSRTWSMN) = CSR_masked;

                                        CSR_selected = CSR_REC(:, x);

                                        [uniqueLats, ~, idx] = unique(latCSR);
                                        regionalMeanData = zeros(length(uniqueLats), length(x));

                                        for j = 1:length(uniqueLats)
                                            latMask = (latCSR == uniqueLats(j));
                                            regionalMeanData(j, :) = mean(CSR_selected(latMask, :), 1, 'omitnan');
                                        end

                                        regionalData = regionalMeanData;
                                        regionalLats = uniqueLats;
                                        datasetName = 'CSR Mascon';
                                    end

                                    %% GSFC (mascon)
                                case 'gsfc'
                                    GSFC_masked = app.GFSCTWSData;
                                    latGSFC = app.GFSCTWSLat;
                                    lonGSFC = app.GFSCTWSLon;
                                    if ~isempty(GSFC_masked)
                                        GSFC_REC = NaN(size(latGSFC,1), app.NMonths);
                                        GSFC_REC(:, app.GFSCTWSMN) = GSFC_masked;

                                        GSFC_selected = GSFC_REC(:, x);

                                        [uniqueLats, ~, idx] = unique(latGSFC);
                                        regionalMeanData = zeros(length(uniqueLats), length(x));

                                        for j = 1:length(uniqueLats)
                                            latMask = (latGSFC == uniqueLats(j));
                                            regionalMeanData(j, :) = mean(GSFC_selected(latMask, :), 1, 'omitnan');
                                        end

                                        regionalData = regionalMeanData;
                                        regionalLats = uniqueLats;
                                        datasetName = 'GSFC Mascon';
                                    end
                            end

                            if ~isempty(regionalData)
                                break;
                            end
                        end
                    end

                    %% ==================== PROCESS THIS STUDY DATA ====================
                    if isempty(regionalData)
                        selectedNodes = app.This_Study.CheckedNodes;
                        for i = 1:numel(selectedNodes)
                            if ~isempty(selectedNodes(i).Children), continue; end

                            rawName = strtrim(selectedNodes(i).Text);
                            nodeKey = lower(rawName);

                            switch nodeKey
                                %% BEST
                                case 'rf_imd'
                                    Best_masked = app.ThisStudyBestData;
                                    latBest = app.ThisStudyBestLat;
                                    lonBest = app.ThisStudyBestLon;
                                    if ~isempty(Best_masked)
                                        Best_REC = NaN(size(latBest,1), app.NMonths);
                                        Best_REC(:, app.ThisStudyBestMN) = Best_masked;

                                        Best_selected = Best_REC(:, x);

                                        [uniqueLats, ~, idx] = unique(latBest);
                                        regionalMeanData = zeros(length(uniqueLats), length(x));

                                        for j = 1:length(uniqueLats)
                                            latMask = (latBest == uniqueLats(j));
                                            regionalMeanData(j, :) = mean(Best_selected(latMask, :), 1, 'omitnan');
                                        end

                                        regionalData = regionalMeanData;
                                        regionalLats = uniqueLats;
                                        datasetName = 'RF_IMD (This Study)';
                                    end

                                    %% ANN
                                case 'ann_g'
                                    ANN_masked = app.ThisStudyANNData;
                                    latANN = app.ThisStudyANNLat;
                                    lonANN = app.ThisStudyANNLon;

                                    if ~isempty(ANN_masked)
                                        ANN_REC = NaN(size(latANN,1), app.NMonths);
                                        ANN_REC(:, app.ThisStudyANNMN) = ANN_masked;

                                        ANN_selected = ANN_REC(:, x);

                                        [uniqueLats, ~, idx] = unique(latANN);
                                        regionalMeanData = zeros(length(uniqueLats), length(x));

                                        for j = 1:length(uniqueLats)
                                            latMask = (latANN == uniqueLats(j));
                                            regionalMeanData(j, :) = mean(ANN_selected(latMask, :), 1, 'omitnan');
                                        end

                                        regionalData = regionalMeanData;
                                        regionalLats = uniqueLats;
                                        datasetName = 'ANN_GLDAS (This Study)';
                                    end

                                    %% LSTM
                                case 'ann_imd'
                                    LSTM_masked = app.ThisStudyLSTMData;
                                    latLSTM = app.ThisStudyLSTMLat;
                                    lonLSTM = app.ThisStudyLSTMLon;

                                    if ~isempty(LSTM_masked)
                                        LSTM_REC = NaN(size(latLSTM,1), app.NMonths);
                                        LSTM_REC(:, app.ThisStudyLSTMMN) = LSTM_masked;

                                        LSTM_selected = LSTM_REC(:, x);

                                        [uniqueLats, ~, idx] = unique(latLSTM);
                                        regionalMeanData = zeros(length(uniqueLats), length(x));

                                        for j = 1:length(uniqueLats)
                                            latMask = (latLSTM == uniqueLats(j));
                                            regionalMeanData(j, :) = mean(LSTM_selected(latMask, :), 1, 'omitnan');
                                        end

                                        regionalData = regionalMeanData;
                                        regionalLats = uniqueLats;
                                        datasetName = 'ANN_IMD (This Study)';
                                    end

                                    %% RF
                                case 'rf_g'
                                    RF_masked = app.ThisStudyRFData;
                                    latRF = app.ThisStudyRFLat;
                                    lonRF = app.ThisStudyRFLon;

                                    if ~isempty(RF_masked)
                                        RF_REC = NaN(size(latRF,1), app.NMonths);
                                        RF_REC(:, app.ThisStudyRFMN) = RF_masked;

                                        RF_selected = RF_REC(:, x);

                                        [uniqueLats, ~, idx] = unique(latRF);
                                        regionalMeanData = zeros(length(uniqueLats), length(x));

                                        for j = 1:length(uniqueLats)
                                            latMask = (latRF == uniqueLats(j));
                                            regionalMeanData(j, :) = mean(RF_selected(latMask, :), 1, 'omitnan');
                                        end

                                        regionalData = regionalMeanData;
                                        regionalLats = uniqueLats;
                                        datasetName = 'RF_GLDAS (This Study)';
                                    end
                            end

                            if ~isempty(regionalData)
                                break;
                            end
                        end
                    end


                    %% ==================== CREATE REGIONAL MEAN CONTOUR PLOT ====================
                    if ~isempty(regionalData) && ~isempty(regionalLats)
                        % Convert datetime to simple year numbers
                        if isdatetime(selectedTimeRange)
                            numericTime = year(selectedTimeRange);
                        else
                            numericTime = double(selectedTimeRange);
                        end

                        % Ensure other variables are numeric
                        regionalLats = double(regionalLats);
                        regionalData = double(regionalData);


                        % Replace NaN with a sentinel value outside data range
                        dataMin = min(regionalData(:), [], 'omitnan');
                        dataMax = max(regionalData(:), [], 'omitnan');
                        maskValue = 0; %dataMin - 999; % something way below min

                        regionalDataMasked = regionalData;
                        % regionalDataMasked(isnan(regionalData)) = maskValue;

                        [T, L] = meshgrid(x, regionalLats);
                        % Clear the axes before plotting
                        cla(app.UIAxes);

                        % Ensure the axes are held correctly
                        hold(app.UIAxes, 'on');
                        contourf(app.UIAxes, T, L, regionalDataMasked, 5, 'LineStyle', 'none');
                        baseColors = [...
                            103 0   31;   % dark red
                            178 24  43;   % medium red
                            214 96  77;   % light red
                            244 165 130;  % very light red
                            247 247 247;  % white
                            146 197 222;  % light blue
                            67  147 195;  % medium blue
                            33  102 172;  % darker blue
                            5   48  97];  % darkest blue

                        % Normalize to [0,1]
                        baseColors = baseColors ./ 255;

                        % --- Interpolate colormap ---
                        x  = linspace(0, 1, size(baseColors,1));
                        xi = linspace(0, 1, 256);
                        cmap = interp1(x, baseColors, xi, 'linear');
                        colormap(app.UIAxes, cmap);
                        colorbar(app.UIAxes);
                        % --- Symmetric color axis ---

                        cabs = max(abs([dataMin dataMax]));
                        clim(app.UIAxes, [-cabs cabs]);



                        xlabel(app.UIAxes, 'Time (Years)', 'FontSize', 12, 'FontName', 'Times New Roman');
                        ylabel(app.UIAxes, 'Latitude', 'FontSize', 12, 'FontName', 'Times New Roman');
                        title(app.UIAxes, ['Regional Mean Plot - ' datasetName], 'FontSize', 14, 'FontName', 'Times New Roman');

                        app.UIAxes.FontName = 'Times New Roman';
                        app.UIAxes.FontSize = 11;
                        grid(app.UIAxes, 'on');
                        drawnow;


                        % Ensure the axes are held correctly
                        hold(app.UIAxes, 'off');

                    else
                        % No data selected or no data in basin
                        % Clear previous text
                        cla(app.UIAxes, 'reset');

                        % Hold off so text is centered cleanly
                        hold(app.UIAxes, 'off');

                        % Set normalized coordinate system
                        text(app.UIAxes, 0.5, 0.5, ...
                            'No data available for selected basin or no dataset selected', ...
                            'Units', 'normalized', ...  % <<< KEY FIX
                            'HorizontalAlignment', 'center', ...
                            'VerticalAlignment', 'middle', ...
                            'FontSize', 14, ...
                            'FontName', 'Times New Roman', ...
                            'FontWeight', 'bold');

                        % Optionally remove tick marks for cleaner look
                        app.UIAxes.XTick = [];
                        app.UIAxes.YTick = [];
                        title(app.UIAxes, '');
                        xlabel(app.UIAxes, '');
                        ylabel(app.UIAxes, '');

                    end

                    hold(app.UIAxes, 'off');

            end
        end

        function placeAxes(~, ax, box)
            % Put the axes in box (pixels). A legend below the plot lies
            % outside the axes' outer box, so its height is kept free.
            lg = ax.Legend;
            if ~isempty(lg) && isvalid(lg) && strcmp(lg.Visible, 'on') && strcmp(lg.Location, 'southoutside')
                u = lg.Units;
                lg.Units = 'pixels';
                lh = lg.Position(4) + 6;
                lg.Units = u;
                lh = min(lh, 0.45 * box(4));
                box = [box(1), box(2) + lh, box(3), box(4) - lh];
            end
            % The same for a colorbar below the map (bar, tick labels, label)
            cb = ax.Colorbar;
            if ~isempty(cb) && isvalid(cb) && strcmp(cb.Visible, 'on') && strcmp(cb.Location, 'southoutside')
                u = cb.Units;
                cb.Units = 'pixels';
                ch = cb.Position(4) + 2.6 * cb.FontSize + 12;
                if ~isempty(cb.Label.String)
                    ch = ch + 1.4 * cb.Label.FontSize;
                end
                cb.Units = u;
                ch = min(ch, 0.35 * box(4));
                box = [box(1), box(2) + ch, box(3), box(4) - ch];
            end
            ax.OuterPosition = box;
        end

        % ================= v5: map tick labels =================
        function geoTicks(app, ax)
            % Fix the map ticks (at most 5 per axis, whole or half degrees
            % where possible) and label them in degrees E/W and N/S. The
            % ticks are set manually so that a later resize of the axes
            % cannot leave labels that no longer match their ticks.
            drawnow limitrate;
            xl = ax.XLim; yl = ax.YLim;
            ax.XTick = app.niceTicks(xl, 5);
            ax.YTick = app.niceTicks(yl, 5);
            ax.XTickLabel = arrayfun(@(x) app.degLabel(x, 'E', 'W'), ax.XTick, 'UniformOutput', false);
            ax.YTickLabel = arrayfun(@(y) app.degLabel(y, 'N', 'S'), ax.YTick, 'UniformOutput', false);
        end

        function t = niceTicks(~, lim, nmax)
            span = diff(lim);
            if ~(span > 0)
                t = lim(1); return;
            end
            steps = [0.1 0.2 0.25 0.5 1 2 2.5 5 10 15 20 30 45 60 90];
            k = find(span ./ steps <= nmax, 1, 'first');
            if isempty(k), k = numel(steps); end
            s = steps(k);
            t = (ceil(lim(1)/s) * s):s:(floor(lim(2)/s) * s);
            t = round(t, 4);
        end

        function s = degLabel(~, v, pos, neg)
            if abs(v - round(v)) < 1e-6
                fmt = '%.0f°%s';
            elseif abs(10*v - round(10*v)) < 1e-6
                fmt = '%.1f°%s';
            else
                fmt = '%.2f°%s';
            end
            if abs(v) < 1e-9
                s = '0°';
            elseif v > 0
                s = sprintf(fmt, abs(v), pos);
            else
                s = sprintf(fmt, abs(v), neg);
            end
        end

        % ================= v5: trend analysis =================
        function methods = checkedTrendMethods(app)
            % Trend methods ticked in the Trend tree (parent node excluded).
            methods = {};
            n = app.Trend.CheckedNodes;
            for k = 1:numel(n)
                if isempty(n(k).Children)
                    methods{end+1} = lower(strtrim(char(n(k).Text))); %#ok<AGROW>
                end
            end
            order = {'linear', 'sens slope', 'polynomial', 'loess'};
            methods = order(ismember(order, methods));
        end

        function [xi, ty] = trendTimeAxis(app)
            % Plot x positions of the current Temporal view and the matching
            % decimal years (centre of the month, year or decade), so that
            % slopes are always in mm per year.
            switch app.TimescaleDropDown.Value
                case 'Monthly'
                    n = numel(datetime(1901, 1, 1):calmonths(1):app.DataEndDate);
                    s = max(round(app.TimeSpan19012025Slider.Value(1)), 1);
                    e = min(round(app.TimeSpan19012025Slider.Value(2)), n);
                    xi = s:e;
                    ty = 1901 + (xi - 1) / 12 + 1 / 24;
                case 'Annual'
                    yIdx = app.sliderYearIdx();
                    nY = year(app.DataEndDate) - 1900;
                    xi = max(yIdx(1), 1):min(yIdx(2), nY);
                    ty = 1900 + xi + 0.5;
                otherwise
                    yIdx = app.sliderYearIdx();
                    allYrs = 1901:year(app.DataEndDate);
                    yr = allYrs(max(yIdx(1), 1):min(yIdx(2), numel(allYrs)));
                    ds = floor(yr(1) / 10) * 10 + 1:10:floor(yr(end) / 10) * 10 + 1;
                    if isempty(ds)
                        ds = yr(1);
                    end
                    xi = 1:numel(ds);
                    ty = ds + 5;
            end
        end

        function S = trendSeries(app, xi)
            % The plotted TWSA series (as drawn, after the Values option) on
            % the x positions xi, with the colour of their line. Precipitation
            % (right axis, other units) and map outlines are never included.
            S = struct('name', {}, 'y', {}, 'color', {});
            if numel(app.UIAxes.YAxis) > 1
                yyaxis(app.UIAxes, 'left');
            end
            for k = 1:numel(app.SelSeries)
                s = app.SelSeries{k};
                y = NaN(size(xi));
                ok = xi >= 1 & xi <= numel(s);
                y(ok) = s(xi(ok));
                c = [0.3 0.3 0.3];
                h = findobj(app.UIAxes, 'Type', 'line', 'DisplayName', app.SelNames{k});
                if ~isempty(h)
                    c = h(1).Color;
                end
                S(end+1) = struct('name', app.SelNames{k}, 'y', y, 'color', c); %#ok<AGROW>
            end
            if numel(S) >= 2 && isfield(app.OptsUI, 'Mean') && isvalid(app.OptsUI.Mean) && app.OptsUI.Mean.Value
                Y = vertcat(S.y);
                mu = mean(Y, 1, 'omitnan');
                mu(sum(~isnan(Y), 1) < 2) = NaN;
                S(end+1) = struct('name', sprintf('Mean of %d selected', numel(S)), 'y', mu, 'color', [0 0 0]);
            end
        end

        function T = trendFit(app, ty, y, method)
            % Trend of y (mm) against decimal years ty. Slope in mm/yr with
            % a 95% interval and a p value:
            %   linear      OLS slope, t test
            %   sens slope  Sen's slope, Mann-Kendall test (tie-corrected),
            %               interval after Gilbert (1987)
            %   polynomial  2nd-order fit drawn; slope reported = OLS slope
            %   loess       LOESS curve (span 0.5) drawn; slope = OLS slope
            %               of the curve, no test
            % Serial correlation is not corrected (see the testing report).
            ty = ty(:)'; y = y(:)';
            ok = isfinite(ty) & isfinite(y);
            T = struct('method', method, 'slope', NaN, 'lo', NaN, 'hi', NaN, 'p', NaN, 'r2', NaN, ...
                'n', nnz(ok), 't0', NaN, 't1', NaN, 'fit', NaN(size(y)), 'test', '');
            if nnz(ok) < 3
                return;
            end
            t = ty(ok); v = y(ok);
            T.t0 = min(t); T.t1 = max(t);
            tc = t - mean(t);
            n = numel(t);
            X = [ones(n, 1), tc(:)];
            [b, bint, ~, ~, st] = regress(v(:), X, 0.05);
            switch method
                case 'linear'
                    T.slope = b(2); T.lo = bint(2, 1); T.hi = bint(2, 2); T.p = st(3); T.r2 = st(1);
                    T.fit(ok) = (X * b)';
                    T.test = 't test (OLS)';
                case 'sens slope'
                    [T.slope, T.lo, T.hi, T.p, b0] = app.senSlopeMK(tc(:), v(:));
                    T.fit(ok) = b0 + T.slope * tc;
                    T.test = 'Mann-Kendall';
                case 'polynomial'
                    p2 = polyfit(tc, v, 2);
                    f = polyval(p2, tc);
                    T.fit(ok) = f;
                    T.slope = b(2); T.lo = bint(2, 1); T.hi = bint(2, 2); T.p = st(3);
                    T.r2 = 1 - sum((v - f).^2) / sum((v - mean(v)).^2);
                    T.test = 'quadratic fit; slope and p from OLS';
                case 'loess'
                    w = max(5, round(0.5 * n));
                    f = smoothdata(v, 'loess', w, 'SamplePoints', t);
                    T.fit(ok) = f;
                    pc = polyfit(tc, f, 1);
                    T.slope = pc(1);
                    T.r2 = 1 - sum((v - f).^2) / sum((v - mean(v)).^2);
                    T.test = 'LOESS curve (span 0.5); slope of the curve, no test';
            end
        end

        function [s, lo, hi, p, b0] = senSlopeMK(~, t, y)
            % Sen's slope, Mann-Kendall p value (two-sided, normal
            % approximation with tie correction) and the 95% interval of
            % the slope (Gilbert 1987).
            n = numel(y);
            [I, J] = find(triu(true(n), 1));
            dt = t(J) - t(I);
            d = (y(J) - y(I)) ./ dt;
            d = d(isfinite(d));
            s = median(d);
            b0 = median(y - s * t);
            S = sum(sign(y(J) - y(I)));
            [~, ~, g] = unique(y);
            tp = accumarray(g(:), 1);
            varS = (n * (n - 1) * (2 * n + 5) - sum(tp .* (tp - 1) .* (2 * tp + 5))) / 18;
            if S > 0
                z = (S - 1) / sqrt(varS);
            elseif S < 0
                z = (S + 1) / sqrt(varS);
            else
                z = 0;
            end
            p = erfc(abs(z) / sqrt(2));
            N = numel(d);
            C = 1.96 * sqrt(varS);
            M1 = round((N - C) / 2);
            M2 = round((N + C) / 2) + 1;
            ds = sort(d);
            lo = NaN; hi = NaN;
            if M1 >= 1 && M2 <= N
                lo = ds(M1); hi = ds(M2);
            end
        end

        function clearTrendGraphics(~, ax)
            % Removes trend lines and the trend text box from both y sides.
            if isempty(ax) || ~isvalid(ax)
                return;
            end
            if numel(ax.YAxis) > 1
                yyaxis(ax, 'right');
                delete(findobj(ax, '-regexp', 'Tag', '^trend'));
                yyaxis(ax, 'left');
            end
            delete(findobj(ax, '-regexp', 'Tag', '^trend'));
        end

        function doTrend(app, event) %#ok<INUSD>
            % Trend lines of the plotted TWSA series (main plot) and of the
            % groundwater series (validation plot), with slopes in mm/yr,
            % their 95% interval and p value. Re-applied after every redraw.
            app.clearTrendGraphics(app.UIAxes);
            app.clearTrendGraphics(app.DynamicAxes);
            app.TrendResults = struct('series', {}, 'axes', {}, 'method', {}, 'slope', {}, 'lo', {}, ...
                'hi', {}, 'p', {}, 'r2', {}, 'n', {}, 't0', {}, 't1', {}, 'test', {});
            methods = app.checkedTrendMethods();
            if isempty(methods)
                return;
            end
            if ~app.hasData()
                app.setStatus('Trend: load data and tick a dataset first.');
                return;
            end
            if ~strcmp(app.PlotTypeDropDown.Value, 'Temporal')
                app.setStatus(['Trend lines are fitted to time series. Set Plot type to Temporal; ' ...
                    'Spatial and Regional Mean show maps.']);
                return;
            end
            [xi, ty] = app.trendTimeAxis();
            S = app.trendSeries(xi);
            lines = {};
            styles = struct('linear', '-', 'sens_slope', '--', 'polynomial', ':', 'loess', '-.');
            labels = struct('linear', 'linear', 'sens_slope', 'Sen', 'polynomial', 'poly.', 'loess', 'LOESS');
            ax = app.UIAxes;
            if numel(ax.YAxis) > 1
                yyaxis(ax, 'left');
            end
            hold(ax, 'on');
            lg = ax.Legend;
            if ~isempty(lg) && isvalid(lg)
                lg.AutoUpdate = 'on';
            end
            for i = 1:numel(S)
                for m = 1:numel(methods)
                    key = strrep(methods{m}, ' ', '_');
                    T = app.trendFit(ty, S(i).y, methods{m});
                    if T.n < 3
                        continue;
                    end
                    ok = ~isnan(T.fit);
                    plot(ax, xi(ok), T.fit(ok), styles.(key), 'Color', app.trendColor(S(i).color), 'LineWidth', 2.5, ...
                        'DisplayName', sprintf('%s, %s trend', S(i).name, labels.(key)), 'Tag', 'trend');
                    app.TrendResults(end+1) = struct('series', S(i).name, 'axes', 'main', 'method', methods{m}, ...
                        'slope', T.slope, 'lo', T.lo, 'hi', T.hi, 'p', T.p, 'r2', T.r2, 'n', T.n, ...
                        't0', T.t0, 't1', T.t1, 'test', T.test);
                    lines{end+1} = app.trendLine(S(i).name, labels.(key), T, app.trendColor(S(i).color)); %#ok<AGROW>
                end
            end
            if ~isempty(lg) && isvalid(lg)
                lg.AutoUpdate = 'off';
                app.styleLegend(lg, ax);
            end
            hold(ax, 'off');
            app.trendTextBox(ax, lines);
            nMain = numel(app.TrendResults);
            app.trendOnValidationAxes(methods, styles, labels);
            if isempty(app.TrendResults)
                app.setStatus(['Trend: no TWSA series is plotted. Tick a dataset in This study, Published ' ...
                    'reconstructions or GRACE (precipitation is not used for trends).']);
            else
                r = app.TrendResults(1);
                app.setStatus(sprintf(['Trend %s to %s: %d fit(s) on the main plot, %d on the groundwater plot. ' ...
                    'First: %s, %s %+.2f mm/yr (95%% CI %+.2f to %+.2f, p %s).'], app.yearText(r.t0), app.yearText(r.t1), ...
                    nMain, numel(app.TrendResults) - nMain, r.series, r.method, r.slope, r.lo, r.hi, app.pText(r.p)));
            end
        end

        function trendOnValidationAxes(app, methods, styles, labels)
            % Same trend methods for the groundwater series of the validation plot.
            ax = app.DynamicAxes;
            if isempty(ax) || ~isvalid(ax) || ~strcmp(app.PlotTypeDropDown.Value, 'Temporal') ...
                    || strcmp(ax.Visible, 'off') || isempty(app.validation1.CheckedNodes)
                return;     % hidden validation axes keep old lines: never fit those
            end
            if numel(ax.YAxis) > 1
                yyaxis(ax, 'left');
            end
            % Groundwater series only (GRACE GWSA, CGWB anomalies): the storage
            % terms of the water budget plot are not fitted.
            h = findobj(ax, 'Type', 'line', 'Tag', 'series');
            if ~isempty(h)
                nm = {h.DisplayName};
                h = h(startsWith(nm, 'GWSA') | contains(nm, 'CGWB'));
            end
            if isempty(h)
                return;
            end
            single = numel(h) == 1;
            hold(ax, 'on');
            lg = ax.Legend;
            if ~isempty(lg) && isvalid(lg)
                lg.AutoUpdate = 'on';
            end
            lines = {};
            for i = numel(h):-1:1
                t = h(i).XData;
                if ~isdatetime(t)
                    continue;
                end
                ty = year(t) + (month(t) - 0.5) / 12;
                for m = 1:numel(methods)
                    key = strrep(methods{m}, ' ', '_');
                    T = app.trendFit(ty, h(i).YData, methods{m});
                    if T.n < 3
                        continue;
                    end
                    ok = ~isnan(T.fit);
                    plot(ax, t(ok), T.fit(ok), styles.(key), 'Color', app.trendColor(h(i).Color), 'LineWidth', 2.2, ...
                        'DisplayName', app.ternary(single, sprintf('%s trend', labels.(key)), ...
                        sprintf('%s, %s trend', h(i).DisplayName, labels.(key))), 'Tag', 'trend');
                    app.TrendResults(end+1) = struct('series', h(i).DisplayName, 'axes', 'validation', ...
                        'method', methods{m}, 'slope', T.slope, 'lo', T.lo, 'hi', T.hi, 'p', T.p, 'r2', T.r2, ...
                        'n', T.n, 't0', T.t0, 't1', T.t1, 'test', T.test);
                    if any(strcmp(methods{m}, {'linear', 'sens slope'})) || numel(methods) <= 2
                        % the small groundwater plot lists linear and Sen only
                        lines{end+1} = app.trendLine(app.ternary(single, '', h(i).DisplayName), labels.(key), T, app.trendColor(h(i).Color)); %#ok<AGROW>
                    end
                end
            end
            if ~isempty(lg) && isvalid(lg)
                lg.AutoUpdate = 'off';
                app.styleLegend(lg, ax);
            end
            hold(ax, 'off');
            app.trendTextBox(ax, lines);
        end

        function c = trendColor(~, c)
            % Trend line colour: a darker shade of the series colour, so the
            % line stands out on its series; red for black or dark series.
            if mean(c) < 0.25
                c = [0.80 0.12 0.12];
            else
                c = 0.6 * c;
            end
        end

        function s = trendLine(app, name, label, T, c)
            nm = strrep(strrep(name, '\', '\\'), '_', '\_');
            if isnan(T.lo)
                ci = '';
            else
                ci = sprintf(' [%+.2f, %+.2f]', T.lo, T.hi);
            end
            if isnan(T.p)
                pp = '';
            else
                pp = sprintf(', p %s', app.pText(T.p));
            end
            if isempty(nm)
                s = sprintf('\\color[rgb]{%.3f %.3f %.3f}%s: %+.2f mm/yr%s%s', c(1), c(2), c(3), label, T.slope, ci, pp);
            else
                s = sprintf('\\color[rgb]{%.3f %.3f %.3f}%s, %s: %+.2f mm/yr%s%s', c(1), c(2), c(3), nm, label, T.slope, ci, pp);
            end
        end

        function trendTextBox(app, ax, lines)
            if isempty(lines)
                return;
            end
            st = app.plotStyle();
            maxL = 6;
            if numel(lines) > maxL
                extra = numel(lines) - maxL;
                lines = [lines(1:maxL), {sprintf('\\color[rgb]{0.3 0.3 0.3}+%d more fits; tick fewer series or methods to list all', extra)}];
            end
            lines = [{'\color[rgb]{0.2 0.2 0.2}Trend (95% CI)'}, lines];
            text(ax, 0.01, 0.98, lines, 'Units', 'normalized', 'VerticalAlignment', 'top', ...
                'HorizontalAlignment', 'left', 'Interpreter', 'tex', 'FontName', st.font, ...
                'FontSize', st.legend, 'BackgroundColor', [1 1 1], 'EdgeColor', [0.75 0.75 0.75], ...
                'Margin', 3, 'Tag', 'trend', 'Clipping', 'on');
        end

        function s = pText(~, p)
            if isnan(p)
                s = 'n/a';
            elseif p < 0.001
                s = '< 0.001';
            else
                s = sprintf('= %.3f', p);
            end
        end

        function s = yearText(~, ty)
            if isnan(ty)
                s = '?';
            else
                s = sprintf('%d', floor(ty));
            end
        end

        % ================= v5: common plot style =================
        function st = plotStyle(app)
            % One set of fonts for every plot (screen and export).
            k = app.plotFontScale();
            st.font = 'Times New Roman';
            st.tick = max(10, round(13 * k));
            st.label = st.tick + 2;
            st.legend = max(9, st.tick - 2);
            st.title = st.tick + 2;
        end

        function styleAxes(app, ax)
            if isempty(ax) || ~isvalid(ax)
                return;
            end
            st = app.plotStyle();
            ax.FontName = st.font;
            ax.FontSize = st.tick;
            ax.Box = 'on';
            ax.LineWidth = 0.8;
            ax.XLabel.FontSize = st.label;
            ax.XLabel.FontWeight = 'bold';
            ax.XLabel.FontName = st.font;
            for k = 1:numel(ax.YAxis)
                ax.YAxis(k).FontSize = st.tick;
                ax.YAxis(k).FontName = st.font;
                ax.YAxis(k).Label.FontSize = st.label;
                ax.YAxis(k).Label.FontWeight = 'bold';
                ax.YAxis(k).Label.FontName = st.font;
                ax.YAxis(k).Color = [0.15 0.15 0.15];
            end
            ax.Title.FontSize = st.title;
            ax.Title.FontWeight = 'bold';
            ax.Title.FontName = st.font;
            lg = ax.Legend;
            if ~isempty(lg) && isvalid(lg)
                app.styleLegend(lg, ax);
            end
            cb = findobj(ax.Parent, 'Type', 'ColorBar');
            for k = 1:numel(cb)
                cb(k).FontName = st.font;
                cb(k).FontSize = st.tick;
                cb(k).Label.FontSize = st.label;
                cb(k).Label.FontName = st.font;
            end
        end

        function styleLegend(app, lg, ax)
            % Legend directly below its plot, horizontal, as many columns
            % as fit the width of the axes.
            st = app.plotStyle();
            lg.Location = 'southoutside';
            lg.Orientation = 'horizontal';
            lg.Box = 'on';
            lg.Interpreter = 'none';
            lg.FontName = st.font;
            lg.FontSize = st.legend;
            lg.FontWeight = 'normal';
            n = numel(lg.String);
            w = 900;
            try
                p = getpixelposition(ax);
                w = p(3);
            catch
            end
            longest = 10;
            if n > 0
                longest = max(cellfun(@numel, lg.String));
            end
            perCol = max(90, longest * st.legend * 0.62 + 50);
            lg.NumColumns = max(1, min(n, floor(w / perCol)));
            if w < 450
                lg.NumColumns = min(lg.NumColumns, 2);
            end
            % Plot-panel axes: keep the legend inside the panel
            if ax == app.UIAxes || (~isempty(app.DynamicAxes) && isvalid(app.DynamicAxes) && ax == app.DynamicAxes)
                drawnow nocallbacks;
                app.layoutPlotPanel();
            end
        end

        % ================= v5: GWSA = TWSA - SMSA - SWEA - SWSA =================
        function lsm = storageSource(app)
            lsm = 'NOAH';
            if isprop(app, 'StorageDropDown') && ~isempty(app.StorageDropDown) && isvalid(app.StorageDropDown)
                lsm = char(app.StorageDropDown.Value);
            end
        end

        function tf = isMassPerAreaUnit(~, u)
            u = lower(regexprep(char(u), '\s', ''));
            tf = ismember(u, {'kgm-2', 'kg/m2', 'kg/m^2', 'kgm^-2', 'kgm**-2', 'kgm-2s-1*3h', 'mm'});
        end

        function [G, msg] = loadStorageSet(app, lsm, polygon)
            % Storage components of one GLDAS-2.1 land surface model for
            % the region, in mm (kg m-2), checked before use:
            %   NOAH  soil moisture = sum of the 4 layers (0-200 cm)
            %   VIC   soil moisture = sum of the 3 layers
            %   CLSM  soil moisture = profile (SoilMoist_P_inst); the surface
            %         and root-zone variables are parts of it, not added
            %   SWE_inst  snow water equivalent
            %   Qs_acc    surface runoff, the surface-water proxy of Eq. (3)
            % A missing variable or unexpected unit stops GWSA; nothing is
            % replaced by zeros.
            G = [];
            msg = '';
            paths = app.getGlobalDataPaths();
            fld = sprintf('GLDAS_%s_v21', lsm);
            if ~isfield(paths, fld) || strlength(paths.(fld)) == 0 || ~isfile(paths.(fld))
                msg = sprintf('GLDAS-2.1 %s file not found in the data folder', lsm);
                return;
            end
            f = char(paths.(fld));
            info = ncinfo(f);
            allVars = {info.Variables.Name};
            if strcmpi(lsm, 'CLSM')
                smVars = allVars(strcmpi(allVars, 'SoilMoist_P_inst'));
                smRule = 'profile soil moisture SoilMoist_P_inst (surface and root-zone layers are part of it)';
            else
                smVars = allVars(startsWith(allVars, 'SoilMoi', 'IgnoreCase', true) & ...
                    ~startsWith(allVars, 'SoilMoist', 'IgnoreCase', true));
                smRule = sprintf('sum of %d soil layers (%s)', numel(smVars), strjoin(smVars, ' + '));
            end
            sweVar = app.resolveVarName(allVars, 'SWE_inst', {'SWE'});
            swsVar = app.resolveVarName(allVars, app.GWSASurfaceWaterVariable, {'Qs_acc'});
            missing = {};
            if isempty(smVars), missing{end+1} = 'soil moisture'; end
            if isempty(sweVar), missing{end+1} = 'SWE_inst (snow water equivalent)'; end
            if isempty(swsVar), missing{end+1} = sprintf('%s (surface-water proxy)', app.GWSASurfaceWaterVariable); end
            if ~isempty(missing)
                msg = sprintf('GLDAS-2.1 %s: %s not in %s', lsm, strjoin(missing, ', '), f);
                return;
            end
            vars = [smVars(:)', {sweVar, swsVar}];
            units = cell(size(vars));
            bad = {};
            for k = 1:numel(vars)
                try
                    units{k} = strtrim(char(ncreadatt(f, vars{k}, 'units')));
                catch
                    units{k} = '';
                end
                if ~app.isMassPerAreaUnit(units{k})
                    bad{end+1} = sprintf('%s [%s]', vars{k}, units{k}); %#ok<AGROW>
                end
            end
            if ~isempty(bad)
                msg = sprintf('GLDAS-2.1 %s: unexpected units %s (expected kg m-2 = mm)', lsm, strjoin(bad, ', '));
                return;
            end
            sm = []; tt = []; la = []; lo = [];
            for k = 1:numel(smVars)
                [d, t, a, o] = app.loadBasinDataset(f, smVars{k}, 'lat', 'lon', 'time', polygon, sprintf('GLDAS-2.1 %s %s', lsm, smVars{k}));
                if isempty(d)
                    msg = sprintf('GLDAS-2.1 %s: %s could not be read for this region', lsm, smVars{k});
                    return;
                end
                if isempty(sm)
                    sm = d; tt = t; la = a; lo = o;
                else
                    sm = sm + d;
                end
            end
            swe = app.loadBasinDataset(f, sweVar, 'lat', 'lon', 'time', polygon, sprintf('GLDAS-2.1 %s SWE', lsm));
            sws = app.loadBasinDataset(f, swsVar, 'lat', 'lon', 'time', polygon, sprintf('GLDAS-2.1 %s surface runoff', lsm));
            if isempty(swe) || isempty(sws) || ~isequal(size(swe), size(sm)) || ~isequal(size(sws), size(sm))
                msg = sprintf('GLDAS-2.1 %s: SWE or surface runoff could not be read on the soil-moisture grid', lsm);
                return;
            end
            G = struct('lsm', lsm, 'file', f, 'sm', sm, 'swe', swe, 'sws', sws, 'lat', la, 'lon', lo, ...
                'time', dateshift(tt(:), 'start', 'month'), 'smVars', {smVars}, 'sweVar', sweVar, ...
                'swsVar', swsVar, 'units', {units}, 'smRule', smRule);
        end

        function [G, msg] = storageSet(app, lsm)
            % Cached storage components of LSM for the loaded region.
            G = [];
            msg = '';
            key = matlab.lang.makeValidName(lsm);
            if isstruct(app.StorageSets) && isfield(app.StorageSets, key)
                G = app.StorageSets.(key).G;
                msg = app.StorageSets.(key).msg;
                return;
            end
            if isempty(app.StoragePolygon)
                msg = 'no data loaded';
                return;
            end
            try
                [G, msg] = app.loadStorageSet(lsm, app.StoragePolygon);
            catch ME
                G = [];
                msg = sprintf('GLDAS-2.1 %s: %s', lsm, ME.message);
            end
            if ~isstruct(app.StorageSets)
                app.StorageSets = struct();
            end
            app.StorageSets.(key) = struct('G', G, 'msg', msg);
            if ~isempty(G)
                % kept for the parts of the app that read these properties
                app.GLDAS_SMData = G.sm; app.GLDAS_SWEData = G.swe; app.GLDAS_SWSData = G.sws;
                app.GLDAS_SMLat = G.lat; app.GLDAS_SMLon = G.lon; app.GLDAS_SMTime = G.time;
                app.GLDAS_datetime = G.time;
            end
        end

        function key = gwsaKey(app)
            src = 'JPL';
            if isfield(app.OptsUI, 'GWSrc') && isvalid(app.OptsUI.GWSrc)
                src = app.OptsUI.GWSrc.Value;
            end
            key = sprintf('%s|%s|%s', app.SelectedRegionName, src, app.storageSource());
        end

        function ok = ensureGWSABudget(app)
            % Computes GWSA when the region, GRACE product or storage model changed.
            ok = ~isempty(app.GWSABudget) && isfield(app.GWSABudget, 'key') && strcmp(app.GWSABudget.key, app.gwsaKey());
            if ~ok
                ok = app.computeGWSABudget();
            end
        end

        function ok = computeGWSABudget(app)
            % GRACE-derived groundwater storage anomaly, Eq. (3):
            %   GWSA = TWSA - SMSA - SWEA - SWSA
            % on the GRACE grid, all terms as anomalies from their 2004-2009
            % mean. The run stops, with a message, when a component is
            % missing, has other units, does not overlap GRACE in time, or
            % covers less than half of the GRACE points of the region.
            ok = false;
            app.GWSABudget = [];
            app.LastGWSA = [];
            lsm = app.storageSource();
            [G, msg] = app.storageSet(lsm);
            if isempty(G)
                app.GWSAStatus = sprintf('GWSA not computed: %s.', msg);
                return;
            end
            try
                [tw, tT, tLat, tLon, srcName] = app.selectedTWSA();
            catch
                app.GWSAStatus = 'GWSA not computed: no GRACE TWSA product is loaded for this region.';
                return;
            end
            t0 = max(min(tT), min(G.time));
            t1 = min(max(tT), max(G.time));
            if t1 < t0
                app.GWSAStatus = sprintf('GWSA not computed: GRACE %s (%s to %s) and GLDAS-2.1 %s (%s to %s) do not overlap.', ...
                    srcName, string(min(tT), 'MMM yyyy'), string(max(tT), 'MMM yyyy'), lsm, ...
                    string(min(G.time), 'MMM yyyy'), string(max(G.time), 'MMM yyyy'));
                return;
            end
            ct = (t0:calmonths(1):t1)';
            TW = app.alignToMonths(tw, tT, ct);
            C = struct();
            nm = {'sm', 'swe', 'sws'};
            for k = 1:3
                X = app.alignToMonths(G.(nm{k}), G.time, ct);
                C.(nm{k}) = app.regridToTargetGrid(X, G.lat, G.lon, tLat, tLon);
            end
            hasT = any(~isnan(TW), 2);
            hasS = any(~isnan(C.sm), 2) & any(~isnan(C.swe), 2) & any(~isnan(C.sws), 2);
            pts = hasT & hasS;
            cover = nnz(pts) / max(nnz(hasT), 1);
            if cover < 0.5
                app.GWSAStatus = sprintf(['GWSA not computed: GLDAS-2.1 %s covers %d of %d GRACE points of %s ' ...
                    '(less than half).'], lsm, nnz(pts), nnz(hasT), app.SelectedRegionName);
                return;
            end
            base = 2004:2009;
            A.twsa = app.anomalyFromBaseline(TW(pts, :), ct, base);
            A.smsa = app.anomalyFromBaseline(C.sm(pts, :), ct, base);
            A.swea = app.anomalyFromBaseline(C.swe(pts, :), ct, base);
            A.swsa = app.anomalyFromBaseline(C.sws(pts, :), ct, base);
            A.gwsa = A.twsa - A.smsa - A.swea - A.swsa;
            la = tLat(pts); lo = tLon(pts);
            fn = fieldnames(A);
            B = struct();
            for k = 1:numel(fn)
                B.(fn{k}) = app.weightedBasinMean(A.(fn{k}), la);
            end
            nT = numel(ct);
            nG = nnz(~isnan(B.gwsa));
            app.GWSABudget = struct('key', app.gwsaKey(), 'region', app.SelectedRegionName, 'time', ct, ...
                'lat', la, 'lon', lo, 'grid', A, 'basin', B, 'grace', srcName, 'lsm', lsm, ...
                'storageLabel', sprintf('GLDAS-2.1 %s', lsm), 'smRule', G.smRule, 'sweVar', G.sweVar, ...
                'swsVar', G.swsVar, 'units', 'mm', 'baseline', base, 'coverage', cover, ...
                'nMonths', nT, 'nGWSAMonths', nG);
            app.LastGWSA = struct('time', ct, 'basin', B.gwsa, 'source', srcName, 'storage', lsm);
            app.GWSAStatus = sprintf(['GWSA = TWSA (%s) - SM - SWE - surface runoff (GLDAS-2.1 %s), %s to %s: ' ...
                '%d of %d months (others are GRACE gaps), %d GRACE points.'], srcName, lsm, ...
                string(ct(1), 'MMM yyyy'), string(ct(end), 'MMM yyyy'), nG, nT, nnz(pts));
            ok = true;
        end

        function onStorageChanged(app)
            if ~app.hasData()
                return;
            end
            ok = app.ensureGWSABudget();
            app.onOptionChanged();
            if ok
                app.setStatus(app.GWSAStatus);
            else
                app.showMessage('warn', app.GWSAStatus, 'GWSA');
            end
        end

        function c = budgetColor(~, name)
            switch upper(name)
                case 'TWSA', c = [0.000 0.447 0.741];
                case 'SMSA', c = [0.635 0.388 0.157];
                case 'SWEA', c = [0.302 0.745 0.933];
                case 'SWSA', c = [0.466 0.674 0.188];
                otherwise,   c = [0 0 0];
            end
        end

        function success = plotBudget(app, plotType, comps)
            % Storage components and GRACE GWSA on the validation axes.
            success = false;
            if ~app.ensureGWSABudget()
                uialert(app.UIFigure, app.GWSAStatus, 'GWSA not available', 'Icon', 'warning');
                return;
            end
            B = app.GWSABudget;
            order = {'TWSA', 'SMSA', 'SWEA', 'SWSA', 'GWSA'};
            comps = order(ismember(order, upper(comps)));
            ax = app.DynamicAxes;
            switch plotType
                case 'Temporal'
                    for k = 1:numel(comps)
                        y = B.basin.(lower(comps{k}));
                        [mode, ~] = app.displayMode();
                        if ~strcmp(mode, 'none')
                            y = app.anomalyByTime(y, B.time);
                        end
                        lw = 1.3;
                        if strcmp(comps{k}, 'GWSA'), lw = 2; end
                        plot(ax, B.time, y, '-', 'Color', app.budgetColor(comps{k}), 'LineWidth', lw, ...
                            'DisplayName', app.budgetLabel(comps{k}, B), 'Tag', 'series');
                    end
                    ylabel(ax, 'Storage anomaly (mm)');
                    success = ~isempty(comps);
                otherwise
                    c = comps{end};
                    if numel(comps) > 1
                        app.setStatus(sprintf('Map: %s is shown (one component at a time).', c));
                    end
                    G = B.grid.(lower(c));
                    ty = year(B.time) + (month(B.time) - 0.5) / 12;
                    tr = NaN(size(G, 1), 1);
                    for p = 1:size(G, 1)
                        ok = ~isnan(G(p, :));
                        if nnz(ok) >= 24
                            q = polyfit(ty(ok), G(p, ok), 1);
                            tr(p) = q(1);
                        end
                    end
                    app.plotSpatialBasinMapDynamic(B.lon, B.lat, tr, app.SelectedRegionPolygon, ...
                        sprintf('%s trend, %s', c, app.SelectedRegionName), sprintf('%s trend (mm/yr)', c));
                    success = true;
            end
        end

        function s = budgetLabel(~, c, B)
            switch c
                case 'TWSA', s = sprintf('TWSA %s', B.grace);
                case 'GWSA', s = sprintf('GWSA %s - %s', B.grace, B.lsm);
                otherwise,   s = sprintf('%s %s', c, B.lsm);
            end
        end

        % ================= v5: region- and mode-specific names =================
        function s = safeName(~, s)
            s = regexprep(strtrim(char(s)), '[^A-Za-z0-9]+', '_');
            s = regexprep(s, '^_+|_+$', '');
            if isempty(s)
                s = 'Region';
            end
        end

        function tag = resultTag(app, mode)
            % Basin_Average_<Region> or All_Points_<Region>
            m = 'Basin_Average';
            if strcmpi(mode, 'all_points')
                m = 'All_Points';
            end
            tag = sprintf('%s_%s', m, app.safeName(app.SelectedRegionName));
        end

        function d = resultsFolder(app, mode)
            d = fullfile(tws.userRoot(), 'results', app.resultTag(mode));
            if ~isfolder(d)
                mkdir(d);
            end
        end

        function cfg = defaultReconConfig(~, methodType, over)
            % Defaults of the configuration dialog (used for scripted runs).
            cfg = struct('cancelled', false, 'datasetChoice', 'GLDAS only', 'graceProduct', 'JPL', ...
                'GldasLSM', 'NOAH', 'GldasOverlapChoice', 'Average 2.0 and 2.1', 'CustomFilePath', '', ...
                'CustomVarName', '', 'CustomReplaceIdx', 1, 'useCurrentMonth', true, 'LagMonths', 2, ...
                'CorrThreshold', 0.90);
            switch upper(methodType)
                case 'RF'
                    cfg.NTrees = 300; cfg.MinLeafSize = 3; cfg.MaxNumSplits = 50;
                case 'ANN'
                    cfg.HiddenLayers = [20 10]; cfg.MaxEpochs = 500; cfg.MaxFail = 20;
                otherwise
                    cfg.HiddenUnits = 32; cfg.MaxEpochs = 100; cfg.MiniBatchSize = 16;
            end
            if nargin > 2 && isstruct(over)
                fn = fieldnames(over);
                for k = 1:numel(fn)
                    cfg.(fn{k}) = over.(fn{k});
                end
            end
        end

        function [m, s] = permutationImportanceStats(~, predFcn, X, y, nRep)
            % Permutation importance: increase of the mean squared error when
            % one predictor column is shuffled; mean and standard deviation
            % over nRep shuffles.
            nF = size(X, 2);
            E = zeros(nRep, nF);
            base = mean((predFcn(X) - y).^2, 'omitnan');
            for f = 1:nF
                for r = 1:nRep
                    Xp = X;
                    Xp(:, f) = Xp(randperm(size(X, 1)), f);
                    E(r, f) = mean((predFcn(Xp) - y).^2, 'omitnan') - base;
                end
            end
            m = mean(E, 1);
            s = std(E, 0, 1);
        end

        % ================= v5: results window (reconstruction and sensitivity) =================
        function R = readResultFile(app, file)
            % Reads a saved result: TWS100 MAT file (full content) or an older
            % Feature_Importance_*.xlsx / *.csv (mean importance only). The
            % importance method is taken from the file; it is never guessed.
            [~, nm, ext] = fileparts(file);
            switch lower(ext)
                case '.mat'
                    L = load(file, 'R');
                    if ~isfield(L, 'R')
                        error('TWS:result', '%s holds no TWS100 result (variable R).', file);
                    end
                    R = L.R;
                    R.file = file;
                case {'.xlsx', '.xls', '.csv'}
                    R = app.readLegacyImportance(file, nm, ext);
                otherwise
                    error('TWS:result', 'Unknown result file type: %s', file);
            end
        end

        function R = readLegacyImportance(app, file, nm, ext)
            R = struct('legacy', true, 'file', file, 'region', '', 'mode', '', 'tag', '', 'method', '', ...
                'grace', '', 'forcing', '', 'created', '', 'recon', [], 'shap', [], 'perm', [], 'other', []);
            tok = regexp(nm, '^Feature_Importance_(basin_average|all_points)_([A-Za-z]+)_([A-Za-z]+)_(.*)$', 'tokens', 'once');
            if ~isempty(tok)
                R.mode = tok{1}; R.method = tok{2}; R.grace = tok{3};
                rest = tok{4};
                u = strfind(rest, '_');
                if ~isempty(u)
                    R.forcing = rest(1:u(1)-1); R.region = rest(u(1)+1:end);
                end
            end
            if strcmpi(ext, '.csv')
                T = readtable(file, 'ReadRowNames', true);
                methodName = '';
            else
                T = readtable(file, 'Sheet', 'Feature_Importance', 'ReadRowNames', false);
                T.Properties.RowNames = matlab.lang.makeUniqueStrings(cellstr(string(T{:, 1})));
                T(:, 1) = [];
                methodName = '';
                try
                    M = readcell(file, 'Sheet', 'Metadata');
                    k = find(strcmpi(string(M(:, 1)), 'Importance Method'), 1);
                    if ~isempty(k), methodName = char(string(M{k, 2})); end
                    k = find(strcmpi(string(M(:, 1)), 'Reconstruction Type'), 1);
                    if ~isempty(k), R.mode = char(string(M{k, 2})); end
                catch
                end
            end
            rows = T.Properties.RowNames;
            keepR = ~ismember(rows, {'Overall_Average'});
            vn = T.Properties.VariableNames;
            keepC = ~ismember(lower(vn), {'expected_value', 'expectedvalue'});
            V = T{keepR, keepC};
            names = vn(keepC);
            I = struct('names', {names}, 'points', {rows(keepR)}, 'value', V);
            ml = lower(methodName);
            if contains(ml, 'shapley') && ~contains(ml, 'permutation')
                R.shap = struct('meanAbs', V, 'names', {names}, 'values', {{}}, 'X', {{}}, 'colMask', {{}}, ...
                    'note', ['This table holds the mean |SHAP| per feature only. Per-sample SHAP values (beeswarm) ' ...
                    'are in the TWS100_result_*.mat file of the same run; runs before TWS100 3.2 did not save them.']);
            elseif contains(ml, 'permutation') && ~contains(ml, 'shapley')
                R.perm = struct('mean', V, 'std', NaN(size(V)), 'names', {names}, 'nRep', NaN, ...
                    'note', 'This table holds no spread between permutation repeats, so no error bars are drawn.');
            else
                R.other = I;
                R.other.methodName = methodName;
            end
            R.pointNames = rows(keepR);
            if isempty(R.region), R.region = app.SelectedRegionName; end
            R.tag = app.resultTagFor(R.mode, R.region);
        end

        function tag = resultTagFor(app, mode, region)
            m = 'Basin_Average';
            if strcmpi(mode, 'all_points'), m = 'All_Points'; end
            tag = sprintf('%s_%s', m, app.safeName(region));
        end

        function F = findResultFiles(app)
            % Saved results of the selected region, newest first: MAT files in
            % results/<mode>_<region>/, then older importance tables in the
            % project folder, the results folder and the current folder.
            F = struct('file', {}, 'label', {}, 'date', {});
            reg = app.safeName(app.SelectedRegionName);
            root = tws.userRoot();
            for m = {'Basin_Average', 'All_Points'}
                d = fullfile(root, 'results', sprintf('%s_%s', m{1}, reg));
                L = [dir(fullfile(d, 'TWS100_result_*.mat')); dir(fullfile(d, 'Feature_Importance_*.xlsx')); ...
                    dir(fullfile(d, 'Feature_Importance_*.csv'))];
                for k = 1:numel(L)
                    F(end+1) = struct('file', fullfile(L(k).folder, L(k).name), ...
                        'label', sprintf('%s | %s', strrep(m{1}, '_', ' '), L(k).name), 'date', L(k).datenum); %#ok<AGROW>
                end
            end
            dirs = unique({root, pwd, fullfile(root, 'results')});
            for i = 1:numel(dirs)
                for pat = {'Feature_Importance_*.xlsx', 'Feature_Importance_*.csv'}
                    L = dir(fullfile(dirs{i}, pat{1}));
                    for k = 1:numel(L)
                        if ~endsWith(erase(L(k).name, {'.xlsx', '.csv'}), ['_' app.SelectedRegionName], 'IgnoreCase', true) ...
                                && ~endsWith(erase(L(k).name, {'.xlsx', '.csv'}), ['_' reg], 'IgnoreCase', true)
                            continue;
                        end
                        F(end+1) = struct('file', fullfile(L(k).folder, L(k).name), ...
                            'label', sprintf('older table | %s', L(k).name), 'date', L(k).datenum); %#ok<AGROW>
                    end
                end
            end
            if ~isempty(F)
                [~, o] = sort([F.date], 'descend');
                F = F(o);
                [~, ia] = unique({F.file}, 'stable');
                F = F(sort(ia));
            end
        end

        function openSavedResults(app, firstTab)
            % Opens the newest (or a chosen) saved result of the region.
            if nargin < 2
                firstTab = 'auto';
            end
            if isempty(app.SelectedRegionName)
                app.showMessage('warn', 'Select a region first (step 1).', 'Saved results');
                return;
            end
            F = app.findResultFiles();
            if isempty(F) && ~isempty(app.ResultRequest)
                F = struct('file', app.ResultRequest, 'label', '', 'date', now);
            end
            if isempty(F)
                app.showMessage('info', sprintf(['No saved reconstruction or sensitivity results for %s. Tick ' ...
                    '"Reconstruction" in This study to run one; results are saved in results\\%s and results\\%s.'], ...
                    app.SelectedRegionName, app.resultTag('basin_average'), app.resultTag('all_points')), 'Saved results');
                return;
            end
            k = 1;
            if numel(F) > 1 && isempty(app.ResultRequest)
                c = app.showListPickerDialog({F.label}, 'Saved results', ...
                    sprintf('Results for %s (newest first):', app.SelectedRegionName));
                if isempty(c)
                    return;
                end
                k = find(strcmp({F.label}, c), 1);
            elseif ~isempty(app.ResultRequest)
                k = find(strcmp({F.file}, app.ResultRequest), 1);
                if isempty(k)
                    F = struct('file', app.ResultRequest, 'label', '', 'date', now);
                    k = 1;
                end
            end
            R = app.readResultFile(F(k).file);
            app.showResults(R, firstTab);
        end

        function showResults(app, R, firstTab)
            % One window per result: reconstruction, SHAP beeswarm, mean
            % |SHAP|, permutation importance and (all points) maps.
            if nargin < 3
                firstTab = 'auto';
            end
            if ~isempty(app.ResultsWin) && isfield(app.ResultsWin, 'fig') && isvalid(app.ResultsWin.fig)
                delete(app.ResultsWin.fig);
            end
            allPts = strcmpi(R.mode, 'all_points');
            modeTxt = 'Basin average (one model for the area-weighted mean series)';
            if allPts
                modeTxt = 'All points (one model per GRACE grid point; results are not averaged)';
            end
            fig = uifigure('Name', sprintf('TWS100 results: %s, %s', R.tag, R.method), 'Position', [80 60 1180 760], ...
                'Color', [1 1 1]);
            g = uigridlayout(fig, [3 1], 'RowHeight', {44, 24, '1x'}, 'Padding', [10 8 10 8], 'RowSpacing', 4, ...
                'BackgroundColor', [1 1 1]);
            top = uigridlayout(g, [1 6], 'ColumnWidth', {'1x', 60, 260, 70, 220, 110}, 'Padding', [0 0 0 0], ...
                'BackgroundColor', [1 1 1]);
            uilabel(top, 'Text', sprintf('%s   |   %s, GRACE %s, %s', strrep(R.tag, '_', ' '), R.method, R.grace, R.forcing), ...
                'FontName', 'Segoe UI', 'FontSize', 14, 'FontWeight', 'bold', 'FontColor', [0.11 0.208 0.341]);
            uilabel(top, 'Text', 'Point', 'FontName', 'Segoe UI', 'HorizontalAlignment', 'right');
            pts = R.pointNames(:)';
            ddP = uidropdown(top, 'Items', pts, 'ItemsData', 1:numel(pts), 'Value', 1, 'FontName', 'Segoe UI', ...
                'Enable', matlab.lang.OnOffSwitchState(allPts));
            uilabel(top, 'Text', 'Feature', 'FontName', 'Segoe UI', 'HorizontalAlignment', 'right');
            fNames = app.resultFeatureNames(R);
            if isempty(fNames), fNames = {'(none)'}; end
            ddF = uidropdown(top, 'Items', fNames, 'Value', fNames{1}, 'FontName', 'Segoe UI', ...
                'Enable', matlab.lang.OnOffSwitchState(allPts));
            bE = uibutton(top, 'Text', 'Export tab...', 'FontName', 'Segoe UI');
            uilabel(g, 'Text', sprintf('Mode: %s.   Saved: %s', modeTxt, R.file), 'FontName', 'Segoe UI', ...
                'FontSize', 11, 'FontColor', [0.4 0.43 0.48]);
            tg = uitabgroup(g);
            names = {'Reconstruction', 'SHAP beeswarm', 'Mean |SHAP|', 'Permutation importance'};
            if allPts
                names{end+1} = 'Importance map';
            end
            T = struct();
            for k = 1:numel(names)
                tb = uitab(tg, 'Title', names{k}, 'BackgroundColor', [1 1 1]);
                tl = tiledlayout(tb, 1, 1, 'Padding', 'compact');
                T.(matlab.lang.makeValidName(names{k})) = struct('tab', tb, 'tl', tl);
            end
            W = struct('fig', fig, 'R', R, 'tabs', T, 'group', tg, 'point', ddP, 'feature', ddF, 'names', {names});
            % the window closes with the app
            addlistener(app.UIFigure, 'ObjectBeingDestroyed', @(~, ~) delete(fig(isvalid(fig))));
            app.ResultsWin = W;
            ddP.ValueChangedFcn = @(~, ~) app.drawResultTabs();
            ddF.ValueChangedFcn = @(~, ~) app.drawResultTabs();
            bE.ButtonPushedFcn = @(~, ~) app.exportResultTab('');
            app.drawResultTabs();
            switch firstTab
                case 'reconstruction'
                    tg.SelectedTab = T.Reconstruction.tab;
                case 'sensitivity'
                    if ~isempty(R.shap) && ~isempty(R.shap.values)
                        tg.SelectedTab = T.SHAPBeeswarm.tab;
                    elseif ~isempty(R.perm)
                        tg.SelectedTab = T.PermutationImportance.tab;
                    else
                        tg.SelectedTab = T.Mean_SHAP_.tab;
                    end
                otherwise
                    if isempty(R.recon)
                        tg.SelectedTab = T.Mean_SHAP_.tab;
                    end
            end
        end

        function names = resultFeatureNames(~, R)
            names = {};
            if ~isempty(R.shap), names = R.shap.names;
            elseif ~isempty(R.perm), names = R.perm.names;
            elseif isfield(R, 'other') && ~isempty(R.other), names = R.other.names;
            end
            names = cellstr(names);
        end

        function drawResultTabs(app)
            W = app.ResultsWin;
            R = W.R;
            p = W.point.Value;
            st = app.plotStyle();
            app.drawReconTab(W.tabs.Reconstruction.tl, R, p, st);
            app.drawShapTabs(W.tabs.SHAPBeeswarm.tl, W.tabs.Mean_SHAP_.tl, R, p, st);
            app.drawPermTab(W.tabs.PermutationImportance.tl, R, p, st);
            if isfield(W.tabs, 'ImportanceMap')
                app.drawImportanceMap(W.tabs.ImportanceMap.tl, R, W.feature.Value, st);
            end
        end

        function ax = freshAxes(~, tl, st, gsz)
            % allchild: legends and colorbars of a tiled layout are hidden children
            if nargin < 4
                gsz = [1 1];
            end
            delete(allchild(tl));
            tl.GridSize = gsz;
            ax = nexttile(tl, 1);
            ax.FontName = st.font;
            ax.FontSize = st.tick;
            ax.Box = 'on';
        end

        function messageAxes(~, ax, msg, st)
            axis(ax, 'off');
            text(ax, 0.5, 0.5, msg, 'Units', 'normalized', 'HorizontalAlignment', 'center', ...
                'FontName', st.font, 'FontSize', st.label, 'Color', [0.35 0.35 0.35], 'Interpreter', 'none');
        end

        function finishAxes(~, ax, st)
            ax.XLabel.FontSize = st.label; ax.XLabel.FontWeight = 'bold';
            ax.YLabel.FontSize = st.label; ax.YLabel.FontWeight = 'bold';
            ax.Title.FontSize = st.title; ax.Title.FontWeight = 'bold';
            ax.Title.Interpreter = 'none';
            if ~isempty(ax.Legend)
                ax.Legend.Location = 'southoutside';
                ax.Legend.Orientation = 'horizontal';
                ax.Legend.FontSize = st.legend;
                ax.Legend.FontName = st.font;
                ax.Legend.Interpreter = 'none';
            end
        end

        function s = pointText(~, R, p)
            % ', <point>' for all-points results; nothing for the basin average.
            s = '';
            if strcmpi(R.mode, 'all_points') && numel(R.pointNames) >= p
                s = sprintf(', point %s', strrep(R.pointNames{p}, '_', ' '));
            end
        end

        function drawReconTab(app, tl, R, p, st)
            gsz = [1 1];
            if strcmpi(R.mode, 'all_points') && ~isempty(R.recon)
                gsz = [1 2];
            end
            ax = app.freshAxes(tl, st, gsz);
            if isempty(R.recon)
                app.messageAxes(ax, {'This file holds feature importance only.', ...
                    'Reconstructed series are saved by TWS100 3.2 runs (TWS100_result_*.mat).'}, st);
                return;
            end
            r = R.recon;
            hold(ax, 'on');
            yl = [min([r.model(p, :), r.obs(p, :)], [], 'omitnan'), max([r.model(p, :), r.obs(p, :)], [], 'omitnan')];
            if all(isfinite(yl)) && yl(2) > yl(1)
                pad = 0.05 * diff(yl);
                yl = yl + [-pad pad];
                if ~isempty(r.testTime)
                    patch(ax, [r.testTime(1) r.testTime(end) r.testTime(end) r.testTime(1)], ...
                        [yl(1) yl(1) yl(2) yl(2)], [1 0.93 0.8], 'EdgeColor', 'none', 'DisplayName', ...
                        sprintf('Testing period %d-%d', year(r.testTime(1)), year(r.testTime(end))));
                end
            end
            plot(ax, r.time, r.model(p, :), '-', 'Color', [0.85 0.33 0.10], 'LineWidth', 1.3, ...
                'DisplayName', sprintf('%s reconstruction (model only)', R.method));
            plot(ax, r.obsTime, r.obs(p, :), '-', 'Color', [0 0 0], 'LineWidth', 1.3, ...
                'DisplayName', sprintf('GRACE %s (observed)', R.grace));
            hold(ax, 'off');
            if all(isfinite(yl)) && yl(2) > yl(1), ylim(ax, yl); end
            grid(ax, 'on');
            ylabel(ax, 'TWSA (mm)');
            xlabel(ax, 'Time (years)');
            m = r.metrics;
            title(ax, {sprintf('%s%s', strrep(R.tag, '_', ' '), app.pointText(R, p)), ...
                sprintf('train r = %.2f, RMSE = %.1f mm; test r = %.2f, RMSE = %.1f mm', ...
                m.trainR(p), m.trainRMSE(p), m.testR(p), m.testRMSE(p))});
            legend(ax, 'show');
            app.finishAxes(ax, st);
            if strcmpi(R.mode, 'all_points')
                ax2 = nexttile(tl, 2);
                scatter(ax2, R.lon, R.lat, 60, m.testR(:), 'filled', 'MarkerEdgeColor', [0.3 0.3 0.3]);
                hold(ax2, 'on');
                plot(ax2, R.lon(p), R.lat(p), 'ks', 'MarkerSize', 14, 'LineWidth', 2, 'HandleVisibility', 'off');
                if ~isempty(R.polygon)
                    plot(ax2, R.polygon(:, 1), R.polygon(:, 2), 'k-', 'LineWidth', 1.2, 'HandleVisibility', 'off');
                end
                hold(ax2, 'off');
                axis(ax2, 'equal'); axis(ax2, 'tight');
                colormap(ax2, parula(256));
                clim(ax2, [min(0, min(m.testR, [], 'omitnan')) 1]);
                cb = colorbar(ax2, 'southoutside');
                cb.Label.String = 'Test correlation r (per point)';
                xlabel(ax2, 'Longitude (°E)'); ylabel(ax2, 'Latitude (°N)');
                title(ax2, {'Test correlation per grid point', sprintf('%d points, square = selected point', numel(R.lat))});
                ax2.FontName = st.font; ax2.FontSize = st.tick;
                app.finishAxes(ax2, st);
            end
        end

        function drawShapTabs(app, tlB, tlM, R, p, st)
            axB = app.freshAxes(tlB, st);
            axM = app.freshAxes(tlM, st);
            if isempty(R.shap)
                msg = {'No SHAP values in this result.'};
                if isfield(R, 'other') && ~isempty(R.other)
                    msg{end+1} = sprintf('The file stores importance from: "%s".', R.other.methodName);
                    if isempty(R.other.methodName)
                        msg{end} = 'The file does not record which importance method was used, so it is not shown as SHAP.';
                    end
                elseif ~isempty(R.perm)
                    msg{end+1} = 'This run used permutation importance (see that tab).';
                end
                app.messageAxes(axB, msg, st);
                app.messageAxes(axM, msg, st);
                return;
            end
            S = R.shap;
            names = cellstr(S.names);
            % mean |SHAP| (magnitude); bar colour = sign of corr(feature value, SHAP)
            haveSamples = ~isempty(S.values) && numel(S.values) >= p && ~isempty(S.values{p});
            if haveSamples
                sv = S.values{p};
                X = S.X{p};
                fn = names(S.colMask{p});
                mabs = mean(abs(sv), 1, 'omitnan');
                sgn = zeros(size(mabs));
                for f = 1:numel(mabs)
                    c = corr(X(:, f), sv(:, f), 'rows', 'complete');
                    if isfinite(c), sgn(f) = sign(c); end
                end
            else
                mabs = S.meanAbs(p, :);
                ok = ~isnan(mabs);
                fn = names(ok);
                mabs = mabs(ok);
                sgn = zeros(size(mabs));
            end
            [~, o] = sort(mabs, 'ascend');
            nb = numel(o);
            hold(axM, 'on');
            cols = [0.84 0.19 0.15; 0.55 0.55 0.55; 0.17 0.45 0.80];
            for i = 1:nb
                f = o(i);
                barh(axM, i, mabs(f), 0.7, 'FaceColor', cols(2 - sgn(f), :), 'EdgeColor', 'none', 'HandleVisibility', 'off');
            end
            if haveSamples
                barh(axM, NaN, NaN, 'FaceColor', cols(1, :), 'DisplayName', 'higher feature value raises TWSA');
                barh(axM, NaN, NaN, 'FaceColor', cols(3, :), 'DisplayName', 'higher feature value lowers TWSA');
                legend(axM, 'show');
            end
            hold(axM, 'off');
            yticks(axM, 1:nb); yticklabels(axM, fn(o)); ylim(axM, [0.4 nb + 0.6]);
            axM.TickLabelInterpreter = 'none';
            xlabel(axM, 'Mean |SHAP value| (mm of TWSA)');
            title(axM, sprintf('SHAP magnitude, %s%s (%s)', strrep(R.tag, '_', ' '), app.pointText(R, p), R.method));
            grid(axM, 'on');
            app.finishAxes(axM, st);
            if ~haveSamples
                note = 'Per-sample SHAP values are not available.';
                if isfield(S, 'note'), note = S.note; end
                app.messageAxes(axB, {note}, st);
                return;
            end
            app.drawBeeswarm(axB, sv, X, fn, 20, st);
            title(axB, sprintf('SHAP values, %s%s (%s, %d samples)', strrep(R.tag, '_', ' '), app.pointText(R, p), ...
                R.method, size(sv, 1)));
            app.finishAxes(axB, st);
        end

        function drawBeeswarm(app, ax, sv, X, names, maxF, st)
            mabs = mean(abs(sv), 1, 'omitnan');
            [~, ord] = sort(mabs, 'descend');
            ord = ord(1:min(maxF, numel(ord)));
            nF = numel(ord);
            cmap = interp1([0 0.5 1], [0.17 0.45 0.80; 0.62 0.36 0.71; 0.84 0.19 0.15], linspace(0, 1, 256));
            hold(ax, 'on');
            xline(ax, 0, '-', 'Color', [0.5 0.5 0.5], 'HandleVisibility', 'off');
            for i = 1:nF
                f = ord(i);
                s = sv(:, f);
                v = X(:, f);
                ok = isfinite(s);
                s = s(ok); v = v(ok);
                lo = min(v); hi = max(v);
                if hi > lo
                    vn = (v - lo) / (hi - lo);
                else
                    vn = 0.5 * ones(size(v));
                end
                yb = nF - i + 1;
                scatter(ax, s, yb + 0.35 * app.swarmOffsets(s), 16, vn, 'filled', 'MarkerFaceAlpha', 0.85, ...
                    'HandleVisibility', 'off');
            end
            hold(ax, 'off');
            colormap(ax, cmap);
            clim(ax, [0 1]);
            cb = colorbar(ax, 'eastoutside');
            cb.Ticks = [0 1];
            cb.TickLabels = {'Low', 'High'};
            cb.Label.String = 'Feature value';
            cb.FontName = st.font; cb.FontSize = st.tick;
            yticks(ax, 1:nF);
            yticklabels(ax, flip(names(ord)));
            ax.TickLabelInterpreter = 'none';
            ylim(ax, [0.4 nF + 0.6]);
            xlabel(ax, 'SHAP value (effect on predicted TWSA, mm)');
            grid(ax, 'on');
        end

        function off = swarmOffsets(~, s)
            % Symmetric spread of the points that share a value bin, scaled
            % to about +/-1 for the densest bin.
            n = numel(s);
            off = zeros(n, 1);
            if n < 2 || max(s) == min(s)
                return;
            end
            edges = linspace(min(s), max(s), 31);
            [~, ~, b] = histcounts(s, edges);
            cnt = accumarray(b(:), 1, [numel(edges) - 1, 1]);
            mx = max(cnt);
            for k = 1:numel(cnt)
                idx = find(b == k);
                m = numel(idx);
                if m == 0, continue; end
                rk = (1:m)' - (m + 1) / 2;
                off(idx) = rk / max(mx / 2, 1);
            end
        end

        function drawPermTab(app, tl, R, p, st)
            ax = app.freshAxes(tl, st);
            if isempty(R.perm)
                msg = {'No permutation importance in this result.'};
                if ~isempty(R.shap), msg{end+1} = 'This file holds SHAP values (see the SHAP tabs).'; end
                app.messageAxes(ax, msg, st);
                return;
            end
            P = R.perm;
            m = P.mean(p, :);
            s = P.std(p, :);
            ok = ~isnan(m);
            names = cellstr(P.names);
            names = names(ok); m = m(ok); s = s(ok);
            [~, o] = sort(m, 'ascend');
            nb = numel(o);
            hold(ax, 'on');
            barh(ax, 1:nb, m(o), 0.7, 'FaceColor', [0.30 0.45 0.69], 'EdgeColor', 'none', ...
                'DisplayName', 'mean increase in MSE');
            hasErr = any(isfinite(s));
            if hasErr
                errorbar(ax, m(o), 1:nb, s(o), 'horizontal', 'k', 'LineStyle', 'none', 'LineWidth', 1, ...
                    'DisplayName', sprintf('+/- 1 s.d. over %d permutations', P.nRep));
            end
            hold(ax, 'off');
            xline(ax, 0, '-', 'Color', [0.4 0.4 0.4], 'HandleVisibility', 'off');
            yticks(ax, 1:nb); yticklabels(ax, names(o)); ylim(ax, [0.4 nb + 0.6]);
            ax.TickLabelInterpreter = 'none';
            xlabel(ax, 'Increase in MSE when the feature is permuted (mm^2)');
            ttl = sprintf('Permutation importance, %s%s (%s)', strrep(R.tag, '_', ' '), app.pointText(R, p), R.method);
            title(ax, ttl);
            legend(ax, 'show');
            if ~hasErr && isfield(P, 'note')
                subtitle(ax, P.note);
            end
            grid(ax, 'on');
            app.finishAxes(ax, st);
        end

        function drawImportanceMap(app, tl, R, feat, st)
            % All points: importance of one feature at every grid point, for
            % each method available (no spatial averaging).
            delete(allchild(tl));
            src = {};
            if ~isempty(R.shap) && ~isempty(R.shap.values)
                src{end+1} = 'shap';
            end
            if ~isempty(R.perm)
                src{end+1} = 'perm';
            end
            if isempty(src) || ~isfield(R, 'lat') || isempty(R.lat)
                ax = nexttile(tl);
                app.messageAxes(ax, {'No per-point importance with coordinates in this result.'}, st);
                return;
            end
            tl.GridSize = [1 numel(src)];
            for k = 1:numel(src)
                ax = nexttile(tl);
                v = NaN(numel(R.lat), 1);
                if strcmp(src{k}, 'shap')
                    fi = find(strcmp(cellstr(R.shap.names), feat), 1);
                    for q = 1:numel(R.lat)
                        if numel(R.shap.values) >= q && ~isempty(R.shap.values{q})
                            cm = find(R.shap.colMask{q});
                            j = find(cm == fi, 1);
                            if ~isempty(j)
                                v(q) = mean(abs(R.shap.values{q}(:, j)), 'omitnan');
                            end
                        end
                    end
                    lbl = sprintf('mean |SHAP| of %s (mm)', feat);
                    ttl = sprintf('Mean |SHAP| of %s', feat);
                else
                    fi = find(strcmp(cellstr(R.perm.names), feat), 1);
                    if ~isempty(fi), v = R.perm.mean(:, fi); end
                    lbl = sprintf('Permutation importance of %s (mm^2)', feat);
                    ttl = sprintf('Permutation importance of %s', feat);
                end
                scatter(ax, R.lon, R.lat, 60, v, 'filled', 'MarkerEdgeColor', [0.3 0.3 0.3]);
                hold(ax, 'on');
                if ~isempty(R.polygon)
                    plot(ax, R.polygon(:, 1), R.polygon(:, 2), 'k-', 'LineWidth', 1.2);
                end
                hold(ax, 'off');
                axis(ax, 'equal'); axis(ax, 'tight');
                colormap(ax, parula(256));
                cb = colorbar(ax, 'southoutside');
                cb.Label.String = lbl;
                cb.Label.Interpreter = 'none';
                xlabel(ax, 'Longitude (°E)'); ylabel(ax, 'Latitude (°N)');
                title(ax, {sprintf('%s, %s', strrep(R.tag, '_', ' '), R.method), ttl}, 'Interpreter', 'none');
                ax.FontName = st.font; ax.FontSize = st.tick;
                app.finishAxes(ax, st);
            end
        end

        function exportResultTab(app, file)
            % Saves the visible tab of the results window (PNG/JPG/PDF).
            W = app.ResultsWin;
            if isempty(W) || ~isvalid(W.fig)
                return;
            end
            tb = W.group.SelectedTab;
            name = app.safeName(tb.Title);
            target = tb;
            tl = findobj(tb.Children, 'flat', 'Type', 'tiledlayout');
            if ~isempty(tl)
                target = tl(1);
            end
            if isempty(file)
                def = fullfile(fileparts(W.R.file), sprintf('%s_%s_%s_%s.png', W.R.tag, W.R.method, name, ...
                    app.safeName(W.R.pointNames{W.point.Value})));
                [f, d] = uiputfile({'*.png'; '*.jpg'; '*.pdf'}, 'Export results tab', def);
                if isequal(f, 0)
                    return;
                end
                file = fullfile(d, f);
            end
            exportgraphics(target, file, 'Resolution', 300, 'BackgroundColor', 'white');
        end

        function mapping = defaultGLDASMapping(~, allVars, filepath)
            % The defaults of the GLDAS mapping dialog (CLSM: profile soil
            % moisture only). Stops when a role has no variable.
            pick = @(n) allVars(strcmpi(allVars, n));
            mapping = struct('P', {pick('Rainf_f_tavg')}, 'ET', {pick('Evap_tavg')}, 'SM', {{}}, ...
                'T', {pick('Tair_f_inst')}, 'WS', {pick('Wind_f_inst')}, 'SH', {pick('Qair_f_inst')}, ...
                'LW', {pick('LWdown_f_tavg')}, 'SW', {pick('SWdown_f_tavg')});
            sm = allVars(contains(lower(allVars), 'soilmoi'));
            if any(strcmpi(allVars, 'SoilMoist_P_inst'))
                sm = pick('SoilMoist_P_inst');
            end
            mapping.SM = sm;
            fn = fieldnames(mapping);
            for k = 1:numel(fn)
                if isempty(mapping.(fn{k}))
                    error('TWS:mapping', 'No variable for %s in %s; run the reconstruction from the app to choose one.', fn{k}, filepath);
                end
            end
        end
        function clearReconOverride(app)
            app.ReconConfigOverride = [];
        end

        function clearResultRequest(app)
            app.ResultRequest = '';
        end

        function finishMainPlot(app)
            % Common style, a title with the region, and the ticked trends
            % again after every redraw (they were lost before).
            app.styleAxes(app.UIAxes);
            if strcmp(app.PlotTypeDropDown.Value, 'Temporal') && ~isempty(app.SelSeries)
                title(app.UIAxes, sprintf('%s: TWSA, %s values', app.SelectedRegionName, ...
                    lower(app.TimescaleDropDown.Value)), 'Interpreter', 'none');
                app.UIAxes.Title.FontSize = app.plotStyle().title;
            end
            if ~isempty(app.checkedTrendMethods())
                app.doTrend([]);
            end
            app.layoutPlotPanel();   % room for the legend or colorbar below the plot
        end

        function name = defaultExportName(app)
            name = sprintf('%s_%s_%s.png', app.safeName(app.SelectedRegionName), ...
                app.safeName(app.PlotTypeDropDown.Value), app.safeName(app.TimescaleDropDown.Value));
            if ~isempty(app.DynamicAxes) && isvalid(app.DynamicAxes) && strcmp(app.DynamicAxes.Visible, 'on')
                name = strrep(name, '.png', '_with_groundwater.png');
            end
        end

        function h = exportTarget(app)
            % The main axes, or the whole plot panel when the validation
            % (groundwater) axes are shown next to it.
            h = app.UIAxes;
            if ~isempty(app.DynamicAxes) && isvalid(app.DynamicAxes) && strcmp(app.DynamicAxes.Visible, 'on')
                h = app.UIAxes.Parent;
            end
        end
    end
    % Scripted use: batch runs and tests without the dialogs
    methods (Access = public)
        function selectRegion(app, regionName, polygon)
            % app.selectRegion('Godavari') looks the name up in the default
            % basin layer; app.selectRegion('Amazon', 'MRB520') or
            % app.selectRegion('Brazil', 'COUNTRIES') uses any boundary
            % layer id of config/datasets.json; app.selectRegion(name,
            % [lon lat]) uses your own polygon (NaN rows separate parts).
            if nargin < 3 || isempty(polygon) || ischar(polygon) || isstring(polygon)
                R = tws.registry();
                B = R.boundaries;
                if nargin < 3 || isempty(polygon)
                    k = find([B.default] & strcmpi({B.type}, 'Basin'), 1);
                else
                    k = find(strcmpi({B.id}, char(polygon)), 1);
                    if isempty(k)
                        error('TWS:layer', 'Boundary layer "%s" is not in config/datasets.json (known: %s).', ...
                            char(polygon), strjoin({B.id}, ', '));
                    end
                end
                b = B(k);
                f = tws.resolveDataset(b, app.DataRootOverride);
                if f == ""
                    error('TWS:layerMissing', 'Boundary layer file %s was not found in the data folder.', b.file);
                end
                S = tws.readShapeLonLat(char(f));
                i = find(strcmpi(strtrim(string({S.(b.field)})), regionName), 1);
                if isempty(i)
                    error('TWS:region', '"%s" not found in field %s of %s.', regionName, b.field, f);
                end
                polygon = [S(i).X(:), S(i).Y(:)];
                if strcmpi(b.type, 'Basin')
                    app.Basins = S;
                end
                app.SelectedRegionType = b.type;
                app.SelectedRegionAttribute = b.field;
                app.RegionLayer = b.label;
            end
            app.SelectedRegionName = char(regionName);
            app.SelectedRegionPolygon = app.cleanPolygon(polygon);
            app.setRegionLabel();
            if ~app.discardStaleData()
                app.showNextStep();
            end
            app.updateControlStates();
        end

        function setDataFolder(app, folder)
            % Use FOLDER for this session (does not change the saved preference).
            app.DataRootOverride = string(folder);
            app.updateDataLabel();
        end

        function setWellSource(app, id)
            % Well table id from config/datasets.json (wells list).
            tws.wellSource(id);
            app.refreshWellList();
        end

        function T = dataCheck(app)
            T = tws.checkData(app.DataRootOverride, false);
        end

        function [m, n] = basinMean(app, prefix)
            % Area-weighted basin mean of a loaded dataset (mm), by app
            % property prefix ('JPLTWS', 'DengREC', ...) or extra id ('GFZ').
            if isfield(app.Extra, prefix)
                x = app.Extra.(prefix);
                D = x.Data; la = x.Lat;
            else
                D = app.([prefix 'Data']); la = app.([prefix 'Lat']);
            end
            m = app.weightedBasinMean(D, la);
            n = size(D, 1);
        end

        function loadData(app)
            LoadDataButtonValueChanged(app, []);
        end

        function exportPlot(app, file, widthInches, heightInches)
            % Saves the main plot to FILE (.png, .jpg or .pdf) without the
            % file and size dialogs. Size in inches (default 6 x 4).
            if nargin < 3, widthInches = 6; end
            if nargin < 4, heightInches = 4; end
            app.ExportRequest = {char(file), widthInches, heightInches};
            app.ExportPlotButton.Value = true;
            ExportPlotButtonValueChanged(app, []);   % errors are caught and explained there
            app.ExportRequest = {};
        end

        function setOptions(app, varargin)
            % Name-value pairs: 'Values' ('Absolute' | 'Anomaly (long-term
            % mean)' | 'Anomaly (seasonal)'), 'Baseline' ('2004-2009'),
            % 'Mean' (true/false), 'GWSASource' ('JPL' | 'CSR' | 'GSFC' |
            % 'Mean of GRACE'), 'Uncertainty' (true/false). Redraws once.
            app.ensureOptionsPanel();
            map = struct('Values', 'Mode', 'Baseline', 'Base', 'Mean', 'Mean', ...
                'GWSASource', 'GWSrc', 'Uncertainty', 'Unc');
            for k = 1:2:numel(varargin)
                app.OptsUI.(map.(varargin{k})).Value = varargin{k+1};
            end
            if any(strcmp(varargin(1:2:end), 'GWSASource'))
                app.onStorageChanged();     % recomputes GWSA, then redraws
            else
                app.onOptionChanged();
            end
        end

        function runUncertaintyMethod(app)
            app.runUncertainty();
        end

        function refresh(app)
            app.onOptionChanged();
        end

        function s = status(app)
            % Snapshot of the state, for tests.
            s = struct('region', app.SelectedRegionName, 'dataStart', tws.mnToDate(app.DataStartMN), ...
                'dataEnd', tws.mnToDate(app.DataEndMN), 'nMonths', app.NMonths, ...
                'sliderLimits', app.TimeSpan19012025Slider.Limits, 'sliderValue', app.TimeSpan19012025Slider.Value, ...
                'selected', {app.SelNames}, 'loadReport', app.LoadReport, 'warnings', {app.LoadWarnings}, ...
                'uncertainty', app.UncertaintyResult, 'gwsa', app.LastGWSA, ...
                'statusText', '', 'extra', app.Extra, 'nWells', size(app.CGWBAnomalies, 1));
            if isfield(app.OptsUI, 'Status') && isvalid(app.OptsUI.Status)
                s.statusText = app.OptsUI.Status.Text;
            end
            s.trend = app.TrendResults;
            s.gwsaStatus = app.GWSAStatus;
            s.budget = app.GWSABudget;
            s.lastResult = app.LastResult;
        end

        function setStorage(app, lsm)
            % 'NOAH' | 'CLSM' | 'VIC': land surface model of the storage terms.
            app.StorageDropDown.Value = lsm;
            app.onStorageChanged();
        end

        function R = runReconstruction(app, mode, method, cfg)
            % Reconstruction without dialogs: mode 'basin_average' or
            % 'all_points', method 'RF' | 'ANN' | 'LSTM' | 'BiLSTM', cfg a
            % struct of settings that replace the dialog defaults.
            if nargin < 4, cfg = struct(); end
            app.ReconConfigOverride = cfg;
            c = onCleanup(@() app.clearReconOverride());
            app.reconstructTWSWithMethod(mode, method);
            R = app.LastResult;
        end

        function openResults(app, file, tab)
            % Shows a saved result file (MAT, or an older XLSX/CSV table).
            if nargin < 3, tab = 'auto'; end
            app.ResultRequest = char(file);
            c = onCleanup(@() app.clearResultRequest());
            app.openSavedResults(tab);
        end

        function W = resultsWindow(app)
            W = app.ResultsWin;
        end

        function showResultTab(app, name, point, feature)
            % Selects a tab ('Reconstruction', 'SHAP beeswarm', 'Mean |SHAP|',
            % 'Permutation importance', 'Importance map'), and optionally a
            % point (index) and the feature shown on the importance map.
            W = app.ResultsWin;
            redraw = false;
            if nargin > 2 && ~isempty(point)
                W.point.Value = point;
                redraw = true;
            end
            if nargin > 3 && ~isempty(feature)
                W.feature.Value = char(feature);
                redraw = true;
            end
            if redraw
                app.drawResultTabs();
            end
            W.group.SelectedTab = W.tabs.(matlab.lang.makeValidName(name)).tab;
            drawnow;
        end

        function exportResults(app, file)
            app.exportResultTab(char(file));
        end
    end

    % Callbacks that handle component events
    methods (Access = private)

        % Code that executes after component creation
        function startupFcn(app)
            try
                app.ensureOptionsPanel();
                app.updateAllPlots();
            catch ME
                app.handleError(ME, 'Starting TWS100');
            end
            app.updateControlStates();
            app.showNextStep();
        end

        % Value changed function: LoadDataButton
        function LoadDataButtonValueChanged(app, event)
            app.runAction('Load data', {'region', 'long'}, @() app.doLoadData(event));
            app.LoadDataButton.Value = false;
            if app.hasData() && ~app.hasPlot()
                app.showMessage('success', [app.OptsUI.Status.Text ' Step 3: tick datasets below the plot.']);
            end
        end

        % Value changed function: TimeSpan19012025Slider
        function TimeSpanTimeSpan19012025SliderValueChanging(app, event)
            % Runs when the thumb is released (slider positions are month
            % indices, 1 = Jan 1901; limits come from the loaded data).
            app.runAction('Change the time span', {}, @() app.updateSliderLabels(event.Value));
            app.runAction('Change the time span', {}, @() app.redraw());
        end

        % Value changed function: PlotTypeDropDown
        function PlotTypeDropDownValueChanged(app, event)
            app.runAction('Change the plot type', {}, @() app.redraw());
        end

        % Value changed function: TimescaleDropDown
        function TimescaleDropDownValueChanged(app, event)
            app.runAction('Change the time scale', {}, @() app.redraw());
        end

        % Callback function: RTWSA
        function RTWSACheckedNodesChanged(app, event)
            app.runAction('Plot datasets', {}, @() app.onSeriesTreeChanged(app.RTWSA));
        end

        % Callback function: TWSA
        function TWSACheckedNodesChanged(app, event)
            app.runAction('Plot datasets', {}, @() app.onSeriesTreeChanged(app.TWSA));
        end

        % Callback function: This_Study
        function This_StudyCheckedNodesChanged(app, event)
            app.runAction('This Study', {}, @() app.doThisStudy(event));
        end

        % Callback function: Precipitation
        function PrecipitationCheckedNodesChanged(app, event)
            app.runAction('Plot datasets', {}, @() app.onSeriesTreeChanged(app.Precipitation));
        end

        % Value changed function: ExportPlotButton
        function ExportPlotButtonValueChanged(app, event)
            if app.ExportPlotButton.Value
                app.runAction('Export plot', {'plot'}, @() app.doExportPlot(event));
            end
            app.ExportPlotButton.Value = false;
        end

        % Callback function: Trend
        function TrendCheckedNodesChanged(app, event)
            need = {};
            if ~isempty(app.Trend.CheckedNodes)
                need = {'plot'};
            end
            if ~app.runAction('Trend lines', need, @() app.doTrend(event)) && ~app.hasPlot()
                app.uncheckAll(app.Trend);
            end
        end

        % Callback function: evalution_metrices
        function evalution_metricesCheckedNodesChanged(app, event)
            need = {};
            if ~isempty(app.evalution_metrices.CheckedNodes)
                need = {'plot'};
            end
            if ~app.runAction('Evaluation metrics', need, @() app.doEvaluation(event)) && ~app.hasPlot()
                app.uncheckAll(app.evalution_metrices);
            end
        end

        % Callback function: validation1
        function validation1CheckedNodesChanged(app, event)
            need = {};
            if ~isempty(app.validation1.CheckedNodes)
                need = {'data'};
            end
            if ~app.runAction('Validation', need, @() app.doValidation(event)) && ~app.hasData()
                app.uncheckAll(app.validation1);
            end
        end

        % Button pushed function: SelectPolygonBasinCountryetcButton
        function SelectPolygonBasinCountryetcButtonPushed(app, event)
            % Region from any boundary layer listed in config/datasets.json
            % (river basins, sub-basins, countries) or the user's shapefile.
            if app.runAction('Select region', {}, @() app.selectRegionDialog())
                if ~app.discardStaleData()
                    app.showNextStep();
                end
                app.updateControlStates();
            end
        end

        % Button pushed function: DataFolderButton
        function DataFolderButtonPushed(app, event)
            app.runAction('Data folder', {}, @() app.chooseDataFolder());
        end

        % Button pushed function: CheckDataButton
        function CheckDataButtonPushed(app, event)
            app.runAction('Check data', {}, @() app.showDataCheck());
        end

        % Value changed function: WellsDropDown
        function WellsDropDownValueChanged(app, event)
            app.runAction('Groundwater wells', {}, @() app.onWellSourceChanged(app.WellsDropDown.Value));
        end

        % Button pushed function: LoadReportButton
        function LoadReportButtonPushed(app, event)
            app.runAction('Load report', {}, @() app.showLoadReport());
        end

        % Button pushed function: InspectNetCDFButton
        function InspectNetCDFButtonPushed(app, event)
            app.runAction('Inspect NetCDF', {}, @() app.inspectFileDialog(''));
        end

        % Value changed function: BaselineEditField, MeanRangeCheckBox, 
        % ...and 2 other components
        function DisplayOptionChanged(app, event)
            % Values, Baseline, Mean and range, GWSA from, uncertainty band
            b = strtrim(app.BaselineEditField.Value);
            bad = ~isempty(b) && isempty(regexp(b, '^\s*\d{4}\D+\d{4}\s*$', 'once'));
            if bad
                app.BaselineEditField.Value = '';
            end
            app.runAction('Display options', {}, @() app.onOptionChanged());
            if bad
                % shown after the redraw so that the plot status does not hide it
                app.showMessage('warn', sprintf(['Baseline "%s" was not understood. Enter two years such as ' ...
                    '2004-2009, or leave it empty to use the full record.'], b), 'Baseline');
            end
        end

        % Button pushed function: RunGRACERECButton
        function RunGRACERECButtonPushed(app, event)
            app.runAction('GRACE-REC method', {'data', 'long'}, @() app.runUncertainty());
        end

        % Value changed function: GWSAfromDropDown, StorageDropDown
        function StorageDropDownValueChanged(app, event)
            app.runAction('GWSA inputs', {}, @() app.onStorageChanged());
        end

        % Button pushed function: ResultsButton
        function ResultsButtonPushed(app, event)
            app.runAction('Saved results', {'region'}, @() app.openSavedResults('auto'));
        end

        % Size changed function: PlotPanel
        function PlotPanelSizeChanged(app, event)
            try
                app.layoutPlotPanel();
            catch ME
                app.logError(ME, 'Resize plot panel');
            end
        end

        % Value changing function: TimeSpan19012025Slider
        function TimeSpanSliderValueChanging(app, event)
            % Labels follow the thumbs while dragging; the plot is redrawn
            % once, when the thumb is released.
            try
                app.updateSliderLabels(event.Value);
            catch ME
                app.logError(ME, 'Time span labels');
            end
        end

        % Menu selected function: PlotNetCDFVariableMenu
        function PlotNetCDFVariableMenuSelected(app, event)
            app.runAction('Plot a NetCDF variable', {'region'}, @() app.LoadCustomPlotDataButtonPushed(event));
        end
    end

    % Component initialization
    methods (Access = private)

        % Create UIFigure and components
        function createComponents(app)

            % Create UIFigure and hide until all components are created
            app.UIFigure = uifigure('Visible', 'off');
            app.UIFigure.AutoResizeChildren = 'off';
            app.UIFigure.Color = [1 1 1];
            app.UIFigure.Position = [100 100 1440 860];
            app.UIFigure.Name = 'TWS100';

            % Create RootGrid
            app.RootGrid = uigridlayout(app.UIFigure);
            app.RootGrid.ColumnWidth = {272, '1x'};
            app.RootGrid.RowHeight = {58, '1x'};
            app.RootGrid.ColumnSpacing = 0;
            app.RootGrid.RowSpacing = 0;
            app.RootGrid.Padding = [0 0 0 0];
            app.RootGrid.BackgroundColor = [1 1 1];

            % Create MainGrid
            app.MainGrid = uigridlayout(app.RootGrid);
            app.MainGrid.ColumnWidth = {'1x'};
            app.MainGrid.RowHeight = {'1x', 56, 20, 176, 22};
            app.MainGrid.RowSpacing = 6;
            app.MainGrid.Padding = [14 6 14 6];
            app.MainGrid.Layout.Row = 2;
            app.MainGrid.Layout.Column = 2;
            app.MainGrid.BackgroundColor = [1 1 1];

            % Create StatusLabel
            app.StatusLabel = uilabel(app.MainGrid);
            app.StatusLabel.FontName = 'Segoe UI';
            app.StatusLabel.FontSize = 11;
            app.StatusLabel.FontAngle = 'italic';
            app.StatusLabel.FontColor = [0 0.4 0.69];
            app.StatusLabel.Layout.Row = 5;
            app.StatusLabel.Layout.Column = 1;
            app.StatusLabel.Text = 'Step 1 of 3: press "Select region..." to choose a river basin, country or your own shapefile.';

            % Create TreesGrid
            app.TreesGrid = uigridlayout(app.MainGrid);
            app.TreesGrid.ColumnWidth = {'1x', '1x', '1x', '1x', '1x', '1x', '1x'};
            app.TreesGrid.RowHeight = {16, '1x'};
            app.TreesGrid.ColumnSpacing = 8;
            app.TreesGrid.RowSpacing = 2;
            app.TreesGrid.Padding = [0 0 0 0];
            app.TreesGrid.Layout.Row = 4;
            app.TreesGrid.Layout.Column = 1;
            app.TreesGrid.BackgroundColor = [1 1 1];

            % Create evalution_metrices
            app.evalution_metrices = uitree(app.TreesGrid, 'checkbox');
            app.evalution_metrices.FontName = 'Segoe UI';
            app.evalution_metrices.FontSize = 11;
            app.evalution_metrices.FontWeight = 'bold';
            app.evalution_metrices.BackgroundColor = [0.985 0.988 0.992];
            app.evalution_metrices.Tooltip = 'CC, NSE and RMSE between plotted series (needs at least two series)';
            app.evalution_metrices.Layout.Row = 2;
            app.evalution_metrices.Layout.Column = 7;

            % Create EvaluationMetricsNode
            app.EvaluationMetricsNode = uitreenode(app.evalution_metrices);
            app.EvaluationMetricsNode.Text = 'Evaluation Metrics';

            % Create CCNode
            app.CCNode = uitreenode(app.EvaluationMetricsNode);
            app.CCNode.Text = 'CC';

            % Create NSENode
            app.NSENode = uitreenode(app.EvaluationMetricsNode);
            app.NSENode.Text = 'NSE';

            % Create RSMENode
            app.RSMENode = uitreenode(app.EvaluationMetricsNode);
            app.RSMENode.Text = 'RSME';

            % Create SensitivityAnalysisNode
            app.SensitivityAnalysisNode = uitreenode(app.evalution_metrices);
            app.SensitivityAnalysisNode.Text = 'Sensitivity Analysis';

            % Assign Checked Nodes
            app.evalution_metrices.CheckedNodesChangedFcn = createCallbackFcn(app, @evalution_metricesCheckedNodesChanged, true);

            % Create EvaluationCaption
            app.EvaluationCaption = uilabel(app.TreesGrid);
            app.EvaluationCaption.FontName = 'Segoe UI';
            app.EvaluationCaption.FontSize = 10;
            app.EvaluationCaption.FontWeight = 'bold';
            app.EvaluationCaption.FontColor = [0.4 0.43 0.48];
            app.EvaluationCaption.Layout.Row = 1;
            app.EvaluationCaption.Layout.Column = 7;
            app.EvaluationCaption.Text = 'Evaluation';

            % Create Trend
            app.Trend = uitree(app.TreesGrid, 'checkbox');
            app.Trend.FontName = 'Segoe UI';
            app.Trend.FontSize = 11;
            app.Trend.FontWeight = 'bold';
            app.Trend.BackgroundColor = [0.985 0.988 0.992];
            app.Trend.Tooltip = 'Trend lines of the plotted series (tick a dataset first)';
            app.Trend.Layout.Row = 2;
            app.Trend.Layout.Column = 6;

            % Create TrendsNode
            app.TrendsNode = uitreenode(app.Trend);
            app.TrendsNode.Text = 'Trends';

            % Create LinearNode
            app.LinearNode = uitreenode(app.TrendsNode);
            app.LinearNode.Text = 'Linear';

            % Create PolynomialNode
            app.PolynomialNode = uitreenode(app.TrendsNode);
            app.PolynomialNode.Text = 'Polynomial';

            % Create LoessNode
            app.LoessNode = uitreenode(app.TrendsNode);
            app.LoessNode.Text = 'Loess';

            % Create SensslopeNode
            app.SensslopeNode = uitreenode(app.TrendsNode);
            app.SensslopeNode.Text = 'Sens slope';

            % Assign Checked Nodes
            app.Trend.CheckedNodesChangedFcn = createCallbackFcn(app, @TrendCheckedNodesChanged, true);

            % Create TrendCaption
            app.TrendCaption = uilabel(app.TreesGrid);
            app.TrendCaption.FontName = 'Segoe UI';
            app.TrendCaption.FontSize = 10;
            app.TrendCaption.FontWeight = 'bold';
            app.TrendCaption.FontColor = [0.4 0.43 0.48];
            app.TrendCaption.Layout.Row = 1;
            app.TrendCaption.Layout.Column = 6;
            app.TrendCaption.Text = 'Trend';

            % Create validation1
            app.validation1 = uitree(app.TreesGrid, 'checkbox');
            app.validation1.FontName = 'Segoe UI';
            app.validation1.FontSize = 11;
            app.validation1.FontWeight = 'bold';
            app.validation1.BackgroundColor = [0.985 0.988 0.992];
            app.validation1.Tooltip = 'Groundwater from wells (CGWB) and from GRACE (needs loaded data)';
            app.validation1.Layout.Row = 2;
            app.validation1.Layout.Column = 5;

            % Create GroundwaterNode
            app.GroundwaterNode = uitreenode(app.validation1);
            app.GroundwaterNode.Text = 'Groundwater';

            % Create CGWBNode
            app.CGWBNode = uitreenode(app.GroundwaterNode);
            app.CGWBNode.Text = 'CGWB';

            % Create GRACENode
            app.GRACENode = uitreenode(app.GroundwaterNode);
            app.GRACENode.Text = 'GRACE';

            % Create Provide_dataNode_4
            app.Provide_dataNode_4 = uitreenode(app.GroundwaterNode);
            app.Provide_dataNode_4.Text = 'Provide_data';

            % Create PrecipitationNode_2
            app.PrecipitationNode_2 = uitreenode(app.validation1);
            app.PrecipitationNode_2.Text = 'Precipitation';

            % Create IMDNode_2
            app.IMDNode_2 = uitreenode(app.PrecipitationNode_2);
            app.IMDNode_2.Text = 'IMD';

            % Create ERA5Node_2
            app.ERA5Node_2 = uitreenode(app.PrecipitationNode_2);
            app.ERA5Node_2.Text = 'ERA5';

            % Create GPCPNode_2
            app.GPCPNode_2 = uitreenode(app.PrecipitationNode_2);
            app.GPCPNode_2.Text = 'GPCP';

            % Create BudgetNode
            app.BudgetNode = uitreenode(app.validation1);
            app.BudgetNode.Text = 'Water budget';

            % Create TWSABudgetNode
            app.TWSABudgetNode = uitreenode(app.BudgetNode);
            app.TWSABudgetNode.Text = 'TWSA';

            % Create SMSANode
            app.SMSANode = uitreenode(app.BudgetNode);
            app.SMSANode.Text = 'SMSA';

            % Create SWEANode
            app.SWEANode = uitreenode(app.BudgetNode);
            app.SWEANode.Text = 'SWEA';

            % Create SWSANode
            app.SWSANode = uitreenode(app.BudgetNode);
            app.SWSANode.Text = 'SWSA';

            % Create GWSANode
            app.GWSANode = uitreenode(app.BudgetNode);
            app.GWSANode.Text = 'GWSA';

            % Assign Checked Nodes
            app.validation1.CheckedNodesChangedFcn = createCallbackFcn(app, @validation1CheckedNodesChanged, true);

            % Create ValidationCaption
            app.ValidationCaption = uilabel(app.TreesGrid);
            app.ValidationCaption.FontName = 'Segoe UI';
            app.ValidationCaption.FontSize = 10;
            app.ValidationCaption.FontWeight = 'bold';
            app.ValidationCaption.FontColor = [0.4 0.43 0.48];
            app.ValidationCaption.Layout.Row = 1;
            app.ValidationCaption.Layout.Column = 5;
            app.ValidationCaption.Text = 'Validation';

            % Create Precipitation
            app.Precipitation = uitree(app.TreesGrid, 'checkbox');
            app.Precipitation.FontName = 'Segoe UI';
            app.Precipitation.FontSize = 11;
            app.Precipitation.FontWeight = 'bold';
            app.Precipitation.BackgroundColor = [0.985 0.988 0.992];
            app.Precipitation.Tooltip = 'Precipitation datasets (plotted on the right axis)';
            app.Precipitation.Layout.Row = 2;
            app.Precipitation.Layout.Column = 4;

            % Create PrecipitationNode
            app.PrecipitationNode = uitreenode(app.Precipitation);
            app.PrecipitationNode.Text = 'Precipitation';

            % Create IMDNode
            app.IMDNode = uitreenode(app.PrecipitationNode);
            app.IMDNode.Text = 'IMD';

            % Create ERA5Node
            app.ERA5Node = uitreenode(app.PrecipitationNode);
            app.ERA5Node.Text = 'ERA5';

            % Create GPCPNode
            app.GPCPNode = uitreenode(app.PrecipitationNode);
            app.GPCPNode.Text = 'GPCP';

            % Create Provide_dataNode_3
            app.Provide_dataNode_3 = uitreenode(app.PrecipitationNode);
            app.Provide_dataNode_3.Text = 'Provide_data';

            % Assign Checked Nodes
            app.Precipitation.CheckedNodesChangedFcn = createCallbackFcn(app, @PrecipitationCheckedNodesChanged, true);

            % Create PrecipitationCaption
            app.PrecipitationCaption = uilabel(app.TreesGrid);
            app.PrecipitationCaption.FontName = 'Segoe UI';
            app.PrecipitationCaption.FontSize = 10;
            app.PrecipitationCaption.FontWeight = 'bold';
            app.PrecipitationCaption.FontColor = [0.4 0.43 0.48];
            app.PrecipitationCaption.Layout.Row = 1;
            app.PrecipitationCaption.Layout.Column = 4;
            app.PrecipitationCaption.Text = 'Precipitation';

            % Create TWSA
            app.TWSA = uitree(app.TreesGrid, 'checkbox');
            app.TWSA.FontName = 'Segoe UI';
            app.TWSA.FontSize = 11;
            app.TWSA.FontWeight = 'bold';
            app.TWSA.BackgroundColor = [0.985 0.988 0.992];
            app.TWSA.Tooltip = 'GRACE and GRACE-FO mascon solutions';
            app.TWSA.Layout.Row = 2;
            app.TWSA.Layout.Column = 3;

            % Create GRACETWSANode
            app.GRACETWSANode = uitreenode(app.TWSA);
            app.GRACETWSANode.Text = 'GRACE TWSA';

            % Create JPLNode
            app.JPLNode = uitreenode(app.GRACETWSANode);
            app.JPLNode.Text = 'JPL';

            % Create CSRNode
            app.CSRNode = uitreenode(app.GRACETWSANode);
            app.CSRNode.Text = 'CSR';

            % Create GSFCNode
            app.GSFCNode = uitreenode(app.GRACETWSANode);
            app.GSFCNode.Text = 'GSFC';

            % Create Provide_dataNode_2
            app.Provide_dataNode_2 = uitreenode(app.GRACETWSANode);
            app.Provide_dataNode_2.Text = 'Provide_data';

            % Assign Checked Nodes
            app.TWSA.CheckedNodesChangedFcn = createCallbackFcn(app, @TWSACheckedNodesChanged, true);

            % Create GRACECaption
            app.GRACECaption = uilabel(app.TreesGrid);
            app.GRACECaption.FontName = 'Segoe UI';
            app.GRACECaption.FontSize = 10;
            app.GRACECaption.FontWeight = 'bold';
            app.GRACECaption.FontColor = [0.4 0.43 0.48];
            app.GRACECaption.Layout.Row = 1;
            app.GRACECaption.Layout.Column = 3;
            app.GRACECaption.Text = 'GRACE / GRACE-FO';

            % Create RTWSA
            app.RTWSA = uitree(app.TreesGrid, 'checkbox');
            app.RTWSA.FontName = 'Segoe UI';
            app.RTWSA.FontSize = 11;
            app.RTWSA.FontWeight = 'bold';
            app.RTWSA.BackgroundColor = [0.985 0.988 0.992];
            app.RTWSA.Tooltip = 'Published TWSA reconstructions';
            app.RTWSA.Layout.Row = 2;
            app.RTWSA.Layout.Column = 2;

            % Create Previous_TWSANode
            app.Previous_TWSANode = uitreenode(app.RTWSA);
            app.Previous_TWSANode.Text = 'Previous_TWSA';

            % Create HG19Node
            app.HG19Node = uitreenode(app.Previous_TWSANode);
            app.HG19Node.Text = 'HG19';

            % Create D23Node
            app.D23Node = uitreenode(app.Previous_TWSANode);
            app.D23Node.Text = 'D23';

            % Create L21Node
            app.L21Node = uitreenode(app.Previous_TWSANode);
            app.L21Node.Text = 'L21';

            % Create M25Node
            app.M25Node = uitreenode(app.Previous_TWSANode);
            app.M25Node.Text = 'M25';

            % Create P25Node
            app.P25Node = uitreenode(app.Previous_TWSANode);
            app.P25Node.Text = 'P25';

            % Create Provide_dataNode
            app.Provide_dataNode = uitreenode(app.Previous_TWSANode);
            app.Provide_dataNode.Text = 'Provide_data';

            % Assign Checked Nodes
            app.RTWSA.CheckedNodesChangedFcn = createCallbackFcn(app, @RTWSACheckedNodesChanged, true);

            % Create PublishedCaption
            app.PublishedCaption = uilabel(app.TreesGrid);
            app.PublishedCaption.FontName = 'Segoe UI';
            app.PublishedCaption.FontSize = 10;
            app.PublishedCaption.FontWeight = 'bold';
            app.PublishedCaption.FontColor = [0.4 0.43 0.48];
            app.PublishedCaption.Layout.Row = 1;
            app.PublishedCaption.Layout.Column = 2;
            app.PublishedCaption.Text = 'Published reconstructions';

            % Create This_Study
            app.This_Study = uitree(app.TreesGrid, 'checkbox');
            app.This_Study.FontName = 'Segoe UI';
            app.This_Study.FontSize = 11;
            app.This_Study.FontWeight = 'bold';
            app.This_Study.BackgroundColor = [0.985 0.988 0.992];
            app.This_Study.Tooltip = 'Reconstructions of this study (ANN and RF). Tick "Reconstruction" to run a new reconstruction (needs loaded data).';
            app.This_Study.Layout.Row = 2;
            app.This_Study.Layout.Column = 1;

            % Create ThisStudyNode
            app.ThisStudyNode = uitreenode(app.This_Study);
            app.ThisStudyNode.Text = 'This Study';

            % Create ANN_GNode
            app.ANN_GNode = uitreenode(app.ThisStudyNode);
            app.ANN_GNode.Text = 'ANN_G';

            % Create RF_GNode
            app.RF_GNode = uitreenode(app.ThisStudyNode);
            app.RF_GNode.Text = 'RF_G';

            % Create ANN_IMDNode
            app.ANN_IMDNode = uitreenode(app.ThisStudyNode);
            app.ANN_IMDNode.Text = 'ANN_IMD';

            % Create RF_IMDNode
            app.RF_IMDNode = uitreenode(app.ThisStudyNode);
            app.RF_IMDNode.Text = 'RF_IMD';

            % Create ReconstructionNode
            app.ReconstructionNode = uitreenode(app.This_Study);
            app.ReconstructionNode.Text = 'Reconstruction';

            % Assign Checked Nodes
            app.This_Study.CheckedNodesChangedFcn = createCallbackFcn(app, @This_StudyCheckedNodesChanged, true);

            % Create ThisStudyCaption
            app.ThisStudyCaption = uilabel(app.TreesGrid);
            app.ThisStudyCaption.FontName = 'Segoe UI';
            app.ThisStudyCaption.FontSize = 10;
            app.ThisStudyCaption.FontWeight = 'bold';
            app.ThisStudyCaption.FontColor = [0.4 0.43 0.48];
            app.ThisStudyCaption.Layout.Row = 1;
            app.ThisStudyCaption.Layout.Column = 1;
            app.ThisStudyCaption.Text = 'This study';

            % Create TreesHeaderGrid
            app.TreesHeaderGrid = uigridlayout(app.MainGrid);
            app.TreesHeaderGrid.ColumnWidth = {'fit', '1x'};
            app.TreesHeaderGrid.RowHeight = {'1x'};
            app.TreesHeaderGrid.Padding = [0 0 0 0];
            app.TreesHeaderGrid.Layout.Row = 3;
            app.TreesHeaderGrid.Layout.Column = 1;
            app.TreesHeaderGrid.BackgroundColor = [1 1 1];

            % Create ProvideHintLabel
            app.ProvideHintLabel = uilabel(app.TreesHeaderGrid);
            app.ProvideHintLabel.HorizontalAlignment = 'right';
            app.ProvideHintLabel.FontName = 'Segoe UI';
            app.ProvideHintLabel.FontSize = 10;
            app.ProvideHintLabel.FontColor = [0.4 0.43 0.48];
            app.ProvideHintLabel.Layout.Row = 1;
            app.ProvideHintLabel.Layout.Column = 2;
            app.ProvideHintLabel.Text = '"Provide_data" adds your own NetCDF file or well table to a group.';

            % Create TreesHeading
            app.TreesHeading = uilabel(app.TreesHeaderGrid);
            app.TreesHeading.VerticalAlignment = 'bottom';
            app.TreesHeading.FontName = 'Segoe UI';
            app.TreesHeading.FontSize = 11;
            app.TreesHeading.FontWeight = 'bold';
            app.TreesHeading.FontColor = [0.11 0.208 0.341];
            app.TreesHeading.Layout.Row = 1;
            app.TreesHeading.Layout.Column = 1;
            app.TreesHeading.Text = 'DATASETS AND ANALYSES (TICK TO PLOT)';

            % Create TimeSpanGrid
            app.TimeSpanGrid = uigridlayout(app.MainGrid);
            app.TimeSpanGrid.ColumnWidth = {96, '1x'};
            app.TimeSpanGrid.RowHeight = {'1x'};
            app.TimeSpanGrid.Padding = [0 0 6 0];
            app.TimeSpanGrid.Layout.Row = 2;
            app.TimeSpanGrid.Layout.Column = 1;
            app.TimeSpanGrid.BackgroundColor = [1 1 1];

            % Create TimeSpan19012025Slider
            app.TimeSpan19012025Slider = uislider(app.TimeSpanGrid, 'range');
            app.TimeSpan19012025Slider.Limits = [0 1500];
            app.TimeSpan19012025Slider.MajorTicks = [0 100 200 300 400 500 600 700 800 900 1000 1100 1200 1300 1400 1500];
            app.TimeSpan19012025Slider.MajorTickLabels = {'0', '100', '200', '300', '400', '500', '600', '700', '800', '900', '1000', '1100', '1200', '1300', '1400', '1500'};
            app.TimeSpan19012025Slider.ValueChangedFcn = createCallbackFcn(app, @TimeSpanTimeSpan19012025SliderValueChanging, true);
            app.TimeSpan19012025Slider.ValueChangingFcn = createCallbackFcn(app, @TimeSpanSliderValueChanging, true);
            app.TimeSpan19012025Slider.Step = 100;
            app.TimeSpan19012025Slider.FontName = 'Segoe UI';
            app.TimeSpan19012025Slider.FontSize = 11;
            app.TimeSpan19012025Slider.FontWeight = 'bold';
            app.TimeSpan19012025Slider.FontColor = [0.0745 0.6235 1];
            app.TimeSpan19012025Slider.Tooltip = 'Drag the two thumbs to choose the period shown in the plot';
            app.TimeSpan19012025Slider.Layout.Row = 1;
            app.TimeSpan19012025Slider.Layout.Column = 2;
            app.TimeSpan19012025Slider.Value = [0 1500];

            % Create TimeSpan19012025SliderLabel
            app.TimeSpan19012025SliderLabel = uilabel(app.TimeSpanGrid);
            app.TimeSpan19012025SliderLabel.HorizontalAlignment = 'right';
            app.TimeSpan19012025SliderLabel.WordWrap = 'on';
            app.TimeSpan19012025SliderLabel.FontName = 'Segoe UI';
            app.TimeSpan19012025SliderLabel.FontSize = 11;
            app.TimeSpan19012025SliderLabel.FontWeight = 'bold';
            app.TimeSpan19012025SliderLabel.FontAngle = 'italic';
            app.TimeSpan19012025SliderLabel.FontColor = [0.15 0.17 0.2];
            app.TimeSpan19012025SliderLabel.Layout.Row = 1;
            app.TimeSpan19012025SliderLabel.Layout.Column = 1;
            app.TimeSpan19012025SliderLabel.Text = 'Time Span (1901-2025)';

            % Create PlotPanel
            app.PlotPanel = uipanel(app.MainGrid);
            app.PlotPanel.AutoResizeChildren = 'off';
            app.PlotPanel.BorderColor = [0.82 0.85 0.89];
            app.PlotPanel.HighlightColor = [0.82 0.85 0.89];
            app.PlotPanel.BackgroundColor = [1 1 1];
            app.PlotPanel.SizeChangedFcn = createCallbackFcn(app, @PlotPanelSizeChanged, true);
            app.PlotPanel.Layout.Row = 1;
            app.PlotPanel.Layout.Column = 1;

            % Create UIAxes
            app.UIAxes = uiaxes(app.PlotPanel);
            app.UIAxes.FontName = 'Times New Roman';
            app.UIAxes.FontWeight = 'bold';
            app.UIAxes.GridLineStyle = ':';
            app.UIAxes.GridColor = [0 0.4471 0.7412];
            app.UIAxes.XGrid = 'on';
            app.UIAxes.YGrid = 'on';
            app.UIAxes.FontSize = 14;
            app.UIAxes.Position = [10 8 1119 475];

            % Create SideGrid
            app.SideGrid = uigridlayout(app.RootGrid);
            app.SideGrid.ColumnWidth = {84, '1x'};
            app.SideGrid.RowHeight = {24, 32, 34, 24, 26, 16, 24, 34, 26, 24, 24, 24, 24, 24, 22, 24, 24, 24, 22, 28, 28, 24, 28, '1x', 30};
            app.SideGrid.ColumnSpacing = 8;
            app.SideGrid.RowSpacing = 5;
            app.SideGrid.Padding = [16 10 14 10];
            app.SideGrid.Layout.Row = 2;
            app.SideGrid.Layout.Column = 1;
            app.SideGrid.Scrollable = 'on';
            app.SideGrid.BackgroundColor = [0.949 0.957 0.969];

            % Create DataInfoLabel
            app.DataInfoLabel = uilabel(app.SideGrid);
            app.DataInfoLabel.VerticalAlignment = 'bottom';
            app.DataInfoLabel.WordWrap = 'on';
            app.DataInfoLabel.FontName = 'Segoe UI';
            app.DataInfoLabel.FontSize = 10;
            app.DataInfoLabel.FontColor = [0.4 0.43 0.48];
            app.DataInfoLabel.Layout.Row = 25;
            app.DataInfoLabel.Layout.Column = [1 2];
            app.DataInfoLabel.Text = 'Data folder: (checked at start-up)';

            % Create ExportPlotButton
            app.ExportPlotButton = uibutton(app.SideGrid, 'state');
            app.ExportPlotButton.ValueChangedFcn = createCallbackFcn(app, @ExportPlotButtonValueChanged, true);
            app.ExportPlotButton.Enable = 'off';
            app.ExportPlotButton.Tooltip = 'Plot at least one dataset first';
            app.ExportPlotButton.Text = 'Export plot...';
            app.ExportPlotButton.BackgroundColor = [1 1 1];
            app.ExportPlotButton.FontName = 'Segoe UI';
            app.ExportPlotButton.FontColor = [0.15 0.17 0.2];
            app.ExportPlotButton.Layout.Row = 23;
            app.ExportPlotButton.Layout.Column = [1 2];

            % Create Step5Heading
            app.Step5Heading = uilabel(app.SideGrid);
            app.Step5Heading.VerticalAlignment = 'bottom';
            app.Step5Heading.FontName = 'Segoe UI';
            app.Step5Heading.FontSize = 11;
            app.Step5Heading.FontWeight = 'bold';
            app.Step5Heading.FontColor = [0.11 0.208 0.341];
            app.Step5Heading.Layout.Row = 22;
            app.Step5Heading.Layout.Column = [1 2];
            app.Step5Heading.Text = '5  EXPORT';

            % Create ResultsButton
            app.ResultsButton = uibutton(app.SideGrid, 'push');
            app.ResultsButton.ButtonPushedFcn = createCallbackFcn(app, @ResultsButtonPushed, true);
            app.ResultsButton.BackgroundColor = [1 1 1];
            app.ResultsButton.FontName = 'Segoe UI';
            app.ResultsButton.FontColor = [0.15 0.17 0.2];
            app.ResultsButton.Enable = 'off';
            app.ResultsButton.Tooltip = 'Open saved reconstruction and sensitivity (SHAP, permutation) results of the region';
            app.ResultsButton.Layout.Row = 21;
            app.ResultsButton.Layout.Column = [1 2];
            app.ResultsButton.Text = 'Saved results...';

            % Create RunGRACERECButton
            app.RunGRACERECButton = uibutton(app.SideGrid, 'push');
            app.RunGRACERECButton.ButtonPushedFcn = createCallbackFcn(app, @RunGRACERECButtonPushed, true);
            app.RunGRACERECButton.BackgroundColor = [1 1 1];
            app.RunGRACERECButton.FontName = 'Segoe UI';
            app.RunGRACERECButton.FontColor = [0.15 0.17 0.2];
            app.RunGRACERECButton.Enable = 'off';
            app.RunGRACERECButton.Tooltip = 'Load data first (step 2)';
            app.RunGRACERECButton.Layout.Row = 20;
            app.RunGRACERECButton.Layout.Column = [1 2];
            app.RunGRACERECButton.Text = 'Run GRACE-REC method';

            % Create UncertaintyCheckBox
            app.UncertaintyCheckBox = uicheckbox(app.SideGrid);
            app.UncertaintyCheckBox.ValueChangedFcn = createCallbackFcn(app, @DisplayOptionChanged, true);
            app.UncertaintyCheckBox.Enable = 'off';
            app.UncertaintyCheckBox.Tooltip = 'Available after "Run GRACE-REC method" (step 4)';
            app.UncertaintyCheckBox.Text = 'Show GRACE-REC uncertainty band';
            app.UncertaintyCheckBox.FontName = 'Segoe UI';
            app.UncertaintyCheckBox.FontSize = 11;
            app.UncertaintyCheckBox.Layout.Row = 19;
            app.UncertaintyCheckBox.Layout.Column = [1 2];

            % Create StorageDropDown
            app.StorageDropDown = uidropdown(app.SideGrid);
            app.StorageDropDown.Items = {'GLDAS-2.1 NOAH', 'GLDAS-2.1 CLSM', 'GLDAS-2.1 VIC'};
            app.StorageDropDown.ItemsData = {'NOAH', 'CLSM', 'VIC'};
            app.StorageDropDown.ValueChangedFcn = createCallbackFcn(app, @StorageDropDownValueChanged, true);
            app.StorageDropDown.Tooltip = 'Land surface model for soil moisture, snow and surface water in GWSA = TWSA - SMSA - SWEA - SWSA';
            app.StorageDropDown.FontName = 'Segoe UI';
            app.StorageDropDown.Layout.Row = 18;
            app.StorageDropDown.Layout.Column = 2;
            app.StorageDropDown.Value = 'NOAH';

            % Create StorageLabel
            app.StorageLabel = uilabel(app.SideGrid);
            app.StorageLabel.FontName = 'Segoe UI';
            app.StorageLabel.FontColor = [0.15 0.17 0.2];
            app.StorageLabel.Layout.Row = 18;
            app.StorageLabel.Layout.Column = 1;
            app.StorageLabel.Text = 'Storage';

            % Create GWSAfromDropDown
            app.GWSAfromDropDown = uidropdown(app.SideGrid);
            app.GWSAfromDropDown.Items = {'JPL', 'CSR', 'GSFC', 'Mean of GRACE'};
            app.GWSAfromDropDown.ValueChangedFcn = createCallbackFcn(app, @StorageDropDownValueChanged, true);
            app.GWSAfromDropDown.Tooltip = 'GRACE product used for TWSA in GWSA = TWSA - SM - SWE - SW, and for the uncertainty method';
            app.GWSAfromDropDown.FontName = 'Segoe UI';
            app.GWSAfromDropDown.Layout.Row = 17;
            app.GWSAfromDropDown.Layout.Column = 2;
            app.GWSAfromDropDown.Value = 'JPL';

            % Create GWSAfromLabel
            app.GWSAfromLabel = uilabel(app.SideGrid);
            app.GWSAfromLabel.FontName = 'Segoe UI';
            app.GWSAfromLabel.FontColor = [0.15 0.17 0.2];
            app.GWSAfromLabel.Layout.Row = 17;
            app.GWSAfromLabel.Layout.Column = 1;
            app.GWSAfromLabel.Text = 'GWSA from';

            % Create Step4Heading
            app.Step4Heading = uilabel(app.SideGrid);
            app.Step4Heading.VerticalAlignment = 'bottom';
            app.Step4Heading.FontName = 'Segoe UI';
            app.Step4Heading.FontSize = 11;
            app.Step4Heading.FontWeight = 'bold';
            app.Step4Heading.FontColor = [0.11 0.208 0.341];
            app.Step4Heading.Layout.Row = 16;
            app.Step4Heading.Layout.Column = [1 2];
            app.Step4Heading.Text = '4  ANALYSIS';

            % Create MeanRangeCheckBox
            app.MeanRangeCheckBox = uicheckbox(app.SideGrid);
            app.MeanRangeCheckBox.ValueChangedFcn = createCallbackFcn(app, @DisplayOptionChanged, true);
            app.MeanRangeCheckBox.Tooltip = 'Plot the mean and the min-max range of all checked TWSA series';
            app.MeanRangeCheckBox.Text = 'Mean and range of checked TWSA series';
            app.MeanRangeCheckBox.FontName = 'Segoe UI';
            app.MeanRangeCheckBox.FontSize = 11;
            app.MeanRangeCheckBox.Layout.Row = 15;
            app.MeanRangeCheckBox.Layout.Column = [1 2];

            % Create BaselineEditField
            app.BaselineEditField = uieditfield(app.SideGrid, 'text');
            app.BaselineEditField.ValueChangedFcn = createCallbackFcn(app, @DisplayOptionChanged, true);
            app.BaselineEditField.FontName = 'Segoe UI';
            app.BaselineEditField.Tooltip = 'Reference years for anomalies, e.g. 2004-2009. Empty = full record of each series.';
            app.BaselineEditField.Placeholder = 'full record, or e.g. 2004-2009';
            app.BaselineEditField.Layout.Row = 14;
            app.BaselineEditField.Layout.Column = 2;

            % Create BaselineLabel
            app.BaselineLabel = uilabel(app.SideGrid);
            app.BaselineLabel.FontName = 'Segoe UI';
            app.BaselineLabel.FontColor = [0.15 0.17 0.2];
            app.BaselineLabel.Layout.Row = 14;
            app.BaselineLabel.Layout.Column = 1;
            app.BaselineLabel.Text = 'Baseline';

            % Create ValuesDropDown
            app.ValuesDropDown = uidropdown(app.SideGrid);
            app.ValuesDropDown.Items = {'Absolute', 'Anomaly (long-term mean)', 'Anomaly (seasonal)'};
            app.ValuesDropDown.ValueChangedFcn = createCallbackFcn(app, @DisplayOptionChanged, true);
            app.ValuesDropDown.Tooltip = 'Absolute values, or deviations from the mean of the baseline years (seasonal: from the calendar-month mean)';
            app.ValuesDropDown.FontName = 'Segoe UI';
            app.ValuesDropDown.Layout.Row = 13;
            app.ValuesDropDown.Layout.Column = 2;
            app.ValuesDropDown.Value = 'Absolute';

            % Create ValuesLabel
            app.ValuesLabel = uilabel(app.SideGrid);
            app.ValuesLabel.FontName = 'Segoe UI';
            app.ValuesLabel.FontColor = [0.15 0.17 0.2];
            app.ValuesLabel.Layout.Row = 13;
            app.ValuesLabel.Layout.Column = 1;
            app.ValuesLabel.Text = 'Values';

            % Create TimescaleDropDown
            app.TimescaleDropDown = uidropdown(app.SideGrid);
            app.TimescaleDropDown.Items = {'Monthly', 'Annual', 'Decadal'};
            app.TimescaleDropDown.ValueChangedFcn = createCallbackFcn(app, @TimescaleDropDownValueChanged, true);
            app.TimescaleDropDown.Tooltip = 'Monthly, annual or decadal values';
            app.TimescaleDropDown.FontName = 'Segoe UI';
            app.TimescaleDropDown.FontWeight = 'bold';
            app.TimescaleDropDown.BackgroundColor = [1 1 1];
            app.TimescaleDropDown.Layout.Row = 12;
            app.TimescaleDropDown.Layout.Column = 2;
            app.TimescaleDropDown.Value = 'Monthly';

            % Create TimescaleDropDownLabel
            app.TimescaleDropDownLabel = uilabel(app.SideGrid);
            app.TimescaleDropDownLabel.FontName = 'Segoe UI';
            app.TimescaleDropDownLabel.FontWeight = 'bold';
            app.TimescaleDropDownLabel.FontColor = [0.15 0.17 0.2];
            app.TimescaleDropDownLabel.Layout.Row = 12;
            app.TimescaleDropDownLabel.Layout.Column = 1;
            app.TimescaleDropDownLabel.Text = 'Time scale';

            % Create PlotTypeDropDown
            app.PlotTypeDropDown = uidropdown(app.SideGrid);
            app.PlotTypeDropDown.Items = {'Temporal', 'Spatial', 'Regional Mean'};
            app.PlotTypeDropDown.ValueChangedFcn = createCallbackFcn(app, @PlotTypeDropDownValueChanged, true);
            app.PlotTypeDropDown.Tooltip = 'Temporal: basin-mean time series. Spatial and Regional Mean: maps of one dataset at a time.';
            app.PlotTypeDropDown.FontName = 'Segoe UI';
            app.PlotTypeDropDown.FontWeight = 'bold';
            app.PlotTypeDropDown.BackgroundColor = [1 1 1];
            app.PlotTypeDropDown.Layout.Row = 11;
            app.PlotTypeDropDown.Layout.Column = 2;
            app.PlotTypeDropDown.Value = 'Temporal';

            % Create PlotTypeDropDownLabel
            app.PlotTypeDropDownLabel = uilabel(app.SideGrid);
            app.PlotTypeDropDownLabel.FontName = 'Segoe UI';
            app.PlotTypeDropDownLabel.FontWeight = 'bold';
            app.PlotTypeDropDownLabel.FontColor = [0.15 0.17 0.2];
            app.PlotTypeDropDownLabel.Layout.Row = 11;
            app.PlotTypeDropDownLabel.Layout.Column = 1;
            app.PlotTypeDropDownLabel.Text = 'Plot type';

            % Create Step3Heading
            app.Step3Heading = uilabel(app.SideGrid);
            app.Step3Heading.VerticalAlignment = 'bottom';
            app.Step3Heading.FontName = 'Segoe UI';
            app.Step3Heading.FontSize = 11;
            app.Step3Heading.FontWeight = 'bold';
            app.Step3Heading.FontColor = [0.11 0.208 0.341];
            app.Step3Heading.Layout.Row = 10;
            app.Step3Heading.Layout.Column = [1 2];
            app.Step3Heading.Text = '3  VIEW';

            % Create InspectNetCDFButton
            app.InspectNetCDFButton = uibutton(app.SideGrid, 'push');
            app.InspectNetCDFButton.ButtonPushedFcn = createCallbackFcn(app, @InspectNetCDFButtonPushed, true);
            app.InspectNetCDFButton.BackgroundColor = [1 1 1];
            app.InspectNetCDFButton.FontName = 'Segoe UI';
            app.InspectNetCDFButton.FontColor = [0.15 0.17 0.2];
            app.InspectNetCDFButton.Tooltip = 'Show the metadata of any NetCDF file: variables, dimensions, coordinates, time, units, fill values, scale factors, compression; and which variable and unit conversion TWS100 would use';
            app.InspectNetCDFButton.Layout.Row = 9;
            app.InspectNetCDFButton.Layout.Column = 2;
            app.InspectNetCDFButton.Text = 'Inspect NetCDF...';

            % Create LoadReportButton
            app.LoadReportButton = uibutton(app.SideGrid, 'push');
            app.LoadReportButton.ButtonPushedFcn = createCallbackFcn(app, @LoadReportButtonPushed, true);
            app.LoadReportButton.BackgroundColor = [1 1 1];
            app.LoadReportButton.FontName = 'Segoe UI';
            app.LoadReportButton.FontColor = [0.15 0.17 0.2];
            app.LoadReportButton.Enable = 'off';
            app.LoadReportButton.Tooltip = 'Which files were loaded, the variable and units read, unit conversions and any problems';
            app.LoadReportButton.Layout.Row = 9;
            app.LoadReportButton.Layout.Column = 1;
            app.LoadReportButton.Text = 'Load report';

            % Create LoadDataButton
            app.LoadDataButton = uibutton(app.SideGrid, 'state');
            app.LoadDataButton.ValueChangedFcn = createCallbackFcn(app, @LoadDataButtonValueChanged, true);
            app.LoadDataButton.Enable = 'off';
            app.LoadDataButton.Tooltip = 'Select a region first (step 1)';
            app.LoadDataButton.Text = 'Load data';
            app.LoadDataButton.BackgroundColor = [0.106 0.553 0.412];
            app.LoadDataButton.FontName = 'Segoe UI';
            app.LoadDataButton.FontWeight = 'bold';
            app.LoadDataButton.FontColor = [1 1 1];
            app.LoadDataButton.Layout.Row = 8;
            app.LoadDataButton.Layout.Column = [1 2];

            % Create WellsDropDown
            app.WellsDropDown = uidropdown(app.SideGrid);
            app.WellsDropDown.Items = {'CGWB wells, all India (29,035 wells, 1996-2023)', 'CGWB Godavari wells used in the paper (825 wells, 2002-2018)', 'CGWB Godavari wells after QC (flag_retained, 1996-2023)'};
            app.WellsDropDown.ItemsData = {'CGWB_INDIA', 'CGWB_GODAVARI_PAPER', 'CGWB_GODAVARI_QC'};
            app.WellsDropDown.ValueChangedFcn = createCallbackFcn(app, @WellsDropDownValueChanged, true);
            app.WellsDropDown.Tooltip = 'In-situ well file used for CGWB groundwater (wells are clipped to the region)';
            app.WellsDropDown.FontName = 'Segoe UI';
            app.WellsDropDown.FontSize = 11;
            app.WellsDropDown.Layout.Row = 7;
            app.WellsDropDown.Layout.Column = [1 2];
            app.WellsDropDown.Value = 'CGWB_INDIA';

            % Create WellsLabel
            app.WellsLabel = uilabel(app.SideGrid);
            app.WellsLabel.FontName = 'Segoe UI';
            app.WellsLabel.FontSize = 11;
            app.WellsLabel.FontColor = [0.4 0.43 0.48];
            app.WellsLabel.Layout.Row = 6;
            app.WellsLabel.Layout.Column = [1 2];
            app.WellsLabel.Text = 'Groundwater wells';

            % Create CheckDataButton
            app.CheckDataButton = uibutton(app.SideGrid, 'push');
            app.CheckDataButton.ButtonPushedFcn = createCallbackFcn(app, @CheckDataButtonPushed, true);
            app.CheckDataButton.BackgroundColor = [1 1 1];
            app.CheckDataButton.FontName = 'Segoe UI';
            app.CheckDataButton.FontColor = [0.15 0.17 0.2];
            app.CheckDataButton.Tooltip = 'List every dataset, boundary layer and well file, and whether it was found';
            app.CheckDataButton.Layout.Row = 5;
            app.CheckDataButton.Layout.Column = 2;
            app.CheckDataButton.Text = 'Check data';

            % Create DataFolderButton
            app.DataFolderButton = uibutton(app.SideGrid, 'push');
            app.DataFolderButton.ButtonPushedFcn = createCallbackFcn(app, @DataFolderButtonPushed, true);
            app.DataFolderButton.BackgroundColor = [1 1 1];
            app.DataFolderButton.FontName = 'Segoe UI';
            app.DataFolderButton.FontColor = [0.15 0.17 0.2];
            app.DataFolderButton.Tooltip = 'Choose the folder that holds the downloaded TWS100 data (remembered between sessions)';
            app.DataFolderButton.Layout.Row = 5;
            app.DataFolderButton.Layout.Column = 1;
            app.DataFolderButton.Text = 'Data folder...';

            % Create Step2Heading
            app.Step2Heading = uilabel(app.SideGrid);
            app.Step2Heading.VerticalAlignment = 'bottom';
            app.Step2Heading.FontName = 'Segoe UI';
            app.Step2Heading.FontSize = 11;
            app.Step2Heading.FontWeight = 'bold';
            app.Step2Heading.FontColor = [0.11 0.208 0.341];
            app.Step2Heading.Layout.Row = 4;
            app.Step2Heading.Layout.Column = [1 2];
            app.Step2Heading.Text = '2  DATA';

            % Create RegionInfoLabel
            app.RegionInfoLabel = uilabel(app.SideGrid);
            app.RegionInfoLabel.VerticalAlignment = 'top';
            app.RegionInfoLabel.WordWrap = 'on';
            app.RegionInfoLabel.FontName = 'Segoe UI';
            app.RegionInfoLabel.FontSize = 11;
            app.RegionInfoLabel.FontColor = [0.4 0.43 0.48];
            app.RegionInfoLabel.Layout.Row = 3;
            app.RegionInfoLabel.Layout.Column = [1 2];
            app.RegionInfoLabel.Text = 'No region selected yet.';

            % Create SelectPolygonBasinCountryetcButton
            app.SelectPolygonBasinCountryetcButton = uibutton(app.SideGrid, 'push');
            app.SelectPolygonBasinCountryetcButton.ButtonPushedFcn = createCallbackFcn(app, @SelectPolygonBasinCountryetcButtonPushed, true);
            app.SelectPolygonBasinCountryetcButton.BackgroundColor = [0 0.4 0.69];
            app.SelectPolygonBasinCountryetcButton.FontName = 'Segoe UI';
            app.SelectPolygonBasinCountryetcButton.FontWeight = 'bold';
            app.SelectPolygonBasinCountryetcButton.FontColor = [1 1 1];
            app.SelectPolygonBasinCountryetcButton.Tooltip = 'Pick a river basin, sub-basin, country or your own shapefile polygon. Right-click: plot any NetCDF variable over the region.';
            app.SelectPolygonBasinCountryetcButton.Layout.Row = 2;
            app.SelectPolygonBasinCountryetcButton.Layout.Column = [1 2];
            app.SelectPolygonBasinCountryetcButton.Text = 'Select region...';

            % Create Step1Heading
            app.Step1Heading = uilabel(app.SideGrid);
            app.Step1Heading.VerticalAlignment = 'bottom';
            app.Step1Heading.FontName = 'Segoe UI';
            app.Step1Heading.FontSize = 11;
            app.Step1Heading.FontWeight = 'bold';
            app.Step1Heading.FontColor = [0.11 0.208 0.341];
            app.Step1Heading.Layout.Row = 1;
            app.Step1Heading.Layout.Column = [1 2];
            app.Step1Heading.Text = '1  REGION';

            % Create HeaderGrid
            app.HeaderGrid = uigridlayout(app.RootGrid);
            app.HeaderGrid.ColumnWidth = {'1x', 'fit'};
            app.HeaderGrid.RowHeight = {30, 18};
            app.HeaderGrid.RowSpacing = 0;
            app.HeaderGrid.Padding = [18 5 18 5];
            app.HeaderGrid.Layout.Row = 1;
            app.HeaderGrid.Layout.Column = [1 2];
            app.HeaderGrid.BackgroundColor = [0.11 0.208 0.341];

            % Create RegionLabel
            app.RegionLabel = uilabel(app.HeaderGrid);
            app.RegionLabel.HorizontalAlignment = 'right';
            app.RegionLabel.FontName = 'Segoe UI';
            app.RegionLabel.FontSize = 13;
            app.RegionLabel.FontWeight = 'bold';
            app.RegionLabel.FontColor = [1 1 1];
            app.RegionLabel.Layout.Row = [1 2];
            app.RegionLabel.Layout.Column = 2;
            app.RegionLabel.Text = 'No region selected';

            % Create SubtitleLabel
            app.SubtitleLabel = uilabel(app.HeaderGrid);
            app.SubtitleLabel.FontName = 'Segoe UI';
            app.SubtitleLabel.FontSize = 11;
            app.SubtitleLabel.FontColor = [0.78 0.85 0.93];
            app.SubtitleLabel.Layout.Row = 2;
            app.SubtitleLabel.Layout.Column = 1;
            app.SubtitleLabel.Text = 'Terrestrial water storage anomalies: GRACE, published and new reconstructions since 1901, precipitation and groundwater';

            % Create TitleLabel
            app.TitleLabel = uilabel(app.HeaderGrid);
            app.TitleLabel.FontName = 'Segoe UI';
            app.TitleLabel.FontSize = 21;
            app.TitleLabel.FontWeight = 'bold';
            app.TitleLabel.FontColor = [1 1 1];
            app.TitleLabel.Layout.Row = 1;
            app.TitleLabel.Layout.Column = 1;
            app.TitleLabel.Text = 'TWS100';

            % Create RegionContextMenu
            app.RegionContextMenu = uicontextmenu(app.UIFigure);

            % Create PlotNetCDFVariableMenu
            app.PlotNetCDFVariableMenu = uimenu(app.RegionContextMenu);
            app.PlotNetCDFVariableMenu.MenuSelectedFcn = createCallbackFcn(app, @PlotNetCDFVariableMenuSelected, true);
            app.PlotNetCDFVariableMenu.Text = 'Plot a NetCDF variable over this region...';
            
            % Assign app.RegionContextMenu
            app.SelectPolygonBasinCountryetcButton.ContextMenu = app.RegionContextMenu;

            % Show the figure after all components are created
            app.UIFigure.Visible = 'on';
        end
    end

    % App creation and deletion
    methods (Access = public)

        % Construct app
        function app = TWS100

            % Create UIFigure and components
            createComponents(app)

            % Register the app with App Designer
            registerApp(app, app.UIFigure)

            % Execute the startup function
            runStartupFcn(app, @startupFcn)

            if nargout == 0
                clear app
            end
        end

        % Code that executes before app deletion
        function delete(app)

            % Delete UIFigure when app is deleted
            delete(app.UIFigure)
        end
    end
end