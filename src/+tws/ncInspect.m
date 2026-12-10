function M = ncInspect(file)
%NCINSPECT Read the metadata of a NetCDF file without reading its data.
%   M = tws.ncInspect(FILE) returns a struct with
%     file, format, sizeMB      file name, NetCDF format, size on disk
%     global                    global attributes (struct array Name/Value)
%     dims                      table: Name, Length, Unlimited
%     vars                      table, one row per variable: Name, Dimensions,
%                               Size, Datatype, Units, LongName, StandardName,
%                               Description, FillValue, MissingValue,
%                               ScaleFactor, AddOffset, Deflate, Shuffle,
%                               Chunking, Role
%     lat, lon, time            names of the coordinate variables ('' if none)
%     timeUnits, calendar       attributes of the time variable
%     tStart, tEnd, nTime       decoded time range (NaT if it cannot be read)
%     latRange, lonRange, step  extent and median grid spacing (degrees)
%     warnings                  cellstr of problems found (no units, no time
%                               units, unreadable time, ...)
%   Coordinates are found from CF attributes (standard_name, axis, units
%   degrees_north/degrees_east, "<unit> since <date>") before names, so
%   files that call them y/x, LATITUDE/LONGITUDE or valid_time are handled.
%   Only coordinate variables are read from disk.
fi = ncinfo(file);
d = dir(file);
M = struct('file', char(file), 'format', fi.Format, 'sizeMB', d.bytes / 2^20, ...
    'global', fi.Attributes, 'dims', table(), 'vars', table(), 'lat', '', 'lon', '', 'time', '', ...
    'timeUnits', '', 'calendar', '', 'tStart', NaT, 'tEnd', NaT, 'nTime', 0, ...
    'latRange', [NaN NaN], 'lonRange', [NaN NaN], 'step', [NaN NaN], 'warnings', {{}});
if ~isempty(fi.Dimensions)
    M.dims = table(string({fi.Dimensions.Name})', [fi.Dimensions.Length]', [fi.Dimensions.Unlimited]', ...
        'VariableNames', {'Name', 'Length', 'Unlimited'});
end
V = fi.Variables;
n = numel(V);
c = @() strings(n, 1);
Name = c(); Dims = c(); Sz = c(); Typ = c(); Units = c(); LongName = c(); StdName = c(); Desc = c();
Fill = c(); Miss = c(); Scale = c(); Offset = c(); Chunk = c(); Role = c(); Axis = c(); Cal = c();
Deflate = zeros(n, 1); Shuffle = false(n, 1); nd = zeros(n, 1);
for k = 1:n
    v = V(k);
    Name(k) = v.Name;
    if ~isempty(v.Dimensions)
        Dims(k) = strjoin({v.Dimensions.Name}, ',');
        Sz(k) = strjoin(string([v.Dimensions.Length]), 'x');
    end
    nd(k) = numel(v.Dimensions);
    Typ(k) = v.Datatype;
    a = attrMap(v.Attributes);
    Units(k) = get1(a, 'units'); LongName(k) = get1(a, 'long_name');
    StdName(k) = get1(a, 'standard_name'); Desc(k) = get1(a, {'description', 'comment', 'title'});
    Fill(k) = get1(a, '_fillvalue'); Miss(k) = get1(a, 'missing_value');
    Scale(k) = get1(a, 'scale_factor'); Offset(k) = get1(a, 'add_offset');
    Axis(k) = get1(a, 'axis'); Cal(k) = get1(a, 'calendar');
    if ~isempty(v.DeflateLevel), Deflate(k) = v.DeflateLevel; end
    if ~isempty(v.Shuffle), Shuffle(k) = logical(v.Shuffle); end
    if ~isempty(v.ChunkSize), Chunk(k) = strjoin(string(v.ChunkSize), 'x'); end
end
% coordinates: CF attributes first, then common names
isDimVar = false(n, 1);
dimNames = string({fi.Dimensions.Name});
for k = 1:n, isDimVar(k) = any(Name(k) == dimNames) && nd(k) <= 1; end
M.lat = pick(Name, nd, StdName == "latitude" | Axis == "Y" | ismember(lower(Units), ["degrees_north", "degree_north", "degree_n", "degrees_n"]), ...
    ["lat", "latitude", "y", "nav_lat"]);
M.lon = pick(Name, nd, StdName == "longitude" | Axis == "X" | ismember(lower(Units), ["degrees_east", "degree_east", "degree_e", "degrees_e"]), ...
    ["lon", "longitude", "x", "nav_lon"]);
