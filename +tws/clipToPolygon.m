function [pts, latPts, lonPts] = clipToPolygon(data, lat, lon, polygon)
%CLIPTOPOLYGON Grid cells of DATA [lon x lat x time] whose centres fall in POLYGON.
%   POLYGON is [lon lat] with NaN rows between parts. Returns [points x time].
lonC = lon;
poly = polygon;
if any(lon > 180)
    poly(:, 1) = mod(poly(:, 1), 360);
else
    lonC = mod(lon + 180, 360) - 180;
end
[LAT, LON] = meshgrid(lat, lonC);          % size [nlon x nlat], same as data
inside = inpolygon(LON(:), LAT(:), poly(:, 1), poly(:, 2));
nt = size(data, 3);
d2 = reshape(data, [], nt);
pts = d2(inside, :);
latPts = LAT(inside);
lonPts = LON(inside);
end
