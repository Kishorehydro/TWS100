# TWS100 3.2: trends, GWSA, reconstruction results and sensitivity plots

This note lists what changed from 3.1.0, why, and how each change was checked. Test results are in [testing_report_v3.2.md](testing_report_v3.2.md).

## 1. Trend analysis

**Problem in 3.1.0.** The trend code took every line on the main axes that was not dashed. That set included the basin outline and graticule of a Spatial map, precipitation (right axis, mm/month), and the mean line, while it excluded the published reconstructions, which are drawn dashed. The trend line was not added to the legend (the legend is created with `AutoUpdate = 'off'`), the text labels were stacked by line index and could fall outside the axes, and any redraw (changing the time span, the values option or a validation tick) removed the trend lines while the Trend boxes stayed ticked. Slopes were converted to mm/yr from the plot index (months, years or decades), which was correct only for complete series.

**Change.**
- The fitted series are the plotted TWSA series themselves (`SelSeries`, the values as drawn after the Values option), plus the mean of the ticked series when that option is on. Precipitation and map lines are never used.
- Time is converted to decimal years (centre of the month, year or decade), so every slope is in mm/yr on all three time scales.
- Methods: linear (OLS, 95% interval, t test), Sen's slope (Mann-Kendall test with tie correction, 95% interval after Gilbert 1987), polynomial (2nd order curve; reported slope and p from OLS) and LOESS (span 0.5; slope of the curve, no test).
- Trend lines use a darker shade of the series colour (red for black series), solid for linear and dashed for Sen, and are added to the legend.
- One text box in the upper left lists series, method, slope, 95% interval and p.
- Trends are fitted again after every redraw and are also fitted to the groundwater series of the validation plot (GRACE GWSA and CGWB anomalies; the storage terms of the water budget plot are not fitted). The small groundwater plot lists linear and Sen's slope in its text box.
- On Spatial and Regional Mean plots no trend is drawn and the status line says why.
- `app.status().trend` returns all fits (series, axes, method, slope, interval, p, n, period).

**Limitation.** Serial correlation is not removed before the tests, so p values of monthly series are optimistic.

## 2. GWSA = TWSA - SMSA - SWEA - SWSA

**Problem in 3.1.0.** GWSA was computed only when the GRACE validation node was ticked, only from GLDAS-2.1 NOAH, and a missing snow or runoff variable was replaced by zeros without a message. The CLSM soil-moisture variables (surface, root zone, profile) overlap, so summing all `SoilMoi*` variables would count the same water two or three times.

**Change.**
- GWSA is computed during **Load data**, on the GRACE grid, from the product in **GWSA from** (JPL, CSR, GSFC or their mean) and the land surface model in the new **Storage** list (GLDAS-2.1 NOAH, CLSM or VIC).
- Soil moisture: NOAH sum of the four layers (0-200 cm), VIC sum of the three layers, CLSM profile soil moisture `SoilMoist_P_inst` only. SWEA from `SWE_inst`, SWSA from surface runoff `Qs_acc`, used as a proxy for surface water storage.
- Before use, each variable's `units` attribute must be kg m-2 (= mm). A missing variable, another unit, no time overlap or coverage of less than half of the GRACE points stops the calculation; nothing is replaced by zeros. The reason is shown in the status line, the load report and the message window.
- All terms are anomalies from their 2004-2009 mean. GRACE gap months stay gaps.
- The new **Water budget** group in the Validation tree plots TWSA, SMSA, SWEA, SWSA and GWSA together (Temporal) or the trend map of one of them (Spatial).
- Changing **GWSA from** or **Storage** recomputes GWSA.

## 3. Legends, fonts and titles

- One style for every plot: Times New Roman, the same tick, label, legend and title sizes on the main plot, the validation plot and the results window, scaled with the plot panel.
- Legends sit directly below their plot (`southoutside`, horizontal), with as many columns as fit the axes width. This now holds for the groundwater plot, which used `best` before.
- The main plot and maps have a title with the region name. The colorbar of the maps is no longer moved by hand (its labels were cut).
- Axes are placed by their outer box (`OuterPosition`), with the height of the legend or of the map colorbar kept free below it, so the title, axis labels and the legend stay inside the plot panel, also after the groundwater plot has been shown and hidden. (A legend at `southoutside` lies outside the outer box of a `uiaxes`.)
- Map grid: 0.025° as before for basins, coarser for large regions (longer side divided by 400), and the mask uses `tws.inPolygonParts`. The spatial map of India (about 30° wide) took more than 8 minutes with the 0.025° grid (1.4 million cells).
- Maps: the longitude and latitude ticks are set once after drawing (at most five per axis, at whole or half degrees where possible) and labelled in °E/°W and °N/°S. Before, the labels were written once and did not follow the ticks when the axes were resized, so they repeated. A map drawn on the groundwater axes after a time-series plot now resets the datetime axis first.
- Export: the default file name holds region, plot type and time scale; when the validation plot is shown the whole plot panel is exported; resolution 600 dpi with fallbacks.

## 4. Reconstruction (basin average and all points)

- The mode dialog explains both modes: **Basin average** fits one model to the area-weighted mean series; **All points** fits one model per GRACE grid point and keeps the spatial dimension.
- Results go to `results/<Basin_Average|All_Points>_<Region>/` (region name from the selection, never fixed in code): the XLSX tables as before and one MAT file, `TWS100_result_<method>_<GRACE>_<forcing>_<time>.mat`, holding the reconstructed series (model only and GRACE-filled), the GRACE series, the training and testing periods and metrics, coordinates and the sensitivity results.
- After a run, a results window opens: reconstruction against GRACE with the testing period shaded and train/test r and RMSE; for all points also a map of the test correlation per point and a point selector.
- `app.runReconstruction(mode, method, settings)` runs a reconstruction without dialogs (used by the tests).
- Fixed: a second reconstruction in the same session failed, because the GLDAS cache was stored as a struct array.

## 5. Sensitivity: SHAP and permutation importance

**Problem in 3.1.0.** When `shapley` failed, the code filled the per-sample SHAP matrix with copies of the permutation importance, so permutation results could be shown as SHAP. Per-sample SHAP values were not saved, so no beeswarm plot could be drawn.

**Change.**
- SHAP values (`shapley`, 50 training months per point) and the matching feature values are saved per point. If `shapley` fails, no SHAP values are stored.
- Permutation importance is computed for every model as the increase of the training MSE when a feature is shuffled, mean and standard deviation over 5 shuffles.
- **Evaluation > Sensitivity Analysis** and the new **Saved results...** button read the saved results of the selected region: MAT files of 3.2 runs and the older `Feature_Importance_*.xlsx/.csv` tables. The method is read from the file (the Metadata sheet of the XLSX); a table without a recorded method is not shown as SHAP.
- Plots: SHAP beeswarm (sign and magnitude per sample, colour = feature value), mean |SHAP| bars (colour = sign of the relation between feature value and SHAP value), permutation importance as a sorted bar chart with ±1 s.d. error bars. When a result lacks one of these, the tab says what is missing.
- All-points results are shown per point (selector) and as maps of one feature's importance at every point; they are never averaged over space.

## 6. Stale results

When another region is selected, the GWSA budget, the trend fits, the last reconstruction result and the results window of the old region are cleared, together with the loaded data (3.1.0 already cleared the data). Changing **GWSA from** or **Storage** recomputes GWSA at once, also when no groundwater plot is shown.

## 7. Interface

New components in the App Designer design: **Storage** list (step 4), **Saved results...** button (step 4), **Water budget** group with TWSA, SMSA, SWEA, SWSA and GWSA in the Validation tree. The results window closes with the app.
