# TWS100 3.2 testing report

Tests of the 3.2 changes on the installed `TWS100.mlapp`, MATLAB R2024b (Windows), with the real input data of the Godavari basin. Nothing below was simulated with synthetic data.

## How the tests were run

`tests/tws_v5_workflow_test.m` drives the app through its public API and the callbacks of the real controls (no dialogs). A step passes when no error escapes, nothing is written to the error log (`logs/TWS100_log.txt`), and the checked state holds. Output: `tests/output/v5/v5_workflow_results.csv` and screenshots `w01`–`w14`.

```matlab
R = tws_v5_workflow_test;              % full run, about 55 min (two RF reconstructions)
R = tws_v5_workflow_test([], false);   % without the reconstructions, about 3 min
```

Reconstructions use Random Forest with 100 trees (scripted settings; the dialog default is larger), GRACE JPL, GLDAS forcing only, current month + 2 lags, training 2003–2020, testing 2021–2024, reconstruction 1948–2024. The all-points test uses a 1.1° × 1.1° box inside the Godavari basin (77.5–78.6° E, 18.5–19.6° N; 4 JPL grid points), because SHAP takes 6–10 min per grid point.

## Results

Runs on the installed app:

- **Run 2 (full, build 2)**: all 12 workflows including both reconstructions, 51 of 52 steps passed.
- **Builds 4 to 7 (without reconstructions)**: the 35 steps that do not train models, after each round of fixes: 35 of 35 passed each time. Build 7 is the released app. The reconstruction code did not change after build 2, so the reconstruction steps were not repeated (each full run takes about 55 min). Builds 5 to 7 changed only map drawing and axes layout, found while taking the screenshots.
- **Build 8 (standalone)**: the same 35 steps on the app with the changes for the compiled version (results, user datasets and log in `tws.userRoot`): 35 of 35 passed. The compiled `TWS100.exe` (MATLAB Compiler R2024b, `TWS100.prj`) was then started outside MATLAB with `TWS100_HOME` and `TWS100_DATA` set: it found the data folder and `config/datasets.json` inside the package, selected a basin, loaded 26 of 35 datasets, plotted JPL TWSA and ran GRACE-REC with its results window. Reconstruction and export were not run in the compiled app.
- **Regression**: `tests/tws_v4_workflow_test.m` (60 interface steps of 3.1.0: wrong order, normal workflow, region and data-folder changes) on the 3.2 app (build 4), 60 of 60 passed.

| Workflow (task item) | Run 2, full | Build 7 |
|---|---|---|
| 12 Interface: new controls and their start state | 3 / 3 | 3 / 3 |
| 2 GWSA from the water budget (NOAH, CLSM, VIC; JPL, CSR, mean of GRACE) | 11 / 11 | 11 / 11 |
| 1 Trends (linear, Sen, polynomial, LOESS; time scales; redraws; two series; Spatial) | 11 / 11 | 11 / 11 |
| 3–4 Legends, fonts, water budget plot, export | 6 / 6 | 6 / 6 |
| 5 Basin-average reconstruction (RF, 387 s) | 4 / 4 | not run |
| 7 SHAP beeswarm, mean \|SHAP\|, permutation importance, method labels | 4 / 4 | not run |
| 8 Saved MAT result and older XLSX table reopened | 2 / 2 | not run |
| 6 All-points reconstruction (RF, 4 points, 2535 s) | 4 / 4 | not run |
| 9 All-points sensitivity: point selector, importance map, export | 3 / 3 | not run |
| 10–11 Region names and stale state after a region change | 3 / 4 | 4 / 4 |
| **Total** | **51 / 52** | **35 / 35** |

The step that failed in run 2 expected only main-plot trends after the region change, but the test had left the groundwater plot ticked, whose GWSA trend (of the new region) was also listed. The test now clears the groundwater plot first. While tracing it, a real fault was found and fixed in build 4: trends could be fitted to lines of the hidden groundwater axes.

## Numbers checked on the real data

