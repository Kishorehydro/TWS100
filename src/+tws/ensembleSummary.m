function R = ensembleSummary(members, time, trendYears, ci)
%ENSEMBLESUMMARY Percentile band and trend distribution of ensemble members.
%   MEMBERS [nMembers x time]. CI is the central interval (default 90%).
%   R.lo, R.med, R.hi, R.sd [1 x time]; R.trend [nMembers x 1] in mm/yr over
%   TRENDYEARS; R.trendMed, R.trendLo, R.trendHi; R.table for display.
if nargin < 3 || isempty(trendYears), trendYears = [year(time(1)) year(time(end))]; end
if nargin < 4 || isempty(ci), ci = 90; end
q = [(100 - ci) / 2, 50, 100 - (100 - ci) / 2];
P = prctile(members, q, 1);
R.lo = P(1, :); R.med = P(2, :); R.hi = P(3, :);
R.sd = std(members, 0, 1);
sel = year(time(:))' >= trendYears(1) & year(time(:))' <= trendYears(end);
tYr = years(time(:)' - time(1));
R.trend = NaN(size(members, 1), 1);
for m = 1:size(members, 1)
    y = members(m, :);
    ok = sel & ~isnan(y);
    if nnz(ok) > 12
        p = polyfit(tYr(ok), y(ok), 1);
        R.trend(m) = p(1);
    end
end
tq = prctile(R.trend, q);
R.trendLo = tq(1); R.trendMed = tq(2); R.trendHi = tq(3);
R.ci = ci;
R.table = table( ...
    {'Members'; 'Central interval'; 'Trend period'; 'Trend median (mm/yr)'; ...
     sprintf('Trend %g%% CI (mm/yr)', ci); 'Mean ensemble SD (mm)'}, ...
    {size(members, 1); sprintf('%g%%', ci); sprintf('%d-%d', trendYears(1), trendYears(end)); ...
     sprintf('%.2f', R.trendMed); sprintf('%.2f to %.2f', R.trendLo, R.trendHi); ...
     sprintf('%.1f', mean(R.sd, 'omitnan'))}, ...
    'VariableNames', {'Quantity', 'Value'});
end
