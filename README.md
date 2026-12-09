<div align="center">

# TWS100

**An open-source MATLAB GUI for multi-decadal terrestrial water storage anomaly (TWSA) reconstruction and groundwater assessment**

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.17810565.svg)](https://doi.org/10.5281/zenodo.17810565)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
![MATLAB R2024b+](https://img.shields.io/badge/MATLAB-R2024b%2B-orange.svg)

</div>

TWS100 is a MATLAB App Designer application for working with GRACE/GRACE-FO terrestrial water storage anomalies over a river basin. From one window it can:

- reconstruct TWSA before and between the GRACE missions with Random Forest or an artificial neural network (ANN), driven by GLDAS and precipitation predictors;
- compare the reconstruction with GRACE mascons (JPL, CSR, GSFC) and five published reconstructions (Humphrey and Gudmundsson, 2019; Li et al., 2021; Deng et al., 2023; Palazzoli et al., 2025; Mandal et al., 2025) as maps, time series and basin means;
- derive groundwater storage anomalies (GWSA) and check them against in-situ CGWB well observations;
- compute trends and evaluation metrics (r, NSE, RMSE) for any plotted period;
- run SHAP-based sensitivity analysis on the trained models;
- export figures (PNG, TIFF, PDF) and tables (CSV, XLSX).

The case study shipped with this repository is the **Godavari River Basin, India**. The basin selector uses a global layer of major river basins (≥ 65,000 km²), so the same workflow can be applied elsewhere once the input data for that region are in place.

<img width="1692" height="312" alt="TWS100 main window" src="https://github.com/user-attachments/assets/df11d6a1-89fa-48ef-b323-e75d346f2bf0" />

---

## Contents

1. [Repository layout](#1-repository-layout)
2. [Requirements](#2-requirements)
3. [Getting started](#3-getting-started)
4. [Data](#4-data)
5. [Using the GUI](#5-using-the-gui)
6. [Outputs](#6-outputs)
7. [Troubleshooting](#7-troubleshooting)
8. [Citation](#8-citation)
9. [License and contact](#9-license-and-contact)

---

## 1. Repository layout

```
TWS100/
├── TWS100.mlapp            # the application (open or run this in MATLAB)
├── TWS100.prj              # MATLAB packaging project used to build the standalone executable
├── TWS100.zip              # Windows standalone build (needs MATLAB Runtime, no MATLAB licence)
├── twsa_reconstruction.zip # Python version of the reconstruction pipeline
├── Data/                   # Godavari input data in the folder layout the app uses (see Data/README.md)
│   ├── CGWB/               #   in-situ groundwater levels
│   ├── GLDAS/              #   GLDAS Noah predictors on the GRACE grid
│   ├── GRACE/              #   JPL, CSR, GSFC and GFZ mascons
│   ├── Precipitation/      #   IMD, GPCP, ERA5
│   ├── Reconstructed_TWSA/ #   five published reconstructions used for benchmarking
│   ├── River_Shps/         #   river network shapefiles
│   └── This_Study/         #   TWSA reconstructed with TWS100
├── src/                    # readable copies of the main functions inside TWS100.mlapp (see src/README.md)
├── CITATION.cff
└── LICENSE
```

## 2. Requirements

| Item | Version / note |
|---|---|
| MATLAB | R2024b or later (the app was built and tested in R2024b) |
| Statistics and Machine Learning Toolbox | required (Random Forest, `shapley`) |
| Mapping Toolbox | required (shapefile reading, basin clipping, maps) |
| Deep Learning Toolbox | required for ANN reconstruction |
| Signal Processing Toolbox | recommended |
| Operating system | Windows, macOS or Linux for the `.mlapp`; Windows for the standalone `.exe` |

## 3. Getting started

### 3.1 Run the app in MATLAB

```bash
git clone https://github.com/Kishorehydro/TWS100.git
```

or use **Code → Download ZIP** and unzip it.

In MATLAB:

```matlab
cd path/to/TWS100      % the folder that contains TWS100.mlapp and Data/
TWS100                 % or double-click TWS100.mlapp in the Current Folder browser
```

The app reads its inputs through relative paths such as `./Data/GRACE/...`, so MATLAB's current folder must be the repository root when you launch it. Keep `TWS100.mlapp` and the `Data/` folder side by side.

### 3.2 Run the standalone executable (Windows, no MATLAB licence)

1. Unzip `TWS100.zip`.
2. Run `TWS100/for_redistribution/MyAppInstaller_web.exe`. The installer downloads and installs the free MATLAB Runtime (R2024b) if it is not already present, then installs TWS100.
3. Copy the `Data/` folder into the folder you start `TWS100.exe` from, then start the program.

If the Runtime is already installed, `TWS100/for_redistribution_files_only/TWS100.exe` can be run directly.

## 4. Data

`Data/` holds Godavari-basin subsets of every input, so the repository stays small enough to clone. [`Data/README.md`](Data/README.md) lists each file with its variable names, period and source, and gives the download locations of the full products for users who want to work on another basin.

| Group | Products | Period in this repository |
|---|---|---|
| GRACE/GRACE-FO mascons | JPL RL06.3 v04 CRI, CSR RL06.3, GSFC RL06 v2.0, GFZ | 2002-04 onward (to 2023-05 … 2025-01, by product) |
| Precipitation | IMD 0.25°, GPCP, ERA5 | IMD 1901–2023, GPCP 1979–2025, ERA5 1940–2025 |
| Land surface model | GLDAS Noah (2.0 + 2.1), regridded to the JPL grid | 1948–2024 |
| Published reconstructions | Humphrey and Gudmundsson (2019), Li et al. (2021), Deng et al. (2023), Palazzoli et al. (2025), Mandal et al. (2025) | 1901–2022, by product |
| In-situ groundwater | CGWB observation wells, seasonal depth to water level | 2002–2018 |
| This study | RF and ANN reconstructions (files with `IMD` in the name use IMD precipitation as a predictor); merged 1925–2024 series | 1925–2024 |

## 5. Using the GUI

### 5.1 Select a basin and load data

Choose a basin from **Select Basin**. All analyses are clipped to the selected basin.

<img width="2000" height="375" alt="Basin selection" src="https://github.com/user-attachments/assets/773ecc06-0ab3-41bb-8319-8a1aa4fa29b2" />

Click **Load Data** to read the GRACE, precipitation, GLDAS and reconstruction files.

<img width="2000" height="374" alt="Load data" src="https://github.com/user-attachments/assets/4215a51e-5692-4b0e-b8a4-53185948bda2" />

### 5.2 Reconstruction

Train Random Forest or ANN models on the GRACE period and predict TWSA back in time. Results can be saved per grid cell and as basin averages.

<img width="2000" height="375" alt="Reconstruction module" src="https://github.com/user-attachments/assets/1c678130-2316-4c52-805f-3bb215ea5e97" />

### 5.3 Comparison

Plot GRACE, the TWS100 reconstruction and the published reconstructions together.

- **Temporal**: basin-mean time series.

  <img width="2000" height="374" alt="Temporal comparison" src="https://github.com/user-attachments/assets/50f620f7-f057-480b-b8a9-c99fef6fc722" />

- **Spatial**: maps of the anomalies clipped to the basin.

  <img width="2000" height="374" alt="Spatial comparison" src="https://github.com/user-attachments/assets/6e2b11a9-d509-4ea4-8f33-42e2660e94cb" />

- **Regional mean**: area-weighted basin means for the selected products.

  <img width="2000" height="374" alt="Regional mean" src="https://github.com/user-attachments/assets/332e3f44-635d-44e8-b948-75377787de9f" />

### 5.4 Groundwater storage anomaly validation

Compute GWSA from GRACE and GLDAS and compare it with GWSA from CGWB wells, as maps and time series.

<img width="2000" height="376" alt="GWSA validation" src="https://github.com/user-attachments/assets/50cf9535-4a9c-490f-8005-5e89951b6780" />

### 5.5 Trend analysis

Plot a time series first, then tick one or more trend options. Trends are computed on the plotted series.

<img width="2000" height="375" alt="Trend analysis" src="https://github.com/user-attachments/assets/8dd0d8ef-379b-4817-98d4-2a1a5330445f" />

### 5.6 Evaluation metrics

Correlation coefficient, NSE and RMSE are computed for the plotted series over the selected period.

<img width="2000" height="374" alt="Evaluation metrics" src="https://github.com/user-attachments/assets/a81fc7f0-dccc-40d6-9dde-8f4d99dfd11e" />

### 5.7 SHAP sensitivity analysis

Available after a reconstruction has been run. Shows how much each predictor contributes to the reconstructed TWSA, for the basin average or for individual grid cells.

<img width="2000" height="375" alt="SHAP sensitivity" src="https://github.com/user-attachments/assets/63be691d-e998-4910-8807-410440f0791f" />

## 6. Outputs

<img width="2000" height="374" alt="Export options" src="https://github.com/user-attachments/assets/69b06cda-6d3d-4c2a-b91e-569bfd5fd754" />

Maps, time series, regional means, trend results, sensitivity results and reconstructed fields can be exported as PNG, TIFF or PDF figures and CSV or XLSX tables. Exported files are written to MATLAB's current folder.

## 7. Troubleshooting

| Problem | What to check |
|---|---|
| "Undefined function" or a toolbox error | Install the toolboxes in [Section 2](#2-requirements). |
| A data file is not found | MATLAB's current folder must be the repository root, and the file must be at the path listed in [`Data/README.md`](Data/README.md). |
| The basin does not clip | The basin shapefile must be in `Data/River_Shps/`. |
| SHAP analysis fails | Run a reconstruction first; SHAP needs the trained models from that session. |

## 8. Citation

If you use TWS100, please cite the software:

> Garai, N., Abhishek, and Chander, S. (2025). *TWS100: An open-source GUI for multi-decadal terrestrial water storage anomaly reconstruction and groundwater assessment* (Version 1.0.0) [Computer software]. Zenodo. https://doi.org/10.5281/zenodo.17810565

The accompanying paper is under review in the *Journal of Hydrology: Regional Studies*. This section will be updated with the full reference once it is published. A machine-readable citation is in [`CITATION.cff`](CITATION.cff); GitHub shows it under **Cite this repository**.

Please also cite the original datasets you use (see [`Data/README.md`](Data/README.md)).

## 9. License and contact

Released under the [MIT License](LICENSE).

Questions and bug reports: open a [GitHub issue](https://github.com/Kishorehydro/TWS100/issues) or write to nabakishorofficial@gmail.com.

Authors: Nabakishor Garai, Abhishek and Shard Chander.
