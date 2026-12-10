# Publishing TWS100 on GitHub and Zenodo

GitHub holds the code and the documentation. Zenodo holds the data and archives each software release. Nothing here has been published yet. The data record has a reserved DOI, 10.5281/zenodo.25038017, which is already in `README.md`, `data/README.md`, `CITATION.cff` and `.zenodo.json`; it resolves once the record is published. The other DOIs below are placeholders of the form `[ZENODO_DOI_...]`, to be replaced after Zenodo mints them.

## What goes where

| Item | GitHub | Zenodo |
|---|---|---|
| `TWS100.mlapp`, `src/`, `config/`, `documentation/`, `examples/`, `tests/`, `tools/`, README, LICENSE, CITATION.cff | yes | yes, as the software record created from a GitHub release |
| Gridded data, boundary layers | no (see `.gitignore`) | data records |
| IMD rainfall, CGWB wells | no | no: users obtain them (data/README.md) |
| Derived or duplicate files (`*_regridded_*`, merged GLDAS, `Data.zip`, `Precipitation.zip`, shapefile copies) | no | no |

Data and code are kept apart for three reasons. Zenodo limits a record to 50 GB and 100 files. A data record can then keep one DOI while the code gets a new version DOI for each release. GitHub cannot hold files of this size.

## Records

1. **TWS100 input data** (dataset, one record, about 27 GB). Licence CC BY 4.0 for the authors' files (decided 10 Dec 2026); third-party files keep their providers' terms, listed in `MANIFEST.csv` and `data/README.md`. IMD rainfall and CGWB well tables are not uploaded; `data/README.md` says how to obtain them.
2. **TWS100 software** (software). Version 1.0.0 exists as 10.5281/zenodo.17810565. Later versions come from GitHub releases (if the GitHub integration is on) or are uploaded as **New version** of that record.

The GLDAS files in the data record are variable subsets (`*_TWS100vars.nc`) made by `tools/make_gldas_subset.m`, which copies the raw stored values and checks each copied variable byte by byte against the source. The full-variable files are kept by the authors (`Data_old/GLDAS_full_variables/`) and are not uploaded.

## Steps

### A. Build the manifest and the upload archives

On the machine with the data, from the project folder:

```
python tools/make_data_package.py --data Data --out ..\TWS100_zenodo_upload --restricted exclude
```

This writes `MANIFEST.csv` and `manifest.json` into `Data/` and, into the output folder, one stored ZIP per group (`TWS100_data_GRACE.zip`, `..._Precipitation.zip`, `..._Reconstructed_TWSA.zip`, `..._This_Study.zip`, `..._Boundaries.zip`, `..._GLDAS_NOAH.zip`, `..._GLDAS_CLSM.zip`, `..._GLDAS_VIC_LSM.zip`), plus `README.md`, the two manifests and `UPLOAD_FILES.csv` (size and MD5 of each upload file). Every archive is re-read and CRC-checked after it is written. Paths inside the archives are relative to the data folder, so unzipping all of them into one folder rebuilds it. Nothing in `Data/` is changed apart from the two manifest files.

### B. Create the data record (zenodo.org, your account)

1. Log in to zenodo.org, check **My dashboard > Uploads** for an existing draft, and otherwise choose **New upload**.
2. Upload every file in the output folder. After the upload, compare the file list and sizes on Zenodo with `UPLOAD_FILES.csv`; Zenodo also shows an MD5 checksum per file.
3. Fill in the metadata:
   - Resource type: Dataset.
   - Title: "TWS100 input data".
   - Creators, as in the paper.
   - Description: purpose, the archive list, "unzip all archives into one folder", and a link to https://github.com/Kishorehydro/TWS100.
   - Licence: CC BY 4.0, with the note that third-party files keep their providers' licences (MANIFEST.csv).
   - Version: 1.0.
   - Related identifiers: "is supplement to" the paper DOI when available; "is required by" the software concept DOI.
4. Choose **Reserve DOI** if the DOI should be written into the README before publishing.
5. Publish only when every file and the metadata have been checked.

### C. Put the DOIs into the repository

Replace these placeholders:

- `[ZENODO_DOI_DATA]`: done (10.5281/zenodo.25038017, reserved in the draft record);
- `[SPDX-ID of LICENSE]`, after confirming the code licence in `LICENSE`;
- `[AFFILIATION]`;
- the release date.

Commit these changes.

### D. Software release (GitHub, then Zenodo automatically)

1. On zenodo.org, open **GitHub** in your account settings and switch on the repository `Kishorehydro/TWS100`. Do this only if it is not already on.
2. On GitHub, create the release `v3.0.0`. Zenodo archives it and mints a version DOI. The DOI badge appears on the Zenodo GitHub page.
3. Put the new version DOI into `CITATION.cff` (`doi:`) and the README, and commit. Do not make another release just for this change, because every GitHub release mints a new Zenodo version.

`.zenodo.json` in the repository controls the metadata of the software record: title, creators, licence and links to the data records.

## Versioning

- **Software:** semantic versions. This version, with the registry, the data-folder handling and the new layout, is v3.0.0. Each GitHub release gets its own Zenodo version DOI under one concept DOI. Cite the concept DOI in general text and the version DOI for exact reproduction.
- **Data:** to update a dataset (for example, newer GRACE months), use **New version** on the data record. Then update the `file`, `patterns` and `period` fields in `config/datasets.json`. Older app versions keep pointing to the older data DOI.
- `config/datasets.json` names the expected file of each dataset. Together with the MD5 values in `MANIFEST.csv`, this lets a result be traced to exact inputs.

## Reproducing a result

1. Install the software version cited, from its Zenodo version DOI or its Git tag.
2. Download the data record versions listed in the paper's data availability statement.
3. Run `tws.checkData` and confirm that every file used is found.
4. Run the script in `examples/` or `tests/tws_v3_test.m`. The test log reports GWSA ranges and GRACE-REC parameters for Godavari, so they can be compared with the published values.
