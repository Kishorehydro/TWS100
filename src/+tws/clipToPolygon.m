function [pts, latPts, lonPts] = clipToPolygon(data, lat, lon, polygon)
%CLIPTOPOLYGON Grid cells of DATA [lon x lat x time] whose centres fall in POLYGON.
%   POLYGON is [lon lat] with NaN rows between parts. Returns [points x time].
%   Grid longitudes are put in -180..180 (grids stored as 0..360 included),
%   so regions that cross the prime meridian (e.g. Niger, Rhine) clip
%   correctly. Polygons are expected in -180..180.
%   The inside mask is cached per grid and polygon: many datasets share a
%   grid, and a detailed country outline makes inpolygon slow.
persistent cKey cMask
poly = polygon;
lonC = mod(lon(:) + 180, 360) - 180;
lat = lat(:);
if any(poly(:, 1) > 180)
    poly(:, 1) = mod(poly(:, 1) + 180, 360) - 180;
end
[LAT, LON] = meshgrid(lat, lonC);          % size [nlon x nlat], same as data
key = sprintf('%d_%.6f_%.6f_%d_%.6f_%.6f_%d_%.8f_%.8f', numel(lat), lat(1), lat(end), numel(lonC), ...
    lonC(1), lonC(end), size(poly, 1), sum(poly(:, 1), 'omitnan'), sum(poly(:, 2), 'omitnan'));
if isempty(cKey)
    cKey = {}; cMask = {};
end
i = find(strcmp(cKey, key), 1);
if isempty(i)
    inside = tws.inPolygonParts(LON(:), LAT(:), poly);
    cKey{end+1} = key;
    cMask{end+1} = inside;
    if numel(cKey) > 20
        cKey(1) = []; cMask(1) = [];
    end
else
    inside = cMask{i};
end
nt = size(data, 3);
d2 = reshape(data, [], nt);
pts = d2(inside, :);
latPts = LAT(inside);
lonPts = LON(inside);
end

