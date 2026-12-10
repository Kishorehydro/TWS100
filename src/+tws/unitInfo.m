function U = unitInfo(units, quantity)
%UNITINFO Interpret a units attribute and say how to convert it to mm.
%   U = tws.unitInfo(UNITS) or tws.unitInfo(UNITS, QUANTITY)
%   QUANTITY is the physical quantity the variable is expected to hold:
%   'tws', 'precipitation', 'soil_moisture', 'swe', 'runoff',
%   'evapotranspiration', 'temperature' or '' (unknown).
%
%   TWS100 stores every water quantity in mm of water (equivalent water
%   thickness for storage, mm per month for monthly fluxes). The rules are:
%     depth            mm x1, cm x10, m x1000 (any "of equivalent water
%                      thickness", "water equivalent", "lwe" wording allowed)
%     areal mass       kg m-2 x1 (1 kg of water per m2 is a 1 mm layer,
%                      water density 1000 kg m-3)
%     monthly total    mm/month, kg m-2 month-1 x1
%     rate per day     mm/day, kg m-2 day-1: x number of days in the month
%     rate per second  mm/s, kg m-2 s-1: x number of seconds in the month
%   Rates are converted only for flux quantities (precipitation, runoff,
%   evapotranspiration), never for storage (TWS, soil moisture, SWE), because
%   integrating a rate over a month does not give a storage.
%
%   U fields:
%     input        the units string as given
%     kind         'depth', 'areal_mass', 'monthly_total', 'rate_day',
%                  'rate_second', 'temperature', 'dimensionless', 'missing'
%                  or 'unknown'
%     factor       multiplier to mm (for rates: per day or per second; use
%                  tws.applyUnits to apply it month by month)
%     perTime      '' | 'day' | 'second' (rates only)
%     target       'mm', 'mm/month' or the input units if not converted
%     status       'native'      already mm
%                  'convert'     a valid conversion exists
%                  'missing'     no units: the user must confirm
%                  'unknown'     units not recognised: the user must confirm
%                  'incompatible' units do not fit QUANTITY (for example a
%                               rate given for TWS, or K for precipitation)
%                  'not water'   temperature etc.: kept as is
%     ok           true if the data can be used as mm without asking
%     note         one readable line for the load report
if nargin < 2, quantity = ''; end
q = lower(char(string(quantity)));
raw = char(string(units));
U = struct('input', raw, 'kind', 'unknown', 'factor', 1, 'perTime', '', 'target', raw, ...
    'status', 'unknown', 'ok', false, 'note', '');
u = lower(strtrim(raw));
if isempty(u)
    U.kind = 'missing'; U.status = 'missing';
    U.note = 'no units attribute; units must be confirmed';
    return;
end
% normalise wording and notation
u = regexprep(u, '\s+', ' ');
u = regexprep(u, '(of )?(liquid )?(equivalent )?water( equivalent)?( thickness| height| depth)?', '');
u = regexprep(u, '\<(lwe|ewt|ewh|we|w\.e\.|eq\.?)\>', '');
u = regexprep(u, '\(.*?\)', '');
u = strrep(u, '**', ''); u = strrep(u, '^', '');
u = regexprep(u, '/\s*m2\>', ' m-2'); u = regexprep(u, '/\s*m\s*2\>', ' m-2');
u = regexprep(u, '/\s*(month|mon)\>', ' month-1');
u = regexprep(u, '/\s*(day|d)\>', ' day-1');
u = regexprep(u, '/\s*(s|sec|second)\>', ' s-1');
u = regexprep(u, '\<(months?|mon)-1\>', 'month-1');
u = regexprep(u, '\<(days?|d)-1\>', 'day-1');
u = regexprep(u, '\<(seconds?|sec)-1\>', 's-1');
u = regexprep(u, '\<(millimeters?|millimetres?)\>', 'mm');
u = regexprep(u, '\<(centimeters?|centimetres?)\>', 'cm');
u = regexprep(u, '\<(meters?|metres?)\>', 'm');
u = regexprep(u, '\<kilograms?\>', 'kg');
u = regexprep(u, '\<m-2\>', 'm-2'); u = regexprep(u, 'kg\s*m\s*-\s*2', 'kg m-2');
u = strtrim(regexprep(u, '\s+', ' '));
u = regexprep(u, '\s*(of|in)$', '');
depth = struct('mm', 1, 'cm', 10, 'm', 1000);
tok = regexp(u, '^(mm|cm|m|kg m-2)\s*(month-1|day-1|s-1)?$', 'tokens', 'once');
isFluxQ = any(strcmp(q, {'precipitation', 'runoff', 'evapotranspiration'}));
isStoreQ = any(strcmp(q, {'tws', 'soil_moisture', 'swe'}));
if ~isempty(tok)
    base = tok{1}; per = '';
    if numel(tok) > 1, per = tok{2}; end
    if strcmp(base, 'kg m-2')
        f = 1; U.kind = 'areal_mass';
    else
        f = depth.(base); U.kind = 'depth';
    end
    switch per
        case ''
            U.factor = f; U.target = 'mm';
        case 'month-1'
            U.kind = 'monthly_total'; U.factor = f; U.target = 'mm/month';
        case 'day-1'
            U.kind = 'rate_day'; U.factor = f; U.perTime = 'day'; U.target = 'mm/month';
        case 's-1'
            U.kind = 'rate_second'; U.factor = f; U.perTime = 'second'; U.target = 'mm/month';
    end
    if ~isempty(U.perTime) && ~isFluxQ
        U.status = 'incompatible'; U.target = raw;
        if isStoreQ
            U.note = sprintf('"%s" is a rate; a storage quantity needs a depth or kg m-2', raw);
        else
            U.note = sprintf('"%s" is a rate; it is converted only for precipitation, runoff or evapotranspiration', raw);
        end
        return;
    end
    if strcmp(q, 'temperature')
        U.status = 'incompatible'; U.target = raw;
        U.note = sprintf('"%s" is not a temperature unit', raw);
        return;
    end
    U.ok = true;
    if U.factor == 1 && isempty(U.perTime) && any(strcmp(base, {'mm'}))
        U.status = 'native'; U.note = 'mm';
    elseif isempty(U.perTime)
        U.status = 'convert';
        if strcmp(U.kind, 'areal_mass')
            U.note = sprintf('%s = mm of water (x1)', raw);
        else
            U.note = sprintf('%s to mm (x%g)', raw, U.factor);
        end
    else
        U.status = 'convert';
        U.note = sprintf('%s to mm/month (x%g x %ss in each month)', raw, U.factor, U.perTime);
    end
    return;
end
if any(strcmp(u, {'k', 'kelvin', 'degc', 'deg c', 'c', 'celsius', 'degrees_celsius', 'degree_celsius', 'degrees c', 'f'}))
    U.kind = 'temperature'; U.target = raw;
    if any(strcmp(q, {'', 'temperature'}))
        U.status = 'not water'; U.ok = true; U.note = sprintf('temperature (%s), not converted', raw);
    else
        U.status = 'incompatible'; U.note = sprintf('"%s" is a temperature unit, not a water quantity', raw);
    end
    return;
end
if any(strcmp(u, {'1', '-', 'dimensionless', 'fraction', '%', 'percent', 'binary', 'm3 m-3', 'm3/m3'}))
    U.kind = 'dimensionless'; U.target = raw;
    U.status = 'incompatible';
    U.note = sprintf('"%s" is dimensionless (or volumetric); it cannot be converted to mm without a layer depth', raw);
    if isempty(q), U.status = 'not water'; U.ok = true; U.note = sprintf('%s, not converted', raw); end
    return;
end
U.kind = 'unknown'; U.status = 'unknown';
U.note = sprintf('units "%s" not recognised; units must be confirmed', raw);
end
