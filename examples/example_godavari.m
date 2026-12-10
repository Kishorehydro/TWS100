% Godavari basin, as in the TWS100 paper: GRACE products, published
% reconstructions and the TWS100 reconstructions, monthly anomalies.
app = TWS100;
% app.setDataFolder('D:\TWS100_data');      % if the app cannot find the data
app.setWellSource('CGWB_GODAVARI_PAPER');    % the 825 wells used in the paper
app.selectRegion('Godavari');
app.loadData();
app.TWSA.CheckedNodes = [app.JPLNode app.CSRNode app.GSFCNode];
app.RTWSA.CheckedNodes = [app.HG19Node app.L21Node app.M25Node];
app.This_Study.CheckedNodes = app.RF_GNode;
app.setOptions('Values', 'Anomaly (long-term mean)', 'Baseline', '2004-2009', 'Mean', true);
exportapp(app.UIFigure, 'godavari_monthly.png');
