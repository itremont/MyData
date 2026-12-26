"""Compare this run with the results saved on 26 Dec 2026 (results/saved-2026-12-26). Writes results/comparison.csv.

Allowed difference:
  Cox models, toxicity shares and exact formulas: relative difference of 1e-5 (they involve no random numbers).
  Multiple imputation: 4 Monte Carlo standard errors of the difference between two runs.
  Stan and PyMC summaries: 4 Monte Carlo standard errors of the difference, from the smallest effective sample size.
  Toxicity and superseded simulations (400,000 or more draws): relative difference of 2%."""

import json, sys
import numpy as np, pandas as pd

NEW, OLD = "results/", "results/saved-2026-12-26/"
rows = []


def check(source, name, new, old, tol):
    rows.append((source, name, old, new, abs(new - old), tol, abs(new - old) <= tol))


def flat(x, path=""):
    if isinstance(x, dict):
        for k, v in x.items():
            yield from flat(v, f"{path}/{k}")
    elif isinstance(x, list):
        for i, v in enumerate(x):
            yield from flat(v, f"{path}[{i}]")
    elif x is not None:
        yield path[1:], float(x)


# Conventional models
key = ["outcome", "analysis"]
a, b = (pd.read_csv(p + "freq_R.csv").set_index(key) for p in (NEW, OLD))
assert set(a.index) == set(b.index)
for k in b.index:
    n, o = a.loc[k], b.loc[k]
    exact = n.mcse == 0
    for c in ("n", "events", "b", "se"):
        tol = 1e-5 * max(abs(o[c]), 1e-3) if exact or c in ("n", "events") else 4 * np.sqrt(2) * n.mcse
        check("freq_R.csv", " / ".join(k) + " / " + c, n[c], o[c], tol)

# Bayesian models. A 2.5% or 97.5% limit has about 2.67 times the Monte Carlo error of a mean; a median, 1.25 times.
for f in ("bayes_R.json", "bayes_py.json"):
    a, b = (json.load(open(p + f)) for p in (NEW, OLD))
    for o in b:
        for p in b[o]:
            n, s = a[o][p], b[o][p]
            root = 4 * np.sqrt(2 / min(n["ess"], s["ess"]))
            check(f, f"{o}/{p}/mean log HR", n["mean"], s["mean"], root * s["sd"])
            for c in ("p", "pimp"):
                q = min(max(s[c], 1e-4), 1 - 1e-4)
                check(f, f"{o}/{p}/{c}", n[c], s[c], root * np.sqrt(q * (1 - q)))
            triples = [("hr", n["hr"], s["hr"])]
            triples += [(f"{y}/{c}", n[y][c], s[y][c]) for y in ("y2", "y5", "y10") for c in ("tmz", "pcv", "rd", "rr")]
            for name, x, y in triples:
                sd = (y[2] - y[1]) / 3.92
                for i, (lab, m) in enumerate((("median", 1.25), ("2.5%", 2.67), ("97.5%", 2.67))):
                    check(f, f"{o}/{p}/{name} {lab}", x[i], y[i], root * m * sd)

# Toxicity and superseded 10-year analysis
for f in ("tox.json", "superseded_10y.json"):
    a, b = (dict(flat(json.load(open(p + f)))) for p in (NEW, OLD))
    assert a.keys() == b.keys()
    for k in b:
        check(f, k, a[k], b[k], 0.02 * max(abs(b[k]), 0.05))

t = pd.DataFrame(rows, columns=["file", "quantity", "saved", "rerun", "difference", "allowed", "ok"])
t.to_csv("results/comparison.csv", index=False)
print(t.groupby("file").agg(checked=("ok", "size"), passed=("ok", "sum"), largest_difference=("difference", "max")))
bad = t[~t.ok]
print("mismatches:", len(bad))
if len(bad):
    print(bad.to_string())
    sys.exit(1)
