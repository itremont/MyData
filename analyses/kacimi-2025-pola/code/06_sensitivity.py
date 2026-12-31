"""Check that Stan and PyMC agree, then apply both priors to every conventional estimate."""

import json, numpy as np, pandas as pd
from scipy.stats import norm
import normal_approx as B

R = json.load(open("results/bayes_R.json"))
P = json.load(open("results/bayes_py.json"))
f = pd.read_csv("results/freq_R.csv")
rd = lambda v: [round(x, 3) for x in v]
worst = 0
for o in R:
    for p in R[o]:
        a, b = R[o][p], P[o][p]
        tol = 4 * a["sd"] * np.sqrt(1 / a["ess_t"] + 1 / b["ess"])
        worst = max(worst, abs(a["mean"] - b["mean"]) / tol)
        for n, x in (("R", a), ("Py", b)):
            print(
                o,
                p,
                n,
                "HR",
                rd(x["hr"]),
                "P",
                round(x["p"], 4),
                "Pimp",
                round(x["pimp"], 3),
                "rhat",
                round(x["rhat"], 4),
                "ess",
                round(x["ess"]),
                "div",
                x["div"],
            )
        if p != "vague":
            for y in ("y5", "y10"):
                print(
                    "    ", y, {k: rd(a[y][k]) for k in ("tmz", "pcv", "rd", "rr")}, "P", round(a[y]["p"], 4)
                )
print("worst mean difference / tolerance", round(worst, 2))
rows = []
for r in f.itertuples():
    q = []
    for p in ("primary", "skeptical"):
        po = B.pw(B.priors[r.outcome][p], r.b, r.se)
        s = B.summ(po, B.MC[r.outcome])
        q += [s["hr"], s["lo"], s["hi"], s["p_benefit"], s["p_important"]]
    rows.append([r.outcome, r.analysis, r.n, r.events, r.hr, r.lo, r.hi] + q)
t = pd.DataFrame(
    rows,
    columns=[
        "o",
        "analysis",
        "n",
        "ev",
        "hr",
        "lo",
        "hi",
        "pHR",
        "plo",
        "phi",
        "pP",
        "pImp",
        "sHR",
        "slo",
        "shi",
        "sP",
        "sImp",
    ],
)
t.to_csv("results/sensitivity.csv", index=False)
print(t.round(3).to_string())
x = f.set_index(["outcome", "analysis"])
checks = {"engine_worst_ratio": float(worst)}  # below 1: the engines agree within 4 Monte Carlo SEs
for o in ("OS", "PFS"):
    a, b = x.loc[(o, "HR, first 24 mo")], x.loc[(o, "HR, after 24 mo")]
    z = (a.b - b.b) / np.hypot(a.se, b.se)
    checks[f"{o}_early_vs_late"] = dict(ratio=float(np.exp(a.b - b.b)), z=float(z), p=float(2 * norm.sf(abs(z))))
print(checks)
json.dump(checks, open("results/checks.json", "w"), indent=1)
