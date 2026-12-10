function in = inPolygonParts(x, y, poly)
%INPOLYGONPARTS Points (x, y) inside a NaN-separated multi-ring polygon.
% Even-odd rule over all rings, as inpolygon with NaN-separated parts, but
% each ring is tested only on the points inside its own bounding box.
% Points inside an odd number of rings are inside (holes are handled).
br = [0; find(isnan(poly(:, 1))); size(poly, 1) + 1];
cnt = zeros(numel(x), 1);
for k = 1:numel(br) - 1
    r = poly(br(k) + 1:br(k + 1) - 1, :);
    if size(r, 1) < 3, continue; end
    bb = x >= min(r(:, 1)) & x <= max(r(:, 1)) & y >= min(r(:, 2)) & y <= max(r(:, 2));
    if ~any(bb), continue; end
    [inR, onR] = inpolygon(x(bb), y(bb), r(:, 1), r(:, 2));
    c = double(inR);
    c(onR) = 1;          % boundary points count as inside, as inpolygon does
    cnt(bb) = cnt(bb) + c;
end
in = mod(cnt, 2) == 1;
end
