function R = grecRun(P, T, obs, lat, lon, time, opts)
%GRECRUN GRACE-REC style reconstruction with ensemble uncertainty.
%   P, T, OBS are [points x months] on the monthly axis TIME:
%   precipitation (mm/month), air temperature (degC) and GRACE TWSA (mm,
%   NaN outside the mission). Each point is calibrated (tws.grecCalibrate)
%   and the SAR error model (tws.sarEnsemble) adds correlated residuals.
%   opts: calYears, nSamples (members, default 100), trendYears, ci,
%   basinOnly (true: calibrate the basin-average series only; fast).
%   R.summary (tws.ensembleSummary), R.basinBest, R.calib, R.sar, R.time
if nargin < 7, opts = struct(); end
if ~isfield(opts, 'nSamples'), opts.nSamples = 100; end
if ~isfield(opts, 'basinOnly'), opts.basinOnly = true; end
if ~isfield(opts, 'trendYears'), opts.trendYears = []; end
if ~isfield(opts, 'ci'), opts.ci = 90; end
if opts.basinOnly
    P = tws.weightedMean(P, lat); T = tws.weightedMean(T, lat);
    obs = tws.weightedMean(obs, lat);
    lat = mean(lat); lon = mean(lon);
end
np = size(P, 1); nt = numel(time);
pred = zeros(np, nt, opts.nSamples);
resid = NaN(np, nt);
best = zeros(np, nt);
calib = cell(np, 1);
for i = 1:np
    C = tws.grecCalibrate(P(i, :), T(i, :), obs(i, :), time, opts);
    pred(i, :, :) = reshape(C.recon', 1, nt, []);
    resid(i, :) = C.resid;
    best(i, :) = C.reconBest;
    calib{i} = C;
end
residCal = resid(:, any(~isnan(resid), 1));
R.sar = tws.sarEnsemble(pred, residCal, lat, lon, opts.nSamples);
R.summary = tws.ensembleSummary(R.sar.basin, time, opts.trendYears, opts.ci);
R.basinBest = tws.weightedMean(best, lat);
R.calib = calib;
R.time = time(:);
R.mn = tws.monthIndex(time)';
R.method = 'GRACE-REC (Humphrey & Gudmundsson 2019): linear store + SAR error ensemble';
end
