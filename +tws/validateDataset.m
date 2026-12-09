function R = validateDataset(file, varname, required)
%VALIDATEDATASET Check that a file holds what TWS100 needs before loading it.
%   R = tws.validateDataset(FILE, VARNAME, REQUIRED)
%   REQUIRED (optional struct): .years = [y1 y2] period that must be covered,
%   .units = cellstr of acceptable unit strings.
%   R.ok, R.msg (one readable line), R.tStart, R.tEnd, R.vars.
if nargin < 3, required = struct(); end
R = struct('ok', false, 'msg', '', 'tStart', NaT, 'tEnd', NaT, 'vars', {{}}, 'units', '');
try
    if strlength(string(file)) == 0 || ~isfile(file)
        error('tws:fileNotFound', 'file not found (%s)', string(file));
    end
    fi = ncinfo(file);
    R.vars = {fi.Variables.Name};
    v = tws.resolveVarName(R.vars, varname);
    if isempty(v)
        error('tws:varNotFound', 'variable "%s" missing; file has: %s', varname, strjoin(R.vars, ', '));
    end
    tv = tws.resolveVarName(R.vars, 'time', {'valid_time', 'TIME', 'Time'});
    if isempty(tv)
        error('tws:timeNotFound', 'no time variable');
    end
    units = '';
    ti = ncinfo(file, tv);
    for k = 1:numel(ti.Attributes)
        if strcmpi(ti.Attributes(k).Name, 'units'), units = char(string(ti.Attributes(k).Value)); end
    end
    t = tws.parseTime(ncread(file, tv), units);
    R.tStart = min(t); R.tEnd = max(t);
    vi = ncinfo(file, v);
    for k = 1:numel(vi.Attributes)
        if strcmpi(vi.Attributes(k).Name, 'units'), R.units = char(string(vi.Attributes(k).Value)); end
    end
    if isfield(required, 'years') && ~isempty(required.years)
        if year(R.tStart) > required.years(1) || year(R.tEnd) < required.years(end)
            error('tws:coverage', 'covers %s-%s, needs %d-%d', string(R.tStart, 'yyyy-MM'), ...
                string(R.tEnd, 'yyyy-MM'), required.years(1), required.years(end));
        end
    end
    if isfield(required, 'units') && ~isempty(required.units) && ~any(strcmpi(R.units, required.units))
        error('tws:units', 'units "%s" not in {%s}', R.units, strjoin(required.units, ', '));
    end
    R.ok = true;
    R.msg = sprintf('OK: %s, %s to %s', v, string(R.tStart, 'MMM yyyy'), string(R.tEnd, 'MMM yyyy'));
catch ME
    R.msg = ME.message;
end
end
