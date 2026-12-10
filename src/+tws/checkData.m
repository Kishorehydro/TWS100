function T = checkData(override, doPrint)
%CHECKDATA Which TWS100 input files are present, and where.
%   T = tws.checkData() returns a table with one row per registry entry
%   (datasets, boundary layers, well files): kind, id, label, group,
%   status (found / MISSING), size in MB and the resolved path.
%   tws.checkData(folder) checks another data folder. With no output
%   argument the table is printed together with the folders searched.
if nargin < 1, override = ""; end
if nargin < 2, doPrint = nargout == 0; end
R = tws.registry();
kind = {}; id = {}; label = {}; grp = {}; status = {}; mb = []; p = {}; used = {};
lists = {'datasets', 'boundaries', 'wells'};
for L = 1:3
    E = R.(lists{L});
    for k = 1:numel(E)
        e = E(k);
        f = tws.resolveDataset(e, override);
        kind{end+1, 1} = lists{L}(1:end-1); %#ok<AGROW>
        id{end+1, 1} = e.id; %#ok<AGROW>
        label{end+1, 1} = e.label; %#ok<AGROW>
        if isfield(e, 'group'), g = e.group; elseif isfield(e, 'type'), g = e.type; else, g = 'wells'; end
        grp{end+1, 1} = g; %#ok<AGROW>
        if isfield(e, 'load'), u = e.load || strcmp(g, 'gldas'); else, u = true; end
        used{end+1, 1} = char(string(tf(u))); %#ok<AGROW>
        if f == ""
            status{end+1, 1} = 'MISSING'; %#ok<AGROW>
            mb(end+1, 1) = NaN; %#ok<AGROW>
            p{end+1, 1} = e.file; %#ok<AGROW>
        else
            status{end+1, 1} = 'found'; %#ok<AGROW>
            d = dir(f);
            mb(end+1, 1) = round(d.bytes / 2^20, 1); %#ok<AGROW>
            p{end+1, 1} = char(f); %#ok<AGROW>
        end
    end
end
T = table(kind, id, label, grp, used, status, mb, p, 'VariableNames', ...
    {'Kind', 'Id', 'Label', 'Group', 'ReadByApp', 'Status', 'SizeMB', 'Path'});
if doPrint
    fprintf('TWS100 data check\nFolders searched, in order:\n');
    r = tws.dataRoots(override);
    fprintf('  %s\n', r{:});
    disp(T(:, {'Kind', 'Id', 'Group', 'ReadByApp', 'Status', 'SizeMB', 'Path'}));
    nm = nnz(strcmp(T.Status, 'MISSING') & strcmp(T.ReadByApp, 'yes'));
    fprintf('%d of %d entries found; %d files read by the app are missing.\n', ...
        nnz(strcmp(T.Status, 'found')), height(T), nm);
end
end

function s = tf(b)
if b, s = 'yes'; else, s = 'no'; end
end
