<p align="center">
  <img src="docs/images/banner.svg" alt="TWS100: century-scale terrestrial water storage reconstruction and groundwater assessment" width="100%">
</p>

<p align="center">
  <a href="https://doi.org/10.5281/zenodo.17810565"><img src="https://zenodo.org/badge/DOI/10.5281/zenodo.17810565.svg" alt="Software DOI"></a>
  <a href="https://doi.org/10.5281/zenodo.25038017"><img src="https://img.shields.io/badge/data-10.5281%2Fzenodo.25038017-1682d4.svg" alt="Data DOI"></a>
  <a href="CHANGELOG.md"><img src="https://img.shields.io/badge/version-3.1.0-1f6feb.svg" alt="Version 3.1.0"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-2ea44f.svg" alt="License: MIT"></a>
  <img src="https://img.shields.io/badge/MATLAB-R2021a%2B-e16737.svg" alt="MATLAB R2021a+">
  <img src="https://img.shields.io/badge/regions-any%20basin%20or%20country-127a8a.svg" alt="Any basin or country">
</p>

<p align="center">
  <a href="#-quick-start">Quick start</a> ·
  <a href="#-what-it-does">What it does</a> ·
  <a href="#-new-in-version-3">New in v3</a> ·
  <a href="#-workflow">Workflow</a> ·
  <a href="#-data">Data</a> ·
  <a href="#-using-the-gui">Using the GUI</a> ·
  <a href="#-citation">Citation</a>
</p>

---

**TWS100** is a MATLAB App Designer application for reconstructing and analysing GRACE/GRACE-FO terrestrial water storage anomalies (TWSA). It extends the GRACE record back to 1925 for the Godavari Basin, benchmarks the result against GRACE and five published reconstructions, and checks the derived groundwater storage anomalies (GWSA) against observation wells. Version 3 works for any river basin or country: datasets are listed in a registry, read from their own metadata and converted to mm when loaded. Everything runs from one window, with no programming needed.

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/images/godavari_twsa_1925_2024_dark.png">
    <img src="docs/images/godavari_twsa_1925_2024_light.png" alt="Basin-mean TWSA for the Godavari Basin, 1925 to 2024, from TWS100, with GRACE/GRACE-FO JPL mascons from 2002" width="100%">
  </picture>
  <br>
  <sub>Basin-mean TWSA for the Godavari Basin from the TWS100 reconstruction and the JPL mascons (area-weighted, monthly).</sub>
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
      Plot JPL, CSR, GSFC and GFZ mascons, five published reconstructions and the TWS100 reconstructions as maps, time series or regional means.
    </td>
    <td width="33%" valign="top">
      <h3>💧 Validate groundwater</h3>
      Derive GWSA from GRACE and GLDAS and compare it with CGWB observation wells.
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

**Option A: in MATLAB (R2021a or later, tested with R2024b)**

```bash
git clone https://github.com/Kishorehydro/TWS100.git
```

