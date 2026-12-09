# TWS100 v2: changes, run instructions and test checklist

The Godavari results quoted below were obtained with the full global input files. Runs on the basin subsets in `Data/` can differ where a subset ends earlier than the file used here (see `Data/README.md`).

App: `TWS100.mlapp` in the repository root (MATLAB R2024b, App Designer). Date: 10 Dec 2026.

## 1. Summary

- `TWS100.mlapp` holds the v2 code. It opens in App Designer, Code View shows the new functions, and the component layout is unchanged.
- Version 1.0.0 is archived on Zenodo (https://doi.org/10.5281/zenodo.17810565) and in this repository's git history.
- The numerical work is in the package `+tws` (repository root) (27 functions). The app calls it for reading, clipping, anomalies, series means, GWSA and the GRACE-REC method.
- `tests/tws_app_test.m` drives the real app on the Godavari data. The last run (10 Dec 2026), on the full global input files, passed with no warnings:
  - All 30 datasets loaded, Jan 1901 to Aug 2026.
  - Load time: 40.7 s on a cold start, 5.1 s with the files in the OS cache.
  - The GRACE-REC uncertainty run took 2.6 s.

## 2. How to run

1. In MATLAB, set the current folder to the repository root (the folder with `TWS100.mlapp`). The app adds its own folder to the path, so `+tws` is found.
2. Run `TWS100` or open `TWS100.mlapp` in App Designer and press Run.
3. Select Polygon, then pick a basin or country (or your own shapefile feature).
4. Press Load Data.
   - A summary lists what was found: time axis, precipitation, GRACE, GLDAS storage, CGWB wells and any data after 2025.
   - The Load report button lists every file with its status, period, number of grid points, units and any error message. Rows that failed are red.
5. Use the new controls in the strip below the trees:
   - **Values**: Absolute, Anomaly (long-term mean) or Anomaly (seasonal). The Baseline box takes years such as `2004-2009`; leave it empty to use the full record.
   - **Mean of selected**: draws a bold black mean of all checked TWSA series, with a grey min–max range.
   - **GWSA from**: JPL, CSR, GSFC or Mean of GRACE.
   - **Uncertainty (GRACE-REC)**: shows or hides the ensemble band on the monthly plot.
   - **Run method**: calibrates GRACE-REC and opens the results window.
6. Drag the time slider. The labels update while you drag; the plot redraws when you release.

Scripted use, for batch runs and tests:

```matlab
app = TWS100;
app.selectRegion('Godavari');          % or app.selectRegion(name, [lon lat])
app.loadData();
app.TWSA.CheckedNodes = [app.JPLNode app.CSRNode app.GSFCNode];
app.setOptions('Mean', true, 'Values', 'Anomaly (seasonal)', 'Baseline', '2004-2009');
app.setOptions('GWSASource', 'Mean of GRACE');
app.runUncertaintyMethod();
s = app.status();                      % region, data period, slider, load report, results
```

## 3. Changes by requirement

### 3.1 Data paths, variable names, validation and messages

- **File locations.** `getGlobalDataPaths` now calls `tws.dataPaths`. It searches, in this order:
  1. `<app folder>\Data\Data`
  2. `<app folder>\Data`
  3. `pwd\Data\Data`
  4. `pwd\Data`
  5. `pwd`
  6. `<app folder>`

  Each file has its exact expected name plus wildcard fallbacks, so a newer download with a different date stamp is still found. The GLDAS paths no longer point to `E:/Data/...`.
- **Reading.** The app's `loadBasinDataset` calls `tws.loadBasinDataset`. That function:
  - reads only the region's bounding box (start/count);
  - takes the dimension order from the file rather than from array sizes;
  - decodes CF time units (days, hours, minutes, seconds, months or years since a reference date);
  - applies the JPL `scale_factor` gain grid;
  - clips to the polygon, including multipart polygons and both longitude conventions.
- **Variable names.** `tws.resolveVarName` matches names case-insensitively and tries known alternatives: `lat`, `latitude`, `LATITUDE`; `time`, `valid_time`; `SWE_inst`, `SWE`; `Qs_acc`, `Qs_tavg`.
- **Errors.** A missing file or variable no longer stops the load. Each dataset gets a report entry with `ok`, a plain message, its period and its number of points.
- **Validation.** `showLoadSummary` checks that the required inputs are present: a time axis, precipitation (IMD, ERA5 or GPCP), GRACE TWSA, GLDAS storage and CGWB wells. It names any data that run past 2025.

### 3.2 Slider range, multiple selection and the anomaly toggle

- **Slider.**
  - `updateSliderRange` sets the limits from the minimum and maximum month index over every loaded dataset, plus the CGWB dates. With the current files the range is Jan 1901 to Aug 2026 (CSR runs to Aug 2026).
  - The monthly axis length `NMonths` and its end date `DataEndDate` follow the data, rounded up to whole years. All hard-coded `1500` months, `125` years and `datetime(2025,12,1)` values in the plotting code now use these properties.
  - The slider step is 1 month. Earlier it was 100, so the thumbs jumped in 100-month steps.
- **Annual and Decadal fix.** These views used the slider's month index as a year index, so they showed the wrong years. `sliderYearIdx` converts month positions to year positions.
- **Mean of selected.**
  - Every TWSA series that is drawn (reconstructions, GRACE products, This Study) is recorded by `prepSeries`.
  - `plotSelectionMean` draws their mean and min–max range only for months where two or more series overlap. A single series is not relabelled as a mean.
  - Precipitation already showed the mean and range of the checked products; that behaviour is kept.
- **Anomaly toggle.**
  - Anomaly is the deviation from the mean over the baseline years, or over the full record when the box is empty (`tws.anomaly`, mode `longterm`).
  - Seasonal mode subtracts the calendar-month mean over the same years, so the seasonal cycle is removed as well.
  - For a group drawn as min/max/mean, all three rows are shifted by the reference of the mean row, so the range stays around its line.
  - Decadal bins use the mean of the bins as the reference.
- **Groundwater view** (validation tree, CGWB and GRACE):
  - *Absolute*: CGWB mean depth to water of the wells in the region, in m bgl, on a reversed right axis and labelled in situ. GRACE GWSA (mm, relative to 2004–2009) is on the left axis.
  - *Anomaly*: CGWB GWSA (mm). Positive anomalies are marked blue, negative ones red, and there is a zero line. GRACE GWSA uses the same anomaly definition.
  - CGWB GWSA = −1000 · Sy · (d − d̄₂₀₀₄₋₂₀₀₉). A deeper water table therefore gives a storage loss. Sy defaults to 0.05 unless the well table has an Sy column.

### 3.3 GRACE-REC method (Humphrey and Gudmundsson 2019, ESSD 11, 1153–1170)

**Summary of the method.** Terrestrial water storage is modelled as one linear store:

TWS(t) = TWS(t−1) · exp(−1/τ) + P(t)

- The residence time τ = a + b·TZ depends on the standardised, detrended air temperature through TZ = 1 − tanh((T₀ − mean)/sd).
- The model output is scaled to GRACE with anom(GRACE) = β · anom(TWS) + ε, using deseasonalised and detrended series.
- a, b and β are sampled by MCMC.
- Residuals ε follow a spatial autoregressive error model: ε_t = φ ε_{t−1} + η, with η correlated in space through an exponential correlation function of distance.
- Parameter samples plus simulated residuals give an ensemble of 100 members. The paper reports the 90% interval.

**How the app applies it** (Run method, `runUncertainty`):

- **Inputs.**
  - P: basin mean of the checked precipitation products, or IMD if none is checked.
  - T: GLDAS NOAH air temperature, with 2.0 (1948–2014) and 2.1 (2000–2024) joined. It is read on demand and cached per region.
  - GRACE: the product chosen in "GWSA from".
- **Steps.**
  - Calibration uses the months with GRACE data, with `rng(app.RandomSeed)` for repeatability.
  - The run is done on the basin-mean series (`basinOnly`). This takes seconds, whereas a run per grid cell would take minutes.
  - The same SAR error model is also applied to the This Study RF_G residuals against GRACE (`tws.reconUncertainty`). This gives a band and trend distribution for the app's own reconstruction. RF has no parameter posterior, so that band covers predictive error only.
- **Results window.**
  - Text: calibration parameters, r, φ and σ.
  - Table: full-period trend, GRACE-period trend and RF_G trend, each with the median, 90% CI and mean ensemble SD.
  - Plot: the ensemble median and band against deseasonalised GRACE.
- **Main plot.** Ticking Uncertainty draws the band and median on the monthly plot, and the status line gives the trend and its CI. The band is a deseasonalised anomaly, so compare it with Values = Anomaly (seasonal).

Godavari results (IMD, GLDAS T, JPL):

| Item | Value |
|---|---|
| Calibration period | 2002–2024 |
| a, b, β, r | 10.31, 0.98, 0.460, 0.76 |
| SAR φ, σ | 0.70, 39.3 mm |
| Trend 1948–2024 | 0.12 mm/yr (90% CI −0.10 to 0.33) |
| Trend 2002–2024 | 3.79 mm/yr (90% CI 2.22 to 5.04) |
| This Study RF_G (SAR errors), 1948–2024 | 0.25 mm/yr (90% CI −0.19 to 0.68), ensemble SD 54.4 mm |

### 3.4 Data sources and GWSA

- **GWSA source.** GWSA follows Eq. 3: GWSA = TWSA − SMSA − SWEA − SWSA. TWSA now comes from the product chosen in "GWSA from" (`selectedTWSA`) rather than JPL only.
- **Mean of GRACE.** CSR (427 points) and GSFC are interpolated to the JPL points and averaged month by month over the products available.
- **Storage terms.** SM is the sum of the four SoilMoi layers, plus SWE and Qs_acc from GLDAS NOAH 2.1. They are regridded to the GRACE points.
- **Godavari basin GWSA ranges** (273 months):

  | Source | Range (mm) |
  |---|---|
  | JPL | −140 to 246 |
  | CSR | −151 to 218 |
  | GSFC | −127 to 210 |
  | Mean of GRACE | −134 to 209 |

- **Own files.** The right-click menu on Select Polygon plots any NetCDF variable over the region.

### 3.5 Responsiveness

- Slider drags update only the labels (`ValueChangingFcn`). The plots redraw once, on release.
- Only the bounding box of each file is read. ERA5 is the slowest file on a cold start.
- GLDAS temperature is lazy loaded on the first Run method and then cached.
- The options panel is built once, on the first `updateAllPlots`.
- Changing an option redraws once (`onOptionChanged`), including the groundwater axes when they are shown.

## 4. GUI layout

A strip at y = 4–56 px, x = 181–1156 px, below the trees, holds:
- Values and Baseline
- Mean of selected
- GWSA from
- Uncertainty (GRACE-REC), Run method and Load report
- a status line

The slider label shows the selected start and end month. No App Designer components were added or moved; the new controls are created in code (`ensureOptionsPanel`), so Design View is unchanged.

## 5. Core code (excerpts from the app)

Slider range from the data:

```matlab
names = {metaclass(app).PropertyList.Name};
names = names(endsWith(names, 'MN'));          % every month-index property
... collect min/max of each, plus CGWB dates ...
app.NMonths = max(1500, 12 * ceil(hi / 12));
app.DataEndDate = datetime(1901, 1, 1) + calmonths(app.NMonths - 1);
s = app.TimeSpan19012025Slider;
s.Limits = [lo hi];  s.Step = 1;  s.Value = [lo hi];
```

Anomaly (standard definition) in `+tws/anomaly.m` (inBase = months in the baseline years, or all months):

```matlab
case 'longterm'
    ref = mean(X(:, inBase'), 2, 'omitnan');
    A = X - ref;
case 'seasonal'
    for m = 1:12
        sel = (mo == m)';
        ref(:, m) = mean(X(:, sel & inBase'), 2, 'omitnan');
        A(:, sel) = X(:, sel) - ref(:, m);
    end
```

Mean of the selected series:

```matlab
Y  = cell2mat(cellfun(@(s) s(1:n), app.SelSeries(:), 'UniformOutput', false));
nAv = sum(~isnan(Y(:, x)), 1);
mu  = mean(Y(:, x), 1, 'omitnan');  mu(nAv < 2) = NaN;
plot(app.UIAxes, x, mu, 'k-', 'LineWidth', 2.5, 'DisplayName', sprintf('Mean of %d selected', size(Y,1)));
```

Loading with validation:

```matlab
[d, t, la, lo, mn, S] = tws.loadBasinDataset(file, var, latName, lonName, timeName, polygon, name, ...
                                             struct('applyGain', isJPL));
app.addReport(S);                 % S.ok, S.msg, S.tStart, S.tEnd, S.nPoints, S.units
if ~S.ok, app.LoadWarnings{end+1} = S.msg; end
```

GRACE-REC with ensemble uncertainty:

```matlab
R = tws.grecRun(Pb, Tb, Ob, lat0, lon0, tAx, ...
    struct('calYears', [2002 2024], 'nSamples', 100, 'trendYears', [1948 2024], 'ci', 90));
R.summary.lo, R.summary.med, R.summary.hi     % 90% band and median
R.summary.trendMed, R.summary.trendLo, R.summary.trendHi
```

## 6. Code map

- **Package `+tws`.**
  - Paths and files: `dataRoots`, `findDataFile`, `dataPaths`, `validateDataset`
  - Reading and clipping: `resolveVarName`, `parseTime`, `readNetCDF`, `polygonBBox`, `clipToPolygon`, `loadBasinDataset`
  - Time axis: `monthIndex`, `mnToDate`, `alignMonths`, `regridPoints`
  - Series and anomalies: `weightedMean`, `seriesMean`, `anomaly`
  - Groundwater: `loadCGWB`, `gldasStorage`, `computeGWSA`
  - GRACE-REC: `grecModel`, `deseasDetrend`, `grecCalibrate`, `sarEnsemble`, `ensembleSummary`, `grecRun`, `reconUncertainty`
- **New private app methods.**
  - Options and display: `ensureOptionsPanel`, `setStatus`, `onOptionChanged`, `displayMode`, `anomalyByTime`, `prepSeries`, `plotSelectionMean`, `drawUncertaintyBand`
  - Slider: `updateSliderRange`, `updateSliderLabels`, `sliderYearIdx`
  - Load report: `addReport`, `showLoadSummary`, `showLoadReport`
  - Data selection: `selectedTWSA`, `basinPrecip`, `basinTemperature`, `checkedLeafTexts`
  - Uncertainty: `runUncertainty`, `showUncertaintyPanel`
- **New public methods.** `selectRegion`, `loadData`, `setOptions`, `runUncertaintyMethod`, `refresh`, `status`.
- **Fixes carried over from `TWS100_fixed.m`.**
  - in-situ GWSA sign
  - GRACE GWSA per Eq. 3
  - JPL gain factors
  - multipart polygons
  - IMD month alignment
  - trend units (mm/yr)
  - region handling and clear-on-reload
  - random seed

## 7. Test checklist

Automated (`tests/tws_app_test.m`; log and screenshots in `tests/output/`):

- [x] App starts; options strip present; slider [1 1500] before loading
- [x] Godavari: 30 of 30 datasets loaded, 0 warnings, JPL gain applied
- [x] Slider limits from data: months 1–1508 (Jan 1901 to Aug 2026)
- [x] Five TWSA series selected; one mean line drawn; mean shown only where ≥ 2 series overlap
- [x] Long-term anomaly: mean of the JPL line over its record = 0.00 mm
- [x] Seasonal anomaly with baseline 2004–2009; Annual and Decadal views draw without error
- [x] Slider release at Jan 2000: x-limits [1189 1508]; labels "Jan 2000 / Aug 2026"
- [x] Groundwater Absolute: in-situ depth on reversed right axis; Anomaly: GWSA with ± markers, no leftover depth line
- [x] GWSA from JPL, CSR, GSFC and Mean of GRACE: all computed, 273 months each
- [x] GRACE-REC run (2.6 s), results window, band on the main plot; RF_G SAR ensemble computed
- [x] `+tws` self-test (`tws_selftest.m`): GRACE GWSA vs CGWB r = 0.58 (n = 67)

Manual checks to do in the GUI:

- [ ] Select a country (e.g. India) and load; check the load report and the time span label
- [ ] Rename one data file temporarily; Load Data should finish, report that file in red and name it in the summary
- [ ] Toggle Values with Precipitation checked: precipitation bars stay absolute (by design)
- [ ] Spatial and Regional Mean plots for a period after 2025 (CSR only)
- [ ] Export Plot with the uncertainty band shown
- [ ] Reconstruction (This Study → Reconstruction): this part of the code was ported from `TWS100_fixed.m` but was not exercised by the test

## 8. MVP path and next increments

1. **MVP (done):**
   - reliable loading with a load report
   - slider from the data
   - anomaly toggle
   - mean of selected series
   - GWSA source choice
   - GRACE-REC basin uncertainty with a results window
2. **Next:**
   - GRACE-REC per grid cell (`basinOnly = false`) with a spatial trend map and its CI; this takes minutes per run
   - Option to choose the trend period in the results window
3. **Next:**
   - Cache basin means per dataset after load; this avoids recomputing `weightedBasinMean` on every redraw
   - Load ERA5 and the reconstructions only when their tree nodes are first checked (lazy load)
4. **Later:** Write the uncertainty ensemble (median, 5th and 95th percentiles) to NetCDF next to the reconstructed product.

## 9. Notes and limits

- The uncertainty band and the trends are for the basin mean. The GRACE-REC fit uses one P and T series for the whole basin. This follows the method but not the paper's 0.5° grid.
- The full-period trend (1948–2024, about 0.1 mm/yr) and the GRACE-period trend (2002–2024, 3.8 mm/yr) differ a lot. Report the period with any trend.
- GPCP gives 4 points over the Godavari (coarse grid). Its basin mean is less reliable than IMD's.
- **Kept.** The Simulink property block is generated by App Designer and cannot be removed there.
- **Previous version.** v1.0.0 is on Zenodo (https://doi.org/10.5281/zenodo.17810565) and in the git history of this repository.
