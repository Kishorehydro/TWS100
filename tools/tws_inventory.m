function n = tws_inventory(dataRoot, outFile)
%TWS_INVENTORY List every data file under the data folder with its structure.
%   tws_inventory() uses the first data folder found by tws.dataRoots and
%   writes documentation/data_inventory.txt in the project.
%   tws_inventory(DATAROOT, OUTFILE) uses the given folder and output file.
%   For NetCDF files it lists variables, dimensions, units, extent and time
%   span; for shapefiles the features and fields; for well tables the
%   columns and well extent. Returns the number of files listed.
if nargin < 1 || isempty(dataRoot)
    r = tws.dataRoots();
    assert(~isempty(r), 'TWS100:noData', 'No data folder found. Pass DATAROOT or run tws.setDataRoot.');
    dataRoot = r{1};
end
if nargin < 2 || isempty(outFile)
    outFile = fullfile(tws.projectRoot(), 'documentation', 'data_inventory.txt');
end
root = char(dataRoot);
outf = char(outFile);
fid = fopen(outf, 'w');
files = dir(fullfile(root, '**', '*.*'));
files = files(~[files.isdir]);
for k = 1:numel(files)
    f = fullfile(files(k).folder, files(k).name);
    rel = strrep(f, [root filesep], '');
    [~, ~, ext] = fileparts(f);
    try
        switch lower(ext)
            case '.nc'
                I = ncinfo(f);
                fprintf(fid, '\n== %s (%.1f MB)\n', rel, files(k).bytes / 2^20);
                for v = 1:numel(I.Variables)
                    V = I.Variables(v);
                    dims = strjoin(arrayfun(@(d) sprintf('%s=%d', d.Name, d.Length), V.Dimensions, 'UniformOutput', false), ',');
                    u = '';
                    for a = 1:numel(V.Attributes)
                        if strcmpi(V.Attributes(a).Name, 'units'), u = char(string(V.Attributes(a).Value)); end
                    end
                    fprintf(fid, '   %-28s [%s] %s\n', V.Name, dims, u);
                end
                names = {I.Variables.Name};
                la = names(ismember(lower(names), {'lat', 'latitude'}));
                lo = names(ismember(lower(names), {'lon', 'longitude'}));
                tn = names(ismember(lower(names), {'time', 'valid_time'}));
                if ~isempty(la) && ~isempty(lo)
                    y = ncread(f, la{1}); x = ncread(f, lo{1});
                    fprintf(fid, '   extent lon %.2f..%.2f lat %.2f..%.2f, step %.3f x %.3f, %d x %d\n', min(x), max(x), min(y), max(y), median(abs(diff(x(:)))), median(abs(diff(y(:)))), numel(x), numel(y));
                end
                if ~isempty(tn)
                    tu = ncreadatt(f, tn{1}, 'units');
                    t = tws.parseTime(ncread(f, tn{1}), tu);
                    fprintf(fid, '   time %s .. %s (%d steps)\n', string(min(t), 'yyyy-MM'), string(max(t), 'yyyy-MM'), numel(t));
                end
            case '.shp'
                S = shapeinfo(f);
                fprintf(fid, '\n== %s: %d features, %s, fields: %s\n', rel, S.NumFeatures, S.ShapeType, strjoin({S.Attributes.Name}, ', '));
                B = S.BoundingBox;
                fprintf(fid, '   bbox x %.2f..%.2f y %.2f..%.2f\n', B(1,1), B(2,1), B(1,2), B(2,2));
            case {'.xlsx', '.csv'}
                opts = detectImportOptions(f, 'VariableNamingRule', 'preserve');
                n = opts.VariableNames;
                T = readtable(f, opts);
                fprintf(fid, '\n== %s: %d rows, %d cols. first cols: %s ... last: %s\n', rel, height(T), numel(n), strjoin(n(1:min(12, end)), ', '), strjoin(n(max(1, end-3):end), ', '));
                lc = find(ismember(lower(n), {'lat', 'latitude', 'lat_dd'}), 1); oc = find(ismember(lower(n), {'lon', 'longitude', 'long', 'lon_dd'}), 1);
                if ~isempty(lc) && ~isempty(oc)
                    fprintf(fid, '   wells lon %.2f..%.2f lat %.2f..%.2f\n', min(T{:, oc}), max(T{:, oc}), min(T{:, lc}), max(T{:, lc}));
                end
            otherwise
                fprintf(fid, '\n-- %s (%.1f MB)\n', rel, files(k).bytes / 2^20);
        end
    catch ME
        fprintf(fid, '\n!! %s: %s\n', rel, ME.message);
    end
end
fclose(fid);
fprintf('INVENTORY DONE %d files\n', numel(files));
n = numel(files);
end
