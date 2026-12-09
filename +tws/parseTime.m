function time = parseTime(rawTime, timeUnits)
%PARSETIME Decode CF time ("<unit> since yyyy-mm-dd[ hh:mm[:ss]]").
rawTime = double(rawTime(:));
tok = regexp(timeUnits, ...
    'since\s*(\d{1,4})-(\d{1,2})-(\d{1,2})(?:[T\s]+(\d{1,2}):(\d{1,2})(?::(\d{1,2}(?:\.\d*)?))?)?', ...
    'tokens', 'once');
if isempty(tok)
    error('tws:timeUnits', 'Cannot read the reference date in time units "%s".', timeUnits);
end
v = zeros(1, 6);
for k = 1:min(6, numel(tok))
    if ~isempty(tok{k}), v(k) = str2double(tok{k}); end
end
base = datetime(v(1), v(2), v(3), v(4), v(5), v(6));
u = lower(strtrim(extractBefore(lower(timeUnits), 'since')));
if startsWith(u, 'day')
    time = base + days(rawTime);
elseif startsWith(u, 'hour')
    time = base + hours(rawTime);
elseif startsWith(u, 'min')
    time = base + minutes(rawTime);
elseif startsWith(u, 'sec')
    time = base + seconds(rawTime);
elseif startsWith(u, 'month')
    w = floor(rawTime);
    time = base + calmonths(w) + days((rawTime - w) * 30.4375);
elseif startsWith(u, 'year')
    w = floor(rawTime);
    time = base + calyears(w) + days((rawTime - w) * 365.25);
else
    error('tws:timeUnits', 'Unsupported time step in "%s".', timeUnits);
end
end
