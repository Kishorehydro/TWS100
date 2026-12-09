function t = mnToDate(mn)
%MNTODATE Inverse of tws.monthIndex (first day of the month).
t = datetime(1901, 1, 1) + calmonths(round(mn(:)) - 1);
end
