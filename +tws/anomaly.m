function [A, ref] = anomaly(X, time, mode, baseYears)
%ANOMALY Anomalies of X [points x time] relative to a reference.
%   MODE:
%     'longterm' (default)  X minus its mean over BASEYEARS (whole record if empty)
%     'seasonal'            X minus the calendar-month mean over BASEYEARS
%                           (removes the seasonal cycle as well)
%     'none'                X unchanged
%   BASEYEARS = [y1 y2]. Months with NaN are ignored in the reference.
if nargin < 3 || isempty(mode), mode = 'longterm'; end
if nargin < 4, baseYears = []; end
time = time(:);
yr = year(time);
if isempty(baseYears)
    inBase = true(size(yr));
else
    inBase = yr >= baseYears(1) & yr <= baseYears(end);
end
if ~any(inBase)
    error('tws:baseline', 'No data in the baseline period %d-%d.', baseYears(1), baseYears(end));
end
switch lower(mode)
    case 'none'
        A = X; ref = zeros(size(X, 1), 1);
    case 'longterm'
        ref = mean(X(:, inBase'), 2, 'omitnan');
        A = X - ref;
    case 'seasonal'
        mo = month(time);
        ref = NaN(size(X, 1), 12);
        A = NaN(size(X));
        for m = 1:12
            sel = (mo == m)';
            ref(:, m) = mean(X(:, sel & inBase'), 2, 'omitnan');
            A(:, sel) = X(:, sel) - ref(:, m);
        end
    otherwise
        error('tws:mode', 'Unknown anomaly mode "%s".', mode);
end
end
