function R = registry(reload)
%REGISTRY Dataset, boundary and well-file definitions of TWS100.
%   R = tws.registry() reads <project>/config/datasets.json and, when it
%   exists, config/user_datasets.json in tws.userRoot() (the project folder
%   in MATLAB), and returns a struct with
%   fields datasets, boundaries and wells (struct arrays with the same
%   fields in every element). The result is cached until a file changes;
%   tws.registry(true) forces a re-read.
persistent cache stamp
if nargin < 1, reload = false; end
cfg = fullfile(tws.projectRoot(), 'config');
files = {fullfile(cfg, 'datasets.json'), fullfile(tws.userRoot(), 'config', 'user_datasets.json')};
s = '';
for k = 1:numel(files)
    if isfile(files{k})
        f = dir(files{k});
        s = [s, sprintf('%s|%f;', files{k}, f.datenum)]; %#ok<AGROW>
    end
end
if ~reload && ~isempty(cache) && strcmp(stamp, s)
    R = cache;
    return;
end
if ~isfile(files{1})
    error('tws:noRegistry', ['The dataset list config/datasets.json was not found next to TWS100.mlapp ' ...
        '(looked in %s). Download the full TWS100 repository, not the .mlapp alone.'], cfg);
end
R = readOne(files{1});
if isfile(files{2})
    try
        U = readOne(files{2});
        for f = {'datasets', 'boundaries', 'wells'}
            for j = 1:numel(U.(f{1}))
                u = U.(f{1})(j);
                u.user = true;
                i = find(strcmp({R.(f{1}).id}, u.id), 1);
                if isempty(i)
                    R.(f{1}) = mergeStruct(R.(f{1}), u);
                else
                    R.(f{1}) = mergeStruct(R.(f{1}), u, i);
                end
            end
        end
    catch ME
        warning('tws:userRegistry', 'config/user_datasets.json was ignored: %s', ME.message);
    end
end
cache = R;
stamp = s;
end

function R = readOne(file)
txt = fileread(file);
J = jsondecode(txt);
R = struct();
defs.datasets = struct('id', '', 'label', '', 'group', '', 'node', '', 'prop', '', 'file', '', ...
    'patterns', {{}}, 'var', '', 'lat', 'lat', 'lon', 'lon', 'time', 'time', 'units', '', 'unitsOverride', '', ...
    'applyGain', false, 'load', true, 'period', '', 'resolution', '', 'reference', '', ...
    'source', '', 'doi', '', 'license', '', 'redistribution', '', 'zenodoRecord', '', 'note', '', 'quantity', '', 'user', false);
defs.boundaries = struct('id', '', 'label', '', 'type', 'Region', 'file', '', 'field', '', ...
    'default', false, 'patterns', {{}}, 'reference', '', 'redistribution', '', 'user', false);
defs.wells = struct('id', '', 'label', '', 'file', '', 'patterns', {{}}, 'filter', '', ...
    'default', false, 'reference', '', 'redistribution', '', 'user', false);
for f = {'datasets', 'boundaries', 'wells'}
    name = f{1};
    out = repmat(defs.(name), 0, 1);
    if isfield(J, name) && ~isempty(J.(name))
        items = J.(name);
        if isstruct(items)
            items = num2cell(items);
        end
        for k = 1:numel(items)
            e = defs.(name);
            it = items{k};
            fn = fieldnames(it);
            for j = 1:numel(fn)
                if isfield(e, fn{j})
                    v = it.(fn{j});
                    if strcmp(fn{j}, 'patterns')
                        if ischar(v) || isstring(v), v = cellstr(v); end
                        if isempty(v), v = {}; end
                        v = v(:)';
                    end
                    e.(fn{j}) = v;
                end
            end
            if isempty(e.id)
                error('tws:registry', 'An entry in %s of %s has no id.', name, file);
            end
            out(end+1, 1) = e; %#ok<AGROW>
        end
    end
    R.(name) = out;
end
end

function A = mergeStruct(A, u, i)
% Both come from readOne, so they have the same fields.
if nargin < 3
    A(end+1, 1) = u;
else
    A(i) = u;
end
end