M.time = pick(Name, nd, StdName == "time" | Axis == "T" | contains(lower(Units), " since "), ...
    ["time", "valid_time", "t", "date"]);
for k = 1:n
    nm = Name(k);
    if nm == M.lat, Role(k) = "latitude";
    elseif nm == M.lon, Role(k) = "longitude";
    elseif nm == M.time, Role(k) = "time";
    elseif contains(lower(nm), ["bnds", "bounds"]), Role(k) = "bounds";
    elseif nd(k) == 0 || Typ(k) == "char" || Typ(k) == "string", Role(k) = "auxiliary";
    elseif isDimVar(k), Role(k) = "coordinate";
    else
        dn = split(Dims(k), ",");
        hasLL = any(dn == dimOf(V, M.lat)) && any(dn == dimOf(V, M.lon));
        if hasLL && any(dn == dimOf(V, M.time)), Role(k) = "data (lon, lat, time)";
        elseif hasLL, Role(k) = "field (lon, lat)";
        else, Role(k) = "other";
        end
    end
end
M.vars = table(Name, Dims, Sz, Typ, Units, LongName, StdName, Desc, Fill, Miss, Scale, Offset, ...
    Deflate, Shuffle, Chunk, Role, ...
    'VariableNames', {'Name', 'Dimensions', 'Size', 'Datatype', 'Units', 'LongName', 'StandardName', ...
    'Description', 'FillValue', 'MissingValue', 'ScaleFactor', 'AddOffset', 'Deflate', 'Shuffle', ...
    'Chunking', 'Role'});
% coordinate values (small)
try
    if M.lat ~= ""
        y = double(ncread(file, M.lat)); y = y(:);
        M.latRange = [min(y) max(y)];
        if numel(y) > 1, M.step(2) = median(abs(diff(y))); end
    else
        M.warnings{end+1} = 'No latitude coordinate found.';
    end
    if M.lon ~= ""
        x = double(ncread(file, M.lon)); x = x(:);
        M.lonRange = [min(x) max(x)];
        if numel(x) > 1, M.step(1) = median(abs(diff(x))); end
    else
        M.warnings{end+1} = 'No longitude coordinate found.';
    end
catch ME
    M.warnings{end+1} = ['Coordinates could not be read: ' ME.message];
end
if M.time ~= ""
    k = find(Name == M.time, 1);
    M.timeUnits = char(Units(k)); M.calendar = char(Cal(k));
    if strlength(Units(k)) == 0
        M.warnings{end+1} = sprintf('Time variable "%s" has no units attribute.', M.time);
    else
        try
            t = tws.parseTime(ncread(file, M.time), M.timeUnits);
            M.tStart = min(t); M.tEnd = max(t); M.nTime = numel(t);
            if ~ismember(lower(M.calendar), ["", "standard", "gregorian", "proleptic_gregorian"])
                M.warnings{end+1} = sprintf('Calendar "%s": dates are decoded as Gregorian.', M.calendar);
            end
        catch ME
            M.warnings{end+1} = ['Time could not be decoded: ' ME.message];
        end
    end
else
    M.warnings{end+1} = 'No time coordinate found.';
end
dataRows = startsWith(M.vars.Role, "data");
for k = find(dataRows & M.vars.Units == "")'
    M.warnings{end+1} = sprintf('Variable "%s" has no units attribute.', M.vars.Name(k));
end
M.lat = char(M.lat); M.lon = char(M.lon); M.time = char(M.time);
end

function a = attrMap(A)
a = containers.Map('KeyType', 'char', 'ValueType', 'any');
for k = 1:numel(A)
    a(lower(A(k).Name)) = A(k).Value;   % attribute names compared case-insensitively
end
end

function s = get1(a, keys)
s = "";
keys = cellstr(keys);
for k = 1:numel(keys)
    if isKey(a, keys{k})
        v = a(keys{k});
        if isnumeric(v) || islogical(v)
            s = strjoin(string(v(:)'), ' ');
        else
            s = string(v);
            s = strjoin(s(:)', ' ');
        end
        return;
    end
end
end

function nm = pick(Name, nd, cfHit, names)
nm = "";
i = find(cfHit & nd <= 2, 1);
if ~isempty(i), nm = Name(i); return; end
for k = 1:numel(names)
    i = find(lower(Name) == names(k) & nd <= 2, 1);
    if ~isempty(i), nm = Name(i); return; end
end
end

function dn = dimOf(V, varName)
dn = "";
if varName == "", return; end
k = find(string({V.Name}) == varName, 1);
if ~isempty(k) && ~isempty(V(k).Dimensions)
    dn = string(V(k).Dimensions(1).Name);
end
end
