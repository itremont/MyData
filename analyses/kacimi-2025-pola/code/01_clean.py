"""Read Table S1 of Kacimi et al (J Clin Oncol 2025), check it, and write data/pola.csv.

Usage: python code/01_clean.py /path/to/ds_jco.24.00049_tables1.xlsx
data/pola.csv holds one row per patient and is git-ignored. Do not commit it."""

import argparse, hashlib
from pathlib import Path
import pandas as pd

SHA256 = "5b69cccb12c0222f1863063332b46b15f21c6edbae9ff82b33ded09c631c15a8"

ap = argparse.ArgumentParser(description="Clean Table S1")
ap.add_argument("xlsx", type=Path, help="Table S1 (.xlsx) downloaded from the journal")
ap.add_argument("--out", type=Path, default=Path("data/pola.csv"))
args = ap.parse_args()

if hashlib.sha256(args.xlsx.read_bytes()).hexdigest() != SHA256:
    print("NOTE: this file is not byte-identical to the one used for the saved results; check the counts below.")

# The sheet opens with a column dictionary; the data start at the row whose second cell is "year".
raw = pd.read_excel(args.xlsx, header=None)
top = raw.index[raw[1] == "year"][0]
header = raw.iloc[top].tolist()
header[0] = "ID"
d = raw.iloc[top + 1 :].copy()
d.columns = header
for c in ["age", "year", "rt_dose", "os_status", "os_time", "pfs_status", "pfs_time"]:
    d[c] = pd.to_numeric(d[c])

arms = d.treatment.value_counts().to_dict()
print("patients", len(d), arms)
print("duplicate IDs", d.ID.duplicated().sum())
print("progression time later than survival time", (d.pfs_time > d.os_time + 0.1).sum())
print("died without a recorded progression event", ((d.os_status == 1) & (d.pfs_status == 0)).sum())
print("median enrollment year", d.groupby("treatment").year.median().to_dict())
if arms != {"RT-PCV": 207, "RT-TMZ": 98}:
    raise SystemExit("Expected 207 PCV and 98 temozolomide patients (the published counts). Stopping.")

args.out.parent.mkdir(parents=True, exist_ok=True)
d.to_csv(args.out, index=False)
