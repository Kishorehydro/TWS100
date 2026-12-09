function R = computeGWSA(TW, G, opts)
%COMPUTEGWSA Groundwater storage anomaly from a user-selected TWSA source.
%   GWSA = TWSA - SMSA - SWEA - SWSA  (manuscript Eq. 3)
%   TW: struct with data [points x time] in mm, time, lat, lon, name
%       (any loaded GRACE product, the mean of several, or a reconstruction)
%   G : struct from tws.gldasStorage
%   opts.baseYears  baseline for all anomalies (default [2004 2009])
%   opts.mode       'longterm' or 'seasonal' (see tws.anomaly)
%   R.gwsa [points x time], R.time, R.lat, R.lon, R.basin [1 x time], R.mn
if nargin < 3, opts = struct(); end
if ~isfield(opts, 'baseYears'), opts.baseYears = [2004 2009]; end
if ~isfield(opts, 'mode'), opts.mode = 'longterm'; end
t0 = max(min(TW.time), min(G.time));
t1 = min(max(TW.time), max(G.time));
if t0 > t1
    error('tws:gwsaOverlap', '%s and GLDAS do not overlap in time.', TW.name);
end
time = (dateshift(t0, 'start', 'month'):calmonths(1):dateshift(t1, 'start', 'month'))';
tw = tws.alignMonths(TW.data, dateshift(TW.time, 'start', 'month'), time);
st = tws.alignMonths(G.sm + G.swe + G.sws, dateshift(G.time, 'start', 'month'), time);
st = tws.regridPoints(st, G.lat, G.lon, TW.lat, TW.lon);
R.gwsa = tws.anomaly(tw, time, opts.mode, opts.baseYears) - tws.anomaly(st, time, opts.mode, opts.baseYears);
R.time = time;
R.mn = tws.monthIndex(time)';
R.lat = TW.lat; R.lon = TW.lon;
R.basin = tws.weightedMean(R.gwsa, TW.lat);
R.name = sprintf('GWSA (%s)', TW.name);
end
