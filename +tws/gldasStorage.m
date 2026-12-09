function G = gldasStorage(file, polygon, swsVar)
%GLDASSTORAGE GLDAS storage terms for Eq. (3), clipped to POLYGON.
%   G.sm  soil moisture, sum of all SoilMoi* layers (kg m-2 = mm)
%   G.swe snow water equivalent (SWE_inst)
%   G.sws surface-water proxy, default surface runoff Qs_acc
%   G.lat, G.lon, G.time, G.mn, G.msg
if nargin < 3 || isempty(swsVar), swsVar = 'Qs_acc'; end
fi = ncinfo(file);
allVars = {fi.Variables.Name};
smVars = allVars(startsWith(allVars, 'SoilMoi', 'IgnoreCase', true) | startsWith(allVars, 'SoilMoist', 'IgnoreCase', true));
if isempty(smVars)
    error('tws:gldasSM', 'No soil-moisture layers (SoilMoi*) in %s.', file);
end
[G.sm, G.time, G.lat, G.lon, G.mn, S] = tws.loadBasinDataset(file, smVars{1}, 'lat', 'lon', 'time', polygon, ...
    'GLDAS soil moisture', struct('sumVars', {smVars(2:end)}));
if ~S.ok, error('tws:gldasSM', '%s', S.msg); end
G.smVars = smVars;
swe = tws.resolveVarName(allVars, 'SWE_inst', {'SWE', 'SnowWaterEq'});
G.swe = zeros(size(G.sm));
if ~isempty(swe)
    G.swe = tws.loadBasinDataset(file, swe, 'lat', 'lon', 'time', polygon, 'GLDAS SWE');
end
sws = tws.resolveVarName(allVars, swsVar, {'Qs_acc', 'Qs_tavg'});
G.sws = zeros(size(G.sm));
if ~isempty(sws)
    G.sws = tws.loadBasinDataset(file, sws, 'lat', 'lon', 'time', polygon, 'GLDAS surface runoff');
end
if isempty(G.swe), G.swe = zeros(size(G.sm)); end
if isempty(G.sws), G.sws = zeros(size(G.sm)); end
G.msg = sprintf('GLDAS storage: %d points, %s to %s (SM layers: %s; SWE: %s; SWS proxy: %s)', ...
    size(G.sm, 1), string(min(G.time), 'MMM yyyy'), string(max(G.time), 'MMM yyyy'), ...
    strjoin(smVars, '+'), swe, sws);
end
