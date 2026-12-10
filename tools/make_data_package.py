"""Build the TWS100 data manifest and the Zenodo upload archives.

Usage (from the project folder):
    python tools/make_data_package.py --data Data --out ../TWS100_zenodo_upload [--restricted exclude|include] [--no-zip]

What it does
1. Walks the data folder and writes MANIFEST.csv and manifest.json into it
   (relative path, size, MD5, dataset id, role, source, reference, licence,
   redistribution, variable, units, period, derived_from). Dataset details
   come from config/datasets.json.
2. Unless --no-zip: writes one ZIP per top-level group into --out, with paths
   relative to the data folder, so unzipping all archives into one folder
   rebuilds the layout. Files are stored without recompression (NetCDF is
   already compressed or would not shrink much; stored ZIPs are fast and
   exact). Each archive is re-read and CRC-checked after writing.
3. Writes UPLOAD_FILES.csv (archive name, size, MD5, number of files) and
   copies README.md, MANIFEST.csv and manifest.json into --out.

Nothing in the data folder is changed or deleted except the two manifest
files, which are overwritten.
"""
import argparse
import csv
import hashlib
import json
import os
import re
import shutil
import sys
import zipfile
from datetime import datetime, timezone

SKIP_NAMES = {"README.md", "MANIFEST.csv", "manifest.json", "desktop.ini", "Thumbs.db", ".DS_Store"}
# restricted = providers' terms do not clearly allow redistribution
RESTRICTED_DIRS = ("Precipitation/IMD/", "CGWB/")
# archive name -> list of top-level paths (relative to the data folder)
ARCHIVES = [
    ("TWS100_data_GRACE.zip", ["GRACE/"]),
    ("TWS100_data_Precipitation.zip", ["Precipitation/"]),
    ("TWS100_data_Reconstructed_TWSA.zip", ["Reconstructed_TWSA/"]),
    ("TWS100_data_This_Study.zip", ["This_Study/"]),
    ("TWS100_data_Boundaries.zip", ["River_Shps/", "World_Countries/"]),
    ("TWS100_data_CGWB.zip", ["CGWB/"]),
    ("TWS100_data_GLDAS_NOAH.zip", ["GLDAS/GLDAS_NOAH/"]),
    ("TWS100_data_GLDAS_CLSM.zip", ["GLDAS/GLDAS_CLSM/"]),
    ("TWS100_data_GLDAS_VIC_LSM.zip", ["GLDAS/GLDAS_VIC_LSM/"]),
]


def md5(path, block=8 << 20):
    h = hashlib.md5()
    with open(path, "rb") as f:
        for b in iter(lambda: f.read(block), b""):
            h.update(b)
    return h.hexdigest()


def rel(path, root):
    return os.path.relpath(path, root).replace(os.sep, "/")


def load_registry(proj):
    with open(os.path.join(proj, "config", "datasets.json"), encoding="utf-8") as f:
        R = json.load(f)
    byfile = {}
    for kind in ("datasets", "boundaries", "wells"):
        for e in R.get(kind, []):
            e = dict(e)
            e["_kind"] = kind
            fp = e.get("file", "")
            if kind == "boundaries":  # all parts of a shapefile share the base name
                byfile[os.path.splitext(fp)[0].lower()] = e
            else:
                byfile[fp.lower()] = e
    return byfile


