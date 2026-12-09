<p align="center">
  <img src="docs/images/banner.svg" alt="TWS100: century-scale terrestrial water storage reconstruction and groundwater assessment" width="100%">
</p>

<p align="center">
  <a href="https://doi.org/10.5281/zenodo.17810565"><img src="https://zenodo.org/badge/DOI/10.5281/zenodo.17810565.svg" alt="DOI"></a>
  <a href="CHANGELOG.md"><img src="https://img.shields.io/badge/version-2.0.0-1f6feb.svg" alt="Version 2.0.0"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-2ea44f.svg" alt="License: MIT"></a>
  <img src="https://img.shields.io/badge/MATLAB-R2024b%2B-e16737.svg" alt="MATLAB R2024b+">
  <img src="https://img.shields.io/badge/standalone-Windows%20.exe-0078d4.svg?logo=windows&logoColor=white" alt="Standalone Windows build">
  <img src="https://img.shields.io/badge/case%20study-Godavari%20Basin-127a8a.svg" alt="Case study: Godavari Basin">
</p>

<p align="center">
  <a href="#-quick-start">Quick start</a> ·
  <a href="#-what-it-does">What it does</a> ·
  <a href="#-new-in-version-2">New in v2</a> ·
  <a href="#-workflow">Workflow</a> ·
  <a href="#-data">Data</a> ·
  <a href="#-using-the-gui">Using the GUI</a> ·
  <a href="#-citation">Citation</a>
</p>

---

**TWS100** is a MATLAB App Designer application for reconstructing and analysing GRACE/GRACE-FO terrestrial water storage anomalies (TWSA) over a river basin. It extends the GRACE record back to 1925, benchmarks the result against GRACE and five published reconstructions, and checks the derived groundwater storage anomalies against observation wells. Version 2 adds an uncertainty band following Humphrey and Gudmundsson (2019), anomaly and baseline options, and automatic data location with a load report. Everything runs from one window, with no programming needed.

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/images/godavari_twsa_1925_2024_dark.png">
    <img src="docs/images/godavari_twsa_1925_2024_light.png" alt="Basin-mean TWSA for the Godavari Basin, 1925 to 2024, from TWS100, with GRACE/GRACE-FO JPL mascons from 2002" width="100%">
  </picture>
  <br>
  <sub>Basin-mean TWSA for the Godavari Basin from the files in <code>Data/This_Study</code> and <code>Data/GRACE/JPL</code> (area-weighted, monthly).</sub>
</p>

## ✨ What it does

<table>
  <tr>
    <td width="33%" valign="top">
      <h3>🛰️ Reconstruct</h3>
      Train Random Forest or ANN models on the GRACE era and predict TWSA back to 1948, driven by GLDAS and precipitation predictors.
    </td>
    <td width="33%" valign="top">
      <h3>📊 Compare</h3>
      Plot your reconstruction next to JPL, CSR and GSFC mascons and five published reconstructions, as maps, time series or basin means.
    </td>
    <td width="33%" valign="top">
      <h3>💧 Validate groundwater</h3>
      Derive groundwater storage anomalies from GRACE and GLDAS and compare them with CGWB observation wells.
    </td>
  </tr>
  <tr>
    <td valign="top">
      <h3>📈 Trends and uncertainty</h3>
      Fit trends to any plotted series, or run the GRACE-REC ensemble for a 90% band and trends with confidence intervals.
    </td>
    <td valign="top">
      <h3>🎯 Metrics</h3>
      Correlation, NSE and RMSE between any two series over the selected period.
    </td>
    <td valign="top">
      <h3>🔍 Explain</h3>
      SHAP sensitivity analysis shows how much each predictor drives the reconstruction, for the basin or each grid cell.
    </td>
  </tr>
</table>

## 🚀 Quick start

**Option A: in MATLAB (R2024b or later)**

```bash
git clone https://github.com/Kishorehydro/TWS100.git
```

```matlab
cd TWS100      % the folder with TWS100.mlapp, +tws and Data/
TWS100         % or double-click TWS100.mlapp
```

