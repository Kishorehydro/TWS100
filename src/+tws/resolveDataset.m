function p = resolveDataset(entry, override)
%RESOLVEDATASET Full path of a registry entry's file ("" when missing).
%   ENTRY is an element of tws.registry().datasets/.boundaries/.wells.
if nargin < 2, override = ""; end
f = char(string(entry.file));
if isempty(f)
    p = "";
    return;
end
if isfile(f)                       % absolute path in a user entry
    p = string(f);
    return;
end
pats = entry.patterns;
if isempty(pats), pats = {}; end
p = tws.findDataFile(f, cellstr(pats), override);
end
