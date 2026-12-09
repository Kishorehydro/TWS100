function make_basin_subsets(srcRoot, outRoot, bbox, tag)
%MAKE_BASIN_SUBSETS Cut basin subsets of the full TWS100 input files.
%   make_basin_subsets(SRCROOT, OUTROOT) reads every NetCDF input that
%   tws.dataPaths finds under SRCROOT (the folder with the full, global
%   files), keeps only the grid cells inside BBOX, and writes the result
%   under OUTROOT with the same sub-folders and "_<TAG>" added to the file
%   name. The app finds these files through the wildcard patterns in
%   +tws/dataPaths.m, so OUTROOT can be the repository's Data folder.
%
%   BBOX = [lonMin lonMax latMin latMax] in degrees east/north
%   (default: Godavari Basin with a margin, [73 84 16 23.5]).
%   TAG  = text added to the file names (default 'Godavari').
%
%   Raw values are copied without unpacking, together with all attributes
%   (scale_factor, add_offset, _FillValue, units), so the subsets read
%   exactly like the originals. Variables without lat/lon dimensions (time,
%   bounds) are copied whole; grids such as the JPL scale_factor are cut
%   like the data. For the large GLDAS files only the variables the app
%   uses are kept.
%
%   Example (run from the repository root):
%       make_basin_subsets('E:\Data\TWS100_full', fullfile(pwd, 'Data'))

if nargin < 3 || isempty(bbox), bbox = [73 84 16 23.5]; end
if nargin < 4 || isempty(tag), tag = 'Godavari'; end
srcRoot = char(srcRoot);
outRoot = char(outRoot);
repoRoot = fileparts(fileparts(mfilename('fullpath')));
addpath(repoRoot);                      % +tws package

gldasKeep = ['^(lat|lon|time|time_bnds|Tair_f_inst|SoilMoi.*|SWE_inst|Qs_acc|Qsb_acc|' ...
    'Rainf_f_tavg|Evap_tavg|Wind_f_inst|Qair_f_inst|LWdown_f_tavg|SWdown_f_tavg|Psurf_f_inst|CanopInt_inst)$'];
tops = {'GRACE', 'Precipitation', 'GLDAS_NOAH', 'GLDAS_CLSM', 'GLDAS_VIC_LSM', 'Reconstructed_TWSA'};

paths = tws.dataPaths(srcRoot);
keys = fieldnames(paths);
for k = 1:numel(keys)
    src = char(paths.(keys{k}));
    if isempty(src) || ~endsWith(lower(src), '.nc')
        continue;
    end
    if startsWith(src, outRoot, 'IgnoreCase', true) || contains(src, ['_' tag], 'IgnoreCase', true)
        fprintf('%-18s skipped (already a subset): %s\n', keys{k}, src);
        continue;
    end
    rel = '';
    parts = strsplit(src, filesep);
    for t = 1:numel(tops)
        i = find(strcmpi(parts, tops{t}), 1, 'last');
        if ~isempty(i), rel = fullfile(parts{i:end-1}); break; end
    end
    if isempty(rel)
        fprintf('%-18s skipped (unknown folder): %s\n', keys{k}, src);
        continue;
    end
    [~, name] = fileparts(src);
    out = fullfile(outRoot, rel, [name '_' tag '.nc']);
    keep = '';
    if startsWith(rel, 'GLDAS'), keep = gldasKeep; end
    tic;
    try
        subsetFile(src, out, bbox, keep);
        d = dir(out);
        fprintf('%-18s %6.1f MB  %5.0f s  %s\n', keys{k}, d.bytes / 1e6, toc, out);
    catch ME
        fprintf(2, '%-18s FAILED: %s\n', keys{k}, ME.message);
        if isfile(out), delete(out); end
    end
end
end

function subsetFile(src, out, bbox, keep)
fi = ncinfo(src);
names = {fi.Variables.Name};
latV = pickName(names, {'lat', 'latitude', 'LAT', 'LATITUDE', 'Latitude'});
lonV = pickName(names, {'lon', 'longitude', 'LON', 'LONGITUDE', 'Longitude'});
if isempty(latV) || isempty(lonV)
    error('No latitude/longitude variable in %s', src);