Then **Select Polygon** → choose a basin → **Load Data**. The app finds its input files in `Data/` by itself and shows a summary; **Load report** lists every file with its status and period. Keep the `+tws` folder next to `TWS100.mlapp`.

<details>
<summary><b>Scripted use</b></summary>

```matlab
app = TWS100;
app.selectRegion('Godavari');
app.loadData();
app.TWSA.CheckedNodes = [app.JPLNode app.CSRNode app.GSFCNode];
app.setOptions('Mean', true, 'Values', 'Anomaly (seasonal)', 'Baseline', '2004-2009');
app.setOptions('GWSASource', 'Mean of GRACE');
app.runUncertaintyMethod();
s = app.status();     % region, data period, load report, results
```

</details>

**Option B: standalone, no MATLAB licence (Windows)**

1. Unzip `TWS100.zip`.
2. Run `TWS100/for_redistribution/MyAppInstaller_web.exe`. It installs the free MATLAB Runtime (R2024b) if needed, then TWS100.
3. Copy the `Data/` folder into the folder you start `TWS100.exe` from, then start the program.

> The standalone build in `TWS100.zip` is still version 1.0.0. A v2 build will follow.

<details>
<summary><b>Required MATLAB toolboxes</b></summary>

| Toolbox | Used for |
|---|---|
| Statistics and Machine Learning Toolbox | Random Forest, SHAP (`shapley`) |
| Mapping Toolbox | reading shapefiles, basin clipping, maps |
| Deep Learning Toolbox | ANN reconstruction |
| Signal Processing Toolbox | recommended |

</details>

## 🆕 New in version 2

<p align="center">
  <img src="docs/images/v2_main_window_uncertainty.png" alt="TWS100 v2 main window: seasonal anomalies of JPL, CSR and GSFC with their mean and the GRACE-REC 90% band; GWSA validation against CGWB wells on the right; new options strip at the bottom" width="100%">
</p>

| | |
|---|---|
| 🧭 **Finds the data itself** | Files are located under `Data/` by name or wildcard; a load report lists status, period and grid points for each of the 30 inputs. |
| 🎚️ **Values and baseline** | Absolute values, anomaly from the long-term mean, or seasonal anomaly, relative to a baseline such as `2004-2009`. |
| ➗ **Mean of selected** | Mean and min–max range of all checked TWSA series. |
| 💧 **GWSA from any GRACE product** | JPL, CSR, GSFC or their mean; in-situ depth to water or well-based GWSA anomaly with positive and negative months marked. |
| 🎯 **GRACE-REC uncertainty** | Humphrey and Gudmundsson (2019) model with a spatial AR(1) error ensemble: 90% band on the plot and trends with confidence intervals. |
| 🕒 **Time slider from the data** | Range follows the loaded files (Jan 1901 to Aug 2026 with the full data); Annual and Decadal views fixed. |

<details>
<summary><b>GRACE-REC results window</b></summary>
<br>
<img src="docs/images/v2_grace_rec_results.png" alt="GRACE-REC results window with calibration parameters, trend table and ensemble band against GRACE" width="80%">
</details>

<details>
<summary><b>Groundwater views</b></summary>
<br>
<img src="docs/images/v2_gwsa_anomaly.png" alt="GWSA anomaly view" width="100%">
<img src="docs/images/v2_gwsa_absolute.png" alt="In-situ depth to water view" width="100%">
</details>

The full list of changes is in [CHANGELOG.md](CHANGELOG.md); method notes, run steps and the test checklist are in [docs/v2_guide.md](docs/v2_guide.md).

## 🔄 Workflow

```mermaid
flowchart LR
    A["🗺️ Select basin"] --> B["📂 Load data<br/>GRACE · GLDAS · precipitation"]
    B --> C["🛰️ Reconstruct TWSA<br/>Random Forest / ANN"]
    C --> D["📊 Compare<br/>GRACE + 5 published products"]
    C --> E["🔍 SHAP sensitivity"]
    B --> U["🎯 GRACE-REC<br/>90% band + trend CI"]
    U --> H
    D --> F["📈 Trends & metrics"]
    B --> G["💧 GWSA vs CGWB wells"]
    D --> H["💾 Export<br/>PNG · TIFF · PDF · CSV · XLSX"]
    F --> H
    G --> H
    E --> H
```

