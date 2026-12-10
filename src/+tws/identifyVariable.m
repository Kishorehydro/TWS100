function [name, conf, C] = identifyVariable(M, quantity)
%IDENTIFYVARIABLE Find the variable that holds QUANTITY, from the file metadata.
%   [NAME, CONF, C] = tws.identifyVariable(M, QUANTITY)
%   M is the struct from tws.ncInspect (or a file name). QUANTITY is one of
%   'tws', 'precipitation', 'temperature', 'soil_moisture', 'swe', 'runoff',
%   'evapotranspiration'.
%   Each gridded variable (one with latitude and longitude dimensions) is
%   scored on its standard_name, its name, its long_name/description and on
%   whether its units fit the quantity (tws.unitInfo). Names that mark
%   uncertainty, percentiles, masks, climatologies or detrended versions
%   score negatively.
%   CONF is 'high' (clear winner), 'medium' or 'low'. With 'low' the
%   caller should show C to the user and ask, not pick NAME silently.
%   C is a table of candidates sorted by Score: Name, LongName, Units,
%   StandardName, Dimensions, Score, Reason.
if ischar(M) || isstring(M)
    M = tws.ncInspect(M);
end
q = lower(char(string(quantity)));
P = patterns(q);
V = M.vars;
cand = startsWith(V.Role, ["data", "field"]);
if ~any(cand)
    cand = ~ismember(V.Role, ["latitude", "longitude", "time", "bounds", "auxiliary", "coordinate"]);
end
V = V(cand, :);
n = height(V);
Score = zeros(n, 1);
Reason = strings(n, 1);
for k = 1:n
    s = 0; r = strings(0);
    nm = lower(V.Name(k)); ln = lower(V.LongName(k) + " " + V.Description(k)); sn = lower(V.StandardName(k));
    if sn ~= "" && any(sn == P.std)
        s = s + 6; r(end+1) = "standard_name " + V.StandardName(k); %#ok<AGROW>
    end
    if ~isempty(regexp(char(nm), P.name, 'once'))
        s = s + 3; r(end+1) = "name"; %#ok<AGROW>
    end
    if ~isempty(regexp(char(ln), P.text, 'once'))
        s = s + 2; r(end+1) = "long_name"; %#ok<AGROW>
    end
    if ~isempty(regexp(char(nm + " " + ln), P.neg, 'once'))
        s = s - 5; r(end+1) = "looks like an uncertainty/percentile/mask/derived field"; %#ok<AGROW>
    end
    U = tws.unitInfo(V.Units(k), q);
    if U.ok && ~strcmp(U.status, 'not water') || (strcmp(q, 'temperature') && strcmp(U.kind, 'temperature'))
        s = s + 2; r(end+1) = "units fit (" + V.Units(k) + ")"; %#ok<AGROW>
    elseif strcmp(U.status, 'incompatible')
        s = s - 3; r(end+1) = "units do not fit (" + V.Units(k) + ")"; %#ok<AGROW>
    elseif strcmp(U.status, 'missing')
        r(end+1) = "no units"; %#ok<AGROW>
    end
    if startsWith(V.Role(k), "data")
        s = s + 1;
    end
    Score(k) = s;
    Reason(k) = strjoin(r, "; ");
end
C = table(V.Name, V.LongName, V.Units, V.StandardName, V.Dimensions, Score, Reason, ...
    'VariableNames', {'Name', 'LongName', 'Units', 'StandardName', 'Dimensions', 'Score', 'Reason'});
C = sortrows(C, 'Score', 'descend');
name = ''; conf = 'low';
if height(C) == 0
    return;
end
best = C.Score(1);
second = -Inf;
if height(C) > 1, second = C.Score(2); end
name = char(C.Name(1));
if best >= 5 && best - second >= 2
    conf = 'high';
elseif best >= 3 && best - second >= 1
    conf = 'medium';
elseif height(C) == 1 && best >= 1
    conf = 'medium';
else
    conf = 'low';
end
end

function P = patterns(q)
neg = '(uncert|error|\<err|std|sigma|p0?5\>|p95|percentile|ci_|_ci\>|margin|lower|upper|seasonal|climatolog|detrend|deseason|mask|scale_factor|gain|\<gad\>|mascon_id|count|flag|bnds|bounds|quality|correction_coeff)';
switch q
    case 'tws'
        P.std = ["lwe_thickness", "land_water_amount", "water_storage", "lwe_thickness_of_water_storage"];
        P.name = '(twsa?|lwe_thickness|ewt|ewh|tws_|_tws|storage|rec_ensemble_mean|ensemble_mean|twsa_rec|grace)';
        P.text = '(terrestrial water storage|water storage|equivalent water (thickness|height)|liquid water equivalent|tws)';
    case 'precipitation'
        P.std = ["precipitation_amount", "precipitation_flux", "lwe_precipitation_rate", ...
            "lwe_thickness_of_precipitation_amount", "thickness_of_rainfall_amount", "rainfall_amount", "rainfall_flux"];
        P.name = '(precip|rain|^tp\>|^tp_|^pr\>|^pre\>|^prcp|rainf)';
        P.text = '(precipitation|rainfall)';
    case 'temperature'
        P.std = ["air_temperature", "surface_air_temperature"];
        P.name = '(tair|^t2m|^tas\>|^tmp|temp|^tmean)';
        P.text = '(air temperature|near.?surface temperature|2 ?m temperature)';
        neg = strrep(neg, '|seasonal|climatolog', '|soil|skin|surf');
    case 'soil_moisture'
        P.std = ["mass_content_of_water_in_soil_layer", "mass_content_of_water_in_soil", "moisture_content_of_soil_layer"];
        P.name = '(soilmoi|soilmoist|^sm\>|^sm_|swvl|mrso)';
        P.text = '(soil moisture|soil water)';
    case 'swe'
        P.std = ["surface_snow_amount", "lwe_thickness_of_surface_snow_amount"];
        P.name = '(swe|snow_?water|^sd\>|snowpack)';
        P.text = '(snow water equivalent|snow depth water equivalent)';
    case 'runoff'
        P.std = ["surface_runoff_amount", "surface_runoff_flux", "runoff_amount", "runoff_flux"];
        P.name = '(^qs|runoff|^ro\>|^sro)';
        P.text = '(runoff)';
    case 'evapotranspiration'
        P.std = ["water_evapotranspiration_flux", "water_evaporation_flux", "water_evapotranspiration_amount"];
        P.name = '(evap|^et\>|^e\>|^aet)';
        P.text = '(evapotranspiration|evaporation)';
    otherwise
        P.std = strings(0);
        P.name = '(?!)';
        P.text = '(?!)';
end
P.neg = neg;
end
