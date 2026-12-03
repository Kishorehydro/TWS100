# TWS100: A GUI application for centennial variations in terrestrial water storage 
**TWS100** is a MATLAB-based user-friendly graphical user interface platform for GRACE/GRACE-FO-based terrestrial water storage (TWS) reconstruction over a century, analyses, comparison with previous reconstruction datasets, spatiotemporal trends and variability, SHAP-based sensitivity assessment, and validation with the ground-based observations.

## 1. Introduction

*TWS100* supports any basin worldwide, with global river basins having catchment areas of more than 63000 sq. km., boundaries, and continental-scale data coverage enabling hydrological assessment across climate zones, regions, and scales. Available in https://zenodo.org/records/17810565?preview=1&token=eyJhbGciOiJIUzUxMiJ9.eyJpZCI6IjljNjZhNWJiLWZjYTktNDQyZC1iZjkyLTY0OTFjZmRmMDBkYyIsImRhdGEiOnt9LCJyYW5kb20iOiI0MGMxZjEzMDIzYTk4MWQxNjA2MzBmY2UzZWJlYWYwMSJ9.ZgILwX9LKdVxvZSyWxexAnPwOeb4lvwA-SpmVp0OUvUybXY57Kg1YZeorPMvtHHEn0uYejTKK2a30-iBdg65Eg 

Global river basin datasets for basin selection, GRACE/GRACE-FO mascon products (JPL, CSR, GSFC), Multiple reconstruction datasets (Humphrey et al., 2019; Li et al., 2021; Deng et al., 2023; Palazzoli et al., 2025; and Mandal et al.,2025), Built-in machine learning reconstruction tools,	SHAP-based explainable sensitivity analysis, and Groundwater storage anomaly validation

The interface requires **minimal to no programming experience**, and all workflows operate on **any basin worldwide**.
## 2. System Requirements
**MATLAB Version**

•	MATLAB **R2024b** or later recommended

•	Fully compatible with Windows / macOS / Linux

**Required Toolboxes**

•	Mapping Toolbox

•	Statistics and Machine Learning Toolbox

•	Signal Processing Toolbox (recommended)

•	Deep Learning Toolbox (optional, for ANN reconstructions)

## 3. Installation
### 3.1 Download the Repository
Download all the files and keep all the data in a folder named 'Data', and keep the TWS100.mlapp in the same folder where the Data folder is saved, then run the TWS100.mlapp
<img width="1692" height="312" alt="image" src="https://github.com/user-attachments/assets/df11d6a1-89fa-48ef-b323-e75d346f2bf0" />

### 3.2 Add the Folder to MATLAB Path
Start MATLAB and run:

addpath(genpath('path_to/TWS100'));

savepath;
### 3.3 Launch the GUI
Launch the graphical interface: **TWS100** or double-click **TWS100.mlapp** in MATLAB’s folder browser.
## 4. Input Data Formats
TWS100 supports:
### 4.1 GRACE/GRACE-FO Mascon Products (NetCDF)
JPL RL06M; CSR RL06M; GSFC RL06M
### 4.2 Reconstruction Datasets (NetCDF)
Five reconstruction datasets, namely, Humphrey et al. 2019 (H19); Li et al., 2021 (L21); Deng et al., 2023 (D23); Palazzoli et al., 2025 (P25); Mandal et al.,2025 (M25), are used for comparison of our reconstructed TWSA. 
### 4.3 Basin Boundaries (shapefile: .shp)
•	HydroBASINS Level 5–7
### 4.4 Other Hydro-meteorological Data
•	Precipitation (IMD, GPCP, ERA5)

•	Soil moisture, Evapotranspiration, Temperature, Runoff, Wind Speed, Relative Humidity, Long-wave and Short-wave Solar Radiation. (For reconstruction)

•	In-situ groundwater level data

## 5. Using the TWS100 GUI
The interface contains five main sections:

### 5.1 Basin Selection dropdown
Use the select basin button
<img width="2000" height="375" alt="image" src="https://github.com/user-attachments/assets/773ecc06-0ab3-41bb-8319-8a1aa4fa29b2" />

•	Click on the basin name

All analyses automatically clip data to the selected basin.
### 5.2 Dataset loading button

Click “**Load Data**” to load all the data automatically.
<img width="2000" height="374" alt="image" src="https://github.com/user-attachments/assets/4215a51e-5692-4b0e-b8a4-53185948bda2" />

