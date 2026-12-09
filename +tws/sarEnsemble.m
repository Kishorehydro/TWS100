function E = sarEnsemble(pred, resid, lat, lon, nMembers, opts)
%SARENSEMBLE Ensemble members with spatially and temporally correlated errors.
%   Error model of Humphrey & Gudmundsson (2019, ESSD 11:1153), Sect. 2.4:
%     eps_t = phi .* eps_{t-1} + eta,   eta ~ N(0, Qn)
%     Qn  = diag(sig_eta) Pn diag(sig_eta),  sig_eta = sig_eps .* sqrt(1 - phi.^2)
%     eps_1 ~ N(0, diag(sig_eps) Pn diag(sig_eps))
%     Pn(i,j) = exp(-d_ij / k), k fitted per point to the empirical
%     residual correlation (isotropic exponential, Eq. 11).
%   PRED  [points x time] or [points x time x nPred] (parameter members)
%   RESID [points x calibration months] empirical residuals (obs - pred)
%   Returns E.basin [nMembers x time] area-weighted basin means of the
%   members, E.phi, E.sigEps, E.k (km), and E.members [points x time x
%   nMembers] when opts.keepMembers is true.
if nargin < 6, opts = struct(); end
if ~isfield(opts, 'keepMembers'), opts.keepMembers = false; end
[np, nt, nPred] = size(pred);
sigE = std(resid, 0, 2, 'omitnan');
sigE(~(sigE > 0)) = 0;
phi = zeros(np, 1);
for i = 1:np
    r = resid(i, :);
    a = r(1:end-1); b = r(2:end);
    ok = ~isnan(a) & ~isnan(b);
    if nnz(ok) > 5
        c = corrcoef(a(ok), b(ok));
        phi(i) = max(0, min(0.99, c(1, 2)));
    end
end
k = NaN(np, 1);
Pn = 1;
if np > 1
    D = local_dist(lat(:), lon(:));
    Cr = corr(resid', 'rows', 'pairwise');
    for i = 1:np
        j = setdiff(1:np, i);
        c = Cr(i, j); d = D(i, j);
        ok = ~isnan(c);
        if nnz(ok) < 3
            k(i) = 100;
            continue;
        end
        k(i) = fminbnd(@(kk) sum((c(ok) - exp(-d(ok) / kk)).^2), 1, 5000);
    end
    K = (k + k') / 2;
    Pn = exp(-D ./ K);
    Pn = (Pn + Pn') / 2;
    [V, L] = eig(Pn);
    L = max(diag(L), 1e-8);
    Pn = V * diag(L) * V';
    s = sqrt(diag(Pn));
    Pn = Pn ./ (s * s');
end
sigEta = sigE .* sqrt(1 - phi.^2);
L1 = local_chol(diag(sigE) * Pn * diag(sigE));
Lq = local_chol(diag(sigEta) * Pn * diag(sigEta));
E.basin = zeros(nMembers, nt);
if opts.keepMembers
    E.members = zeros(np, nt, nMembers);
end
for m = 1:nMembers
    base = pred(:, :, mod(m - 1, nPred) + 1);
    noise = zeros(np, nt);
    e = L1 * randn(np, 1);
    noise(:, 1) = e;
    for t = 2:nt
        e = phi .* e + Lq * randn(np, 1);
        noise(:, t) = e;
    end
    mem = base + noise;
    E.basin(m, :) = tws.weightedMean(mem, lat);
    if opts.keepMembers
        E.members(:, :, m) = mem;
    end
end
E.phi = phi; E.sigEps = sigE; E.k = k;
end

function D = local_dist(lat, lon)
R = 6371;
la = deg2rad(lat); lo = deg2rad(lon);
dla = la - la'; dlo = lo - lo';
h = sin(dla / 2).^2 + cos(la) .* cos(la') .* sin(dlo / 2).^2;
D = 2 * R * asin(min(1, sqrt(h)));
end

function L = local_chol(S)
[V, E] = eig((S + S') / 2);
L = V * diag(sqrt(max(diag(E), 0)));
end
