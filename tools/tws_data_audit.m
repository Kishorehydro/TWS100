function [F, V] = tws_data_audit(dataRoot, outDir)
%TWS_DATA_AUDIT Inventory of every file under a data folder, with NetCDF storage details.
%   [F, V] = tws_data_audit(DATAROOT, OUTDIR) writes
%     OUTDIR/audit_files.csv      one row per file: path, size, type, MD5 of
%                                 files below 2 GB (else empty), NetCDF format,
%                                 number of variables, time range, grid step,
%                                 uncompressed size of the variables and the
%                                 resulting storage ratio
%     OUTDIR/audit_variables.csv  one row per NetCDF variable: datatype,
%                                 dimensions, units, long_name, fill value,
%                                 scale/offset, deflate level, shuffle,
%                                 chunking and role (tws.ncInspect)
%   Only metadata and coordinates are read, so it runs in minutes on tens of
%   GB. Default OUTDIR is <project>/documentation/audit.
if nargin < 2 || isempty(outDir)
    outDir = fullfile(tws.projectRoot(), 'documentation', 'audit');
end
if ~isfolder(outDir), mkdir(outDir); end
root = char(dataRoot);
L = dir(fullfile(root, '**', '*'));
L = L(~[L.isdir]);
n = numel(L);
Path = strings(n, 1); SizeMB = zeros(n, 1); Ext = strings(n, 1); MD5 = strings(n, 1);
Format = strings(n, 1); NVars = zeros(n, 1); TStart = strings(n, 1); TEnd = strings(n, 1);
NTime = zeros(n, 1); Grid = strings(n, 1); RawMB = NaN(n, 1); Ratio = NaN(n, 1); Note = strings(n, 1);
V = table();
bytesOf = containers.Map({'double', 'single', 'int64', 'uint64', 'int32', 'uint32', 'int16', 'uint16', 'int8', 'uint8', 'char'}, ...
    {8, 4, 8, 8, 4, 4, 2, 2, 1, 1, 1});
for k = 1:n
    f = fullfile(L(k).folder, L(k).name);
    Path(k) = string(strrep(f, [root filesep], ''));
    Path(k) = strrep(Path(k), '\', '/');
    SizeMB(k) = L(k).bytes / 2^20;
    [~, ~, e] = fileparts(f);
    Ext(k) = lower(string(e));
    if L(k).bytes < 2^31
        MD5(k) = md5file(f);
    end
    if Ext(k) == ".nc"
        try
            M = tws.ncInspect(f);
            Format(k) = M.format;
            NVars(k) = height(M.vars);
            if ~isnat(M.tStart)
                TStart(k) = string(M.tStart, 'yyyy-MM'); TEnd(k) = string(M.tEnd, 'yyyy-MM');
            end
            NTime(k) = M.nTime;
            Grid(k) = sprintf('%g x %g deg; lon %g..%g, lat %g..%g', M.step(1), M.step(2), M.lonRange, M.latRange);
            raw = 0;
            for j = 1:height(M.vars)
                t = char(M.vars.Datatype(j));
                if isKey(bytesOf, t) && M.vars.Size(j) ~= ""
                    raw = raw + prod(double(split(M.vars.Size(j), 'x'))) * bytesOf(t);
                end
            end
            RawMB(k) = raw / 2^20;
            Ratio(k) = SizeMB(k) / RawMB(k);
            Note(k) = strjoin(string(M.warnings), ' | ');
            T = M.vars;
            T.File = repmat(Path(k), height(T), 1);
            T = movevars(T, 'File', 'Before', 1);
            V = [V; T]; %#ok<AGROW>
        catch ME
            Note(k) = "ncInspect failed: " + ME.message;
        end
    end
end
F = table(Path, SizeMB, Ext, MD5, Format, NVars, TStart, TEnd, NTime, Grid, RawMB, Ratio, Note);
writetable(F, fullfile(outDir, 'audit_files.csv'));
if ~isempty(V)
    writetable(V, fullfile(outDir, 'audit_variables.csv'));
end
fprintf('AUDIT DONE: %d files, %.1f GB, written to %s\n', n, sum(SizeMB) / 1024, outDir);
end

function h = md5file(f)
md = java.security.MessageDigest.getInstance('MD5');
fid = fopen(f, 'r');
c = onCleanup(@() fclose(fid));
while true
    b = fread(fid, 2^24, '*uint8');
    if isempty(b), break; end
    md.update(b);
end
h = string(lower(reshape(dec2hex(typecast(md.digest(), 'uint8'))', 1, [])));
end
