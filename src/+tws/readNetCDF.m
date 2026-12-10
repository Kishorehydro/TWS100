function [data, time, lat, lon, info] = readNetCDF(file, varname, latname, lonname, timename, bbox)
%READNETCDF Read VARNAME as [lon x lat x time] inside BBOX = [lonMin lonMax latMin latMax].
%   Only the bounding box is read from disk. Dimension order is taken from
%   the file. Coordinate and time names fall back to common alternatives
%   (lat/latitude/LATITUDE, time/valid_time, ...). TIMENAME = '' reads a
%   field without a time axis. Errors are thrown with readable messages.
if nargin < 6, bbox = []; end
info = struct('var', '', 'units', '', 'latVar', '', 'lonVar', '', 'timeVar', '');
if strlength(string(file)) == 0 || ~isfile(file)
    error('tws:fileNotFound', 'File not found: %s', string(file));
end
fi = ncinfo(file);
allVars = {fi.Variables.Name};
vName = tws.resolveVarName(allVars, varname);
if isempty(vName)
    error('tws:varNotFound', 'Variable "%s" is not in %s.\nVariables present: %s', ...
        varname, file, strjoin(allVars, ', '));
end
latVar = tws.resolveVarName(allVars, latname, {'lat', 'latitude', 'LAT', 'LATITUDE', 'Latitude', 'y'});
lonVar = tws.resolveVarName(allVars, lonname, {'lon', 'longitude', 'LON', 'LONGITUDE', 'Longitude', 'x'});
M = [];
if isempty(latVar) || isempty(lonVar)
    % not found by name: use CF attributes (standard_name, axis, units)
    M = tws.ncInspect(file);
    if isempty(latVar), latVar = M.lat; end
    if isempty(lonVar), lonVar = M.lon; end
end
if isempty(latVar) || isempty(lonVar)
    error('tws:coordNotFound', 'No latitude/longitude variables in %s (checked names and CF attributes).', file);
end
lat = double(ncread(file, latVar)); lat = lat(:);
lon = double(ncread(file, lonVar)); lon = lon(:);

vInfo = ncinfo(file, vName);
dimNames = {vInfo.Dimensions.Name};
dimLens = [vInfo.Dimensions.Length];
latInfo = ncinfo(file, latVar);
lonInfo = ncinfo(file, lonVar);
latDim = find(strcmp(dimNames, latInfo.Dimensions(1).Name), 1);
lonDim = find(strcmp(dimNames, lonInfo.Dimensions(1).Name), 1);
if isempty(latDim) || isempty(lonDim)
    error('tws:dims', '"%s" in %s has no lat/lon dimensions.', vName, file);
end
timeVar = '';
timeDim = [];
if ~isempty(timename)
    timeVar = tws.resolveVarName(allVars, timename, {'time', 'valid_time', 'TIME', 'Time', 't'});
    if isempty(timeVar)
        if isempty(M), M = tws.ncInspect(file); end
        timeVar = M.time;
    end
    if isempty(timeVar)
        error('tws:timeNotFound', 'No time variable in %s (checked names and CF attributes).', file);
    end
    tInfo = ncinfo(file, timeVar);
    timeDim = find(strcmp(dimNames, tInfo.Dimensions(1).Name), 1);
end

latIdx = 1:numel(lat);
lonIdx = 1:numel(lon);
if ~isempty(bbox)
    lo1 = bbox(1); lo2 = bbox(2);
    if any(lon > 180)
        lo1 = mod(lo1, 360); lo2 = mod(lo2, 360);
    end
    li = find(lat >= bbox(3) & lat <= bbox(4));
    if lo1 <= lo2
        oi = find(lon >= lo1 & lon <= lo2);
    else
        oi = [];
    end
    if isempty(li) || (lo1 <= lo2 && isempty(oi))
        error('tws:outside', 'The selected region lies outside the grid of %s.', file);
    end
    latIdx = min(li):max(li);
    if ~isempty(oi), lonIdx = min(oi):max(oi); end
end
start = ones(1, numel(dimNames));
count = dimLens;
start(latDim) = latIdx(1); count(latDim) = numel(latIdx);
start(lonDim) = lonIdx(1); count(lonDim) = numel(lonIdx);
other = setdiff(1:numel(dimNames), [latDim lonDim timeDim]);
count(other) = 1;
data = double(ncread(file, vName, start, count));
lat = lat(latIdx);
lon = lon(lonIdx);
order = [lonDim latDim timeDim other];
data = permute(data, [order, numel(order)+1:max(ndims(data), numel(order))]);
data = reshape(data, numel(lon), numel(lat), []);

info.var = vName; info.latVar = latVar; info.lonVar = lonVar; info.timeVar = timeVar;
for k = 1:numel(vInfo.Attributes)
    if strcmpi(vInfo.Attributes(k).Name, 'units')
        info.units = char(string(vInfo.Attributes(k).Value));
    end
end
time = [];
if ~isempty(timeVar)
    raw = ncread(file, timeVar);
    tAttr = ncinfo(file, timeVar);
    units = '';
    for k = 1:numel(tAttr.Attributes)
        if strcmpi(tAttr.Attributes(k).Name, 'units')
            units = char(string(tAttr.Attributes(k).Value));
        end
    end
    if isempty(units)
        error('tws:timeUnits', 'Time variable "%s" in %s has no units.', timeVar, file);
    end
    time = tws.parseTime(raw, units);
end
end
