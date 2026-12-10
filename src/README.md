# Source code

The app is stored in `TWS100.mlapp` (an App Designer file that GitHub cannot display). This folder holds a plain-text copy of its code so it can be read and reviewed in the browser.

| File | Content |
|---|---|
| `TWS100_app_code.m` | The full `TWS100` class from `TWS100.mlapp` (3.1.0): component layout, callbacks, plotting, loading, reconstruction, GWSA and uncertainty methods |

This copy is for reading only. Editing it does not change the app; open `TWS100.mlapp` in MATLAB App Designer for that.

The numerical routines that the app calls are ordinary MATLAB functions in the [`+tws`](../%2Btws) package at the repository root:

| Group | Functions |
|---|---|
| Paths and files | `dataRoots`, `findDataFile`, `dataPaths`, `validateDataset` |
| Reading and clipping | `resolveVarName`, `parseTime`, `readNetCDF`, `polygonBBox`, `clipToPolygon`, `loadBasinDataset` |
| Time axis | `monthIndex`, `mnToDate`, `alignMonths`, `regridPoints` |
| Series and anomalies | `weightedMean`, `seriesMean`, `anomaly` |
| Groundwater | `loadCGWB`, `gldasStorage`, `computeGWSA` |
| GRACE-REC uncertainty | `grecModel`, `deseasDetrend`, `grecCalibrate`, `sarEnsemble`, `ensembleSummary`, `grecRun`, `reconUncertainty` |
