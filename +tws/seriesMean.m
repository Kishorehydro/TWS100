function R = seriesMean(series, mnAxis)
%SERIESMEAN Mean of several basin series on the common month axis.
%   SERIES is a struct array with fields mn (month index) and y (values),
%   one element per selected dataset. MNAXIS is the month axis to return.
%   R.mean, R.min, R.max, R.n are [1 x numel(mnAxis)]. A month enters the
%   mean only from the series that have a value for it; R.n counts them.
mnAxis = mnAxis(:)';
Y = NaN(numel(series), numel(mnAxis));
for k = 1:numel(series)
    [tf, loc] = ismember(series(k).mn(:)', mnAxis);
    yk = series(k).y(:)';
    Y(k, loc(tf)) = yk(tf);
end
R.mn = mnAxis;
R.n = sum(~isnan(Y), 1);
R.mean = mean(Y, 1, 'omitnan');
R.min = min(Y, [], 1);
R.max = max(Y, [], 1);
R.mean(R.n == 0) = NaN;
R.Y = Y;
end
