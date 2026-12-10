function W = loadCGWB(file, polygon, SyDefault, baseYears)
%LOADCGWB CGWB well levels and in-situ GWSA for the wells inside POLYGON.
%   Columns POMRB_yyyy (Jan), PREMON_yyyy (May), MONSOON_yyyy (Aug) and
%   POMKH_yyyy (Nov) hold depth to water level (m below ground level).
%   W.depth    [wells x time] depth to water (m bgl), the in-situ value
%   W.gwsa     [wells x time] -1000*Sy*(depth - mean depth in BASEYEARS), mm
%   W.time, W.lat, W.lon, W.Sy, W.meanDepth, W.meanGWSA
%   A deeper water table therefore gives a negative storage anomaly.
if nargin < 3 || isempty(SyDefault), SyDefault = 0.05; end
if nargin < 4 || isempty(baseYears), baseYears = [2004 2009]; end
if strlength(string(file)) == 0 || ~isfile(file)
    error('tws:cgwbMissing', 'CGWB well file not found (expected OB_Wells_Godavari.xlsx).');
end
T = readtable(file, 'VariableNamingRule', 'preserve');
names = T.Properties.VariableNames;
keys = {'POMRB', 'PREMON', 'MONSOON', 'POMKH'};
mons = [1 5 8 11];
cols = []; t = datetime.empty(0, 1);
for i = 1:numel(names)
    tok = regexp(names{i}, '^(POMRB|PREMON|MONSOON|POMKH)[_\s-]*(\d{4})$', 'tokens', 'once', 'ignorecase');
    if ~isempty(tok)
        cols(end+1) = i; %#ok<AGROW>
        t(end+1, 1) = datetime(str2double(tok{2}), mons(strcmpi(keys, tok{1})), 1); %#ok<AGROW>
    end
end
if isempty(cols)
    error('tws:cgwbColumns', 'No POMRB/PREMON/MONSOON/POMKH_<year> columns in %s.', file);
end
[t, o] = sort(t);
depth = T{:, cols(o)};
if iscell(depth), depth = str2double(depth); end
latCol = find(strcmpi(names, 'LAT') | strcmpi(names, 'LATITUDE'), 1);
lonCol = find(strcmpi(names, 'LON') | strcmpi(names, 'LONGITUDE'), 1);
if isempty(latCol) || isempty(lonCol)
    error('tws:cgwbCoords', 'LAT/LON columns missing in %s.', file);
end
lat = T{:, latCol}; lon = T{:, lonCol};
inside = true(size(lat));
if ~isempty(polygon)
    inside = inpolygon(lon, lat, polygon(:, 1), polygon(:, 2));
end
Sy = repmat(SyDefault, height(T), 1);
syCol = find(strcmpi(names, 'Sy') | strcmpi(names, 'Specific_Yield') | strcmpi(names, 'SpecificYield'), 1);
if ~isempty(syCol)
    s = double(T{:, syCol});
    Sy(~isnan(s)) = s(~isnan(s));
end
base = year(t) >= baseYears(1) & year(t) <= baseYears(end);
dRef = mean(depth(:, base), 2, 'omitnan');
gwsa = -1000 * Sy .* (depth - dRef);

W.table = T(inside, :);
W.depth = depth(inside, :);
W.gwsa = gwsa(inside, :);
W.time = t;
W.mn = tws.monthIndex(t)';
W.lat = lat(inside); W.lon = lon(inside); W.Sy = Sy(inside);
W.meanDepth = mean(W.depth, 1, 'omitnan');
W.meanGWSA = mean(W.gwsa, 1, 'omitnan');
W.nWells = nnz(inside);
end
