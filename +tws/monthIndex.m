function mn = monthIndex(time)
%MONTHINDEX Month number used on the TWS100 time axis: 1 = Jan 1901.
%   No upper limit, so data after 2025 are kept.
mn = (year(time(:)) - 1901) * 12 + month(time(:));
mn(mn < 1) = NaN;
end
