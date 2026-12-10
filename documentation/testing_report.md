# TWS100 v3 testing report

Test script: `tests/tws_v3_test.m`. It drives the app through its public
methods (`selectRegion`, `loadData`, `setOptions`, `refresh`, `status`,
`basinMean`, `dataCheck`), writes a log, load reports (CSV) and screenshots
(PNG) to `tests/output/`, and compares the Godavari results with the values
recorded for v2.

Environment: Windows 11, MATLAB R2024b Update 6 (academic licence), data
folder `GUI\Data` (the local copy of all input files), 10 December 2026.

Two runs are reported:

1. **Development copy.** The app class saved as a plain `TWS100.m` next to
   `src/` and `config/` (folder `Archieve\TWS100_v3_build_20261210\dev`).
   This is the class text that was first written into the `.mlapp`.
2. **Installed app.** `TWS100.mlapp` in the project root after the
   reorganisation, run with the same script from `tests/`. Results are in
   the section "Installed app" below.

Only what is listed here was run. Anything not listed was not tested.

## Development copy: 30 passed, 0 failed

### Package and configuration

| Check | Result |
|---|---|
| `tws.unitFactor` for cm, mm, m, kg m-2, K, empty | pass |
| Registry read | 37 datasets, 6 boundary layers, 3 well files |
| `tws.checkData` | 46 of 46 registry entries found in the data folder |
| No absolute default paths in the search order | pass |

### Missing data

The app was started in an empty temporary folder with no data folder set.

| Check | Result |
|---|---|
| Load completes without an error dialog | 28 entries, all with status "missing file" |
| Message names the file | e.g. "GRACE/GRACE-FO JPL mascon RL06.3 v04 CRI: file not found in the data folder (see tws.checkData)" |

### Godavari (regression against v2)

