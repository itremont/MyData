"""Priors and exact normal (mixture) updating on the log hazard ratio.

Used for the sensitivity table (06) and the superseded 10-year table (05).
Priors and thresholds were fixed before any posterior was computed, but after the paper was read (post hoc)."""

import numpy as np
from scipy.stats import norm
from scipy.optimize import brentq

L = np.log


def se(lo, hi):
    return (L(hi) - L(lo)) / (2 * 1.959964)


def pw(p, m, s):  # posterior mixture for prior [(w,mean,sd)]
    o = []
    for w, a, b in p:
        v = 1 / (1 / b**2 + 1 / s**2)
        o.append((w * norm.pdf(m, a, np.hypot(b, s)), v * (a / b**2 + m / s**2), v**0.5))
    t = sum(x[0] for x in o)
    return [(x[0] / t, x[1], x[2]) for x in o]


cdf = lambda p, x: sum(w * norm.cdf(x, a, b) for w, a, b in p)
q = lambda p, u: brentq(lambda x: cdf(p, x) - u, -12, 12)
pdf = lambda p, x: sum(w * norm.pdf(x, a, b) for w, a, b in p)
SK = -L(0.61) / 1.644854
lam = np.sqrt(se(0.59, 1.11) ** 2 / 0.5 + 0.15**2)
noa = np.sqrt(se(0.17, 0.92) ** 2 + 0.2**2)
priors = {
    "OS": {
        "primary": [(0.8, L(0.81), lam), (0.2, 0, 1.0)],
        "skeptical": [(1, 0, SK)],
        "enthusiastic": [(1, L(0.61), SK)],
        "vague": [(1, 0, 10.0)],
    },
    "PFS": {
        "primary": [(0.8, L(0.39), noa), (0.2, 0, 1.0)],
        "skeptical": [(1, 0, SK)],
        "enthusiastic": [(1, L(0.61), SK)],
        "vague": [(1, 0, 10.0)],
    },
}
data = {"OS": (0.53, 0.30, 0.92), "PFS": (0.38, 0.25, 0.58)}
MC = {"OS": 0.80, "PFS": 0.65}


def summ(p, mc):
    return dict(
        hr=np.exp(q(p, 0.5)),
        lo=np.exp(q(p, 0.025)),
        hi=np.exp(q(p, 0.975)),
        p_benefit=cdf(p, 0),
        p_important=cdf(p, L(mc)),
        p_rope=cdf(p, L(1.11)) - cdf(p, L(0.9)),
    )
