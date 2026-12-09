# Source excerpts

The application code lives inside `TWS100.mlapp` (an App Designer file), which GitHub cannot display. This folder holds plain-text copies of the main functions so they can be read and reviewed in the browser.

These files are for reading only. Each function takes the app object (`app`) as its first argument and depends on the app's properties and UI components, so it will not run outside the app, and editing it here does not change the app. To change the app, open `TWS100.mlapp` in MATLAB App Designer.

| Folder | Functions | Role in the app |
|---|---|---|
| `reconstruction/` | `saveReconstructedTWSToExcel2D` | Writes reconstructed TWSA (per grid cell and basin average) to Excel |
| `comparison/` | `updateAllPlots` | Draws the temporal, spatial and regional-mean comparison plots |
| `gwsa_validation/` | `plotGRACEData`, `plotCGWBData`, `plotGRACE_Spatial`, `plotGRACE_Temporal`, `plotCGWB_Spatial`, `plotCGWB_Temporal`, `plotSpatialSideBySide`, `plotSpatialBasinMapDynamic`, `plotOnDynamicAxes` | GRACE-derived and well-based GWSA maps and time series |
| `trend/` | `calculateTrend` | Trend line, slope, R² and p-value for the plotted series |
| `evaluation_metrics/` | `calculateCorrelationCoefficient`, `calculateNSE`, `calculateRMSE` | Agreement metrics between two series |
| `sensitivity_analysis/` | `performSHAPanalysis2D`, `saveSHAPToExcel2D` | SHAP sensitivity of the reconstruction models and export to Excel |

`performSHAPanalysis2D` is from an earlier version of the app. The current app computes SHAP values in `performSHAPanalysisRF2D` (Random Forest) and `performKernelSHAPanalysisANN2D` (ANN).
