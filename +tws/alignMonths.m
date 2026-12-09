function out = alignMonths(data, srcTime, tgtTime)
%ALIGNMONTHS Put the columns of DATA onto TGTTIME by calendar month (NaN where missing).
out = NaN(size(data, 1), numel(tgtTime));
sk = year(srcTime(:)) * 12 + month(srcTime(:));
tk = year(tgtTime(:)) * 12 + month(tgtTime(:));
[tf, loc] = ismember(tk, sk);
out(:, tf) = data(:, loc(tf));
end
