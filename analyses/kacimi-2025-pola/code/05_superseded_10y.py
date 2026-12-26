"""SUPERSEDED. First-pass analysis from the published hazard ratios, including the 10-year table.

The patient-level results at 5 years (03, 04) replace it. Kept so the record is complete."""

import json, numpy as np
from scipy.stats import norm
from scipy.optimize import brentq
from normal_approx import L, MC, SK, cdf, data, lam, noa, pdf, priors, pw, se, summ

rng = np.random.default_rng(20261226)
R = {"prior_sd": dict(skeptical=SK, lamba=lam, noa=noa)}
for k, (h, lo, hi) in data.items():
    m, s = L(h), se(lo, hi)
    R[k] = {"z": m / s, "p2": 2 * norm.sf(abs(m / s)), "se": s, "post": {}}
    for n, p in priors[k].items():
        P = pw(p, m, s)
        r = summ(P, MC[k])
        # independent check: importance resampling from the prior
        N = 2_000_000
        c = rng.choice(len(p), N, p=[x[0] for x in p])
        a = np.array([x[1] for x in p])[c]
        b = np.array([x[2] for x in p])[c]
        if n != "vague":
            d = rng.normal(a, b)
            w = norm.pdf(m, d, s)
            w /= w.sum()
            r["check_p_benefit"] = float(w[d < 0].sum())
            r["check_mean"] = float((w * d).sum())
            r["mean"] = sum(x[0] * x[1] for x in P)
            r["BF10"] = pdf(p, 0) / pdf(P, 0)
        R[k]["post"][n] = r
    R[k]["ceiling_BF10"] = float(np.exp((m / s) ** 2 / 2))
    # tipping: skeptical sd at which P(benefit)=.95 ; bias factor needed
    f = lambda t: cdf(pw([(1, 0, t)], m, s), 0) - 0.95
    R[k]["tip_sd"] = brentq(f, 0.005, 5) if f(0.005) * f(5) < 0 else None
    if R[k]["tip_sd"]:
        R[k]["tip_hr95"] = float(np.exp(-1.96 * R[k]["tip_sd"]))
    P = pw(priors[k]["primary"], m, s)

    def pb(B, prior="primary", mm=m):
        return cdf(pw(priors[k][prior], mm + L(B), s), 0)

    R[k]["bias_to_95"] = {
        n: brentq(lambda B: pb(B, n) - 0.95, 0.8, 6) for n in ("primary", "skeptical", "vague")
    }
    R[k]["bias_p"] = {
        str(B): {n: pb(B, n) for n in ("primary", "skeptical")} for B in (1, 1.1, 1.25, 1.5, 1.75, 2)
    }
    ev = lambda hr: (lambda r: r + np.sqrt(r * (r - 1)))(
        1 / ((1 - 0.5 ** np.sqrt(hr)) / (1 - 0.5 ** np.sqrt(1 / hr)))
    )
    R[k]["evalue"] = dict(est=ev(h), limit=ev(hi))
# published OS model variants
R["OS_variants"] = {}
for n, (h, lo, hi) in {
    "complete case, n=259": (0.53, 0.30, 0.92),
    "multiple imputation": (0.49, 0.29, 0.83),
    "+ RT dose": (0.56, 0.30, 1.0),
    "+ RT dose, imputed": (0.50, 0.27, 0.93),
    "excluding before 2011": (0.49, 0.26, 0.92),
}.items():
    R["OS_variants"][n] = {
        p: summ(pw(priors["OS"][p], L(h), se(lo, hi)), 0.8) for p in ("primary", "skeptical")
    }


# absolute scale
def draw(P, N=400000):
    c = rng.choice(len(P), N, p=[x[0] for x in P])
    return np.exp(rng.normal(np.array([x[1] for x in P])[c], np.array([x[2] for x in P])[c]))


cll = lambda s: L(-L(s))


def sdraw(s, lo, hi, N=400000):
    return np.exp(-np.exp(rng.normal(cll(s), abs(cll(hi) - cll(lo)) / 3.92, N)))


def Q(x):
    return [float(v) for v in np.quantile(x, [0.5, 0.025, 0.975])]


R["absolute"] = {}
for k, nm, s0, s1 in [
    ("OS", "OS 5 y", (0.75, 0.66, 0.84), (0.89, 0.85, 0.94)),
    ("OS", "OS 10 y", (0.60, 0.49, 0.73), (0.72, 0.61, 0.85)),
    ("PFS", "PFS 5 y", (0.51, 0.42, 0.62), (0.75, 0.69, 0.82)),
    ("PFS", "PFS 10 y", (0.35, 0.25, 0.48), (0.67, 0.60, 0.75)),
]:
    a = sdraw(*s0)
    b = sdraw(*s1)
    o = {"observed_unadjusted": {"diff": Q(b - a), "p": float((b > a).mean())}}
    for n in ("primary", "skeptical"):
        t = a ** draw(pw(priors[k][n], L(data[k][0]), se(*data[k][1:])))
        o[n] = {
            "control": Q(a),
            "treated": Q(t),
            "diff": Q(t - a),
            "RR_event": Q((1 - t) / (1 - a)),
            "p": float((t > a).mean()),
            "nnt": [1 / x for x in Q(t - a)],
        }
    R["absolute"][nm] = o
json.dump(R, open("results/superseded_10y.json", "w"), indent=1, default=float)