| Check | Result |
|---|---|
| GWSA budget closure, Godavari, JPL − NOAH | max \|TWSA − SMSA − SWEA − SWSA − GWSA\| = 1.1 × 10⁻¹³ mm |
| GWSA months | Apr 2002 – Dec 2024, 238 of 273 months (GRACE gaps kept), 106 GRACE points, coverage 1.00 |
| SWEA | about 0 (no snow in the basin); SWSA s.d. 0.08 mm |
| Storage models | NOAH (4 layers), CLSM (`SoilMoist_P_inst` only), VIC (3 layers) all computed; CSR, GSFC and mean of GRACE as TWSA source |
| Trend, JPL monthly, linear | +6.79 mm/yr, 95% CI +4.18 to +9.41, p = 6 × 10⁻⁷, n = 246 |
| Trend, JPL monthly, Sen | +6.48 mm/yr, 95% CI +3.90 to +9.10, p = 5 × 10⁻⁶ (Mann-Kendall) |
| Trend, JPL annual / decadal, linear | +5.47 / +6.35 mm/yr (same units on all time scales) |
| Trend, HG19 monthly, linear | +0.21 mm/yr, p = 0.051 |
| Trend, GRACE GWSA (JPL − NOAH), linear | +7.24 mm/yr |
| Basin-average RF | train r = 0.979, RMSE = 31.2 mm; test r = 0.962, RMSE = 123.1 mm |
| Basin-average SHAP | 50 samples × 15 retained predictors; largest mean \|SHAP\|: SM_lag1, SM_t, ET_lag2 |
| Basin-average permutation importance | SM_lag1 3176 ± 191 mm², SM_t, ET_lag2 (mean ± s.d., 5 shuffles) |
| All-points RF (4 points) | test r 0.945–0.951 per point; test RMSE 133–207 mm; 4 × 924 reconstructed months |
| All-points SHAP | per point 50 samples × 17–20 retained predictors; point 2 differs from point 1 |

## Problems found during testing and fixed

| Found in | Problem | Fix |
|---|---|---|
| development run | A second reconstruction in one session failed ("strcmp: too many input arguments"): the GLDAS cache was stored as a struct array. This bug was already in 3.1.0. | Cache fields stored as cells. |
| development run | All-points results window: switching points failed ("Unable to set GridSize when TiledChartLayout is not empty"); the map of test r was not drawn. | Grid size set before the axes are created; legends and colorbars (hidden children) deleted with the axes. |
| development run | A failure while drawing the results window was reported as a failed reconstruction, although all files had been saved. | The reconstruction is reported as saved, with a separate warning for the window. |
| test run 1 | Changing **GWSA from** without a ticked validation dataset did not recompute GWSA (stale budget). | **GWSA from** uses the same callback as **Storage** and recomputes GWSA at once. |
| test run 1 | After a new region was selected, the GWSA budget, trends and the results window of the old region were kept until the next load. | Cleared when the region changes. |
| test run 1 | The beeswarm check counted no markers (test error: hidden markers are not found by `findobj`). | Test uses `findall`. |
| build 3 test | Trends were fitted to lines left on the hidden groundwater axes. | Fitted only while the groundwater plot is shown. |
| test run 2 screenshots | Groundwater plot: trends were fitted to every storage term of the water budget plot, giving up to 20 legend rows and a squeezed plot; the title was cut. | Trends on the groundwater plot are fitted to GWSA and CGWB series only, its text box lists linear and Sen only, and its legend has at most two columns; shorter two-line title; the plot panel is split 60/40 before drawing. |

| build 4 screenshots | Spatial GWSA trend map: the longitude labels repeated ("74.0°E … 82.0°E 74.0°E …"); they were written once and did not follow the ticks after a resize. | Ticks fixed after drawing and labelled from those ticks. |
| build 4 screenshots | A water-budget map drawn right after a time-series plot on the groundwater axes failed ("axis equal is only available for numeric axes"). | The axes are reset when they still carry a datetime ruler. |
| build 4–5 screenshots | After the groundwater plot had been shown once, the legend below the main plot was outside the plot panel (seen for the Amazon basin and on the groundwater screenshots). | Axes placed by their outer box with the legend height kept free (build 6). |
| build 6 screenshots | The colorbar below the maps showed no numbers or label: they lay below the plot panel. | Room kept below the axes for the colorbar too (build 7). |
| build 5 screenshots | Spatial map of India: still drawing after 8 minutes (0.025° grid, 1.4 million cells masked with `inpolygon`). | Grid step grows with region size; mask with `tws.inPolygonParts` (build 6). |

## Limitations

- Trend tests: serial correlation is not removed before the t test or the Mann-Kendall test, so p values of monthly series are optimistic. LOESS gives a curve and its mean slope, without a test.
- SWSA is surface runoff (`Qs_acc`), used as a proxy for surface water storage; GLDAS has no river or lake storage.
- GWSA uses GLDAS-2.1 only (2000 onwards). GRACE months before 2000 do not exist, so this is no restriction for GWSA itself.
- SHAP is computed on 50 training months per point, because `shapley` is slow (6–10 min per grid point here). An all-points run over the whole Godavari basin (106 JPL points) would take many hours with SHAP.
- The test RMSE of the reconstructions (123 mm basin average, 133–207 mm per point) is much larger than the training RMSE: the model under-predicts the larger amplitudes of 2021–2024. This is a property of the models and data, not of the interface; it is shown in the results window.
- `app.exportPlot(file, width, height)`: width and height are not applied by `exportgraphics`; the figure is saved at its screen size.
- The failure paths of GWSA (missing variable, other units, no overlap, coverage below 50%) were checked in code review, not with altered data files; the original data files were not modified.
- Tested on one machine (Windows, R2024b) and one basin for the reconstructions. ANN, LSTM and BiLSTM reconstructions were not re-run; their code paths share the saving and results-window code with RF.
