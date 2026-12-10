function [f, known] = unitFactor(units)
%UNITFACTOR Factor that converts a water depth or areal mass in UNITS to mm.
%   cm -> 10, m -> 1000, mm and kg m-2 -> 1 (see tws.unitInfo for the
%   wording accepted). Rates, temperatures, dimensionless and unknown or
%   empty units return 1 with KNOWN = false, so they are never rescaled
%   here; tws.applyUnits handles monthly rates.
U = tws.unitInfo(units, '');
known = any(strcmp(U.kind, {'depth', 'areal_mass', 'monthly_total'}));
if known
    f = U.factor;
else
    f = 1;
end
end
