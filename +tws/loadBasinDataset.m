function [d, t, la, lo, mn, S] = loadBasinDataset(file, varname, latname, lonname, timename, polygon, name, opts)
%LOADBASINDATASET Read one gridded dataset for the selected region.
%   [DATA,TIME,LAT,LON,MN,S] = tws.loadBasinDataset(FILE,VAR,LAT,LON,TIME,POLYGON,NAME,OPTS)
%   DATA is [points x months]. MN is the TWS100 month index. S.ok is false
%   and S.msg explains why when anything fails; the function never throws.
%   OPTS fields (optional):
%     applyGain   multiply by the file's scale_factor grid (JPL gain factors)
%     sumVars     cellstr of extra variables added to VARNAME (soil layers)
if nargin < 8, opts = struct(); end
if ~isfield(opts, 'applyGain'), opts.applyGain = false; end
if ~isfield(opts, 'sumVars'), opts.sumVars = {}; end
d = []; t = []; la = []; lo = []; mn = [];
S = struct('name', name, 'file', string(file), 'var', varname, 'units', '', ...
    'ok', false, 'msg', '', 'tStart', NaT, 'tEnd', NaT, 'nPoints', 0, 'gainApplied', false);
try
    bbox = tws.polygonBBox(polygon, 1);
    [data, time, lat, lon, info] = tws.readNetCDF(file, varname, latname, lonname, timename, bbox);
    for k = 1:numel(opts.sumVars)
        data = data + tws.readNetCDF(file, opts.sumVars{k}, latname, lonname, timename, bbox);
    end
    S.units = info.units;
    if opts.applyGain
        fi = ncinfo(file);
        gv = tws.resolveVarName({fi.Variables.Name}, 'scale_factor', {'Scale_Factor_CRI', 'SCALE_FACTOR'});
        if ~isempty(gv)
            g = tws.readNetCDF(file, gv, latname, lonname, '', bbox);
            data = data .* g;
            S.gainApplied = true;
        end
    end
    [d, la, lo] = tws.clipToPolygon(data, lat, lon, polygon);
    if isempty(d)
        error('tws:noPoints', 'No grid cell centre of %s lies inside the region.', name);
    end
    mn = tws.monthIndex(time);
    keep = ~isnan(mn);
    d = d(:, keep); t = time(keep); mn = mn(keep)';
    S.ok = true;
    S.tStart = min(t); S.tEnd = max(t); S.nPoints = size(d, 1);
    S.msg = sprintf('%s: %d points, %s to %s', name, S.nPoints, ...
        string(S.tStart, 'MMM yyyy'), string(S.tEnd, 'MMM yyyy'));
catch ME
    S.msg = sprintf('%s: %s', name, ME.message);
end
end
