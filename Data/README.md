# Data

This folder holds the inputs for the Godavari River Basin case study, clipped to the basin so that the repository stays small. All files are monthly NetCDF on a regular latitude–longitude grid unless noted.

TWS100 v2 finds its inputs by itself (`+tws/dataPaths.m`). It looks in `Data/Data/`, `Data/` and the current folder, first for the full product's file name and then for wildcard matches, so both the Godavari subsets kept here and full global downloads are picked up without editing any path. The column **Full-product file name** gives the name the app expects if you download the full product for another basin.

To build subsets for another region from the full files, run `tools/make_basin_subsets.m` (see the GLDAS section below).

## GRACE / GRACE-FO mascons (`GRACE/`)

| File in this repository | Variable | Period | Full-product file name | Source |
|---|---|---|---|---|
| `GRACE/JPL/GRCTellus.JPL.200204_202501.GLO.RL06.3M.MSCNv04CRI_Godavari.nc` | `lwe_thickness` | 2002-04 to 2025-01 (no `scale_factor` grid, so gain factors are not applied to this subset) | `GRACE/JPL/GRCTellus.JPL.200204_202508.GLO.RL06.3M.MSCNv04CRI.nc` | [NASA PO.DAAC, JPL RL06.3 mascons](https://podaac.jpl.nasa.gov/dataset/TELLUS_GRAC-GRFO_MASCON_CRI_GRID_RL06.3_V4) |
| `GRACE/CSR/CSR_GRACE_GRACE-FO_RL0603_Mascons_all-corrections_Godavari.nc` | `lwe_thickness` | 2002-04 to 2025-01 | `GRACE/CSR/CSR_GRACE_GRACE-FO_RL0603_Mascons_all-corrections.nc` | [UT Austin CSR RL06.3 mascons](https://www2.csr.utexas.edu/grace/RL06_mascons.html) |
| `GRACE/GFSC/GSFC_200204_202410_Godavari.nc` | `lwe_thickness` | 2002-04 to 2024-10 | `GRACE/GFSC/gsfc.glb_.200204_202603_rl06v2.0_obp-ice6gd_halfdegree.nc` | [NASA GSFC mascons](https://earth.gsfc.nasa.gov/geo/data/grace-mascons) |
| `GRACE/GFZ/GFZ_GRACE_042002_052023_Godavari.nc` | `lwe_thickness` | 2002-04 to 2023-05 | not read by the app | [GFZ ISDC](https://isdc.gfz-potsdam.de/) |

The GSFC folder is named `GFSC` because that is the path the app uses.

## Precipitation (`Precipitation/`)

| File in this repository | Variable | Period | Full-product file name | Source |
|---|---|---|---|---|
| `Precipitation/IMD/IMD_Precipitation_1901_2023_Godavari.nc` | `RAINFALL` (mm) | 1901-01 to 2023-12 | `Precipitation/IMD/IMD_Monthly_1901_2024.nc` | [India Meteorological Department, 0.25° gridded rainfall](https://www.imdpune.gov.in/) |
| `Precipitation/GPCP/GPCP_Total_Monthly_Precipitation_mm_Godavari.nc` | `tp_monthly_total` (mm) | 1979-01 to 2025-08 | `Precipitation/GPCP/GPCP_Total_Monthly_Precipitation_mm.nc` | [GPCP monthly, NOAA PSL](https://psl.noaa.gov/data/gridded/data.gpcp.html) |
| `Precipitation/ERA5/ERA5_Total_Monthly_Precipitation_mm_Godavari.nc` | `tp_monthly_total` (mm) | 1940-01 to 2025-05 | `Precipitation/ERA5/ERA5_Total_Monthly_Precipitation_mm.nc` | [ERA5 monthly averaged data, Copernicus CDS](https://cds.climate.copernicus.eu/) |

## Land surface model (`GLDAS/`, `GLDAS_NOAH/`, `GLDAS_CLSM/`, `GLDAS_VIC_LSM/`)

| File in this repository | Content | Period | Source |
|---|---|---|---|
| `GLDAS/GLDAS_NOAH_1948_2024_JPLgrid_Godavari.nc` | GLDAS Noah forcing and state variables (e.g. `Tair_f_inst`, `Rainf_f_tavg`, `Evap_tavg`, `SWE_inst`, `Qs_acc`, `Soil_Moisture`), GLDAS-2.0 joined to GLDAS-2.1 and regridded to the JPL mascon grid | 1948-01 to 2024-12 | [NASA GES DISC, GLDAS](https://disc.gsfc.nasa.gov/datasets?keywords=GLDAS) |

TWS100 v2 reads GLDAS from the original monthly files, one per model and version:

| Full-product file name | Used for |
|---|---|
| `GLDAS_NOAH/GLDAS_NOAH_1948_2014_monthly.nc` (GLDAS-2.0) | reconstruction predictors, air temperature for GRACE-REC |
| `GLDAS_NOAH/GLDAS_NOAH_2000_2024_monthly.nc` (GLDAS-2.1) | soil moisture layers (`SoilMoi*`), `SWE_inst` and `Qs_acc` for GRACE-derived GWSA; air temperature |
| `GLDAS_CLSM/GLDAS_CLSM_1948_2014_monthly.nc`, `GLDAS_CLSM/GLDAS_CLSM_2000_2024_monthly.nc` | reconstruction with CLSM |
| `GLDAS_VIC_LSM/GLDAS_VIC_LSM_1948_2014_monthly.nc`, `GLDAS_VIC_LSM/GLDAS_VIC_2000_2024_monthly.nc` | reconstruction with VIC |

The global files are 0.5–20 GB each, and their Godavari subsets are not in the repository yet. Until they are, the app loads everything else and the load report marks GLDAS as missing; GRACE-derived GWSA and the GRACE-REC uncertainty need them. To create the subsets from your own download of the global files:

```matlab
% from the repository root; SRC is the folder that holds GLDAS_NOAH/, GLDAS_CLSM/, GLDAS_VIC_LSM/, GRACE/, ...
addpath tools
make_basin_subsets('D:\GlobalData', fullfile(pwd, 'Data'))
```

This writes files such as `Data/GLDAS_NOAH/GLDAS_NOAH_2000_2024_monthly_Godavari.nc`, which the app finds automatically. Pass a different box and tag (`make_basin_subsets(src, out, [lonMin lonMax latMin latMax], 'MyBasin')`) for another region.

## Published reconstructions used for benchmarking (`Reconstructed_TWSA/`)

The app reads every file in this folder (`./Data/Reconstructed_TWSA`).

| Folder | Files | Period | Reference |
|---|---|---|---|
| `Humphrey_2019/` | GRACE-REC v03 ensemble means trained on JPL or GSFC, forced by GSWP3, MSWEP or ERA5 (`J_E` = JPL/ERA5, `G_E` = GSFC/ERA5) | GSWP3 1901–2014, MSWEP 1979–2016, ERA5 1979–2019 | Humphrey and Gudmundsson (2019), *ESSD*, [10.5194/essd-11-1153-2019](https://doi.org/10.5194/essd-11-1153-2019) |
| `Li_2021/` | `GRACE_REC_Li_Godavari.nc` | 1979-07 to 2020-06 | Li et al. (2021), *GRL*, [10.1029/2021GL093492](https://doi.org/10.1029/2021GL093492) |
| `Deng_2023/` | `Deng_Godavari.nc` | 1981-01 to 2020-06 | Deng et al. (2023), *WRR*, [10.1029/2022WR034381](https://doi.org/10.1029/2022WR034381) |
| `Palazzoli_2025/` | GRAiCE LSTM and BiLSTM, with and without land cover/SIF predictors | 1984-01 to 2021-12 | Palazzoli et al. (2025), *Scientific Data*, [10.1038/s41597-025-04403-3](https://doi.org/10.1038/s41597-025-04403-3) |
| `Mandal_2025/` | `BNML_TWSA_Global_Godavari.nc` (with 95% interval margins) | 1960-01 to 2022-12 | Mandal et al. (2025), *ESSD*, [10.5194/essd-17-2575-2025](https://doi.org/10.5194/essd-17-2575-2025); data at [10.6084/m9.figshare.25376695](https://doi.org/10.6084/m9.figshare.25376695) |

## In-situ groundwater (`CGWB/`)

`CGWB/OB_Wells_Godavari.xlsx`: depth to water level (m below ground) at 825 Central Ground Water Board observation wells in the basin, with state, district, block, site type and coordinates. Columns `PREMON_yyyy`, `MONSOON_yyyy`, `POMKH_yyyy` and `POMRB_yyyy` hold the pre-monsoon, monsoon, post-monsoon kharif and post-monsoon rabi readings for 2002–2018. The app reads this file at `./Data/CGWB/OB_Wells_Godavari.xlsx`. Source: [India-WRIS](https://indiawris.gov.in/).

## This study (`This_Study/`)

| File | Content | Period |
|---|---|---|
| `RTWSA_GRACE_RF_Godavari.nc` | TWSA reconstructed with Random Forest | 1948-03 to 2024-12 |
| `RTWSA_GRACE_ANN_Godavari.nc` | TWSA reconstructed with ANN | 1948-03 to 2024-12 |
| `RTWSA_GRACE_IMD_RF_Godavari.nc` | Random Forest, with IMD precipitation as a predictor | 1948-03 to 2023-12 |
| `RTWSA_GRACE_IMD_ANN_Godavari.nc` | ANN, with IMD precipitation as a predictor | 1948-03 to 2023-12 |
| `TWSA_Godavari_1925_2024.nc` | Century-long series: machine-learning reconstruction for 1948–2024 joined to the Humphrey and Gudmundsson (2019) reconstruction for 1925–1947 | 1925-01 to 2024-12 |

All files are on the 0.5° JPL mascon grid. The four `RTWSA_*` files store `TWSA` in mm (the GRACE mascon files store `lwe_thickness` in cm).

## Shapefiles (`River_Shps/`, `World_Countries/`)

| File | Used for |
|---|---|
| `River_Shps/Major_river_basin_more_than_equal_to_65000_sq_km.shp` | basin list in **Select Polygon** (major river basins ≥ 65,000 km²) |
| `World_Countries/World_Countries_WGS84_CORRECTED.shp` | country list in **Select Polygon** |
| `River_Shps/Indian_river_shps.shp`, `River_Shps/river_shps.shp` | river network overlays |

## Licences of the source data

Each product is distributed under its provider's terms. The subsets here are provided only to reproduce the Godavari case study. Please cite the original products when you use them.