## 🗂️ Repository layout

```
TWS100/
├── TWS100.mlapp             ← the application (v2)
├── +tws/                    ← numerical routines the app calls (keep next to the app)
├── Data/                    ← Godavari input data (see Data/README.md)
├── tests/                   ← automated app test and +tws self-test
├── tools/                   ← make_basin_subsets.m: cut basin subsets from global files
├── src/                     ← plain-text copy of the app code for reading on GitHub
├── docs/                    ← v2 guide and README figures
├── TWS100.prj               ← packaging project for the standalone build
├── TWS100.zip               ← Windows standalone build (v1.0.0, MATLAB Runtime)
├── twsa_reconstruction.zip  ← Python version of the reconstruction pipeline
├── CHANGELOG.md
├── CITATION.cff
└── LICENSE
```

## 🌍 Data

`Data/` holds Godavari-basin subsets of every input so the repository stays small. [`Data/README.md`](Data/README.md) lists each file with its variable, period, the path the app reads, and where to download the full product.

| Group | Products | Period in this repository |
|---|---|---|
| 🛰️ GRACE/GRACE-FO mascons | JPL RL06.3 v04 CRI, CSR RL06.3, GSFC RL06 v2.0, GFZ | from 2002-04 (to 2023-05 … 2025-01 by product) |
| 🌧️ Precipitation | IMD 0.25°, GPCP, ERA5 | IMD 1901–2023, GPCP 1979–2025, ERA5 1940–2025 |
| 🌱 Land surface model | GLDAS Noah 2.0 + 2.1 on the JPL grid | 1948–2024 |
| 📚 Published reconstructions | Humphrey & Gudmundsson (2019), Li et al. (2021), Deng et al. (2023), Palazzoli et al. (2025), Mandal et al. (2025) | 1901–2022 by product |
| 💧 In-situ groundwater | CGWB observation wells, seasonal depth to water | 2002–2018 |
| ⭐ This study | RF and ANN reconstructions; merged 1925–2024 series | 1925–2024 |

## 💻 Using the GUI

<details open>
<summary><b>1 · Select a basin and load data</b></summary>
<br>
Choose a basin with <b>Select Polygon</b>; every analysis is clipped to it. Then click <b>Load Data</b>.
<br><br>
<img src="https://github.com/user-attachments/assets/773ecc06-0ab3-41bb-8319-8a1aa4fa29b2" alt="Basin selection" width="100%">
<img src="https://github.com/user-attachments/assets/4215a51e-5692-4b0e-b8a4-53185948bda2" alt="Load data" width="100%">
</details>

<details>
<summary><b>2 · Reconstruction</b></summary>
<br>
Train Random Forest or ANN models on the GRACE period and predict TWSA back in time. Results can be saved per grid cell and as basin averages.
<br><br>
<img src="https://github.com/user-attachments/assets/1c678130-2316-4c52-805f-3bb215ea5e97" alt="Reconstruction module" width="100%">
</details>

<details>
<summary><b>3 · Comparison: temporal, spatial and regional mean</b></summary>
<br>
<img src="https://github.com/user-attachments/assets/50f620f7-f057-480b-b8a9-c99fef6fc722" alt="Temporal comparison" width="100%">
<img src="https://github.com/user-attachments/assets/6e2b11a9-d509-4ea4-8f33-42e2660e94cb" alt="Spatial comparison" width="100%">
<img src="https://github.com/user-attachments/assets/332e3f44-635d-44e8-b948-75377787de9f" alt="Regional mean" width="100%">
</details>

<details>
<summary><b>4 · Groundwater storage anomaly validation</b></summary>
<br>
Compute GWSA from GRACE and GLDAS and compare it with GWSA from CGWB wells, as maps and time series.
<br><br>
<img src="https://github.com/user-attachments/assets/50cf9535-4a9c-490f-8005-5e89951b6780" alt="GWSA validation" width="100%">
</details>

