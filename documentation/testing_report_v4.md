# TWS100 v4: testing report (interface workflow)

Date: 10 December 2026. MATLAB R2024b on Windows, installed `GUI/TWS100.mlapp` (the file saved from App Designer). Data folder: `GUI/Data`.

Script: `tests/tws_v4_workflow_test.m`. It drives the real app object. It sets control values and calls the same callbacks a click calls, so every step goes through the app's validation, messages and error handling.

A step passes when three conditions hold:

1. No error escapes to MATLAB.
2. No new internal error appears in `logs/TWS100_log.txt`. The empty-data-folder step is the exception, because errors are expected there.
3. The interface shows the expected state or message. Examples: a control disabled, a tick undone, "needs a region" in the status line, a file written.

Results: `tests/output/v4/v4_workflow_results.csv` (not tracked by Git). Screenshots: `tests/output/v4/01_startup.png` to `09_resized.png`, plus the exported plot `export_godavari_jpl_imd.png`.

## Runs

| Run | App | Steps | Pass | Fail | Notes |
|---|---|---|---|---|---|
| 1 | v4 build 1 | 59 | 45 | 14 | One step blocked on a file dialog; 5 failures came from the test helper's own untick bug, which the app shared (fault 6) |
| 2 | v4 build 2 | 60 | 59 | 1 | Status line kept an older note after "Select region" by script |
| 3 | v4 final (installed) | 60 | 60 | 0 | |

No run crashed the app, opened the MATLAB editor or left a modal MATLAB error.

## Operations tested (run 3, all pass)

Wrong order, nothing selected or loaded:
1. Start-up state. Load data, Load report, Run GRACE-REC, uncertainty band and Export are disabled. The status shows Step 1.
2. Load data through the scripting API before a region: "Load data needs a region".
3. Load data button before a region: same message, button released.
4. Tick GRACE JPL before loading: "Your selection is kept".
5. Tick IMD precipitation before loading: same.
6. Plot type Spatial before loading: no plot code runs; the axes show "No data loaded yet".
7. Plot type Regional Mean before loading.
8. Plot type Temporal before loading.
9. Time scale Annual before loading.
10. Time scale Decadal before loading.
11. Time scale Monthly before loading.
12. Move the time span before loading.
13. Export before anything is plotted: "Export plot needs a plot", no file dialog.
14. Trend before a plot: tick undone, "needs a plot".
15. Evaluation metric before a plot: tick undone.
16. Validation (CGWB) before loading: tick undone, "needs a region".
17. Reconstruction before loading: tick undone, "needs a region".
18. Run GRACE-REC button before loading: "needs a region".
19. Run GRACE-REC through the scripting API before loading.
20. Uncertainty band ticked before a GRACE-REC run.
21. Mean and range ticked before loading.
22. Anomaly values before loading.
23. Baseline "abc": cleared, "was not understood".
24. Baseline 2004-2009 before loading.
25. Load report before loading.
26. Check data (file table).

Normal workflow, Godavari:
27. Select region (scripting API): "Step 2 of 3: press Load data".
28. Load data with JPL and IMD ticked before: 34 of 34 datasets, Jan 1901 to Aug 2026. Load report, GRACE-REC and Export become enabled.
29. Export plot to PNG, 6 x 4 in, without dialogs (`app.exportPlot`): file written.
30. Precipitation only (TWSA unticked). This was the earlier `ylim` crash.
31. Precipitation only, time scale Annual.
32. Precipitation only, time scale Decadal.
33. Precipitation only, time scale Monthly.
34. Both slider thumbs on one month.
35. Restore the full time span.
36. Untick everything: back to "Step 3 of 3".
37. Tick GRACE JPL and CSR.
38. Annual GRACE.
39. Decadal GRACE.
40. Trend: linear on two series.
41. Trend: untick.
42. Evaluation: CC between two series.
43. Evaluation: untick.
44. Spatial with two datasets ticked (the app allows one).
45. Spatial with one dataset.
46. Regional Mean.
47. Back to Temporal.
48. Mean and range of checked TWSA.
49. Anomaly (long-term mean), baseline 2004-2009.
50. Validation with CGWB wells.
51. Validation: untick.
52. Run GRACE-REC: a 1948-2024 trend of 0.12 mm/yr (90% CI -0.10 to 0.33), the same as v2 and v3.
53. Uncertainty band on.
54. Load data again (repeated load, same region).
55. Load report after loading.

Region and data changes:
56. Select Krishna after loading Godavari: the old data are cleared, "Region changed from Godavari to Krishna", GRACE-REC disabled.
57. Load Krishna: 27 of 34 datasets. The ticked series are plotted.
58. Data folder without any data, then Load data: 0 of 28 datasets, explained, no crash.
59. Restore the data folder and load again.
60. Resize the window: the layout follows.

## Not covered by the script

These need a person at the screen. They use the same guarded callbacks as the tested steps.

- Dialog flows that wait for the user:
  - the region picker (the script uses `selectRegion`);
  - the file and size dialogs of Export (the script uses `exportPlot`);
  - the Provide_data file picker;
  - the Reconstruction method dialogs;
  - Evaluation with more than two series, where the app asks for a reference series.
- A full Reconstruction run.
- Pressing a button while a long load is running. The busy guard is in place, but MATLAB runs callbacks one at a time, so a script cannot press during a load.

## Other checks

- `checkcode` on the class: no syntax or parse messages.
- `tests/tws_v3_test.m` on the installed v4 app: 38 passed, 0 failed. This is the earlier end-to-end test of loading, units, regions and the Godavari comparison with v2. Highlights:
  - Godavari: 34 of 34 datasets loaded.
  - GWSA from JPL, CSR, GSFC and the GRACE mean equals v2. For example JPL: 273 months, -140 to 246 mm.
  - GRACE-REC equals v2: a 10.31, b 0.98, beta 0.460, r 0.76; trend 0.12 mm/yr (-0.10 to 0.33).
  - Unit interpretation: 15 cases.
  - Metadata-based variable identification.
  - Missing units are reported, not guessed.
  - Loads of Krishna, Amazon, Niger, India (181 s), Brazil and Godavari Lower.
  - A user dataset added through Provide_data.
  - The project moved to another folder.
  The log is in `tests/output/tws_v3_test_log.txt`. Note that this test removes the `TWS100` MATLAB preference and `config/user_datasets.json` at start, so a data folder chosen in the app has to be chosen again after the test.

## Observations (not changed)

- Export tries 2500 dpi first and falls back to 1500, 800 and 600 dpi. A 6 x 4 in PNG took 39 s. This is the original export code.
- The legend of a precipitation plot lists "IMD Precip" twice (bar and marker). This is the original plotting code.
