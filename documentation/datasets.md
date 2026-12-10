# Datasets read by TWS100

Generated from `config/datasets.json`. Paths are relative to the data folder. "Read": yes = loaded for every region; on demand = GLDAS, read for GWSA, GRACE-REC and the reconstruction module. Units are those in the file or registry; the app converts them at load time to mm (storage) or mm/month (fluxes), see the README. Redistribution: yes = in the Zenodo data record; verify = in the record, provider terms to be confirmed; link = not redistributed, users obtain it (see `data/README.md`).

## Gridded datasets

| Id | Dataset | Group (tree node) | File | Variable | Units | Period | Grid | Read | Redistribution | Zenodo |
|---|---|---|---|---|---|---|---|---|---|---|
| JPL | GRACE/GRACE-FO JPL mascon RL06.3 v04 CRI | grace (JPL) | `GRACE/JPL/GRCTellus.JPL.200204_202508.GLO.RL06.3M.MSCNv04CRI.nc` | lwe_thickness | cm | 2002-04 to 2025-08 | 0.5 deg (3 deg mascons) | yes | yes | yes |
| CSR | GRACE/GRACE-FO CSR mascon RL06.3 | grace (CSR) | `GRACE/CSR/CSR_GRACE_GRACE-FO_RL0603_Mascons_all-corrections.nc` | lwe_thickness | cm | 2002-04 to 2026 | 0.25 deg | yes | verify | yes |
| GSFC | GRACE/GRACE-FO GSFC mascon RL06 v2.0 | grace (GSFC) | `GRACE/GFSC/gsfc.glb_.200204_202603_rl06v2.0_obp-ice6gd_halfdegree.nc` | lwe_thickness | cm | 2002-04 to 2026-03 | 0.5 deg | yes | yes | yes |
| GFZ | GRACE/GRACE-FO GFZ (1 deg grid) | grace (GFZ) | `GRACE/GFZ/GFZ_GRACE_042002_052023.nc` | lwe_thickness | mm | 2002-04 to 2023-05 | 1 deg | yes | verify | yes |
| IMD | IMD gridded monthly rainfall | precipitation (IMD) | `Precipitation/IMD/IMD_Monthly_1901_2024.nc` | RAINFALL | mm | 1901-01 to 2024-12 | 0.25 deg, India only | yes | link | no |
| ERA5 | ERA5 monthly total precipitation | precipitation (ERA5) | `Precipitation/ERA5/ERA5_Total_Monthly_Precipitation_mm.nc` | tp_monthly_total | mm | 1940-01 to 2025-05 | 0.25 deg | yes | verify | yes |
| GPCP | GPCP monthly precipitation | precipitation (GPCP) | `Precipitation/GPCP/GPCP_Total_Monthly_Precipitation_mm.nc` | tp_monthly_total | mm | 1979-01 to 2025-08 | 2.5 deg | yes | yes | yes |
| H19_GSFC_ERA5 | GRACE-REC GSFC ERA5 (ensemble mean) | reconstruction (HG19) | `Reconstructed_TWSA/Humphrey_2019/modified_GRACE_REC_v03_GSFC_ERA5_monthly_ensemble_mean.nc` | TWS | mm | 1979-01 to 2019-07 | 0.5 deg | yes | yes | yes |
| H19_GSFC_GSWP3 | GRACE-REC GSFC GSWP3 (ensemble mean) | reconstruction (HG19) | `Reconstructed_TWSA/Humphrey_2019/modified_GRACE_REC_v03_GSFC_GSWP3_monthly_ensemble_mean.nc` | TWS | mm | 1901-01 to 2014-12 | 0.5 deg | yes | yes | yes |
| H19_GSFC_MSWEP | GRACE-REC GSFC MSWEP (ensemble mean) | reconstruction (HG19) | `Reconstructed_TWSA/Humphrey_2019/modified_GRACE_REC_v03_GSFC_MSWEP_monthly_ensemble_mean.nc` | TWS | mm | 1979-01 to 2016-12 | 0.5 deg | yes | yes | yes |
| H19_JPL_ERA5 | GRACE-REC JPL ERA5 (ensemble mean) | reconstruction (HG19) | `Reconstructed_TWSA/Humphrey_2019/modified_GRACE_REC_v03_JPL_ERA5_monthly_ensemble_mean.nc` | TWS | mm | 1979-01 to 2019-07 | 0.5 deg | yes | yes | yes |
| H19_JPL_GSWP3 | GRACE-REC JPL GSWP3 (ensemble mean) | reconstruction (HG19) | `Reconstructed_TWSA/Humphrey_2019/modified_GRACE_REC_v03_JPL_GSWP3_monthly_ensemble_mean.nc` | TWS | mm | 1901-01 to 2014-12 | 0.5 deg | yes | yes | yes |
| H19_JPL_MSWEP | GRACE-REC JPL MSWEP (ensemble mean) | reconstruction (HG19) | `Reconstructed_TWSA/Humphrey_2019/modified_GRACE_REC_v03_JPL_MSWEP_monthly_ensemble_mean.nc` | TWS | mm | 1979-01 to 2016-12 | 0.5 deg | yes | yes | yes |
| P25_LSTM | GRAiCE LSTM | reconstruction (P25) | `Reconstructed_TWSA/Palazzoli_2025/GRAiCE_LSTM.nc` | TWSA | cm | 1984-01 to 2021-12 | 0.5 deg | yes | verify | yes |
| P25_LSTMnoLCSIF | GRAiCE LSTMnoLCSIF | reconstruction (P25) | `Reconstructed_TWSA/Palazzoli_2025/GRAiCE_LSTMnoLCSIF.nc` | TWSA | cm | 1984-01 to 2021-12 | 0.5 deg | yes | verify | yes |
| P25_BiLSTM | GRAiCE BiLSTM | reconstruction (P25) | `Reconstructed_TWSA/Palazzoli_2025/GRAiCE_BiLSTM.nc` | TWSA | cm | 1984-01 to 2021-12 | 0.5 deg | yes | verify | yes |
| P25_BiLSTMnoLCSIF | GRAiCE BiLSTMnoLCSIF | reconstruction (P25) | `Reconstructed_TWSA/Palazzoli_2025/GRAiCE_BiLSTMnoLCSIF.nc` | TWSA | cm | 1984-01 to 2021-12 | 0.5 deg | yes | verify | yes |
| L21 | Li et al. (2021) GRACE reconstruction | reconstruction (L21) | `Reconstructed_TWSA/Li_2021/GRACE_REC_Li.nc` | lwe_thickness | cm | 1979-07 to 2020-06 | 0.5 deg | yes | verify | yes |
| M25 | Mandal et al. (2025) BNML TWSA | reconstruction (M25) | `Reconstructed_TWSA/Mandal_2025/BNML_TWSA_Global.nc` | bnml_twsa | mm | 1960-01 to 2022-12 | 0.5 deg | yes | verify | yes |
| D23 | Deng et al. (2023) JPL-ERA5 reconstruction | reconstruction (D23) | `Reconstructed_TWSA/Deng_2023/GRID_JPL_ERA_REC.nc` | twsa_rec | cm (read as mm) | 1981-01 to 2020-06 | 1 deg | yes | verify | yes |
| TS_ANN | This study: ANN, GLDAS inputs | this_study (ANN_G) | `This_Study/RTWSA_GRACE_ANN_Godavari.nc` | TWSA | mm | 1948-03 to 2024-12 | 0.5 deg, Godavari | yes | yes | yes |
| TS_RF | This study: RF, GLDAS inputs | this_study (RF_G) | `This_Study/RTWSA_GRACE_RF_Godavari.nc` | TWSA | mm | 1948-03 to 2024-12 | 0.5 deg, Godavari | yes | yes | yes |
| TS_IMD_ANN | This study: ANN, IMD inputs | this_study (ANN_IMD) | `This_Study/RTWSA_GRACE_IMD_ANN_Godavari.nc` | TWSA | mm | 1948-03 to 2023-12 | 0.5 deg, Godavari | yes | yes | yes |
| TS_IMD_RF | This study: RF, IMD inputs | this_study (RF_IMD) | `This_Study/RTWSA_GRACE_IMD_RF_Godavari.nc` | TWSA | mm | 1948-03 to 2023-12 | 0.5 deg, Godavari | yes | yes | yes |
| TS_BEST | This study: best model (file RTWSA_GRACE_Best) | this_study (Best) | `This_Study/RTWSA_GRACE_Best_Godavari.nc` | TWSA | mm | 1950-01 to 2024-12 | 0.5 deg, Godavari | yes | yes | yes |
| TS_LSTM | This study: LSTM | this_study (LSTM) | `This_Study/RTWSA_GRACE_LSTM_Godavari.nc` | TWSA | mm | 1948-03 to 2024-12 | 0.5 deg, Godavari | yes | yes | yes |
| TS_1925 | This study: TWSA 1925-2024 (ensemble mean) | this_study (TWSA_1925_2024) | `This_Study/TWSA_Godavari_1925_2024.nc` | rec_ensemble_mean | mm | see file (1200 months) | 0.5 deg, Godavari | yes | yes | yes |
| GLDAS_NOAH_v20 | GLDAS-2.0 NOAH monthly | gldas (-) | `GLDAS/GLDAS_NOAH/GLDAS_NOAH_1948_2014_monthly_TWS100vars.nc` | SoilMoi0_10cm_inst | kg m-2 | 1948-01 to 2014-12 | 0.25 deg | on demand | yes | yes |
| GLDAS_NOAH_v21 | GLDAS-2.1 NOAH monthly | gldas (-) | `GLDAS/GLDAS_NOAH/GLDAS_NOAH_2000_2024_monthly_TWS100vars.nc` | SoilMoi0_10cm_inst | kg m-2 | 2000-01 to 2024-12 | 0.25 deg | on demand | yes | yes |
| GLDAS_CLSM_v20 | GLDAS-2.0 CLSM monthly | gldas (-) | `GLDAS/GLDAS_CLSM/GLDAS_CLSM_1948_2014_monthly_TWS100vars.nc` | SoilMoi0_10cm_inst | kg m-2 | 1948-01 to 2014-12 | 1 deg | on demand | yes | yes |
| GLDAS_CLSM_v21 | GLDAS-2.1 CLSM monthly | gldas (-) | `GLDAS/GLDAS_CLSM/GLDAS_CLSM_2000_2024_monthly_TWS100vars.nc` | SoilMoi0_10cm_inst | kg m-2 | 2000-01 to 2024-12 | 1 deg | on demand | yes | yes |
| GLDAS_VIC_v20 | GLDAS-2.0 VIC monthly | gldas (-) | `GLDAS/GLDAS_VIC_LSM/GLDAS_VIC_LSM_1948_2014_monthly_TWS100vars.nc` | SoilMoi0_10cm_inst | kg m-2 | 1948-01 to 2014-12 | 1 deg | on demand | yes | yes |
| GLDAS_VIC_v21 | GLDAS-2.1 VIC monthly | gldas (-) | `GLDAS/GLDAS_VIC_LSM/GLDAS_VIC_2000_2024_monthly_TWS100vars.nc` | SoilMoi0_10cm_inst | kg m-2 | 2000-01 to 2024-12 | 1 deg | on demand | yes | yes |

