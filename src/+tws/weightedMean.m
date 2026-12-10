function m = weightedMean(data, lat)
%WEIGHTEDMEAN Area-weighted (cos latitude) mean over points, ignoring NaN.
%   DATA is [points x time]; returns [1 x time].
if isempty(data)
    m = NaN(1, size(data, 2));
    return;
end
w = cosd(lat(:));
w(w <= 0) = eps;
W = repmat(w, 1, size(data, 2));
W(isnan(data)) = 0;
data(isnan(data)) = 0;
s = sum(W, 1);
m = sum(data .* W, 1) ./ s;
m(s == 0) = NaN;
end
