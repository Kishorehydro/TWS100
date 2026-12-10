# Changelog

## 3.1.0 (unreleased)

- The layout is part of the App Designer design. Design View shows the interface the user sees, including grids, all controls, tooltips and the 23 callbacks. The start-up code no longer builds or restyles components.
- Workflow checks. An action used before its prerequisite (region, loaded data, a plot, a GRACE-REC run) does not run. The status line names the missing step instead. Controls whose prerequisite is missing are disabled, with a tooltip. The step headings show the current step and the finished ones.
- Error handling. Failures show a short dialog with the cause and what to do. Details go to `logs/TWS100_log.txt`, not to the Command Window. Fixed:
  - the `ylim` error with precipitation only;
  - map plots before loading;
  - the error when a tick was undone;
  - export before a plot;
  - data of the previous region kept after a region change.
- `app.exportPlot(file, width, height)` saves the plot without dialogs.
- Tests: `tests/tws_v4_workflow_test.m` (60 interface steps, wrong order and normal workflow). Calculations are unchanged: GWSA and GRACE-REC for Godavari equal 2.0.0.
- See `documentation/gui_hardening_v4.md` and `documentation/testing_report_v4.md`.
- Input-data DOI 10.5281/zenodo.25038017 (reserved Zenodo record, published after the paper is accepted) added to `README.md`, `data/README.md`, `CITATION.cff` and `.zenodo.json`.

## 3.0.0 (unreleased)

- Dataset registry `config/datasets.json`, with user additions in `config/user_datasets.json`. It lists 33 gridded datasets, 6 boundary layers and 3 well tables. The registry replaces the hard-coded file list.
- Data folder search: the folder chosen in the app, then `TWS100_DATA`, then `tws.setDataRoot`, then `data/` next to the app, then the previous layout. New buttons **Data folder...** and **Check data**, and new function `tws.checkData`.
- All registry datasets are loaded for any region and converted to mm when loaded. The 39 scattered `10*` factors are removed. The Deng (2023) file keeps mm through `unitsOverride`, because its `cm` units attribute does not match its values.
- Datasets that were present but unused are now loaded or selectable:
  - GFZ GRACE;
  - three This Study files;
  - the national CGWB well table and the Godavari QC well table;
  - the 520-basin, Indian-basin, Godavari and Godavari sub-basin layers.
- Region selection from any boundary layer. Projected shapefiles are converted to longitude/latitude.
- Clipping now works for basins that cross the prime meridian.
- "Provide_data" registers your own NetCDF file or well table.
- Load report gives a status for each dataset: loaded, missing file, no coverage or error.
- New interface:
  - header and a sidebar of numbered steps;
  - plot panel and captioned dataset strip;
  - status line;
  - resizable grid layout;
  - plot fonts scaled to the panel.
- Project layout: `src/+tws`, `config/`, `documentation/`, `examples/`, `tests/`, `tools/` and `data/README.md`. GitHub holds the code and one Zenodo record holds the data (`tools/make_data_package.py`, `documentation/zenodo_publishing.md`).
- Metadata-aware reading (`tws.ncInspect`, `tws.identifyVariable`, `tws.unitInfo`, `tws.applyUnits`): coordinates and time found from CF attributes and common names; the variable identified from standard_name, name, long_name and units when the registry name is absent; units converted to mm or mm/month, including rates per second or per day; missing, unknown or unsuitable units are reported as "units unconfirmed" instead of being guessed; ambiguous variables are reported as "variable unconfirmed" with the candidates. New **Inspect NetCDF...** dialog, and a confirmation dialog for variable, quantity and units when a dataset is added or a load needs confirmation. The load report shows the variable used, units in file, where the units came from and the conversion.
- GLDAS CLSM: the soil moisture default now uses `SoilMoist_P_inst` (profile) only. The surface and root-zone layers overlap it and were summed with it before.
- Data folder cleaned: one layout (`GRACE/`, `Precipitation/`, `Reconstructed_TWSA/`, `This_Study/`, `GLDAS/<model>/`, `River_Shps/`, `World_Countries/`, `CGWB/`); duplicates, archives and intermediate products moved to `Data_old/` (not used by the app). GLDAS files replaced by variable subsets (`*_TWS100vars.nc`, values unchanged, checked byte by byte; `tools/make_gldas_subset.m`).
- Results unchanged for Godavari: GWSA ranges and GRACE-REC parameters are identical to 2.0.0 (`documentation/testing_report.md`).

## 2.0.0 (10 Dec 2026)

- Slider range follows the data; mean of selected series; anomaly options; GWSA from JPL, CSR, GSFC or their mean; GRACE-REC uncertainty (Humphrey and Gudmundsson 2019); load report; public scripting API; fixes listed in the v2 guide.

## 1.0.0

- First public release (Zenodo 10.5281/zenodo.17810565).