<details>
<summary><b>5 · Trend analysis</b></summary>
<br>
Plot a time series first, then tick one or more trend options.
<br><br>
<img src="https://github.com/user-attachments/assets/8dd0d8ef-379b-4817-98d4-2a1a5330445f" alt="Trend analysis" width="100%">
</details>

<details>
<summary><b>6 · Evaluation metrics</b></summary>
<br>
r, NSE and RMSE for the plotted series over the selected period.
<br><br>
<img src="https://github.com/user-attachments/assets/a81fc7f0-dccc-40d6-9dde-8f4d99dfd11e" alt="Evaluation metrics" width="100%">
</details>

<details>
<summary><b>7 · SHAP sensitivity analysis</b></summary>
<br>
Available after a reconstruction. Shows each predictor's contribution to the reconstructed TWSA, for the basin average or individual grid cells.
<br><br>
<img src="https://github.com/user-attachments/assets/63be691d-e998-4910-8807-410440f0791f" alt="SHAP sensitivity" width="100%">
</details>

<details>
<summary><b>8 · Export</b></summary>
<br>
Maps, time series, regional means, trends, sensitivity results and reconstructed fields export as PNG, TIFF or PDF figures and CSV or XLSX tables, written to MATLAB's current folder.
<br><br>
<img src="https://github.com/user-attachments/assets/69b06cda-6d3d-4c2a-b91e-569bfd5fd754" alt="Export options" width="100%">
</details>

## 🛠️ Troubleshooting

| Problem | What to check |
|---|---|
| "Undefined function" or a toolbox error | Install the toolboxes listed under [Quick start](#-quick-start). |
| A dataset is missing or red in the load report | Check the file is under `Data/` at the path listed in [`Data/README.md`](Data/README.md); the report gives the exact message. |
| `Undefined variable "tws"` | Keep the `+tws` folder next to `TWS100.mlapp`. |
| GWSA or uncertainty unavailable | These need GLDAS NOAH 2.0/2.1 files; see the GLDAS note in [`Data/README.md`](Data/README.md). |
| The basin does not clip | The basin shapefile must be in `Data/River_Shps/`. |
| SHAP analysis fails | Run a reconstruction first; SHAP needs the models trained in that session. |

## ✅ Tests

```matlab
run('tests/tws_selftest.m')   % checks the +tws functions on the Godavari data
run('tests/tws_app_test.m')   % drives the app through the v2 features and saves screenshots
```

Logs and screenshots are written to `tests/output/`. The checklist of what each test covers is in [docs/v2_guide.md](docs/v2_guide.md#7-test-checklist).

## 📖 Citation

If you use TWS100, please cite the software:

> Garai, N., Abhishek, and Chander, S. (2025). *TWS100: An open-source GUI for multi-decadal terrestrial water storage anomaly reconstruction and groundwater assessment* (Version 1.0.0) [Computer software]. Zenodo. https://doi.org/10.5281/zenodo.17810565

<details>
<summary>BibTeX</summary>

```bibtex
@software{garai_tws100_2025,
  author    = {Garai, Nabakishor and Abhishek and Chander, Shard},
  title     = {{TWS100}: An open-source {GUI} for multi-decadal terrestrial water storage anomaly reconstruction and groundwater assessment},
  year      = {2025},
  version   = {1.0.0},
  publisher = {Zenodo},
  doi       = {10.5281/zenodo.17810565},
  url       = {https://github.com/Kishorehydro/TWS100}
}
```

</details>

The accompanying paper is under review in the *Journal of Hydrology: Regional Studies*; this section will carry the full reference once it is published. GitHub's **Cite this repository** button uses [`CITATION.cff`](CITATION.cff). Please also cite the datasets you use (see [`Data/README.md`](Data/README.md)).

## 📬 License and contact

Released under the [MIT License](LICENSE). Questions and bug reports: open a [GitHub issue](https://github.com/Kishorehydro/TWS100/issues) or write to nabakishorofficial@gmail.com.

<p align="center"><sub>Nabakishor Garai · Abhishek · Shard Chander</sub></p>