| Check | Result |
|---|---|
| Load | 34 of 34 entries loaded in 6 s; data span Jan 1901 to Aug 2026 |
| Datasets that v2 did not read | GFZ, TS_BEST, TS_LSTM, TS_1925 loaded |
| Deng et al. reconstruction in mm | Deng/JPL mean \|TWSA\| = 0.92 (9.2 if the file's "cm" attribute is applied) |
| Monthly plot, mean of selected | series HG19, L21, D23, M25, P25, JPL, CSR, GSFC |
| JPL long-term anomaly mean | 0.00 mm (v2: 0.00) |
| New tree nodes | ANN_G, RF_G, ANN_IMD, RF_IMD, Best, LSTM, TWSA_1925_2024, JPL, CSR, GSFC, GFZ, Provide_data |
| New datasets drawn | Monthly, Annual and Decadal views |
| GWSA from JPL | 273 months, −140 to 246 mm (v2 identical) |
| GWSA from CSR | 273 months, −151 to 218 mm (v2 identical) |
| GWSA from GSFC | 273 months, −127 to 210 mm (v2 identical) |
| GWSA from mean of GRACE | 273 months, −134 to 209 mm (v2 identical) |
| GRACE-REC | a 10.31, b 0.98, β 0.460, r 0.76; trend 0.12 mm/yr (90% CI −0.10 to 0.33), identical to v2 |
| Spatial map and trend views | run without error |
| Window resizing | screenshots at 1180×720 and 1600×960 (`v3_7_size_*.png`) |

Mean |basin TWSA| (mm) after unit handling: JPL 130.1, CSR 122.1, GSFC 118.0,
GFZ 86.2, Li et al. 113.9, Mandal et al. 116.2, Humphrey & Gudmundsson
(JPL-ERA5) 121.3, Palazzoli et al. 117.4.

### Other regions

| Region (layer) | Load time | Loaded | No coverage | Missing | JPL cells | Wells |
|---|---|---|---|---|---|---|
| Krishna (MRB174) | 17 s | 27 | 7 | 0 | 88 | 2777 |
| Amazon (MRB174) | 30 s | 25 | 9 | 0 | 1951 | 0 |
| Niger (MRB520, crosses 0° longitude) | 35 s | 25 | 9 | 0 | 713 | 0 |
| India (COUNTRIES) | 132 s | 34 | 0 | 0 | 1169 | 29013 |
| Brazil (COUNTRIES) | 57 s | 25 | 9 | 0 | 2830 | 0 |
| Godavari Lower (GODAVARI_SUB, projected shapefile) | 4 s | 33 | 1 | 0 | 12 | 331 |

"No coverage" means the dataset exists but has no valid cells in the region.
These are the Godavari- or India-only products (This Study files, IMD) for
regions outside India, which is the expected result. Times include the
first read of the global GLDAS files for each region.

### User dataset and portability

| Check | Result |
|---|---|
| Register a new dataset from the app's dialog (IMD regridded to 0.5° as a precipitation node), load and plot it | pass; the test then removes `config/user_datasets.json` |
| Copy the app, `src/` and `config/` to a temporary folder, set `TWS100_DATA`, run there | 34 entries loaded; package taken from the copy |

## Installed app: 31 passed, 0 failed

`TWS100.mlapp` in the reorganised project folder (`GUI\`, with `src/`,
`config/` and `Data/` side by side), run with the same script plus one
check added after the screenshot review (year labels with the
precipitation axis). Log: `tests/output/tws_v3_test_log.txt`.

All 30 checks listed above passed again with the same numbers (Godavari
GWSA and GRACE-REC identical to v2). Load times: Krishna 18 s, Amazon 38 s,
Niger 39 s, India 156 s, Brazil 13 s (GLDAS files already in the file cache),
Godavari Lower 5 s. The added check:

| Check | Result |
|---|---|
| Year labels match the ticks when ERA5 precipitation is drawn on the right axis (Krishna) | Monthly 13 ticks, last label 2021; Annual 13 ticks, last 2021; Decadal 13 ticks, last 2021–2026 |

Two problems were found in the installed layout before this final run and
are listed below (items 4 and 5).

## Metadata, units and new data layout: 38 passed, 0 failed

Run on 10 December 2026 with the rebuilt `TWS100.mlapp` (metadata-aware
loading, GLDAS variable subsets, cleaned `Data/` layout), data folder
`GUI\Data`. Log: `tests/output/tws_v3_test_log.txt`. All earlier checks
passed again with the same numbers: Godavari GWSA (JPL −140..246 mm, CSR
−151..218, GSFC −127..210, mean −134..209) and GRACE-REC (a 10.31, b 0.98,
β 0.460, r 0.76; trend 1948–2024 0.12 mm/yr, 90% CI −0.10 to 0.33) are
identical to v2, so the GLDAS subsets and the CLSM soil-moisture change do
not alter these results (both use NOAH). Load times: Krishna 18 s, Amazon
39 s, Niger 39 s, India 228 s (run while the Zenodo archives were being
written to the same disk), Godavari 6 s.

New checks:

| Check | Result |
|---|---|
| Unit interpretation, 15 cases (cm, m, mm, kg m-2, kg/m^2, mm/month, kg m-2 s-1, mm day-1, K; missing, unknown and unsuitable units) | pass |
| Rates converted with the length of each month (kg m-2 s-1 for Jan and Feb 2001) | 31 × 86400 and 28 × 86400 |
| Variable identified from metadata in 10 real files (JPL, Li, Mandal, GRAiCE, Deng, ERA5, IMD, GLDAS precipitation, air temperature, SWE) | all as in the registry, high confidence; lat, lon and time found in every file |
| Synthetic file, variable renamed (`ewt_anomaly`, cm, standard_name lwe_thickness) | identified and converted ×10 |
| Synthetic file without units | not loaded, status "units unconfirmed" |
| Same file with units given in the registry | loaded, units source "registry" |
| Synthetic file with two variables and no metadata | not loaded, status "variable unconfirmed", 2 candidates listed |
| User dataset with no variable, coordinate or time names (GPCP) | variable and coordinates found from metadata, loaded and plotted |

Problems found in this run and fixed:

6. A dataset added without a time-variable name was read as having no time
   axis (all values reported as missing). `loadBasinDataset` now finds the
   time variable from names and CF attributes before reading.
7. One expected value in the new unit test was wrong (mm/month for
   precipitation is already the internal unit, status "native", not
   "convert"). The test was corrected; the function was right.
8. The right-hand precipitation axis (0 to 1) was drawn even when no
   precipitation series was ticked. It is now hidden in that case.

GLDAS variable subsets (`tools/make_gldas_subset.m`, report
`documentation/audit/gldas_subset_report.csv`): all six files were compared
variable by variable with their sources after writing; every copied
variable is byte-identical. Sizes: NOAH 1948–2014 18 770 → 6 885 MB,
NOAH 2000–2024 7 297 → 2 672 MB, CLSM 1 434 → 470 and 571 → 177 MB,
VIC 1 240 → 455 and 495 → 172 MB.

Data package (`tools/make_data_package.py`): manifest of 85 files with MD5
checksums; 8 archives plus README and manifests, 27.1 GiB, 11 upload files.
Each archive was re-read and CRC-checked, and its file list compared with
the manifest.

## Problems found during testing and fixed

1. A `uitreenode` `Tooltip` argument is not supported in R2024b and stopped
   the load. Removed.
2. Clipping the global GLDAS grids to a detailed country outline (India)
   took more than 15 minutes, because `inpolygon` was called on every
   polygon vertex for each dataset. The mask is now cached per grid and
   polygon, each ring is tested only inside its bounding box
   (`tws.inPolygonParts`), and wells are prefiltered by the region's bounding
   box. India now loads in 132 s, and the Godavari GWSA and GRACE-REC values
   did not change.
3. The Deng et al. file states its unit as cm, but its values are mm (mean
   |TWSA| 1201 mm with the ×10 factor, against 130 mm for JPL). The registry
   overrides the unit to mm for this file. v2 already read it without the
   ×10 factor, so v2 results for Deng were correct.
4. In the installed layout the project folder itself contains `Data/`. A
   data folder chosen in the app (here an empty folder) was searched first,
   but files missing there were then taken from `GUI\Data` without notice.
   A folder set in the app, by `TWS100_DATA` or with `tws.setDataRoot` is now
   used on its own, so a missing file is reported as missing.
5. With precipitation on the right y-axis (e.g. ERA5), the year labels of
   the time axis were shifted: the tick positions were reset while the
   labels were kept, so the axis read 1901–1961 for data ending in 2026.
   The same code is in v2. The year ticks are now restored after the
   precipitation axis is drawn (Monthly, Annual and Decadal views), and the
   y-axis ticks use steps of 1, 2 or 5 × 10ⁿ instead of values such as
   342, 209, 76.

## Not tested

- The Reconstruction workflow (This Study > Reconstruction: ANN/RF/LSTM
  training) was not run in v2 or v3 tests.
- Export of plots to file through the Export button.
- MATLAB releases other than R2024b, and macOS or Linux.
- `tools/make_zenodo_package.m` and `tools/tws_inventory.m` (superseded by
  `tools/make_data_package.py`) were not run on the full data folder.
- The **Inspect NetCDF...** and **Confirm variable / units...** dialogs were
  opened only through the load report screenshot; their interactive use
  (choosing a variable and units, saving to `config/user_datasets.json`) was
  not driven by the test script.
- Downloading the Zenodo archives and unzipping them into a new folder.
- App Designer's Design View still shows the original component layout;
  the new layout is built in code at start-up. Editing components in
  Design View was not tested.
