function out = regridPoints(src, srcLat, srcLon, tgtLat, tgtLon)
%REGRIDPOINTS Linear interpolation of [points x time] between scattered grids.
n = size(src, 2);
out = NaN(numel(tgtLat), n);
for k = 1:n
    v = src(:, k);
    ok = ~isnan(v);
    if nnz(ok) < 3
        continue;
    end
    F = scatteredInterpolant(srcLon(ok), srcLat(ok), v(ok), 'linear', 'nearest');
    out(:, k) = F(tgtLon(:), tgtLat(:));
end
end
