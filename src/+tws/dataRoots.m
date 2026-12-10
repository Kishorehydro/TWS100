function roots = dataRoots(override)
%DATAROOTS Folders searched for TWS100 input data, in order of preference.
%   A data folder that has been set is used on its own. The first of these
%   that exists is taken:
%   1. OVERRIDE (the folder chosen in the app, or passed by a script)
%   2. environment variable TWS100_DATA
%   3. folder saved with tws.setDataRoot (MATLAB preference TWS100/DataRoot)
%   The chosen folder is searched together with its Data/ and data/
%   subfolders, so both the Zenodo layout (data/GRACE/...) and the original
%   layout (Data/Data/GRACE/...) work. Other folders are not searched, so a
%   file missing from the chosen folder is reported as missing rather than
%   taken from somewhere else.
%   If none is set, the search uses <project>/data and <project>/Data (each
%   also with a nested Data/ subfolder), then the current folder and its
%   data/Data subfolders. Only existing folders are returned.
if nargin < 1 || isempty(override)
    override = "";
end
root = tws.projectRoot();
here = pwd;
user = {};
cand = {char(string(override)), getenv('TWS100_DATA')};
if ispref('TWS100', 'DataRoot')
    cand{end+1} = char(string(getpref('TWS100', 'DataRoot')));
end
for k = 1:numel(cand)
    c = strtrim(cand{k});
    if ~isempty(c) && isfolder(c)
        user = {c, fullfile(c, 'Data'), fullfile(c, 'data')};
        break;
    end
end
if ~isempty(user)
    local = {};
else
    local = {fullfile(root, 'data'), fullfile(root, 'data', 'Data'), ...
        fullfile(root, 'Data', 'Data'), fullfile(root, 'Data'), ...
        fullfile(here, 'data'), fullfile(here, 'Data', 'Data'), fullfile(here, 'Data'), here, root};
end
roots = [user, local];
roots = roots(cellfun(@(p) ~isempty(p) && isfolder(p), roots));
% unique, case-insensitive on Windows, keeping the order
key = roots;
if ispc
    key = lower(key);
end
key = regexprep(key, '[\\/]+$', '');
[~, ia] = unique(key, 'stable');
roots = roots(sort(ia));
end
