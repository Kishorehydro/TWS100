function paths = dataPaths(override)
%DATAPATHS Every input file used by TWS100, resolved on disk.
%   Missing files come back as "" and are reported by the loader.
%   The wildcard patterns also match the basin subsets shipped in the
%   repository's Data folder (e.g. *_Godavari.nc).
if nargin < 1, override = ""; end
pick = @(rel, pats) tws.findDataFile(rel, pats, override);

% GRACE mascons
paths.JPL  = pick("GRACE/JPL/GRCTellus.JPL.200204_202508.GLO.RL06.3M.MSCNv04CRI.nc", {'GRACE/JPL/GRCTellus.JPL*.nc'});
paths.CSR  = pick("GRACE/CSR/CSR_GRACE_GRACE-FO_RL0603_Mascons_all-corrections.nc", {'GRACE/CSR/CSR*Mascons*.nc'});
paths.GSFC = pick("GRACE/GFSC/gsfc.glb_.200204_202603_rl06v2.0_obp-ice6gd_halfdegree.nc", ...
    {'GRACE/GFSC/gsfc*.nc', 'GRACE/GSFC/gsfc*.nc', 'GRACE/GFSC/GSFC*.nc', 'GRACE/GSFC/GSFC*.nc'});

% Precipitation
paths.IMD  = pick("Precipitation/IMD/IMD_Monthly_1901_2024.nc", {'Precipitation/IMD/IMD_Monthly_????_????.nc', 'Precipitation/IMD/IMD_*Godavari*.nc'});
paths.GPCP = pick("Precipitation/GPCP/GPCP_Total_Monthly_Precipitation_mm.nc", {'Precipitation/GPCP/GPCP*.nc'});
paths.ERA5 = pick("Precipitation/ERA5/ERA5_Total_Monthly_Precipitation_mm.nc", {'Precipitation/ERA5/ERA5*.nc'});

% GLDAS 2.0 (1948-2014) and 2.1 (2000-present)
paths.GLDAS_NOAH_v20 = pick("GLDAS_NOAH/GLDAS_NOAH_1948_2014_monthly.nc", {'GLDAS_NOAH/GLDAS_NOAH_1948_2014*.nc'});
paths.GLDAS_NOAH_v21 = pick("GLDAS_NOAH/GLDAS_NOAH_2000_2024_monthly.nc", {'GLDAS_NOAH/GLDAS_NOAH_2000_*.nc'});
paths.GLDAS_CLSM_v20 = pick("GLDAS_CLSM/GLDAS_CLSM_1948_2014_monthly.nc", {'GLDAS_CLSM/GLDAS_CLSM_1948_2014*.nc'});
paths.GLDAS_CLSM_v21 = pick("GLDAS_CLSM/GLDAS_CLSM_2000_2024_monthly.nc", {'GLDAS_CLSM/GLDAS_CLSM_2000_*.nc'});
paths.GLDAS_VIC_v20  = pick("GLDAS_VIC_LSM/GLDAS_VIC_LSM_1948_2014_monthly.nc", {'GLDAS_VIC_LSM/GLDAS_VIC*1948_2014*.nc'});
paths.GLDAS_VIC_v21  = pick("GLDAS_VIC_LSM/GLDAS_VIC_2000_2024_monthly.nc", {'GLDAS_VIC_LSM/GLDAS_VIC*2000_*.nc'});

% Published reconstructions
rec = "Reconstructed_TWSA/";
paths.H19_JPL_ERA5   = pick(rec + "Humphrey_2019/modified_GRACE_REC_v03_JPL_ERA5_monthly_ensemble_mean.nc", {char(rec + "Humphrey_2019/*J_E_monthly*.nc")});
paths.H19_JPL_GSWP3  = pick(rec + "Humphrey_2019/modified_GRACE_REC_v03_JPL_GSWP3_monthly_ensemble_mean.nc", {char(rec + "Humphrey_2019/*JPL_GSWP3_monthly*.nc")});
paths.H19_JPL_MSWEP  = pick(rec + "Humphrey_2019/modified_GRACE_REC_v03_JPL_MSWEP_monthly_ensemble_mean.nc", {char(rec + "Humphrey_2019/*JPL_MSWEP_monthly*.nc")});
paths.H19_GSFC_ERA5  = pick(rec + "Humphrey_2019/modified_GRACE_REC_v03_GSFC_ERA5_monthly_ensemble_mean.nc", {char(rec + "Humphrey_2019/*G_E_monthly*.nc")});
paths.H19_GSFC_GSWP3 = pick(rec + "Humphrey_2019/modified_GRACE_REC_v03_GSFC_GSWP3_monthly_ensemble_mean.nc", {char(rec + "Humphrey_2019/*GSFC_GSWP3_monthly*.nc")});
paths.H19_GSFC_MSWEP = pick(rec + "Humphrey_2019/modified_GRACE_REC_v03_GSFC_MSWEP_monthly_ensemble_mean.nc", {char(rec + "Humphrey_2019/*GSFC_MSWEP_monthly*.nc")});
paths.P25_LSTM          = pick(rec + "Palazzoli_2025/GRAiCE_LSTM.nc", {char(rec + "Palazzoli_2025/*_LSTM_*.nc")});
paths.P25_LSTMnoLCSIF   = pick(rec + "Palazzoli_2025/GRAiCE_LSTMnoLCSIF.nc", {char(rec + "Palazzoli_2025/*_LSTMnoLCSIF_*.nc")});
paths.P25_BiLSTM        = pick(rec + "Palazzoli_2025/GRAiCE_BiLSTM.nc", {char(rec + "Palazzoli_2025/*_BiLSTM_*.nc")});
paths.P25_BiLSTMnoLCSIF = pick(rec + "Palazzoli_2025/GRAiCE_BiLSTMnoLCSIF.nc", {char(rec + "Palazzoli_2025/*_BiLSTMnoLCSIF_*.nc")});
paths.L21 = pick(rec + "Li_2021/GRACE_REC_Li.nc", {char(rec + "Li_2021/GRACE_REC_Li*.nc")});
paths.M25 = pick(rec + "Mandal_2025/BNML_TWSA_Global.nc", {char(rec + "Mandal_2025/BNML_TWSA*.nc")});
paths.D23 = pick(rec + "Deng_2023/GRID_JPL_ERA_REC.nc", {char(rec + "Deng_2023/Deng_*.nc")});

% This study, shapefiles, wells
paths.TS_ANN     = pick("This_Study/RTWSA_GRACE_ANN_Godavari.nc", {});
paths.TS_RF      = pick("This_Study/RTWSA_GRACE_RF_Godavari.nc", {});
paths.TS_IMD_ANN = pick("This_Study/RTWSA_GRACE_IMD_ANN_Godavari.nc", {});
paths.TS_IMD_RF  = pick("This_Study/RTWSA_GRACE_IMD_RF_Godavari.nc", {});
paths.BasinShp   = pick("River_Shps/Major_river_basin_more_than_equal_to_65000_sq_km.shp", {});
paths.CountryShp = pick("World_Countries/World_Countries_WGS84_CORRECTED.shp", {'World_Countries/World_Countries_WGS84*.shp'});
paths.CGWB       = pick("CGWB/OB_Wells_Godavari.xlsx", {'OB_Wells_Godavari*.xlsx'});
end
