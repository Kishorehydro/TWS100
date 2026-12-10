# TWS100

TWS100 is a MATLAB App Designer tool for terrestrial water storage anomalies (TWSA). It reads GRACE/GRACE-FO mascon solutions, published TWSA reconstructions, the reconstructions of the TWS100 paper, precipitation products, GLDAS land-surface storage and CGWB well levels for any region you choose. It plots them as monthly, annual or decadal series or as maps. The analyses are GRACE-derived groundwater storage anomalies (GWSA), trends, evaluation metrics, the GRACE-REC uncertainty method of Humphrey and Gudmundsson (2019), and a machine-learning reconstruction module.

The code is on GitHub. The input data (about 27 GB) are on Zenodo and are downloaded separately; see [Data](#data).

![TWS100 main window: Godavari basin, published reconstructions and GRACE mascons with their mean and range](documentation/images/tws100_godavari_monthly.jpg)

| | |
|---|---|
| ![GRACE mascons with IMD rainfall](documentation/images/tws100_grace_precipitation.jpg) | ![TWSA map and GRACE GWSA against CGWB wells](documentation/images/tws100_spatial_gwsa.jpg) |
| GRACE mascons (JPL, CSR, GSFC) with IMD rainfall on the inverted right axis | TWSA map of the basin and GRACE-derived GWSA against CGWB well levels |
| ![GRACE-REC uncertainty band](documentation/images/tws100_grace_rec_uncertainty.jpg) | ![Trend view](documentation/images/tws100_trend.jpg) |
| GRACE-REC model (Humphrey and Gudmundsson, 2019) with its 90% band | Trend analysis |
| ![India](documentation/images/tws100_region_india.jpg) | ![Amazon basin](documentation/images/tws100_region_amazon.jpg) |
| Any region: India from the country layer | Amazon basin from the 174 major basins |

The load report lists, for every dataset, the variable read, the units found in the file, where the units came from and the conversion applied:

![Load report](documentation/images/tws100_load_report.jpg)

## Requirements

- MATLAB R2021a or later. Tested with R2024b, Update 6.
- Mapping Toolbox (`shaperead`, `projcrs`, `projinv`).
- Statistics and Machine Learning Toolbox and Deep Learning Toolbox for the reconstruction module only.

## Installation

1. Download or clone this repository. Keep the folder structure: `TWS100.mlapp` needs `src/` and `config/` next to it.
2. Download the data from Zenodo (see below) and unzip them anywhere.
3. Open MATLAB in the repository folder and run `TWS100`, or double-click `TWS100.mlapp`.
4. In the app, press **Data folder...** and choose the unzipped data folder. The choice is remembered.

The app takes the first of these data folders that exists:

1. the folder chosen with **Data folder...** in the app (or `app.setDataFolder` in scripts);
2. the environment variable `TWS100_DATA`;
3. the folder saved with `tws.setDataRoot('D:\TWS100_data')`.

A folder set in one of these ways is used on its own (with its `Data/` or `data/` subfolder), so a file missing there is reported as missing and is not taken from another copy. If no folder is set, the app looks in `data/` or `Data/` next to `TWS100.mlapp` (each also with a nested `Data/`) and then in the current MATLAB folder.

`tws.checkData` lists every file the app can read, where it was found and which are missing. **Check data** in the app shows the same table.

## Data

The datasets, their files, variables, units, periods, references and licences are listed in `config/datasets.json`. A readable version is in `documentation/datasets.md`.

Code and data are kept apart. GitHub holds the code and documentation; the input data are one Zenodo dataset record, **TWS100 input data** (DOI [10.5281/zenodo.25038017](https://doi.org/10.5281/zenodo.25038017); the DOI is reserved and resolves once the record is published, after the paper is accepted). The record holds one ZIP archive per data group (GRACE, precipitation, published reconstructions, TWS100 reconstructions, boundary layers, and one archive for each GLDAS model), with `README.md`, `MANIFEST.csv` and `manifest.json` listing every file with its size and MD5 checksum. Download all archives and unzip them into one folder.

The GLDAS files in the record are variable subsets of the authors' monthly GLDAS-2.0 and 2.1 compilations: they keep only the variables the app reads, with values, data types, fill values and compression copied unchanged and checked byte by byte against the source (`tools/make_gldas_subset.m`). This brings the GLDAS files from about 30 GB to about 9 GB.

Software releases are archived on Zenodo as well (v1.0.0: https://doi.org/10.5281/zenodo.17810565).

IMD gridded rainfall and CGWB well levels are not redistributed. Their licences do not clearly allow it. `data/README.md` explains where to obtain them and where to put them. Without them the app runs, but there is no IMD precipitation and no in-situ groundwater for India.

After downloading, the data folder looks like this:

```
TWS100_data/
  GRACE/  Precipitation/  Reconstructed_TWSA/  This_Study/
  River_Shps/  World_Countries/  CGWB/ (your own copy)
  GLDAS/GLDAS_NOAH/  GLDAS/GLDAS_CLSM/  GLDAS/GLDAS_VIC_LSM/
```

## Using the app

1. **Region.** Press **Select region...** and pick a boundary layer, then a feature. The layers are:
   - the 174 major river basins (at least 65,000 km²);
   - the 520 GRDC basins;
   - 11 Indian basins;
   - the Godavari basin and its sub-basins;
   - world countries;
   - your own shapefile.

   Projected shapefiles are converted to longitude/latitude.
2. **Data.** Press **Load data**. Every dataset in the registry is read for the region's bounding box, clipped to the polygon and converted to mm. **Load report** shows what was loaded, the period and units, and why anything was skipped. A dataset whose domain does not cover the region is reported as "no coverage"; for example, IMD covers India only.
3. **View.** Tick datasets in the strip under the plot. Choose Temporal or Spatial, and Monthly, Annual or Decadal. Values can be shown as absolute values or as anomalies about a baseline, and you can add the mean and range of the ticked TWSA series. The time slider follows the loaded data.
4. **Analysis.** Validation (CGWB wells against GRACE GWSA), Trend, Evaluation metrics and the GRACE-REC uncertainty method.
5. **Export.** Export the current plot.

The **Groundwater wells** list in the sidebar selects the well table. The options are:

- the national CGWB table (default);
- the 825-well Godavari set used in the paper;
- the Godavari set after quality control.

### Adding a dataset

Tick **Provide_data** in a group, or press **Inspect NetCDF...**, and choose a NetCDF file. The app reads the file's metadata (dimensions, coordinates, time axis and calendar, variables with their units, long_name, standard_name, fill value, scale factor and offset, storage type and compression) and shows it in a table. It proposes the variable that best matches the quantity (for example TWSA or precipitation) from its standard_name, name, long_name and units, and the units it found. You confirm or change the variable and the units before the entry is saved to `config/user_datasets.json`. You can also add an entry to that file by hand, using the fields of `config/datasets.json`, or with `tws.addUserEntry`.

### Metadata and units

Every dataset, built-in or added, is read the same way:

- Latitude, longitude and time are found from CF attributes (`standard_name`, `axis`, `units`) and then from common names (`lat`, `latitude`, `LATITUDE`, `y`, ...). Time units such as `days since`, `hours since` or `months since` are decoded; a non-Gregorian calendar (for example 365_day) is reported as a warning, because dates are decoded as Gregorian.
- If the registry variable is not in the file, the variable is identified from its metadata. When two or more variables fit equally well, nothing is loaded: the load report says "variable unconfirmed" and lists the candidates, and **Confirm variable / units...** lets you choose.
- Units are converted to one internal standard: mm of water for storage and mm/month for fluxes. cm is multiplied by 10, m by 1000, kg m-2 is taken as mm; rates (kg m-2 s-1, mm/day) are multiplied by the seconds or days in each month. Units are taken from the file, then from the registry (`units`, or `unitsOverride` when the attribute is known to be wrong).
- If units are missing, unknown or do not fit the quantity (for example kg m-2 s-1 for TWSA), the app does not guess. The dataset is reported as "units unconfirmed" and is loaded only after you confirm the units.
- The load report shows, for each dataset, the variable used, the units in the file, where the units came from and the conversion applied.

### Scripting

```matlab
app = TWS100;
app.setDataFolder('D:\TWS100_data');
app.selectRegion('Amazon', 'MRB174');      % or 'India','COUNTRIES', or a [lon lat] polygon
app.loadData();
app.TWSA.CheckedNodes = [app.JPLNode app.CSRNode];
app.setOptions('Values', 'Anomaly (long-term mean)', 'Baseline', '2004-2009');
s = app.status();                            % load report, selected series, GWSA, ...
```

More examples are in `examples/`.

## Repository layout

```
TWS100.mlapp            the app
src/+tws/               functions used by the app (data access, GWSA, GRACE-REC, ...)
config/datasets.json    dataset, boundary-layer and well-file registry
documentation/          user guide, dataset table, Zenodo instructions, test report, change log
examples/               scripted use
tests/                  test scripts (output in tests/output, not versioned)
tools/                  data audit, GLDAS subset, manifest and Zenodo packaging scripts
data/README.md          how to obtain and place the data (data files are not in Git)
```

## Testing

`tests/tws_v3_test.m` loads the Godavari basin and six other regions and boundary layers. It compares GWSA and GRACE-REC results with the previous version, runs the app from a moved copy of the project and runs with an empty data folder. Results are summarised in `documentation/testing_report.md`.

## Citation

Please cite the paper and the software and data records (see `CITATION.cff`). Also cite the original datasets you use; their references are listed in `config/datasets.json`.

- Paper: Garai, N., Abhishek, Chander, S. TWS100: An open-source GUI for multi-decadal TWSA reconstruction and groundwater assessment. *Journal of Hydrology: Regional Studies* (under review).
- Software v1.0.0: https://doi.org/10.5281/zenodo.17810565

## Licence

The code is under the licence in `LICENSE`. Each dataset keeps the licence of its provider (see `config/datasets.json` and `documentation/datasets.md`).
