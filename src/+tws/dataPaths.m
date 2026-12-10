function paths = dataPaths(override)
%DATAPATHS Every input file used by TWS100, resolved on disk.
%   Built from config/datasets.json (tws.registry). Fields are the dataset
%   ids (JPL, CSR, IMD, H19_JPL_ERA5, TS_RF, GLDAS_NOAH_v21, ...) plus
%   BasinShp, CountryShp (default boundary layers) and CGWB (default well
%   file, or the one chosen with setpref('TWS100','Wells',id)).
%   Missing files come back as "" and are reported by the loader.
if nargin < 1, override = ""; end
R = tws.registry();
paths = struct();
for k = 1:numel(R.datasets)
    paths.(matlab.lang.makeValidName(R.datasets(k).id)) = tws.resolveDataset(R.datasets(k), override);
end
paths.BasinShp = "";
paths.CountryShp = "";
for k = 1:numel(R.boundaries)
    b = R.boundaries(k);
    if b.default && strcmpi(b.type, 'Basin') && paths.BasinShp == ""
        paths.BasinShp = tws.resolveDataset(b, override);
    elseif b.default && strcmpi(b.type, 'Country') && paths.CountryShp == ""
        paths.CountryShp = tws.resolveDataset(b, override);
    end
end
w = tws.wellSource();
paths.CGWB = "";
paths.CGWBFilter = "";
if ~isempty(w)
    paths.CGWB = tws.resolveDataset(w, override);
    paths.CGWBFilter = string(w.filter);
end
end