## 6. Analytical Modules

### 6.1 Reconstruction Module

Internal Reconstruction Models

<img width="2000" height="375" alt="image" src="https://github.com/user-attachments/assets/1c678130-2316-4c52-805f-3bb215ea5e97" />

•	Random Forest

•	Artificial Neural Network

### 6.2 Comparison

#### 6.2.1 Temporal Options

<img width="2000" height="374" alt="image" src="https://github.com/user-attachments/assets/50f620f7-f057-480b-b8a9-c99fef6fc722" />

#### 6.2.2 Spatial Plot Module

Basin Map Mode: Shows clipped spatial anomalies for the selected basin.
<img width="2000" height="374" alt="image" src="https://github.com/user-attachments/assets/6e2b11a9-d509-4ea4-8f33-42e2660e94cb" />

#### 6.2.3 Regional Mean Module

<img width="2000" height="374" alt="image" src="https://github.com/user-attachments/assets/332e3f44-635d-44e8-b948-75377787de9f" />

**Plot Options:** GRACE (JPL/CSR/GSFC), Reconstruction datasets

### 6.3 Groundwater Storage Anomaly Validation Module
<img width="2000" height="376" alt="image" src="https://github.com/user-attachments/assets/50cf9535-4a9c-490f-8005-5e89951b6780" />

### 6.4 Trend Analysis Module
For using one of these or all the trend please plot at first then check on this option/options. (Should be tempotal plot)

<img width="2000" height="375" alt="image" src="https://github.com/user-attachments/assets/8dd0d8ef-379b-4817-98d4-2a1a5330445f" />

### 6.5 Evaluation Metrics

<img width="2000" height="374" alt="image" src="https://github.com/user-attachments/assets/a81fc7f0-dccc-40d6-9dde-8f4d99dfd11e" />

All metrics will be calculated for the plotted variable (selected time period)

### 6.6 SHAP-Based Sensitivity Module

This module quantifies how much each dataset or model variable contributes to TWSA or reconstruction output. Details about this will be available only after performing reconstruction.
<img width="2000" height="375" alt="image" src="https://github.com/user-attachments/assets/63be691d-e998-4910-8807-410440f0791f" />

## 7. Output and Export Tools
<img width="2000" height="374" alt="image" src="https://github.com/user-attachments/assets/69b06cda-6d3d-4c2a-b91e-569bfd5fd754" />

You can export: Spatial maps, Time series, Regional mean plots, Trend results, Sensitivity outputs, Reconstructed data

in formats: (PNG, TIFF,	PDF,	CSV,	XLSX)

## 8. Troubleshooting
MATLAB says a toolbox is missing

Install the required toolboxes listed in Section 2.

GRACE data not loading

Ensure files are:

•	NetCDF (.nc)

•	HDF5 (.h5)

•	Proper directory structure

Basin not clipping

Verify the HydroBASINS shapefile location.

SHAP analysis errors

Confirm:

•	ML toolbox installed

•	Input variables are numeric and aligned in time

## 9. Best Practices
•	Always inspect spatial maps before interpreting trends.

•	Compare all GRACE centers (JPL, CSR, GSFC) for robustness.

•	Reconstruct multiple basins when validating model performance.

•	Use SHAP to interpret the importance of a variable.

## 10. Citation
If you use this GUI, please cite both the software and the associated article. GitHub's **"Cite this repository"** button (right sidebar) gives the citation in APA and BibTeX, generated from [`CITATION.cff`](CITATION.cff).

**Software**

Garai, N., Abhishek, Chander, S. (2025). *TWS100: Centennial variations in terrestrial water storage, a GUI application* (Version 1.0.0) [Computer software]. https://github.com/Kishorehydro/TWS100

**Article**

Garai, N., Abhishek, Chander, S. Centennial variations in terrestrial water storage: a GUI application. *Journal of Hydrology: Regional Studies* (under review).

```bibtex
@software{garai_tws100_2025,
  author  = {Garai, Nabakishor and Abhishek and Chander, Shard},
  title   = {{TWS100}: Centennial variations in terrestrial water storage, a {GUI} application},
  version = {1.0.0},
  year    = {2025},
  url     = {https://github.com/Kishorehydro/TWS100}
}
```

## 11. Contact
For issues, submit a GitHub issue or contact:

nabakishorofficial@gmail.com

## License
This project is licensed under the MIT License.
