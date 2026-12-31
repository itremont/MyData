"""Grade >=3 adverse events, PCV vs temozolomide (both after/with radiotherapy).
Data : POLA network, grade 3 IDH-mutant astrocytoma, 3 centers (Esteyrie 2021, Table 1): PCV 28/60, TMZ 5/58 (7 and 14 missing)
Prior: randomized trial CTRI/2018/07/015056, early report (CTNI-34, 2021): PCV 11/16, TMZ 5/30, counted at half weight, on a Jeffreys start (0.5, 0.5)
Exact beta-binomial updating; the difference is summarized by simulation (seed fixed). 07_toxicity.R repeats it."""

import json, numpy as np
from scipy.stats import beta

D = {"pcv": (28, 60, 7), "tmz": (5, 58, 14)}
T = {"pcv": (11, 16), "tmz": (5, 30)}


def ab(k, w, data=True, miss=0):
    a = b = 0.5
    if w:
        e, n = T[k]
        a += w * e
        b += w * (n - e)
    if data:
        e, n, m = D[k]
        a += e
        b += n - e
        if miss is not None:
            a += miss * m
            b += (1 - miss) * m
    return a, b


S = {
    "primary": dict(w=0.5, miss=None),
    "POLA only": dict(w=0, miss=None),
    "POLA + trial, full weight": dict(w=1, miss=None),
    "randomized trial only": dict(w=1, data=False),
    "missing: worst case for the PCV excess": "x",
}
rng = np.random.default_rng(20261226)
out = {}
q = lambda x: [float(np.median(x)), *map(float, np.quantile(x, [0.025, 0.975]))]
for s, o in S.items():
    d = {}
    r = {}
    for k in D:
        p = ab(k, 0.5, miss=(1 if k == "tmz" else 0)) if o == "x" else ab(k, **o)
        r[k + "_ab"] = p
        r[k] = [float(beta.ppf(z, *p)) for z in (0.5, 0.025, 0.975)]
        d[k] = rng.beta(*p, 1_000_000)
    x = d["pcv"] - d["tmz"]
    r.update(
        rd=q(x),
        rr=q(d["pcv"] / d["tmz"]),
        nnh=[1 / v for v in (q(x)[0], q(x)[2], q(x)[1])],
        p_more=float((x > 0).mean()),
        p_20=float((x > 0.2).mean()),
    )
    out[s] = r
    print(s, {k: np.round(v, 3).tolist() for k, v in r.items()})
json.dump(out, open("results/tox.json", "w"), indent=1)
