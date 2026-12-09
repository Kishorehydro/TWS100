function S = grecModel(P, T, a, b)
%GRECMODEL Linear water store of Humphrey & Gudmundsson (2019, ESSD), monthly form.
%   S(t) = S(t-1)*exp(-1/tau(t)) + P(t),   tau(t) = a + b*TZ(t)
%   TZ   = 1 - tanh((T0 - mean T0)/sd T0),  T0 = max(T, 0)  (T de-trended, degC)
%   S(0) = mean(P) / (1 - mean(exp(-1/tau)))   (equilibrium start, Eq. 5)
%   P in mm per month, tau in months (the paper uses days and daily P).
P = P(:)'; T = T(:)';
T0 = max(T, 0);
sd = std(T0, 'omitnan');
if ~(sd > 0), sd = 1; end
TZ = 1 - tanh((T0 - mean(T0, 'omitnan')) / sd);
TZ(isnan(TZ)) = 1;
tau = a + b * TZ;
k = exp(-1 ./ tau);
P(isnan(P)) = 0;
S = zeros(size(P));
s = mean(P) / max(1 - mean(k), eps);
for i = 1:numel(P)
    s = s * k(i) + P(i);
    S(i) = s;
end
end
