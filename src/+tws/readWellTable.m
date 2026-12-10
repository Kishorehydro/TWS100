function T = readWellTable(file, filterCol)
%READWELLTABLE Read a CGWB well table once per MATLAB session.
%   The national table (about 29,000 wells) takes long to read, so the
%   table is cached by file name and modification time. FILTERCOL
%   (optional) keeps only rows where that column is true/1, e.g.
%   'flag_retained' in the Godavari QC table.
persistent cacheKey cacheT
if nargin < 2, filterCol = ''; end
file = char(file);
d = dir(file);
if isempty(d)
    error('tws:cgwbMissing', 'Well file not found: %s', file);
end
key = sprintf('%s|%f', file, d.datenum);
if ~strcmp(cacheKey, key)
    cacheT = readtable(file, 'VariableNamingRule', 'preserve');
    cacheKey = key;
end
T = cacheT;
filterCol = char(string(filterCol));
if ~isempty(filterCol)
    c = find(strcmpi(T.Properties.VariableNames, filterCol), 1);
    if isempty(c)
        warning('tws:cgwbFilter', 'Column %s not found in %s; all rows used.', filterCol, file);
    else
        v = T{:, c};
        if iscell(v) || isstring(v)
            v = ismember(lower(string(v)), ["1", "true", "yes", "y"]);
        end
        T = T(double(v) == 1, :);
    end
end
end