def role_of(r, e):
    if r.startswith("This_Study/"):
        return "this study (authors' output)"
    if re.search(r"_TWS100vars\.nc$", r):
        return "derived: variable subset, values copied unchanged"
    if e is not None and e["_kind"] == "boundaries":
        return "boundary layer"
    if e is not None and e["_kind"] == "wells":
        return "well observations"
    return "input (third-party product, file as used by the authors)"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--data", required=True)
    ap.add_argument("--out", default=None)
    ap.add_argument("--project", default=os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
    ap.add_argument("--restricted", choices=["exclude", "include"], default="exclude")
    ap.add_argument("--no-zip", action="store_true")
    a = ap.parse_args()
    root = os.path.abspath(a.data)
    reg = load_registry(a.project)

    rows = []
    for d, dirs, files in os.walk(root):
        dirs.sort()
        for fn in sorted(files):
            if fn in SKIP_NAMES or fn.startswith("~$") or fn.endswith(".lock"):
                continue
            p = os.path.join(d, fn)
            r = rel(p, root)
            e = reg.get(r.lower()) or reg.get(os.path.splitext(r)[0].lower())
            restricted = r.startswith(RESTRICTED_DIRS)
            derived_from = ""
            m = re.match(r"(.*)_TWS100vars\.nc$", fn)
            if m:
                derived_from = m.group(1) + ".nc (full-variable file, not in this package)"
            print("md5", r, flush=True)
            rows.append({
                "path": r,
                "size_bytes": os.path.getsize(p),
                "md5": md5(p),
                "dataset_id": (e or {}).get("id", ""),
                "label": (e or {}).get("label", ""),
                "role": role_of(r, e),
                "source": (e or {}).get("source", "") or "",
                "reference": (e or {}).get("reference", "") or "",
                "licence": (e or {}).get("license", "") or "",
                "redistribution": (e or {}).get("redistribution", "") or "",
                "variable": (e or {}).get("var", "") or "",
                "units": ((e or {}).get("unitsOverride") or (e or {}).get("units") or ""),
                "period": (e or {}).get("period", "") or "",
                "derived_from": derived_from,
                "in_zenodo_package": "no" if (restricted and a.restricted == "exclude") else "yes",
                "archive": "",
                "required_by_app": "yes" if e is not None else "optional",
            })
    for row in rows:
        for name, tops in ARCHIVES:
            if any(row["path"].startswith(t) for t in tops):
                row["archive"] = name if row["in_zenodo_package"] == "yes" else ""
    fields = list(rows[0].keys())
    for target in [root] + ([os.path.abspath(a.out)] if a.out else []):
        os.makedirs(target, exist_ok=True)
        with open(os.path.join(target, "MANIFEST.csv"), "w", newline="", encoding="utf-8") as f:
            w = csv.DictWriter(f, fieldnames=fields)
            w.writeheader()
            w.writerows(rows)
        with open(os.path.join(target, "manifest.json"), "w", encoding="utf-8") as f:
            json.dump({"name": "TWS100 input data", "created": datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
                       "data_root": "<data folder>", "restricted_files": a.restricted, "files": rows}, f, indent=1)
    print("manifest:", len(rows), "files,", round(sum(r["size_bytes"] for r in rows) / 2**30, 2), "GiB")

    if a.no_zip or not a.out:
        return
    out = os.path.abspath(a.out)
    up = []
    for name, tops in ARCHIVES:
        members = [r for r in rows if r["archive"] == name]
        if not members:
            continue
        zp = os.path.join(out, name)
        print("zip", name, len(members), "files", flush=True)
        with zipfile.ZipFile(zp, "w", compression=zipfile.ZIP_STORED, allowZip64=True) as z:
            for r in members:
                z.write(os.path.join(root, r["path"]), r["path"])
        with zipfile.ZipFile(zp) as z:
            bad = z.testzip()
            names = set(z.namelist())
        if bad is not None or names != {r["path"] for r in members}:
            sys.exit("archive check failed: %s (%s)" % (name, bad))
        up.append({"file": name, "size_bytes": os.path.getsize(zp), "md5": md5(zp), "n_files": len(members),
                   "content": " + ".join(tops)})
    readme = os.path.join(root, "README.md")
    if os.path.isfile(readme):
        shutil.copy2(readme, os.path.join(out, "README.md"))
    for extra in ("README.md", "MANIFEST.csv", "manifest.json"):
        p = os.path.join(out, extra)
        if os.path.isfile(p):
            up.append({"file": extra, "size_bytes": os.path.getsize(p), "md5": md5(p), "n_files": 1, "content": "documentation"})
    with open(os.path.join(out, "UPLOAD_FILES.csv"), "w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=list(up[0].keys()))
        w.writeheader()
        w.writerows(up)
    print("upload set:", len(up), "files,", round(sum(u["size_bytes"] for u in up) / 2**30, 2), "GiB")


if __name__ == "__main__":
    main()
