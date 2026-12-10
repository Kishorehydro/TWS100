function R = make_gldas_subset(src, dst, keep)
%MAKE_GLDAS_SUBSET Copy the GLDAS variables that TWS100 reads into a smaller NetCDF file.
%   R = make_gldas_subset(SRC, DST) writes DST with the coordinate variables
%   (time, time_bnds, lat, lon) and the variables TWS100 reads: Rainf_f_tavg,
%   Evap_tavg, all soil moisture layers (SoilMoi*, SoilMoist*), SWE_inst,
%   Qs_acc, Tair_f_inst, Wind_f_inst, Qair_f_inst, LWdown_f_tavg,
%   SWdown_f_tavg. KEEP (cellstr) replaces that list.
%   Values are copied as stored (raw netcdf.getVar/putVar, no scaling or fill
%   conversion) with the same type, dimensions, attributes, fill value, chunk
%   sizes, deflate level and shuffle. Every copied variable is then read back
%   and compared with the source byte by byte (R.identical, R.checks).
if nargin < 3 || isempty(keep)
    keep = {'Rainf_f_tavg', 'Evap_tavg', 'SWE_inst', 'Qs_acc', 'Tair_f_inst', 'Wind_f_inst', ...
        'Qair_f_inst', 'LWdown_f_tavg', 'SWdown_f_tavg'};
end
src = char(src); dst = char(dst);
assert(isfile(src), 'Source not found: %s', src);
assert(~isfile(dst), 'Target exists, not overwritten: %s', dst);
fi = ncinfo(src);
names = {fi.Variables.Name};
isSM = startsWith(names, 'SoilMoi', 'IgnoreCase', true);
coord = ismember(lower(names), {'time', 'time_bnds', 'time_bounds', 'lat', 'lon', 'latitude', 'longitude'});
sel = coord | isSM | ismember(names, keep);
R = struct('src', src, 'dst', dst, 'kept', {names(sel)}, 'dropped', {names(~sel)}, ...
    'srcMB', dir(src).bytes / 2^20, 'dstMB', NaN, 'identical', false, 'checks', table());
fprintf('%s: keeping %d of %d variables\n', src, nnz(sel), numel(names));
s = netcdf.open(src, 'NOWRITE');
cs = onCleanup(@() netcdf.close(s));
d = netcdf.create(dst, bitor(netcdf.getConstant('NETCDF4'), netcdf.getConstant('NOCLOBBER')));
[nd, ~, nga, unlimId] = netcdf.inq(s);
dimMap = zeros(1, nd);
for k = 0:nd-1
    [dn, dl] = netcdf.inqDim(s, k);
    if k == unlimId
        dimMap(k+1) = netcdf.defDim(d, dn, netcdf.getConstant('NC_UNLIMITED'));
    else
        dimMap(k+1) = netcdf.defDim(d, dn, dl);
    end
end
G = netcdf.getConstant('NC_GLOBAL');
for k = 0:nga-1
    an = netcdf.inqAttName(s, G, k);
    netcdf.copyAtt(s, G, an, d, G);
end
hist = sprintf('%s: TWS100 make_gldas_subset copied %d of %d variables from %s without changing values.', ...
    char(datetime('now', 'Format', 'yyyy-MM-dd')), nnz(sel), numel(names), fname(src));
try
    old = netcdf.getAtt(s, G, 'history');
    hist = sprintf('%s\n%s', hist, old);
catch
end
netcdf.putAtt(d, G, 'history', hist);
netcdf.putAtt(d, G, 'TWS100_source_file', fname(src));
vs = find(sel) - 1;
vd = zeros(size(vs));
for i = 1:numel(vs)
    v = vs(i);
    [vn, xt, dids, na] = netcdf.inqVar(s, v);
    vd(i) = netcdf.defVar(d, vn, xt, dimMap(dids + 1));
    hasFill = false;
    for a = 0:na-1
        an = netcdf.inqAttName(s, v, a);
        if strcmp(an, '_FillValue')
            hasFill = true;
        else
            netcdf.copyAtt(s, v, an, d, vd(i));
        end
    end
    if hasFill
        netcdf.defVarFill(d, vd(i), false, netcdf.getAtt(s, v, '_FillValue'));
    end
    if ~isempty(dids)
        [storage, chunk] = netcdf.inqVarChunking(s, v);
        if strcmp(storage, 'CHUNKED')
            netcdf.defVarChunking(d, vd(i), 'CHUNKED', chunk);
        end
        [shuf, defl, lvl] = netcdf.inqVarDeflate(s, v);
        if defl
            netcdf.defVarDeflate(d, vd(i), shuf, true, lvl);
        end
    end
end
netcdf.endDef(d);
for i = 1:numel(vs)
    v = vs(i);
    [vn, ~, dids] = netcdf.inqVar(s, v);
    len = arrayfun(@(x) dimLen(s, x), dids);
    if isempty(len)
        netcdf.putVar(d, vd(i), netcdf.getVar(s, v));
        continue;
    end
    step = blockLen(s, v, len);
    for t0 = 0:step:len(end)-1
        n = min(step, len(end) - t0);
        st = zeros(1, numel(len)); st(end) = t0;
        ct = len; ct(end) = n;
        netcdf.putVar(d, vd(i), st, ct, netcdf.getVar(s, v, st, ct));
    end
    fprintf('  copied %s\n', vn);
end
netcdf.close(d);
R.dstMB = dir(dst).bytes / 2^20;
d = netcdf.open(dst, 'NOWRITE');
cd2 = onCleanup(@() netcdf.close(d));
Var = strings(numel(vs), 1); Equal = false(numel(vs), 1); NValues = zeros(numel(vs), 1);
for i = 1:numel(vs)
    v = vs(i);
    [vn, ~, dids] = netcdf.inqVar(s, v);
    Var(i) = vn;
    w = netcdf.inqVarID(d, vn);
    len = arrayfun(@(x) dimLen(s, x), dids);
    ok = true; nv = 0;
    if isempty(len)
        ok = isequal(netcdf.getVar(s, v), netcdf.getVar(d, w)); nv = 1;
    else
        step = blockLen(s, v, len);
        for t0 = 0:step:len(end)-1
            n = min(step, len(end) - t0);
            st = zeros(1, numel(len)); st(end) = t0;
            ct = len; ct(end) = n;
            a = netcdf.getVar(s, v, st, ct); b = netcdf.getVar(d, w, st, ct);
            ok = ok && isequal(class(a), class(b)) && isequal(size(a), size(b)) && ...
                isequal(typecast(a(:), 'uint8'), typecast(b(:), 'uint8'));
            nv = nv + numel(a);
            if ~ok, break; end
        end
    end
    Equal(i) = ok; NValues(i) = nv;
    fprintf('  verified %s: %d\n', vn, ok);
end
R.checks = table(Var, Equal, NValues);
R.identical = all(Equal);
fprintf('%s: %.0f MB -> %.0f MB, all variables identical: %d\n', dst, R.srcMB, R.dstMB, R.identical);
end

function n = dimLen(ncid, dimid)
[~, n] = netcdf.inqDim(ncid, dimid);
end

function step = blockLen(s, v, len)
step = len(end);
try
    [storage, chunk] = netcdf.inqVarChunking(s, v);
    if strcmp(storage, 'CHUNKED'), step = chunk(end); end
catch
end
per = prod(len(1:end-1)) * 8;
while step > 1 && per * step > 600e6
    step = ceil(step / 2);
end
end

function n = fname(f)
[~, a, b] = fileparts(f);
n = [a b];
end
