"""Primary analysis, engine 2: the same model as 03_bayes_stan.R, coded separately in PyMC."""

import pandas as pd, numpy as np, pymc as pm, json, logging, os

logging.getLogger("pymc").setLevel(40)
import arviz as az

d = pd.read_csv("data/pola.csv")
d = d[d[["eor", "ecog", "cdkn2a"]].notna().all(axis=1)]
X = np.c_[
    (d.age - 50) / 10,
    d.sex == "Male",
    d.eor == "STR",
    d.eor == "Biopsy",
    d.ecog == "ECOG1",
    d.ecog == "ECOG2-4",
    d.cdkn2a == "Deletion",
].astype(float)
a = (d.treatment == "RT-PCV").values * 1.0
c = np.array([0, 24, 48, 72, 96, 1e9])
L = np.log
ex = lambda t: np.clip(np.minimum(np.asarray(t, float)[:, None], c[1:]) - c[:-1], 0, None)
sk = -L(0.61) / 1.644854
lam = np.sqrt((L(1.11 / 0.59) / 3.919928) ** 2 / 0.5 + 0.15**2)
noa = np.sqrt((L(0.92 / 0.17) / 3.919928) ** 2 + 0.2**2)
out = {}
for o, m0, s0, mc in (("os", L(0.81), lam, 0.8), ("pfs", L(0.39), noa, 0.65)):
    out[o] = {}
    t = d[o + "_time"].values
    s = d[o + "_status"].values
    E = ex(t)
    k = np.searchsorted(c[1:], t)
    ev = np.zeros_like(E)
    ev[np.arange(len(t)), k] = s
    keep = E > 0
    ii, jj = np.where(keep)
    for p in ("primary", "skeptical", "vague"):
        with pm.Model():
            h = pm.Normal("h", L(s.sum() / t.sum()), 1.5, shape=5)
            b = pm.Normal("b", 0, 1, shape=7)
            th = (
                pm.NormalMixture("th", w=[0.8, 0.2], mu=[m0, 0], sigma=[s0, 1.0])
                if p == "primary"
                else pm.Normal("th", 0, sk if p == "skeptical" else 10)
            )
            eta = pm.math.dot(X, b) + th * a
            pm.Poisson("y", pm.math.exp(h[jj] + eta[ii]) * E[keep], observed=ev[keep])
            tr = pm.sample(
                3000,
                tune=1500,
                chains=4,
                cores=min(4, os.cpu_count()),
                random_seed=20261226,
                target_accept=0.95,
                progressbar=False,
            )
        po = tr.posterior
        f = lambda v: po[v].values.reshape(-1, *po[v].shape[2:])
        T = f("th")
        H = np.exp(f("h"))
        xb = f("b") @ X.T
        q = lambda x: [float(z) for z in np.quantile(x, [0.5, 0.025, 0.975])]
        r = dict(
            hr=q(np.exp(T)),
            p=float((T < 0).mean()),
            pimp=float((T < L(mc)).mean()),
            div=int(tr.sample_stats.diverging.sum()),
            mean=float(T.mean()),
            sd=float(T.std()),
        )
        for y in (2, 5, 10):
            hh = H @ ex([12 * y])[0]
            S0 = np.exp(-hh[:, None] * np.exp(xb)).mean(1)
            S1 = np.exp(-hh[:, None] * np.exp(xb + T[:, None])).mean(1)
            r[f"y{y}"] = dict(tmz=q(1 - S0), pcv=q(1 - S1), rd=q(S1 - S0), rr=q((1 - S1) / (1 - S0)))
        su = az.rhat(tr)
        es = az.ess(tr)
        r["rhat"] = float(max(np.max(su[v].values) for v in ("h", "b", "th")))
        r["ess"] = float(min(np.min(es[v].values) for v in ("h", "b", "th")))
        out[o][p] = r
json.dump(out, open("results/bayes_py.json", "w"), indent=1)
