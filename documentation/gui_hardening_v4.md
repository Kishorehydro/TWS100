# TWS100 v4: interface stability, user guidance and Design View

Date: 10 December 2026. App: `TWS100.mlapp` (MATLAB R2024b, App Designer).
Previous app kept at `Archieve/gui_hardening_20261210/backup_before/TWS100_before_v4.mlapp`.

## 1. What changed for the user

- The window has five numbered steps on the left: 1 Region, 2 Data, 3 View, 4 Analysis, 5 Export. The current step is marked with ◀ and finished steps with ✓.
- A status line under the dataset panels always says what to do next, for example "Step 2 of 3: press "Load data" to read the datasets for Godavari."
- Buttons whose prerequisite is missing are disabled, with a tooltip that names the missing step:
  - Load data: needs a region.
  - Load report: needs a finished load.
  - Run GRACE-REC method: needs loaded data.
  - Show GRACE-REC uncertainty band: needs a GRACE-REC run.
  - Export plot: needs a plotted dataset.
  Everything else stays enabled. Dataset ticks, plot type, time scale, display options, Data folder, Check data and Inspect NetCDF work at any time, because the app can keep or explain those choices.
- Datasets ticked before loading are kept and plotted after the load. The plot area shows "No data loaded yet" until then.
- An action used in the wrong order does not run. The status line says what is missing and which step to do first, for example "Note: Trend lines needs a plot. Select a region and load data first (steps 1 and 2), then tick a dataset below the plot." A tick that cannot be used (trend, evaluation, validation, Reconstruction) is undone.
- When an action fails, the app shows a short dialog: what did not finish, the likely cause in plain words, and what to do. The MATLAB stack trace is not shown. It goes to `logs/TWS100_log.txt` together with the region, data state, plot type and ticked datasets. The app never opens the MATLAB editor.
- Choosing a new region after loading clears the data of the old region and says so, so data are never plotted under the wrong region name.
- While a long task runs (loading, reconstruction, GRACE-REC), the app refuses a second action with "… is still running. Wait until it has finished".
- A baseline that is not two years (for example "abc") is cleared, with a note on the expected form.
- New scripting call `app.exportPlot(file, widthInches, heightInches)` saves the plot without the file and size dialogs. It is used by the tests.

## 2. Design View

Before v4, the App Designer Design View showed the old layout. The interface the user saw was rebuilt by code at start-up (`buildLayout`, `placeIn`, `sectionHeading` reparented and restyled the components).

In v4 the layout is part of the App Designer design itself:

- Grid layouts: RootGrid, HeaderGrid, SideGrid, MainGrid, TimeSpanGrid, TreesHeaderGrid, TreesGrid.
- All buttons, labels, dropdowns, check boxes, the plot panel, the slider and the seven dataset trees, with their fonts, colours, tooltips, initial enable states and callbacks.
- 23 callbacks, linked in the design, visible in Code View.

App Designer generated `createComponents` from this design, and the file was saved from App Designer.

The start-up code no longer creates, moves or styles components. `initLayout` only:

- fits the window to the screen;
- maps the designed components to the handles the plotting code uses;
- fills the groundwater-well list from `config/datasets.json`;
- expands the trees;
- sizes the axes to the plot panel.

`sectionHeading`, `buildLayout` and `placeIn` were removed. `styleButton` is kept because the dataset-confirmation dialog uses it.

"Export plot..." now has its own step 5. Two kinds of component were not moved:

- Analysis trees (Trends, Evaluation, Validation): they stay as tick panels below the plot because their callbacks and outputs are unchanged.
- Context menu "Plot NetCDF variable…": it stays on the region button.

Known difference: the App Designer canvas draws an empty axes preview with its own tick spacing. The axes component has the right size and position (10, 8, 1119 × 475 px inside the plot panel). At run time the axes fill the panel.

## 3. Where the code is

Central functions, all in the app class (private methods):

| Function | Purpose |
|---|---|
| `runAction(label, need, fcn)` | Wraps every callback: busy check, prerequisites, try/catch, control states |
| `checkPrerequisites(label, need)` | `need` = 'region', 'data', 'plot', 'unc'; shows the missing step |
| `updateControlStates` | Enable states, tooltips, step markers |
| `showNextStep` | "Step n of 3" guidance |
| `showMessage(kind, msg, title)` | One place for info, step, success, warning and error messages; warnings and errors are logged |
| `handleError(ME, label)` | Plain-language dialog, details to the log |
| `explainError(ME)` | Maps common errors (missing file or toolbox, NetCDF, shapefile, memory, size mismatch, axis limits) to a cause and a fix |
| `logError`, `writeLog`, `logFile` | `logs/TWS100_log.txt` (falls back to MATLAB `prefdir`) |
| `discardStaleData` | Clears data of the previous region after a region change |
| `updateAllPlots` | No-data guard; draws through `drawPlots` inside try/catch |
| `validLimits` | Finite, increasing axis limits (used at 11 `xlim`/`ylim` calls) |

The plotting, loading, unit conversion, reconstruction, GRACE-REC and evaluation code is unchanged. It moved from the callbacks into `doLoadData`, `doExportPlot`, `doTrend`, `doEvaluation`, `doValidation` and `doThisStudy`. The only changes inside it are the error handling listed in section 4.

## 4. Crashes and faults fixed

| # | Situation | Before | Now |
|---|---|---|---|
| 1 | Precipitation only plotted (no TWSA) | `ylim` error, plot left half drawn | Limits checked by `validLimits`; plot drawn |
| 2 | Plot type Spatial before loading | "Index in position 2 exceeds array bounds" in `plotSpatialBasinMap` | No-data guard: empty axes with an instruction |
| 3 | Datasets ticked before loading | Plot code ran without data; status claimed "1 series plotted" | Selection kept, plotted after the load |
| 4 | Export before anything is plotted | File dialog opened, empty figure exported | Export disabled; message names the missing step |
| 5 | Reconstruction ticked before loading | Error "'CheckedNodes' must be an empty array…" when unticking | Tick undone correctly; message names the missing step |
| 6 | Unticking "Provide_data" when it was the only ticked node | Same CheckedNodes error | Empty selection set as `[]` |
| 7 | Display option changed while GRACE-REC was running | Validation refused as "still running" | Option change calls the validation worker directly |
| 8 | Baseline text not two years | Warning hidden by the plot status | Warning shown after the redraw |
| 9 | Load or reconstruction error | Stack trace printed to the Command Window; dialog with file and line number | Plain-language dialog; details in the log |
| 10 | Three `rethrow` calls after an error dialog | The same error was raised again and reached the Command Window as an uncaught error | Logged once, not raised again |
| 11 | `msgbox` notes (3) | Separate windows | Status line and in-app dialog |
| 12 | Region changed after loading | Old data plotted under the new region name | Old data cleared, message shown |
| 13 | Well-source dropdown with an empty list | Index error | Guarded |
| 14 | Plot panel resize before the layout was ready | Resize callback error | Caught and logged |

## 5. Tests

See `documentation/testing_report_v4.md`. Test script: `tests/tws_v4_workflow_test.m`; results and screenshots are written to `tests/output/v4/`.
