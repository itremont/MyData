"""Fill docs/*.template.md with numbers from results/ and write README.md and TEACHING-NOTES.md.

Edit the templates, not the output. Each {{ ... }} is a small Python expression using the helpers below."""

import json, re
import pandas as pd

B = json.load(open("results/bayes_R.json"))
T = json.load(open("results/tox.json"))
OLD = json.load(open("results/superseded_10y.json"))["absolute"]
CHK = json.load(open("results/checks.json"))
F = pd.read_csv("results/freq_R.csv").set_index(["outcome", "analysis"])
KM = pd.read_csv("results/km.csv").set_index(["outcome", "arm", "month"])
ARMS = pd.read_csv("results/arms.csv").set_index("arm")
BAL = pd.read_csv("results/balance.csv").set_index("covariate")
CMP = pd.read_csv("results/comparison.csv")


def hr(v):
    return f"{v[0]:.2f} ({v[1]:.2f}-{v[2]:.2f})"


def cox(o, a):
    r = F.loc[(o, a)]
    return hr([r.hr, r.lo, r.hi])


def per(v, n=1000):
    return f"{v[0] * n:.0f} ({v[1] * n:.0f} to {v[2] * n:.0f})"


def n(x, k=1000):
    return f"{x * k:.0f}"


def nnt(rd):
    return f"{1 / rd[0]:.0f} ({1 / rd[2]:.0f} to {1 / rd[1]:.0f})"


def prob(p):
    return ">99.9%" if p > 0.999 else f"{100 * p:.1f}%"


def km(o, arm, month):
    r = KM.loc[(o, arm, month)]
    return f"{100 * r.surv:.0f}% ({100 * r.lo:.0f}-{100 * r.hi:.0f})"


for name in ("README", "TEACHING-NOTES"):
    text = open(f"docs/{name}.template.md", encoding="utf-8").read()
    text = re.sub(r"\{\{(.+?)\}\}", lambda m: str(eval(m[1].strip())), text)
    note = f"<!-- Written by code/11_write_docs.py from docs/{name}.template.md. Edit the template. -->\n"
    open(f"{name}.md", "w", encoding="utf-8").write(note + text)
