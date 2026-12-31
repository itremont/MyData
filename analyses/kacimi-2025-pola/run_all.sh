#!/usr/bin/env bash
# Usage: bash run_all.sh /path/to/ds_jco.24.00049_tables1.xlsx
# Reruns every step from Table S1. Activate the conda environment first (see README).
set -euo pipefail
xlsx=$(realpath "${1:?Give the path to Table S1 (.xlsx)}")
cd "$(dirname "$0")"
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1  # one core per chain
mkdir -p data results figures
step() { echo; echo "== $*"; "$@"; }
step python code/01_clean.py "$xlsx"
step Rscript code/02_conventional.R
step Rscript code/03_bayes_stan.R
step python code/04_bayes_pymc.py
step python code/05_superseded_10y.py
step python code/06_sensitivity.py
step python code/07_toxicity.py
step Rscript code/07_toxicity.R
step python code/08_figure_patient_level.py
step python code/09_figure_icons.py
step python code/10_compare.py
step python code/11_write_docs.py
