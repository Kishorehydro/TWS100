function R = reconUncertainty(pred, obs, lat, lon, time, opts)
%RECONUNCERTAINTY Ensemble uncertainty for any TWSA reconstruction (RF, ANN, ...).
%   Applies the GRACE-REC SAR error model (Humphrey & Gudmundsson 2019,
%   Sect. 2.4) to the residuals OBS - PRED in the months where both exist.
%   PRED, OBS [points x months] on TIME (mm). Parameter uncertainty is not
%   included because RF/ANN have no posterior; the band reflects the
%   predictive error only.
%   opts: nMembers (100), trendYears, ci (90).
if nargin < 6, opts = struct(); end
if ~isfield(opts, 'nMembers'), opts.nMembers = 100; end
if ~isfield(opts, 'trendYears'), opts.trendYears = []; end
if ~isfield(opts, 'ci'), opts.ci = 90; end
resid = obs - pred;
cols = any(~isnan(resid), 1);
if nnz(cols) < 24
    error('tws:uncert', 'Fewer than 24 months where both the reconstruction and GRACE exist.');
end
ok = ~all(isnan(pred), 2) & sum(~isnan(resid), 2) >= 12;
predF = pred(ok, :);
predF(isnan(predF)) = 0;
R.sar = tws.sarEnsemble(predF, resid(ok, cols), lat(ok), lon(ok), opts.nMembers);
R.sar.basin(:, all(isnan(pred(ok, :)), 1)) = NaN;
R.summary = tws.ensembleSummary(R.sar.basin, time, opts.trendYears, opts.ci);
R.time = time(:);
R.mn = tws.monthIndex(time)';
R.basinPred = tws.weightedMean(pred, lat);
R.method = 'SAR error ensemble (Humphrey & Gudmundsson 2019, Sect. 2.4)';
end
