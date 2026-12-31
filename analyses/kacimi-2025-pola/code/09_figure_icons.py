"""Icon array: 100 similar patients per treatment, benefits and harms."""

import json, matplotlib as mpl

mpl.use("Agg")
import matplotlib.pyplot as plt
from fonts import SERIF
from matplotlib.patches import Circle, FancyBboxPatch

mpl.rcParams.update({"font.family": SERIF, "font.size": 9, "pdf.fonttype": 42, "ps.fonttype": 42})
R = json.load(open("results/bayes_R.json"))
X = json.load(open("results/tox.json"))["primary"]
EV, OK = "#D55E00", "#C9D3DB"
fig, axs = plt.subplots(3, 2, figsize=(174 / 25.4, 10.3))
fig.subplots_adjust(left=0.03, right=0.97, top=0.945, bottom=0.032, hspace=0.25, wspace=0.10)
for i, (o, w, rest) in enumerate(
    [
        ("os", "die within 5 years", "are alive"),
        ("pfs", "have tumor growth within 5 years", "do not"),
        ("tox", "have a severe side effect", "do not"),
    ]
):
    for j, (k, t) in enumerate([("tmz", "Temozolomide + radiation"), ("pcv", "PCV + radiation")]):
        ax = axs[i, j]
        m, lo, hi = [round(100 * x) for x in (X[k] if o == "tox" else R[o]["primary"]["y5"][k])]
        for n in range(100):
            x, y = n % 10, 9 - n // 10
            c = EV if n < m else OK
            ax.add_patch(Circle((x, y + 0.27), 0.15, color=c, lw=0))
            ax.add_patch(
                FancyBboxPatch(
                    (x - 0.14, y - 0.32),
                    0.28,
                    0.34,
                    boxstyle="round,pad=0.03,rounding_size=.12",
                    color=c,
                    lw=0,
                )
            )
        ax.set_xlim(-0.7, 9.7)
        ax.set_ylim(-1.75, 9.7)
        ax.set_aspect("equal")
        ax.axis("off")
        ax.set_title(t, fontsize=10, fontweight="bold", pad=4)
        ax.text(
            4.5,
            -0.85,
            f"{m} of 100 {w}",
            ha="center",
            va="center",
            color="#B34700",
            fontweight="bold",
            fontsize=10,
        )
        ax.text(
            4.5,
            -1.45,
            f"Likely range: {lo} to {hi} of 100. The other {100 - m} {rest}.",
            ha="center",
            va="center",
            color="#444444",
            fontsize=8,
        )
        print(o, k, m, lo, hi)
    p = axs[i, 0].get_position()
    fig.text(
        0.03,
        p.y1 + 0.024,
        [
            "A  Survival",
            "B  Tumor growth",
            "C  Severe side effects, grade 3 or higher (from other glioma patients)",
        ][i],
        fontsize=11,
        fontweight="bold",
    )
fig.text(
    0.5,
    0.012,
    "Panel C counts side effects during treatment, mostly low blood counts or liver problems.",
    ha="center",
    color="#444444",
    fontsize=8,
)
for ext in ("pdf", "eps", "png"):  # PNG is a preview only
    fig.savefig(f"figures/icon_array.{ext}", dpi=200)
