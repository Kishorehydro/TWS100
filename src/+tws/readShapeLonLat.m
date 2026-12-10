function [S, info] = readShapeLonLat(file)
%READSHAPELONLAT Read a shapefile and return its geometry in lon/lat degrees.
%   S = tws.readShapeLonLat(FILE) calls shaperead. When the coordinates are
%   projected (any |X| > 360 or |Y| > 90), the .prj file next to FILE is
%   read with projcrs and every vertex is converted with projinv, so that
%   projected layers (for example the Godavari sub-basins) can be used as
%   regions. INFO.projected and INFO.crs report what was done.
file = char(file);
S = shaperead(file);
info = struct('projected', false, 'crs', '');
if isempty(S)
    return;
end
allX = [S.X]; allY = [S.Y];
if all(abs(allX(~isnan(allX))) <= 360) && all(abs(allY(~isnan(allY))) <= 90)
    return;
end
[fp, fn] = fileparts(file);
prj = fullfile(fp, [fn '.prj']);
if ~isfile(prj)
    error('tws:projected', ['%s uses projected coordinates and has no .prj file, ' ...
        'so it cannot be converted to longitude/latitude.'], file);
end
wkt = fileread(prj);
crs = projcrs(wkt);
for k = 1:numel(S)
    [lat, lon] = projinv(crs, S(k).X, S(k).Y);
    S(k).X = lon;
    S(k).Y = lat;
    S(k).BoundingBox = [min(lon) min(lat); max(lon) max(lat)];
end
info.projected = true;
info.crs = crs.Name;
end