end
lat = double(ncread(src, latV)); lat = lat(:);
lon = double(ncread(src, lonV)); lon = lon(:);
lo1 = bbox(1); lo2 = bbox(2);
if any(lon > 180), lo1 = mod(lo1, 360); lo2 = mod(lo2, 360); end
li = find(lat >= bbox(3) & lat <= bbox(4));
oi = find(lon >= lo1 & lon <= lo2);
if isempty(li) || isempty(oi)
    error('The box does not overlap the grid of %s', src);
end
latDim = ncinfo(src, latV).Dimensions(1).Name;
lonDim = ncinfo(src, lonV).Dimensions(1).Name;
win.(matlab.lang.makeValidName(latDim)) = [min(li) max(li) - min(li) + 1];
win.(matlab.lang.makeValidName(lonDim)) = [min(oi) max(oi) - min(oi) + 1];

outDir = fileparts(out);
if ~isfolder(outDir), mkdir(outDir); end
if isfile(out), delete(out); end

for v = 1:numel(fi.Variables)
    V = fi.Variables(v);
    if ~isempty(keep) && isempty(regexp(V.Name, keep, 'once'))
        continue;
    end
    if any(strcmp(V.Datatype, {'char', 'string'}))
        continue;
    end
    nd = numel(V.Dimensions);
    start = ones(1, nd); count = [V.Dimensions.Length];
    dimSpec = cell(1, 2 * nd);
    for d = 1:nd
        dn = V.Dimensions(d).Name;
        f = matlab.lang.makeValidName(dn);
        if isfield(win, f)
            start(d) = win.(f)(1); count(d) = win.(f)(2);
        end
        dimSpec{2 * d - 1} = dn; dimSpec{2 * d} = count(d);
    end
    attNames = {};
    if ~isempty(V.Attributes), attNames = {V.Attributes.Name}; end
    args = {'Datatype', V.Datatype};
    if ~isfile(out), args = [args, {'Format', 'netcdf4'}]; end %#ok<AGROW>
    if nd > 0
        args = [{'Dimensions', dimSpec}, args, {'DeflateLevel', 4}]; %#ok<AGROW>
    end
    fv = find(strcmp(attNames, '_FillValue'), 1);
    if ~isempty(fv), args = [args, {'FillValue', V.Attributes(fv).Value}]; end %#ok<AGROW>
    nccreate(out, V.Name, args{:});

    % Raw read and write, so packed values stay packed.
    ncS = netcdf.open(src, 'NOWRITE');
    vid = netcdf.inqVarID(ncS, V.Name);
    if nd > 0
        raw = netcdf.getVar(ncS, vid, start - 1, count);
    else
        raw = netcdf.getVar(ncS, vid);
    end
    netcdf.close(ncS);
    ncO = netcdf.open(out, 'WRITE');
    netcdf.putVar(ncO, netcdf.inqVarID(ncO, V.Name), raw);
    netcdf.close(ncO);

    for a = 1:numel(attNames)
        if ~strcmp(attNames{a}, '_FillValue')
            ncwriteatt(out, V.Name, attNames{a}, V.Attributes(a).Value);
        end
    end
end
for a = 1:numel(fi.Attributes)
    ncwriteatt(out, '/', fi.Attributes(a).Name, fi.Attributes(a).Value);
end
ncwriteatt(out, '/', 'tws100_subset', sprintf('Subset of %s to lon %g..%g, lat %g..%g (%s)', ...
    regexprep(src, '.*[\\/]', ''), bbox(1), bbox(2), bbox(3), bbox(4), char(datetime('today'))));
end

function n = pickName(names, cands)
n = '';
for c = 1:numel(cands)
    hit = find(strcmpi(names, cands{c}), 1);
    if ~isempty(hit), n = names{hit}; return; end
end
end
