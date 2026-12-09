# Changelog

## 2.0.0 (December 2026)

Full notes, run steps and the test checklist: [docs/v2_guide.md](docs/v2_guide.md).

### Added
- **Automatic data location.** Input files are found under `Data/` (or `Data/Data/`) next to the app, by exact name or by wildcard, so newer downloads and basin subsets are picked up without editing paths.
- **Load report.** Every dataset gets a status, period, number of grid points and units; failed files are listed in red instead of stopping the load.
- **Values control.** Absolute values, anomaly from the long-term mean, or seasonal anomaly, with an optional baseline period (e.g. `2004-2009`).
- **Mean of selected.** Mean and min–max range of all checked TWSA series, drawn only where two or more series overlap.
- **GWSA source.** GRACE-derived groundwater storage from JPL, CSR, GSFC or the mean of the three.
- **Groundwater views.** In-situ depth to water (reversed axis) or well-based GWSA anomaly with positive and negative months marked.
- **GRACE-REC uncertainty.** The Humphrey and Gudmundsson (2019) method with an AR(1) spatial error ensemble: 90% band on the main plot, and a results window with calibration parameters and trends with confidence intervals.
- **Scripting interface.** `selectRegion`, `loadData`, `setOptions`, `runUncertaintyMethod`, `refresh`, `status`.
- `+tws` package with the numerical routines (27 functions).
- Automated tests: `tests/tws_app_test.m` and `tests/tws_selftest.m`.
- `tools/make_basin_subsets.m` to cut basin subsets from the full global files.

### Changed
- Time slider limits follow the loaded data (currently Jan 1901 to Aug 2026) and move in one-month steps.
- Slider labels update while dragging; plots redraw on release.
- Only the region's bounding box is read from each file.

### Fixed
- Sign of the in-situ GWSA (a deeper water table is now a storage loss).
- GRACE-derived GWSA computed as TWSA − soil moisture − SWE − surface water (Eq. 3) for the chosen product.
- JPL mascon gain factors (`scale_factor`) applied.
- ANN training split uses contiguous blocks (`divideblock`) instead of random months.
- IMD months aligned to the common time axis.
- Trend units reported in mm/yr.
- Annual and Decadal views showed the wrong years.
- Multipart polygons and both longitude conventions handled when clipping.

## 1.0.0 (2025)

First public release. Archived on Zenodo: https://doi.org/10.5281/zenodo.17810565
