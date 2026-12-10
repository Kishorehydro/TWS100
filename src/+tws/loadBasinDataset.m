function [d, t, la, lo, mn, S] = loadBasinDataset(file, varname, latname, lonname, timename, polygon, name, opts)
%LOADBASINDATASET Read one gridded dataset for the selected region.
%   [DATA,TIME,LAT,LON,MN,S] = tws.loadBasinDataset(FILE,VAR,LAT,LON,TIME,POLYGON,NAME,OPTS)
%   DATA is [points x months]. MN is the TWS100 month index. S.ok is false
%   and S.msg explains why when anything fails; the function never throws.
%
%   The file's metadata is checked before the data are used:
%   * Variable. If VAR is empty or not in the file, the variable is
%     identified from its metadata (tws.identifyVariable: standard_name,
%     name, long_name, units). A clear match is used and reported; an
%     unclear one is not used, and S.candidates lists the variables so the
%     user can choose (status 'variable unconfirmed').
%   * Coordinates. Latitude, longitude and time are found by name or from
%     CF attributes (tws.readNetCDF / tws.ncInspect).
%   * Units. The units attribute (or OPTS.units when the file has none, or
%     OPTS.forceUnits when the file is known to be wrong) is interpreted
%     with tws.unitInfo for OPTS.quantity and converted to mm (or mm/month
%     for monthly fluxes) only when the conversion is physically valid.
%     Missing, unrecognised or incompatible units are not guessed: the data
%     are not used and S.status is 'units unconfirmed', with the reason in
%     S.unitNote, until the units are confirmed (registry 'units' or
%     'unitsOverride', e.g. through the app's Confirm units dialog).
%
%   OPTS fields (all optional):
%     quantity    'tws', 'precipitation', 'soil_moisture', 'swe', 'runoff',
%                 'evapotranspiration', 'temperature' or '' (default '')
%     toMM        convert water quantities to mm (default true). With
%                 false the data are returned in their stored units
%     units       units to assume when the file has no units attribute
%     forceUnits  units to use whatever the file says
%     applyGain   multiply by the file's scale_factor grid (JPL gain factors)
%     sumVars     cellstr of extra variables added to VAR (soil layers)
%   S fields: name, file, var (as asked), varUsed, varNote, units (as
%   used), unitsFile, unitsSource ('file', 'registry', 'override', 'none'),
%   unitStatus, unitNote, unitsOut, scale, quantity, ok, status, msg,
%   tStart, tEnd, nPoints, gainApplied, candidates (table).
if nargin < 8, opts = struct(); end
defaults = struct('toMM', true, 'units', '', 'forceUnits', '', 'applyGain', false, ...
    'sumVars', {{}}, 'quantity', '');
fn = fieldnames(defaults);
for k = 1:numel(fn)
    if ~isfield(opts, fn{k}), opts.(fn{k}) = defaults.(fn{k}); end
end
d = []; t = []; la = []; lo = []; mn = [];
S = struct('name', name, 'file', string(file), 'var', char(string(varname)), 'varUsed', '', 'varNote', '', ...
    'units', '', 'unitsFile', '', 'unitsSource', 'none', 'unitStatus', '', 'unitNote', '', 'unitsOut', '', ...
    'scale', 1, 'quantity', char(opts.quantity), 'ok', false, 'msg', '', 'tStart', NaT, 'tEnd', NaT, ...
    'nPoints', 0, 'gainApplied', false, 'status', 'error', 'candidates', table());
if strlength(string(file)) == 0 || ~isfile(file)
    S.status = 'missing file';
    if strlength(string(file)) == 0
        S.msg = sprintf('%s: file not found in the data folder (see tws.checkData)', name);
    else
        S.msg = sprintf('%s: file not found: %s', name, file);
    end
    return;
end
try
    % --- variable: as given, else identified from metadata
    fi = ncinfo(file);
    allVars = {fi.Variables.Name};
    v = '';
    if strlength(string(varname)) > 0
        v = tws.resolveVarName(allVars, varname);
    end
    if isempty(v)
        [v, conf, C] = tws.identifyVariable(tws.ncInspect(file), opts.quantity);
        S.candidates = C;
        if isempty(v) || strcmp(conf, 'low')
            S.status = 'variable unconfirmed';
            error('tws:varUncertain', '%s', candidateText(varname, C));
        end
        if strlength(string(varname)) > 0
            S.varNote = sprintf('variable "%s" not in the file; "%s" identified from its metadata (%s confidence)', ...
                varname, v, conf);
        else
            S.varNote = sprintf('variable "%s" identified from its metadata (%s confidence)', v, conf);
        end
    end
    S.varUsed = v;
    % --- time axis: a monthly dataset needs one. readNetCDF treats an
    % empty time name as "no time axis" (used for gain grids), so resolve
    % it here from names and CF attributes.
    if strlength(string(timename)) == 0
        Mt = tws.ncInspect(file);
        timename = Mt.time;
        if isempty(timename)
            S.status = 'error';
            error('tws:timeNotFound', 'No time variable found in %s (checked names and CF attributes).', file);
        end
    end
    % --- read the bounding box
    bbox = tws.polygonBBox(polygon, 1);
    [data, time, lat, lon, info] = tws.readNetCDF(file, v, latname, lonname, timename, bbox);
    for k = 1:numel(opts.sumVars)
        data = data + tws.readNetCDF(file, opts.sumVars{k}, latname, lonname, timename, bbox);
    end
    % --- units: file attribute, registry fallback, or forced
    S.unitsFile = info.units;
    if strlength(string(opts.forceUnits)) > 0
        S.units = char(string(opts.forceUnits)); S.unitsSource = 'override';
    elseif ~isempty(info.units)
        S.units = info.units; S.unitsSource = 'file';
    elseif strlength(string(opts.units)) > 0
        S.units = char(string(opts.units)); S.unitsSource = 'registry';
    end
    if opts.applyGain
        gv = tws.resolveVarName(allVars, 'scale_factor', {'Scale_Factor_CRI', 'SCALE_FACTOR'});
        if ~isempty(gv)
            g = tws.readNetCDF(file, gv, latname, lonname, '', bbox);
            data = data .* g;
            S.gainApplied = true;
        end
    end
    % --- clip and month index
    [d, la, lo] = tws.clipToPolygon(data, lat, lon, polygon);
    if isempty(d)
        S.status = 'no coverage';
        error('tws:noPoints', 'No grid cell centre of %s lies inside the region.', name);
    end
    mn = tws.monthIndex(time);
    keep = ~isnan(mn);
    d = d(:, keep); t = time(keep); mn = mn(keep)';
    if ~any(~isnan(d(:)))
        S.status = 'no coverage';
        error('tws:allNaN', 'All values of %s inside the region are missing (outside the data domain).', name);
    end
    % --- unit conversion
    if opts.toMM
        [d, U] = tws.applyUnits(d, S.units, opts.quantity, t);
        S.unitStatus = U.status; S.unitNote = U.note;
        if ~U.ok
            S.status = 'units unconfirmed';
            d = []; t = []; la = []; lo = []; mn = [];
            error('tws:units', '%s (variable "%s"). The data were not used; confirm the units in the Load report.', ...
                U.note, v);
        end
        S.scale = U.factor;
        S.unitsOut = U.target;
    else
        S.unitStatus = 'stored'; S.unitsOut = S.units;
        S.unitNote = 'kept in stored units';
    end
    S.ok = true;
    S.status = 'loaded';
    S.tStart = min(t); S.tEnd = max(t); S.nPoints = size(d, 1);
    S.msg = sprintf('%s: %d points, %s to %s', name, S.nPoints, ...
        string(S.tStart, 'MMM yyyy'), string(S.tEnd, 'MMM yyyy'));
    if opts.toMM && any(strcmp(S.unitStatus, {'convert'}))
        S.msg = sprintf('%s (%s)', S.msg, S.unitNote);
    end
    if strcmp(S.unitsSource, 'registry')
        S.msg = sprintf('%s (file has no units; "%s" from the dataset list)', S.msg, S.units);
    end
    if strcmp(S.unitsSource, 'override') && ~strcmpi(S.unitsFile, S.units)
        S.msg = sprintf('%s (file says "%s"; dataset list sets %s)', S.msg, S.unitsFile, S.units);
    end
    if ~isempty(S.varNote)
        S.msg = sprintf('%s (%s)', S.msg, S.varNote);
    end
catch ME
    if strcmp(ME.identifier, 'tws:outside')
        S.status = 'no coverage';
    end
    S.msg = sprintf('%s: %s', name, ME.message);
end
end

function s = candidateText(varname, C)
if strlength(string(varname)) > 0
    s = sprintf('variable "%s" is not in the file and no other variable clearly matches.', varname);
else
    s = 'no variable clearly matches.';
end
n = min(5, height(C));
if n == 0
    s = [s ' The file has no gridded variables.'];
    return;
end
parts = strings(n, 1);
for k = 1:n
    parts(k) = sprintf('%s [%s] %s', C.Name(k), C.Units(k), C.LongName(k));
end
s = sprintf('%s Candidates: %s. Choose one in the Load report or set "var" for this dataset.', s, strjoin(parts, '; '));
end
