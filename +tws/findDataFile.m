function p = findDataFile(relPath, patterns, override)
%FINDDATAFILE First existing file for RELPATH under any data root.
%   If the exact name is missing, wildcard PATTERNS (cellstr, may contain
%   sub-folders) are tried and the newest match is returned. Returns ""
%   when nothing is found.
if nargin < 2, patterns = {}; end
if nargin < 3, override = ""; end
relPath = char(relPath);
[relDir, fname, fext] = fileparts(relPath);
roots = tws.dataRoots(override);
p = "";
for r = 1:numel(roots)
    cands = {fullfile(roots{r}, relPath), fullfile(roots{r}, [fname fext])};
    for c = 1:numel(cands)
        if isfile(cands{c})
            p = string(cands{c});
            return;
        end
    end
end
for r = 1:numel(roots)
    for k = 1:numel(patterns)
        for base = {roots{r}, fullfile(roots{r}, relDir)}
            hits = dir(fullfile(base{1}, patterns{k}));
            hits = hits(~[hits.isdir]);
            if ~isempty(hits)
                [~, newest] = max([hits.datenum]);
                p = string(fullfile(hits(newest).folder, hits(newest).name));
                return;
            end
        end
    end
end
end
