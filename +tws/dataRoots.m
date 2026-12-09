function roots = dataRoots(override)
%DATAROOTS Folders searched for TWS100 input data, in order of preference.
%   The +tws folder sits in GUI\, so GUI\Data\Data and GUI\Data are found
%   wherever MATLAB's current folder is. OVERRIDE (optional) is searched first.
if nargin < 1 || isempty(override)
    override = "";
end
pkgDir = fileparts(mfilename('fullpath'));
guiDir = fileparts(pkgDir);
here = pwd;
roots = {fullfile(guiDir, 'Data', 'Data'), fullfile(guiDir, 'Data'), ...
    fullfile(here, 'Data', 'Data'), fullfile(here, 'Data'), here, guiDir};
if strlength(string(override)) > 0 && isfolder(override)
    roots = [{char(override), fullfile(char(override), 'Data')}, roots];
end
[~, ia] = unique(roots, 'stable');
roots = roots(sort(ia));
roots = roots(cellfun(@isfolder, roots));
end
