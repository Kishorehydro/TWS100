function C = grecCalibrate(P, T, obs, time, opts)
%GRECCALIBRATE Fit a, b (residence time) and beta (Eq. 6) at one location.
%   Calibration follows Humphrey & Gudmundsson (2019): both the model
%   storage and GRACE are de-seasonalised and de-trended over the
%   calibration period, beta is the least-squares scaling, and a, b are
%   sampled with a random-walk Metropolis chain (log-parameters) so that
%   parameter uncertainty enters the ensemble.
%   opts.calYears [y1 y2] (default 2003-2020), opts.nIter (4000),
%   opts.nBurn (1500), opts.nSamples (100).
%   C.best = [a b beta], C.samples [nSamples x 3], C.recon [nSamples x N]
%   (de-seasonalised reconstruction beta*deseas(S) for every month),
%   C.reconBest [1 x N], C.resid [1 x N] (NaN outside calibration months),
%   C.r (correlation of calibration anomalies).
if nargin < 5, opts = struct(); end
def = struct('calYears', [2003 2020], 'nIter', 4000, 'nBurn', 1500, 'nSamples', 100);
f = fieldnames(def);
for k = 1:numel(f)
    if ~isfield(opts, f{k}), opts.(f{k}) = def.(f{k}); end
end
time = time(:); obs = obs(:)';
T = T(:)';
tt = (1:numel(T)) / 12;
okT = ~isnan(T);
pT = polyfit(tt(okT), T(okT), 1);
Tdet = T - polyval(pT, tt) + mean(T(okT));
inCal = year(time)' >= opts.calYears(1) & year(time)' <= opts.calYears(end) & ~isnan(obs);
if nnz(inCal) < 24
    error('tws:grecCal', 'Fewer than 24 GRACE months in the calibration period.');
end
y = tws.deseasDetrend(obs, time, inCal, true);
cost = @(lp) local_cost(lp, P, Tdet, time, inCal, y);
lp0 = fminsearch(cost, log([3 6]), optimset('Display', 'off', 'MaxFunEvals', 400));
% Metropolis sampling on log(a), log(b)
n = nnz(inCal);
[sse0, beta0] = cost(lp0);
logL = @(s) -n / 2 * log(s);
cur = lp0; curL = logL(sse0);
step = 0.15; acc = 0;
chain = zeros(opts.nIter, 2);
for it = 1:opts.nIter
    prop = cur + step * randn(1, 2);
    sseP = cost(prop);
    LP = logL(sseP);
    if log(rand) < LP - curL
        cur = prop; curL = LP; acc = acc + 1;
    end
    chain(it, :) = cur;
    if it <= opts.nBurn && mod(it, 100) == 0
        rate = acc / 100;
        step = step * exp(rate - 0.3);
        acc = 0;
    end
end
post = chain(opts.nBurn+1:end, :);
idx = randi(size(post, 1), opts.nSamples, 1);
C.samples = zeros(opts.nSamples, 3);
C.recon = zeros(opts.nSamples, numel(time));
for s = 1:opts.nSamples
    ab = exp(post(idx(s), :));
    [~, bta, rec] = cost(post(idx(s), :));
    C.samples(s, :) = [ab bta];
    C.recon(s, :) = rec;
end
[~, ~, C.reconBest] = cost(lp0);
C.best = [exp(lp0) beta0];
C.resid = NaN(1, numel(time));
C.resid(inCal) = y(inCal) - C.reconBest(inCal);
C.r = corr(y(inCal)', C.reconBest(inCal)');
C.inCal = inCal;
C.obsAnom = y;
end

function [sse, beta, rec] = local_cost(lp, P, T, time, inCal, y)
ab = exp(lp);
S = tws.grecModel(P, T, ab(1), ab(2));
x = tws.deseasDetrend(S, time, inCal, true);
xs = tws.deseasDetrend(S, time, inCal, false);   % keeps long-term change outside calibration
beta = (x(inCal) * y(inCal)') / max(x(inCal) * x(inCal)', eps);
sse = sum((y(inCal) - beta * x(inCal)).^2);
rec = beta * xs;
end
