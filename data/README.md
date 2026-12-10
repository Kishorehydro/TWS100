# TWS100 input data

This folder holds the gridded datasets, boundary layers and well tables that the TWS100 MATLAB app reads. The app code is on GitHub (https://github.com/Kishorehydro/TWS100); the data are published separately on Zenodo (DOI: [10.5281/zenodo.25038017](https://doi.org/10.5281/zenodo.25038017); reserved, it resolves once the record is published) because they are too large for Git.

`MANIFEST.csv` (same content in `manifest.json`) lists every file with its size, MD5 checksum, dataset id, role, source, reference, licence note, variable, units and period. Use it to check a download.

## 1. Download and connect

1. Download all `TWS100_data_*.zip` archives from the Zenodo record.
2. Unzip them into one folder (for example `D:\TWS100_data`). Each archive stores paths relative to the data folder, so the folders below are rebuilt.
3. Get the IMD and CGWB files yourself (section 4) and put them in the paths given there. They are optional.
4. Tell TWS100 where the folder is, by one of:
   - the **Data folder...** button in the app;
   - `tws.setDataRoot('D:\TWS100_data')` in MATLAB;
   - the environment variable `TWS100_DATA`;
   - or place the folder inside the TWS100 project as `Data/`.
5. Check: `tws.checkData('D:\TWS100_data')` lists each dataset as found or missing.

No absolute paths are stored anywhere. All paths in `config/datasets.json` and in the manifest are relative to the data folder.

## 2. Layout

```
<data folder>/
  GRACE/            JPL, CSR, GFSC (GSFC mascons), GFZ
  Precipitation/    ERA5, GPCP, IMD (not included, see 4)
  Reconstructed_TWSA/
                    Humphrey_2019 (6 files), Palazzoli_2025 (4), Li_2021, Mandal_2025, Deng_2023
  This_Study/       TWS100 reconstructions for the Godavari basin (7 files)
  GLDAS/            GLDAS_NOAH, GLDAS_CLSM, GLDAS_VIC_LSM (GLDAS-2.0 1948-2014 and GLDAS-2.1 2000-2024 each)
  River_Shps/       basin layers (174 and 520 major basins, Indian basins, Godavari basin and sub-basins)
  World_Countries/  country boundaries
  CGWB/             well tables (not included, see 4)
```

## 3. Datasets

Units are those stored in the files. The app converts every series to mm at load time (section 5).

| Group | Dataset | Period | Grid | Units in file | Reference |
|---|---|---|---|---|---|
| GRACE | JPL mascon RL06.3 v04 CRI (`lwe_thickness`) | 2002-04 to 2025-08 | 0.5 deg (3 deg mascons) | cm | Watkins et al. (2015); Wiese et al. (2016) |
| GRACE | CSR mascon RL06.3 (`lwe_thickness`) | 2002-04 to 2026 | 0.25 deg | cm | Save et al. (2016) |
| GRACE | GSFC mascon RL06 v2.0 (`lwe_thickness`) | 2002-04 to 2026-03 | 0.5 deg | cm | Loomis et al. (2019) |
| GRACE | GFZ Level-3 grid (`lwe_thickness`) | 2002-04 to 2023-05 | 1 deg | mm | GFZ GRACE/GRACE-FO Level-3 product |
| Precipitation | ERA5 monthly total (`tp_monthly_total`) | 1940-01 to 2025-05 | 0.25 deg | mm | Hersbach et al. (2020) |
| Precipitation | GPCP monthly (`tp_monthly_total`) | 1979-01 to 2025-08 | 2.5 deg | mm | Adler et al. (2018) |
| Reconstruction | GRACE-REC, 6 ensemble means (`TWS`) | 1901/1979 to 2014/2019 | 0.5 deg | none (mm per product description) | Humphrey and Gudmundsson (2019) |
| Reconstruction | GRAiCE, 4 variants (`TWSA`) | 1984-01 to 2021-12 | 0.5 deg | cm | Palazzoli et al. (2025) |
| Reconstruction | Li et al. (`lwe_thickness`) | 1979-07 to 2020-06 | 0.5 deg | cm | Li et al. (2021) |
| Reconstruction | Mandal et al. BNML (`bnml_twsa`) | 1960-01 to 2022-12 | 0.5 deg | mm | Mandal et al. (2025) |
| Reconstruction | Deng et al. JPL-ERA5 (`twsa_rec`) | 1981-01 to 2020-06 | 1 deg | attribute says cm, values are mm (see 5) | Deng et al. (2023) |
| This study | ANN, RF, IMD-ANN, IMD-RF, best, LSTM, 1925-2024 ensemble | 1925/1948 to 2023/2024 | 0.5 deg, Godavari | mm | Garai, Abhishek and Chander (in review) |
| GLDAS | NOAH, CLSM, VIC; GLDAS-2.0 and 2.1 monthly | 1948-2014, 2000-2024 | 0.25 deg (NOAH), 1 deg | kg m-2 (water), K, W m-2 and others | Rodell et al. (2004) |
| Boundaries | GRDC major river basins and subsets; Godavari sub-basins; world countries | - | vector | - | GRDC (2020); India-WRIS; Esri |

## 4. Files not included

The terms of these providers do not clearly allow redistribution, so they are not in the Zenodo record. The app works without them; only the features that use them are disabled, and the load report says so.

| Dataset | Source | Put it at |
|---|---|---|
| IMD gridded monthly rainfall, 0.25 deg, 1901-2024 (`RAINFALL`, mm; India only) | India Meteorological Department, Pune (Pai et al., 2014). Convert the daily or annual files into one monthly NetCDF with `RAINFALL`, `LATITUDE`, `LONGITUDE`, `time`. | `Precipitation/IMD/IMD_Monthly_1901_2024.nc` |
| CGWB groundwater levels (depth to water, m bgl; columns `LAT`, `LON`, `POMRB_yyyy`, `PREMON_yyyy`, `MONSOON_yyyy`, `POMKH_yyyy`) | Central Ground Water Board, via India-WRIS | `CGWB/CGWB_GWL_seasonal_wide_1996_2023.xlsx`; optional `CGWB/OB_Wells_Godavari.xlsx` (825 wells used in the paper) and `CGWB/Godavari_1875_Wells.xlsx` |

A file with a newer year range (for example `IMD_Monthly_1901_2025.nc`) is found through the wildcard patterns in `config/datasets.json`.

## 5. Original and derived files

- **Third-party products** (GRACE, ERA5, GPCP, published reconstructions, boundary layers) are the files the authors used, not modified for this package. Their checksums are in `MANIFEST.csv`.
- **GLDAS** (`*_TWS100vars.nc`) are derived files. They hold the subset of variables TWS100 reads (soil moisture layers, snow water equivalent, surface runoff, precipitation, evapotranspiration, and the air temperature, wind, humidity and radiation forcings used by the reconstruction module) plus the coordinates. The values, data types, fill values, attributes, chunking and compression are copied unchanged from the authors' monthly GLDAS compilations, and each copied variable was compared byte by byte with the source after writing (`tools/make_gldas_subset.m`; report in `documentation/audit/gldas_subset_report.csv` of the TWS100 repository). The global attribute `TWS100_source_file` names the source file. The full-variable files are not uploaded; the other variables can be downloaded from NASA GES DISC.
- **This study** files are outputs of the TWS100 paper.

Unit handling in the app: every variable is read with its `units` attribute (case-insensitive). cm is multiplied by 10, m by 1000, kg m-2 is taken as mm of water, and fluxes (kg m-2 s-1, mm/day) are multiplied by the number of seconds or days in each month. Where the attribute is missing or does not fit the quantity, the app does not guess: it uses the units in the registry, or asks the user to confirm them. Two files need a registry entry: GRACE-REC `TWS` (no units attribute, mm) and Deng et al. (attribute cm, values mm; registry `unitsOverride = mm`, checked against the GRACE basin mean).

## 6. Licence

This record is distributed under CC BY 4.0 for the files produced by the authors (This_Study, the GLDAS subsets as a compilation, the manifest and this README). The third-party files keep the terms of their providers; cite the original products (column `reference` in `MANIFEST.csv`) when you use them.

## 7. Size

GRACE, ERA5 and the GLDAS NOAH files are the largest. ERA5 is stored as the original double-precision, uncompressed file; it was not repacked, so its checksum matches the source. `UPLOAD_FILES.csv` gives the size and MD5 of each archive.