## Boundary layers (Select region)

| Id | Layer | Type | File | Name field | Reference |
|---|---|---|---|---|---|
| MRB174 | Major river basins >= 65,000 km2 (174) | Basin | `River_Shps/Major_river_basin_more_than_equal_to_65000_sq_km.shp` | RIVER_BASI | GRDC Major River Basins of the World (2020) |
| MRB520 | GRDC major river basins (520) | Basin | `River_Shps/mrb_basins.shp` | RIVER_BASI | GRDC Major River Basins of the World (2020) |
| INDIA11 | Indian river basins (11) | Basin | `River_Shps/river_shps.shp` | RIVER_BASI | Subset of the GRDC layer |
| GODAVARI | Godavari River Basin | Basin | `River_Shps/Godavari_River_Basin.shp` | RIVER_BASI | Subset of the GRDC layer |
| GODAVARI_SUB | Godavari sub-basins (8, projected) | Sub-basin | `River_Shps/Godavari_River_Subbasin.shp` | sub_basin | India-WRIS sub-basins (verify) |
| COUNTRIES | World countries (250) | Country | `World_Countries/World_Countries_WGS84_CORRECTED.shp` | COUNTRY | Esri World Countries (verify) |

## Well tables (Groundwater wells)

Not in the Zenodo record (CGWB terms). See `data/README.md`.

