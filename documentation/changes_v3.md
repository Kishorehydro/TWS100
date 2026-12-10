# TWS100 v3.0.0: problems found and changes made

Inspection date: 10 December 2026. The starting point was TWS100.mlapp v2 (md5 6d1d69e4…), which is kept in `Archieve/TWS100_v3_build_20261210/`.

## Problems found during inspection

| # | Problem | Consequence | Change |
|---|---|---|---|
| 1 | All 30 input files were named in code (`tws.dataPaths`) and searched only under the app folder (`Data/Data`, `Data`) and the current folder. | The app found no data after a Zenodo download, or after moving the data. Adding a dataset meant editing code in several places. | Dataset registry `config/datasets.json`. Data folder: the app choice, else `TWS100_DATA`, else the saved preference; a folder set this way is used on its own. With none set, `data/` next to the app, then the old layout. **Data folder...** and **Check data** buttons. |
| 2 | Each dataset was loaded by its own hard-coded line in the LoadData callback. | Datasets on disk that were not coded were ignored without notice. | One loop over the registry. Datasets without an app property are kept in `app.Extra` and get a tree node in their group. |
| 3 | Not read, although present: GFZ GRACE; This Study `RTWSA_GRACE_Best`, `RTWSA_GRACE_LSTM` and `TWSA_Godavari_1925_2024`; the national CGWB table (29,035 wells, 1996–2023); the Godavari QC well table; the 520-basin GRDC layer; the 11 Indian basins; the Godavari basin and sub-basin layers. | These data could not be used. | All of them are in the registry and loaded or selectable. The intermediate files (merged or regridded GLDAS, regridded IMD, the Deng 174-basin subset) are registered with `load: false`, so they are documented and not silently ignored. |
| 4 | Wells were read only from `OB_Wells_Godavari.xlsx` (825 wells). | No in-situ groundwater for any other Indian basin or state. | Well source list. The default is the national table clipped to the region. The 825-well paper set and the QC set (`flag_retained = 1`) remain selectable. |
| 5 | Regions could only be picked from the 174-basin layer, the country layer or a user shapefile. Projected shapefiles were not converted. | The Godavari sub-basins (projected coordinates) and other layers could not be used. | **Select region...** lists every boundary layer in the registry. `tws.readShapeLonLat` converts projected layers with the `.prj` file. |
| 6 | Grids stored as 0–360° longitude were clipped by shifting the polygon to 0–360°. | A basin crossing the prime meridian (e.g. Niger) was cut wrongly. | Grid longitudes are converted to −180…180° before clipping. Results for regions east of 0° are unchanged. |
| 7 | Units were handled by `10*` factors written at 39 places in the plotting and analysis code (GRACE, Li, Palazzoli: cm). | Error-prone, and new datasets in cm would have been plotted 10× too small. | Values are converted to mm when loaded, from the file's `units` attribute or the registry. All 39 factors were removed. `tws.unitFactor` handles cm, m, mm, kg m⁻² and other units (e.g. K, left unchanged). |
| 8 | The Deng et al. (2023) file declares `units = cm`, but its values are mm. Read as cm, the Godavari basin mean is 9.2× the GRACE mean; read as mm, the ratio is 0.92. | During inspection this looked like an app bug. The test showed that the v2 handling (no factor) was right. | Registry field `unitsOverride: mm` for Deng. The load report states that the file says "cm" and the registry sets mm. |
| 9 | Fixed layout of 1303 × 1031 px, with mixed fonts ("Times New Romant" typo), coloured tree backgrounds, no headings, plot fonts scaled to the screen size, and v2 options squeezed into a strip. | Cluttered. The window was larger than many laptop screens, and the plot labels were oversized. | New layout (below). |
| 10 | "Provide_data" nodes did nothing. | It was not possible to add a dataset from the app. | They open a dialog that registers a NetCDF file (or a well table) in `config/user_datasets.json`. |
| 11 | Missing files and regions outside a dataset's domain produced generic warnings. Empty series were plotted as nothing. | It was unclear why a ticked dataset showed no line. | Status per dataset (loaded / missing file / no coverage / error) in the load report. A status-line message appears when a ticked series is empty. |
| 12 | With precipitation on the right y-axis, the time-axis tick positions were reset but the year labels kept, so the labels were shifted (e.g. 1901–1961 for data to 2026). Left-axis ticks were values such as 342, 209, 76. | Plots with precipitation showed wrong years on the time axis. | Year ticks are stored and restored after the precipitation axis is drawn (Monthly, Annual, Decadal). Y ticks use steps of 1, 2 or 5 × 10ⁿ. |

## Interface (v3)

- **Header:** app name, a one-line description, and the selected region.
- **Sidebar** in numbered steps:
  1. Region: select a region; region extent.
  2. Data: data folder, check data, well source, load data, load report.
  3. View: plot type, time scale, values, baseline, mean and range.
  4. Analysis: GWSA source, uncertainty band, run GRACE-REC.
  5. Export.
- **Main area:** plot panel; time slider with the selected period; captioned dataset strip (This study, Published reconstructions, GRACE, Precipitation, Validation, Trend, Evaluation); status line.
- **Layout:** grid layouts, so the window resizes. The window opens at up to 94% × 86% of the screen. Interface font is Segoe UI (Windows) or Helvetica. Plots keep Times New Roman, with sizes scaled to the plot panel.
- **How it is built:** the layout is built in code at start-up (`buildLayout`) around the App Designer components. App Designer's Design View still shows the original arrangement; Code View and the running app show the new one. This avoids editing the serialised component model of the `.mlapp`, which can corrupt the file.

## Unchanged

- **Calculations:** GWSA (TWSA − SM − SWE − SW), the GRACE-REC calibration and SAR ensemble, anomalies, trends, evaluation metrics, the reconstruction module and the CGWB in-situ GWSA formula. Tests confirm identical Godavari GWSA ranges and GRACE-REC parameters (see `testing_report.md`).
- **Tree node names and app property names:** scripts and tests written for v2 still work. Public methods added: `setDataFolder`, `setWellSource`, `dataCheck`, `basinMean`. `selectRegion(name, layerId)` accepts any boundary layer.
- **Original data files:** none renamed, moved, changed or deleted.

## Known limitations

- Extra datasets (GFZ, user files, the three additional This Study files) appear in Temporal plots (monthly, annual, decadal) and the mean of selected series. The Spatial view, the trend and the evaluation-metric code still handle only the original named datasets.
- Polygons that cross the 180° meridian are not supported.
- This Study files cover the Godavari basin only, so other regions report "no coverage" for them. This is correct: the reconstructions exist only for Godavari.
- IMD covers India only. Outside India, use ERA5 or GPCP. GRACE-REC uses the mean of the ticked precipitation products. If none is ticked, it uses IMD, or every loaded product when IMD is not available.