1. Download the input data from Zenodo ([10.5281/zenodo.25038017](https://doi.org/10.5281/zenodo.25038017)) and unzip all archives into one folder, for example `D:\TWS100_data`.
2. Start the app:

```matlab
cd TWS100      % the folder with TWS100.mlapp, src/ and config/
TWS100         % or double-click TWS100.mlapp
```

3. Press **Data folder...** and choose the unzipped data folder. The choice is remembered.
4. **Select region...** → choose a basin or country → **Load data**. **Load report** lists every dataset with its status, period, variable and units.

Keep `src/` and `config/` next to `TWS100.mlapp`.

<details>
<summary><b>Scripted use</b></summary>

```matlab
app = TWS100;
app.setDataFolder('D:\TWS100_data');
app.selectRegion('Godavari');               % or app.selectRegion('Amazon','MRB174'), ('India','COUNTRIES')
app.loadData();
app.TWSA.CheckedNodes = [app.JPLNode app.CSRNode app.GSFCNode];
app.setOptions('Mean', true, 'Values', 'Anomaly (seasonal)', 'Baseline', '2004-2009');
app.setOptions('GWSASource', 'Mean of GRACE');
app.runUncertaintyMethod();
app.exportPlot('godavari_twsa.png', 12, 5);   % width and height in inches
s = app.status();                            % region, data period, load report, results
```

More examples are in [`examples/`](examples).

</details>

**Option B: standalone, no MATLAB licence (Windows)**

1. Unzip `TWS100.zip`.
2. Run `TWS100/for_redistribution/MyAppInstaller_web.exe`. It installs the free MATLAB Runtime (R2024b) if needed, then TWS100.
3. Copy the data folder into the folder you start `TWS100.exe` from, then start the program.

> The standalone build in `TWS100.zip` is still version 1.0.0.

<details>
<summary><b>Required MATLAB toolboxes</b></summary>

| Toolbox | Used for |
|---|---|
| Mapping Toolbox | reading shapefiles, basin clipping, maps |
| Statistics and Machine Learning Toolbox | Random Forest, SHAP (`shapley`) |
| Deep Learning Toolbox | ANN reconstruction |
| Signal Processing Toolbox | recommended |

</details>

## 🆕 New in version 3

<p align="center">
  <img src="documentation/images/tws100_godavari_monthly.jpg" alt="TWS100 main window: Godavari basin, published reconstructions and GRACE mascons with their mean and range" width="100%">
</p>

| | |
|---|---|
| 🌍 **Any region** | Select a feature from the 174 major river basins, the 520 GRDC basins, 11 Indian basins, the Godavari basin and its sub-basins, world countries or your own shapefile. Projected shapefiles are converted to longitude/latitude. |
| 🗃️ **Dataset registry** | [`config/datasets.json`](config/datasets.json) lists 33 gridded datasets, 6 boundary layers and 3 well tables, with variables, units, periods, references and licences. Your own datasets go in `config/user_datasets.json`. |
| 🧾 **Metadata and units** | Coordinates, time axis, variable and units are read from each file. All series are converted to mm (storage) or mm/month (fluxes). Missing, unknown or unsuitable units are reported for confirmation, not guessed. |
| 📂 **Data folder** | Input data are on Zenodo, separate from the code. **Data folder...** and **Check data** show which files are found. |
| 🧭 **Step guidance** | Controls whose prerequisite is missing are disabled with a tooltip; the status line names the next step. Errors give a short message, with details in `logs/TWS100_log.txt`. |
| 🖼️ **Design View** | The full layout is part of the App Designer design, so Design View shows the interface you see when the app runs. |

<details>
<summary><b>GRACE, rainfall and groundwater</b></summary>
<br>
<img src="documentation/images/tws100_grace_precipitation.jpg" alt="GRACE mascons (JPL, CSR, GSFC) with IMD rainfall on the inverted right axis" width="100%">
<img src="documentation/images/tws100_spatial_gwsa.jpg" alt="TWSA map of the basin and GRACE-derived GWSA against CGWB well levels" width="100%">
</details>

<details>
<summary><b>Any region: India and the Amazon</b></summary>
<br>
<img src="documentation/images/tws100_region_india.jpg" alt="India from the country layer" width="100%">
<img src="documentation/images/tws100_region_amazon.jpg" alt="Amazon basin from the 174 major basins" width="100%">
</details>

<details>
<summary><b>Load report</b></summary>
<br>
For every dataset: the variable read, the units in the file, where the units came from and the conversion applied.
<br><br>
<img src="documentation/images/tws100_load_report.jpg" alt="Load report" width="100%">
</details>

<details>
<summary><b>Adding your own dataset</b></summary>
<br>

Tick **Provide_data** in a group, or press **Inspect NetCDF...**, and choose a NetCDF file. The app shows the file's dimensions, coordinates, time axis and calendar, and variables with their units, long_name, standard_name, fill value, scale factor and offset. It proposes the variable that best matches the quantity and the units it found. You confirm or change both before the entry is saved to `config/user_datasets.json`.

- Latitude, longitude and time are found from CF attributes (`standard_name`, `axis`, `units`) and then from common names (`lat`, `latitude`, `y`, ...). Time units such as `days since`, `hours since` or `months since` are decoded; a non-Gregorian calendar is reported as a warning.
- When two or more variables fit equally well, nothing is loaded: the load report says "variable unconfirmed" and lists the candidates.
- cm is multiplied by 10, m by 1000, kg m-2 is taken as mm; rates (kg m-2 s-1, mm/day) are multiplied by the seconds or days in each month.

</details>

The full list of changes is in [CHANGELOG.md](CHANGELOG.md). Interface checks and error handling are described in [documentation/gui_hardening_v4.md](documentation/gui_hardening_v4.md).

## 🔄 Workflow

```mermaid
flowchart LR
    R["📂 Data folder"] --> A
    A["🗺️ Select region<br/>basin · country · shapefile"] --> B["📥 Load data<br/>GRACE · GLDAS · precipitation"]
    B --> C["🛰️ Reconstruct TWSA<br/>Random Forest / ANN"]
    B --> D["📊 Compare<br/>GRACE + 5 published products"]
    C --> D
    C --> E["🔍 SHAP sensitivity"]
    B --> U["🎯 GRACE-REC<br/>90% band + trend CI"]
    D --> F["📈 Trends & metrics"]
    B --> G["💧 GWSA vs CGWB wells"]
    U --> H["💾 Export<br/>PNG · TIFF · PDF · CSV · XLSX"]
    D --> H
    F --> H
    G --> H
    E --> H
```

## 🗂️ Repository layout

```
TWS100/
├── TWS100.mlapp             ← the application (3.1.0)
├── src/
│   ├── +tws/                ← functions the app calls (data access, units, GWSA, GRACE-REC, ...)
│   └── TWS100_app_code.m    ← plain-text copy of the app code for reading on GitHub
├── config/datasets.json     ← dataset, boundary-layer and well-file registry
├── data/README.md           ← how to obtain and place the data (data files are not in Git)
├── documentation/           ← dataset table, changes, test reports, figures
├── examples/                ← scripted use
├── tests/                   ← interface and calculation tests
├── tools/                   ← data audit, GLDAS subsets, Zenodo packaging
├── docs/                    ← v2 guide and README figures
├── TWS100.prj               ← packaging project for the standalone build
├── TWS100.zip               ← Windows standalone build (v1.0.0, MATLAB Runtime)
├── twsa_reconstruction.zip  ← Python version of the reconstruction pipeline
├── CHANGELOG.md
├── CITATION.cff
└── LICENSE
```

## 🌍 Data

The input data (about 27 GB) are a Zenodo dataset record, **TWS100 input data**, DOI [10.5281/zenodo.25038017](https://doi.org/10.5281/zenodo.25038017). The record holds one ZIP archive per data group, with `README.md`, `MANIFEST.csv` and `manifest.json` listing every file with its size and MD5 checksum. Download all archives and unzip them into one folder. [`data/README.md`](data/README.md) gives the layout and the source of each file, and [`documentation/datasets.md`](documentation/datasets.md) lists every dataset.

| Group | Products | Period |
|---|---|---|
| 🛰️ GRACE/GRACE-FO mascons | JPL RL06.3 v04 CRI, CSR RL06.3, GSFC RL06 v2.0, GFZ | from 2002-04 |
| 🌧️ Precipitation | GPCP, ERA5 (IMD 0.25° obtained separately) | GPCP 1979–2025, ERA5 1940–2025, IMD 1901– |
| 🌱 Land surface models | GLDAS Noah, CLSM and VIC, 2.0 + 2.1 | 1948–2024 |
| 📚 Published reconstructions | Humphrey & Gudmundsson (2019), Li et al. (2021), Deng et al. (2023), Palazzoli et al. (2025), Mandal et al. (2025) | 1901–2022 by product |
| 💧 In-situ groundwater | CGWB observation wells (obtained separately) | 2002–2018 |
| ⭐ This study | RF and ANN reconstructions; merged 1925–2024 series (Godavari) | 1925–2024 |
| 🗺️ Boundaries | 174 and 520 major basins, Indian basins, Godavari and sub-basins, world countries | – |

The GLDAS files are variable subsets of the monthly GLDAS-2.0 and 2.1 files: they keep only the variables the app reads, with values copied unchanged and checked against the source (`tools/make_gldas_subset.m`). IMD gridded rainfall and CGWB well levels are not redistributed; `data/README.md` explains where to obtain them. Without them the app runs, but has no IMD precipitation and no in-situ groundwater for India.

## 💻 Using the GUI

<details open>
<summary><b>1 · Select a region and load data</b></summary>
<br>
Press <b>Select region...</b>, choose a boundary layer and a feature; every analysis is clipped to it. Then press <b>Load data</b>. A dataset whose domain does not cover the region is reported as "no coverage" (IMD covers India only).
<br><br>
<img src="https://github.com/user-attachments/assets/773ecc06-0ab3-41bb-8319-8a1aa4fa29b2" alt="Basin selection" width="100%">
<img src="documentation/images/tws100_load_report.jpg" alt="Load report" width="100%">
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
Tick datasets in the strip under the plot. Choose Temporal or Spatial, and Monthly, Annual or Decadal. Values can be absolute or anomalies about a baseline, and the mean and range of the ticked TWSA series can be added.
<br><br>
<img src="documentation/images/tws100_godavari_monthly.jpg" alt="Temporal comparison" width="100%">
<img src="https://github.com/user-attachments/assets/6e2b11a9-d509-4ea4-8f33-42e2660e94cb" alt="Spatial comparison" width="100%">
</details>

<details>
<summary><b>4 · Groundwater storage anomaly validation</b></summary>
<br>
Compute GWSA from GRACE (JPL, CSR, GSFC or their mean) and GLDAS and compare it with CGWB wells. The <b>Groundwater wells</b> list selects the national CGWB table, the 825-well Godavari set used in the paper, or that set after quality control.
<br><br>
<img src="documentation/images/tws100_spatial_gwsa.jpg" alt="GWSA validation" width="100%">
</details>

<details>
<summary><b>5 · Trend analysis and GRACE-REC uncertainty</b></summary>
<br>
Plot a time series first, then tick one or more trend options. GRACE-REC (Humphrey and Gudmundsson, 2019) adds a 90% band and trends with confidence intervals.
<br><br>
<img src="documentation/images/tws100_trend.jpg" alt="Trend analysis" width="100%">
<img src="documentation/images/tws100_grace_rec_uncertainty.jpg" alt="GRACE-REC uncertainty band" width="100%">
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
Maps, time series, regional means, trends, sensitivity results and reconstructed fields export as PNG, TIFF or PDF figures and CSV or XLSX tables.
<br><br>
<img src="https://github.com/user-attachments/assets/69b06cda-6d3d-4c2a-b91e-569bfd5fd754" alt="Export options" width="100%">
</details>

## 🛠️ Troubleshooting

| Problem | What to check |
|---|---|
| "Undefined function" or a toolbox error | Install the toolboxes listed under [Quick start](#-quick-start). |
| A dataset is missing or red in the load report | Press **Check data**, or run `tws.checkData`, to see where each file is expected. |
| "units unconfirmed" or "variable unconfirmed" | Use **Confirm variable / units...**; the app does not guess. |
| `Undefined variable "tws"` | Keep `src/` next to `TWS100.mlapp`. |
| GWSA or uncertainty unavailable | These need the GLDAS files; see [`data/README.md`](data/README.md). |
| A button is greyed out | Its tooltip names the step that is missing. |
| Any other error | The message gives the cause; details are in `logs/TWS100_log.txt`. |

## ✅ Tests

```matlab
run('tests/tws_v4_workflow_test.m')   % 60 interface steps: wrong order, normal workflow, region and data-folder changes
run('tests/tws_v3_test.m')            % Godavari and six other regions; GWSA and GRACE-REC against version 2
```

Output is written to `tests/output/`. Results are in [documentation/testing_report_v4.md](documentation/testing_report_v4.md) and [documentation/testing_report.md](documentation/testing_report.md).

## 📖 Citation

If you use TWS100, please cite the software:

> Garai, N., Abhishek, and Chander, S. (2025). *TWS100: An open-source GUI for multi-decadal terrestrial water storage anomaly reconstruction and groundwater assessment* (Version 1.0.0) [Computer software]. Zenodo. https://doi.org/10.5281/zenodo.17810565

and the input data:

> Garai, N., Abhishek, and Chander, S. *TWS100 input data* [Data set]. Zenodo. https://doi.org/10.5281/zenodo.25038017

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

@misc{garai_tws100_data,
  author    = {Garai, Nabakishor and Abhishek and Chander, Shard},
  title     = {{TWS100} input data},
  publisher = {Zenodo},
  doi       = {10.5281/zenodo.25038017}
}
```

</details>

The accompanying paper is under review in the *Journal of Hydrology: Regional Studies*; this section will carry the full reference once it is published. GitHub's **Cite this repository** button uses [`CITATION.cff`](CITATION.cff). Please also cite the original datasets you use; their references are in [`config/datasets.json`](config/datasets.json) and [`documentation/datasets.md`](documentation/datasets.md).

## 📬 License and contact

The code is released under the [MIT License](LICENSE). Each dataset keeps the licence of its provider. Questions and bug reports: open a [GitHub issue](https://github.com/Kishorehydro/TWS100/issues) or write to nabakishorofficial@gmail.com.

<p align="center"><sub>Nabakishor Garai · Abhishek · Shard Chander</sub></p>
