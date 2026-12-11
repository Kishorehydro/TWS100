function addUserEntry(kind, e)
%ADDUSERENTRY Add or replace an entry in config/user_datasets.json.
%   tws.addUserEntry('datasets', E) with E a struct with the fields of
%   config/datasets.json (id, label, group, node, file, var, lat, lon,
%   time, units, ...). KIND is 'datasets', 'boundaries' or 'wells'. An
%   entry with the same id is replaced. The shipped datasets.json is never
%   changed, so updates of TWS100 keep your additions.
if ~any(strcmp(kind, {'datasets', 'boundaries', 'wells'}))
    error('tws:kind', 'KIND must be datasets, boundaries or wells.');
end
if ~isfield(e, 'id') || isempty(e.id)
    error('tws:id', 'The entry needs an id.');
end
d = fullfile(tws.userRoot(), 'config');
if ~isfolder(d)
    mkdir(d);
end
f = fullfile(d, 'user_datasets.json');
if isfile(f)
    J = jsondecode(fileread(f));
else
    J = struct('schema', 'tws100-datasets/1', 'description', ...
        'User additions. Same fields as datasets.json.', 'datasets', [], 'boundaries', [], 'wells', []);
end
list = {};
if isfield(J, kind) && ~isempty(J.(kind))
    list = J.(kind);
    if isstruct(list), list = num2cell(list); end
    list = list(:)';
end
ids = cellfun(@(x) x.id, list, 'UniformOutput', false);
i = find(strcmp(ids, e.id), 1);
if isempty(i)
    list{end+1} = e;
else
    list{i} = e;
end
J.(kind) = list;
for k = {'datasets', 'boundaries', 'wells'}
    if ~isfield(J, k{1}) || isempty(J.(k{1}))
        J.(k{1}) = {};
    end
end
txt = jsonencode(J, 'PrettyPrint', true);
fid = fopen(f, 'w');
if fid < 0
    error('tws:write', 'Cannot write %s.', f);
end
fprintf(fid, '%s', txt);
fclose(fid);
tws.registry(true);
end
