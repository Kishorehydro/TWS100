% Any boundary layer of config/datasets.json, or your own polygon.
app = TWS100;
app.selectRegion('Amazon', 'MRB174');          % 174 major river basins
% app.selectRegion('Niger', 'MRB520');         % 520 GRDC basins
% app.selectRegion('Brazil', 'COUNTRIES');     % countries
% app.selectRegion('My box', [10 40; 20 40; 20 50; 10 50; 10 40]);   % [lon lat]
app.loadData();
s = app.status();
disp(struct2table(s.loadReport));             % what was loaded, no coverage, missing
app.TWSA.CheckedNodes = [app.JPLNode app.CSRNode];
app.RTWSA.CheckedNodes = [app.HG19Node app.M25Node];
app.Precipitation.CheckedNodes = app.ERA5Node;
app.refresh();
