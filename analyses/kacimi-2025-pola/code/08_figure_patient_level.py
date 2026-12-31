"""Kaplan-Meier curves with the main hazard ratios, and the sensitivity analyses."""

import pandas as pd, numpy as np, json, matplotlib as mpl

mpl.use("Agg")
import matplotlib.pyplot as plt
from fonts import SERIF

mpl.rcParams.update(
    {
        "font.family": SERIF,
        "font.size": 8,
        "pdf.fonttype": 42,
        "ps.fonttype": 42,
        "axes.spines.top": False,
        "axes.spines.right": False,
        "axes.linewidth": 0.6,
    }
)
d = pd.read_csv("data/pola.csv")
s = pd.read_csv("results/sensitivity.csv").set_index(["o", "analysis"])
R = json.load(open("results/bayes_R.json"))
rng = np.random.default_rng(1)
C = {"RT-PCV": "#0072B2", "RT-TMZ": "#D55E00"}
TINT = {"RT-PCV": "#C7E0EE", "RT-TMZ": "#F7DBC7"}
N = {"RT-PCV": "PCV", "RT-TMZ": "Temozolomide"}
fig = plt.figure(figsize=(174 / 25.4, 7.4))
gs = fig.add_gridspec(
    2, 2, height_ratios=[1, 1.35], hspace=0.55, wspace=0.72, left=0.23, right=0.98, top=0.95, bottom=0.1
)
g = np.arange(0, 121, 1.0)


def km(t, e, w):
    S = np.ones(len(g))
    o = np.argsort(t)
    t, e, w = t[o], e[o], w[o]
    r = w[::-1].cumsum()[::-1]
    c = np.cumprod(1 - np.where(e == 1, w / r, 0))
    i = np.searchsorted(t, g, side="right")
    return np.r_[1, c][i]


for j, (o, T) in enumerate([("os", "Overall survival"), ("pfs", "Progression-free survival")]):
    p = gs[0, j].get_position(fig)
    ax = fig.add_axes([[0.14, 0.635][j], p.y0, 0.345, p.height])
    bands = []
    for i, a in enumerate(C):
        q = d[d.treatment == a]
        t, e = q[o + "_time"].values, q[o + "_status"].values
        B = np.array([km(t, e, rng.exponential(1, len(q))) for _ in range(2000)])
        lo, hi = np.quantile(B, [0.025, 0.975], axis=0)
        # Solid tints, not transparency: EPS cannot store transparency.
        ax.fill_between(g / 12, 100 * lo, 100 * hi, color=TINT[a], lw=0, step="post", zorder=1)
        bands.append((lo, hi))
        ax.step(g / 12, 100 * km(t, e, np.ones(len(q))), where="post", color=C[a], lw=1, zorder=3)
        for y in range(0, 11, 2):
            ax.text(
                y, -32 - 8 * i, str((t >= 12 * y).sum()), ha="center", va="center", fontsize=8, color=C[a]
            )
        ax.text(-0.7, -32 - 8 * i, N[a], ha="right", va="center", fontsize=8, color=C[a])
    lo, hi = np.maximum(bands[0][0], bands[1][0]), np.minimum(bands[0][1], bands[1][1])
    ax.fill_between(g / 12, 100 * lo, 100 * hi, where=hi > lo, color="#D3BFB9", lw=0, step="post", zorder=2)
    ax.text(-0.7, -24, "At risk", ha="right", va="center", fontsize=8)
    h = R[o]["primary"]["hr"]
    ax.text(0.03, 0.05, f"HR {h[0]:.2f} (95% CrI, {h[1]:.2f}-{h[2]:.2f})", transform=ax.transAxes)
    ax.set_xlim(0, 10)
    ax.set_ylim(0, 102)
    ax.set_xticks(range(0, 11, 2))
    ax.set_xlabel("Years from surgery", labelpad=2)
    ax.set_ylabel("Patients, %", labelpad=2)
    ax.set_title("AB"[j] + "  " + T, loc="left", fontsize=8, fontweight="bold")
lab = [
    ("Patient-level model", "main"),
    ("Paper model", "Paper model, complete case"),
    ("All 305, imputed", "Multiple imputation, n=305"),
    ("Imputed + year, enhancement", "MI + enhancement + year"),
    ("Paper model + dose", "+ RT dose"),
    ("Overlap weights", "Overlap weights"),
    ("Survived/stable to 6 mo", "Landmark 6 mo"),
    ("Survived/stable to 12 mo", "Landmark 12 mo"),
    ("Survived/stable to 24 mo", "Landmark 24 mo"),
    ("PCV first vs temozolomide", "PCV first vs TMZ, adjusted"),
]
for j, o in enumerate(["OS", "PFS"]):
    p = gs[1, j].get_position(fig)
    ax = fig.add_axes([[0.235, 0.63][j], p.y0, 0.34, p.height])
    ax.axvspan(0.9, 1.11, color="#E8E8E8", lw=0)
    ax.axvline(1, color="k", lw=0.7)
    ax.axvline([0.8, 0.65][j], color="k", lw=0.7, ls=(0, (2, 2)))
    for i, (l, k) in enumerate(lab):
        y = len(lab) - 1 - i
        for off, c, z, m in ((0.15, "#222222", "p", "o"), (-0.15, "#7A7A7A", "s", "s")):
            v = (
                R[o.lower()][{"p": "primary", "s": "skeptical"}[z]]["hr"]
                if k == "main"
                else [s.loc[(o, k), z + x] for x in ("HR", "lo", "hi")]
            )
            ax.plot(v[1:], [y + off] * 2, color=c, lw=1.3)
            ax.plot(
                v[0],
                y + off,
                m,
                color=c,
                ms=3.5,
                label={"p": "Earlier-studies prior", "s": "Skeptical prior"}[z] if i == 0 else None,
            )
    ax.set_xscale("log")
    ax.set_xlim(0.2, 1.5)
    ax.set_xticks([0.2, 0.3, 0.5, 0.7, 1, 1.5], ["0.2", "0.3", "0.5", "0.7", "1.0", "1.5"])
    ax.minorticks_off()
    ax.set_yticks(range(len(lab)), [l for l, _ in lab][::-1] if j == 0 else [""] * len(lab))
    ax.tick_params(axis="y", length=0)
    ax.set_ylim(-0.6, len(lab) - 0.4)
    ax.set_xlabel("Hazard ratio (below 1.0 favors PCV)")
    ax.set_title(
        "CD"[j] + "  " + ["Overall survival", "Progression-free survival"][j],
        loc="left",
        fontsize=8,
        fontweight="bold",
    )
    if j == 0:
        hs = ax.get_legend_handles_labels()
fig.legend(*hs, loc="lower center", ncol=2, frameon=False, bbox_to_anchor=(0.6, 0))
for ext in ("pdf", "eps", "png"):  # PNG is a preview only
    fig.savefig(f"figures/patient_level.{ext}", dpi=200)
