function [y, clim, p] = deseasDetrend(x, time, inCal, detrend)
%DESEASDETREND Remove the calendar-month cycle (and optionally a linear trend)
%   estimated over the months flagged by INCAL. Applied to the whole series.
if nargin < 4, detrend = true; end
x = x(:)'; mo = month(time(:))'; inCal = inCal(:)';
clim = NaN(1, 12);
y = x;
for m = 1:12
    sel = mo == m;
    clim(m) = mean(x(sel & inCal), 'omitnan');
    y(sel) = x(sel) - clim(m);
end
p = [0 0];
if detrend
    tt = (1:numel(x)) / 12;
    ok = inCal & ~isnan(y);
    if nnz(ok) > 2
        p = polyfit(tt(ok), y(ok), 1);
        y = y - polyval(p, tt);
    end
end
end