| Id | Table | File | Filter |
|---|---|---|---|
| CGWB_INDIA | CGWB wells, all India (29,035 wells, 1996-2023) | `CGWB/CGWB_GWL_seasonal_wide_1996_2023.xlsx` | - |
| CGWB_GODAVARI_PAPER | CGWB Godavari wells used in the paper (825 wells, 2002-2018) | `CGWB/OB_Wells_Godavari.xlsx` | - |
| CGWB_GODAVARI_QC | CGWB Godavari wells after QC (flag_retained, 1996-2023) | `CGWB/Godavari_1875_Wells.xlsx` | flag_retained |

## References and notes

- **JPL**: Watkins et al. (2015) JGR Solid Earth 120; Wiese et al. (2016) WRR 52; source: NASA PO.DAAC; licence: NASA open data (cite product DOI)
- **CSR**: Save et al. (2016) JGR Solid Earth 121; source: UT Austin CSR; licence: Open with citation (verify)
- **GSFC**: Loomis et al. (2019) GRL 46; source: NASA GSFC; licence: NASA open data (cite)
- **GFZ**: GFZ GRACE/GRACE-FO Level-3 product (complete reference before release); source: GFZ; licence: VERIFY. Was present on disk but not used by the app before v3.
- **IMD**: Pai et al. (2014) Mausam 65; source: India Meteorological Department; licence: IMD data policy: redistribution terms unclear. India only: regions outside India get no IMD data (reported, not an error).
- **ERA5**: Hersbach et al. (2020) QJRMS 146; source: Copernicus CDS; licence: Copernicus licence (attribution)
- **GPCP**: Adler et al. (2018) Atmosphere 9; source: NOAA PSL; licence: NOAA open data
- **H19_GSFC_ERA5**: Humphrey, V. and Gudmundsson, L. (2019) GRACE-REC. Earth Syst. Sci. Data 11, 1153-1170; source: figshare (Humphrey and Gudmundsson 2019); licence: CC BY 4.0 (verify). Variable TWS has no units attribute; mm from the product description.
- **H19_GSFC_GSWP3**: Humphrey, V. and Gudmundsson, L. (2019) GRACE-REC. Earth Syst. Sci. Data 11, 1153-1170; source: figshare (Humphrey and Gudmundsson 2019); licence: CC BY 4.0 (verify). Variable TWS has no units attribute; mm from the product description.
- **H19_GSFC_MSWEP**: Humphrey, V. and Gudmundsson, L. (2019) GRACE-REC. Earth Syst. Sci. Data 11, 1153-1170; source: figshare (Humphrey and Gudmundsson 2019); licence: CC BY 4.0 (verify). Variable TWS has no units attribute; mm from the product description.
- **H19_JPL_ERA5**: Humphrey, V. and Gudmundsson, L. (2019) GRACE-REC. Earth Syst. Sci. Data 11, 1153-1170; source: figshare (Humphrey and Gudmundsson 2019); licence: CC BY 4.0 (verify). Variable TWS has no units attribute; mm from the product description.
- **H19_JPL_GSWP3**: Humphrey, V. and Gudmundsson, L. (2019) GRACE-REC. Earth Syst. Sci. Data 11, 1153-1170; source: figshare (Humphrey and Gudmundsson 2019); licence: CC BY 4.0 (verify). Variable TWS has no units attribute; mm from the product description.
- **H19_JPL_MSWEP**: Humphrey, V. and Gudmundsson, L. (2019) GRACE-REC. Earth Syst. Sci. Data 11, 1153-1170; source: figshare (Humphrey and Gudmundsson 2019); licence: CC BY 4.0 (verify). Variable TWS has no units attribute; mm from the product description.
- **P25_LSTM**: Palazzoli et al. (2025) GRAiCE; licence: VERIFY
- **P25_LSTMnoLCSIF**: Palazzoli et al. (2025) GRAiCE; licence: VERIFY
- **P25_BiLSTM**: Palazzoli et al. (2025) GRAiCE; licence: VERIFY
- **P25_BiLSTMnoLCSIF**: Palazzoli et al. (2025) GRAiCE; licence: VERIFY
- **L21**: Li et al. (2021); licence: VERIFY
- **M25**: Mandal et al. (2025); licence: VERIFY
- **D23**: Deng et al. (2023); licence: VERIFY. The units attribute says cm, but the values are mm: read as cm, the Godavari basin mean is 9x the GRACE mean (tested 10 Dec 2026). unitsOverride keeps them as mm, as the app always did.
- **TS_ANN**: Garai, Abhishek and Chander (TWS100 paper, in review); licence: CC BY 4.0
- **TS_RF**: Garai, Abhishek and Chander (TWS100 paper, in review); licence: CC BY 4.0
- **TS_IMD_ANN**: Garai, Abhishek and Chander (TWS100 paper, in review); licence: CC BY 4.0. Stored in the app property ThisStudyLSTM for historical reasons.
- **TS_IMD_RF**: Garai, Abhishek and Chander (TWS100 paper, in review); licence: CC BY 4.0. Stored in the app property ThisStudyBest for historical reasons.
- **TS_BEST**: Garai, Abhishek and Chander (TWS100 paper, in review); licence: CC BY 4.0. Was on disk but not used before v3.
- **TS_LSTM**: Garai, Abhishek and Chander (TWS100 paper, in review); licence: CC BY 4.0. Was on disk but not used before v3.
- **TS_1925**: Garai, Abhishek and Chander (TWS100 paper, in review); licence: CC BY 4.0. Variable TWSA has no units; rec_ensemble_mean (mm) is read. Was not used before v3.
- **GLDAS_NOAH_v20**: Rodell et al. (2004) BAMS 85; source: NASA GES DISC; licence: NASA open data (cite). Variable subset (values copied unchanged) of the authors' monthly compilation of GLDAS files; the full-variable file is kept outside the data package. Read on demand for GWSA (SM, SWE, runoff), air temperature (GRACE-REC) and the reconstruction module.
- **GLDAS_NOAH_v21**: Rodell et al. (2004) BAMS 85; source: NASA GES DISC; licence: NASA open data (cite). Variable subset (values copied unchanged) of the authors' monthly compilation of GLDAS files; the full-variable file is kept outside the data package. Read on demand, as GLDAS-2.0.
- **GLDAS_CLSM_v20**: Rodell et al. (2004) BAMS 85; source: NASA GES DISC; licence: NASA open data (cite). Variable subset (values copied unchanged) of the authors' monthly compilation of GLDAS files; the full-variable file is kept outside the data package. Read on demand for GWSA (SM, SWE, runoff), air temperature (GRACE-REC) and the reconstruction module.
- **GLDAS_CLSM_v21**: Rodell et al. (2004) BAMS 85; source: NASA GES DISC; licence: NASA open data (cite). Variable subset (values copied unchanged) of the authors' monthly compilation of GLDAS files; the full-variable file is kept outside the data package. Read on demand, as GLDAS-2.0.
- **GLDAS_VIC_v20**: Rodell et al. (2004) BAMS 85; source: NASA GES DISC; licence: NASA open data (cite). Variable subset (values copied unchanged) of the authors' monthly compilation of GLDAS files; the full-variable file is kept outside the data package. Read on demand for GWSA (SM, SWE, runoff), air temperature (GRACE-REC) and the reconstruction module.
- **GLDAS_VIC_v21**: Rodell et al. (2004) BAMS 85; source: NASA GES DISC; licence: NASA open data (cite). Variable subset (values copied unchanged) of the authors' monthly compilation of GLDAS files; the full-variable file is kept outside the data package. Read on demand, as GLDAS-2.0.

## Files kept outside the data package

These are in `Data_old/` on the authors' disk (log: `Data_old/MOVE_LOG.csv`). Nothing was deleted.

- `Data.zip` (7.4 GB) and `Precipitation.zip` (2.4 GB): archive copies of the folders above.
- `GLDAS_NOAH_1948_2024_merged_homogenized.nc` (9.3 GB, GLDAS-2.0/2.1 merged with monthly correction coefficients), its diagnostics report, `GLDAS_NOAH_regridded_to_GRACE_grid.nc`, the regridded IMD file and `GRID_JPL_ERA_REC_174_MRB.nc` (Deng et al. cut to the 174 basins): intermediate products of the paper's processing, not read by the app.
- `GLDAS_full_variables/<model>/`: the six full-variable GLDAS monthly files from which the `*_TWS100vars.nc` subsets were made.
- Duplicate or variant shapefiles (`mrb_shapefiles/`, `Indian_river_shps.*`, `MRB_65000km2Copy.*`, `MRB_Robison_Projection.*`, `Godavari_River_Subbasin1.*`, other World_Countries variants).
- `CGWB/OB_Wells.xlsx`: the national wells in long format (YEAR_OBS), which the loader does not read.
