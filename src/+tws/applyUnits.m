function [data, U] = applyUnits(data, units, quantity, time)
%APPLYUNITS Convert DATA [points x months] to mm (or mm/month) using its units.
%   [DATA, U] = tws.applyUnits(DATA, UNITS, QUANTITY, TIME)
%   U is the tws.unitInfo result. Data are changed only when U.ok and a
%   conversion is defined; otherwise DATA is returned unchanged and U.status
%   says why ('missing', 'unknown', 'incompatible', 'not water').
%   For rates (per day or per second) TIME (datetime, one per column) gives
%   the length of each month.
U = tws.unitInfo(units, quantity);
if ~U.ok || strcmp(U.status, 'not water')
    return;
end
switch U.perTime
    case ''
        if U.factor ~= 1, data = data * U.factor; end
    case {'day', 'second'}
        if nargin < 4 || isempty(time) || numel(time) ~= size(data, 2)
            U.ok = false; U.status = 'incompatible';
            U.note = sprintf('%s: a rate needs the month of each value to be converted', U.input);
            return;
        end
        nd = eomday(year(time(:)'), month(time(:)'));
        if strcmp(U.perTime, 'second'), nd = nd * 86400; end
        data = data .* (U.factor * nd);
end
end
