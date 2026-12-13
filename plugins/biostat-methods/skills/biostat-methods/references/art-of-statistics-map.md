# The Art of Statistics: verdict and salvage

**Citation stub:** ³¹⁴ Spiegelhalter D | *The Art of Statistics: How to Learn from Data* | Basic Books, 2019 | ISBN 978-1-5416-1851-0 | Book, popular audience, not peer reviewed. **Held in full** (397-page PDF supplied by Ivo, 8 August 2026).

**Register, stated plainly.** This is a popular book by a major statistician (the same Spiegelhalter whose 2004 monograph anchors the FDA guidance's Bayesian-power definitions¹²⁷ and whose MAP-prior work is at ¹³³˒¹³⁴). It is citable for **how to communicate** statistical ideas to lay audiences — juries, patients, journalists — and not for methods claims, which must come from the peer-reviewed entries elsewhere in this skill. Three passages were read in full on 8 August 2026 and are quotable; everything else was assessed at table-of-contents depth.

## Verdict, chapter by chapter

**Worth holding (gaps filled — see the three entries below):** chapter 1 (absolute against relative risk, expected frequencies); chapter 9's funnel-plot treatment of institutional comparison; chapter 11's likelihood-ratio-in-court material.

**Not worth adding (already covered by stronger primary sources):** ch 2-3 (summaries, sampling — `estimation-and-display.md`, `foundations.md`); ch 4-5 (causation, regression, regression to the mean — `association-and-causation.md`, `linear-regression.md`, and the causal-bias-audit skill); ch 6 (algorithms, ROC, overfitting — `diagnostics-and-classifiers.md`); ch 7 (bootstrap, intervals — `estimation-and-display.md`); ch 10 (P values, testing — `foundations.md`, `bayes-factors-and-evidence.md`); ch 12-13 (reproducibility, questionable research practices — `research-integrity.md` holds the primary literature this chapter popularizes); ch 8, 14 (elementary).

## Passages read in full, quotable

### Absolute against relative risk, and expected frequencies (chapter 1)

The bacon-sandwich reframing, with the book's own numbers: IARC 2015 classified processed meat as a Group 1 carcinogen; headlines equated it with cigarettes; the relative risk was an 18% increase in bowel cancer for 50 g of processed meat daily. Reframed as expected frequencies: about 6 in 100 non-bacon-eaters get bowel cancer in a lifetime; daily bacon takes that to about 7 in 100 — one extra case per 100 lifetime daily eaters. "We need to distinguish what is actually dangerous from what sounds frightening." The book states that communicating the bare "18% increased risk" without the absolute base "could be considered manipulative," and that psychological studies show expected frequencies ("what does this mean for 100 or 1,000 people?") improve understanding. Group 1 classification is about certainty that a risk exists, not its magnitude — a distinction opposing experts routinely blur in both directions.

**Use.** In any report or testimony quoting a relative risk, state the absolute frequencies beside it; in cross-examination, demand them. This is the communication-layer companion to the arithmetic entries on conditional-probability inversion.⁹˒²⁰

### Funnel plots: institutional comparison without spurious league tables (chapter 9)

The worked example, with the book's numbers: a BBC headline reported "threefold variation in UK bowel cancer death rates" across districts — 9 per 100,000 (Rossendale) to 31 per 100,000 (Glasgow City), 2008 data, 380 districts. Plotting each district's rate against its population gives a funnel: variation widens as population shrinks. Control limits from a binomial model with the national average risk (p = 0.000176 per person-year) at 95% and 99.8% contain essentially all districts — the threefold variation is what pure chance produces when small districts (Rossendale: 7 deaths) sit in the wide part of the funnel. "There is no big news story here."

**Use.** The tool for any comparison of hospitals, surgeons, or clinics — including AHO outcome data and any expert report that leans on a league table. A ranking without funnel limits is a chart of sample sizes wearing a costume. For the peer-reviewed methodology, cite Spiegelhalter's own funnel-plot paper (Stat Med 2005) — **not yet in this skill; verify before citing** — or the SPC literature; cite this book for the exposition only.

### Likelihood ratios in court (chapter 11)

The doping expected-frequency tree, with the book's numbers: 1,000 athletes, 1 in 50 doping (20), a "95% accurate" test → 19 true positives and 49 false positives among 980 clean athletes; 68 positives total, so Pr(doping | positive) = 19/68 = 28%. The same inversion error is then named across contexts: P-value misreading and the prosecutor's fallacy are the same confusion of Pr(evidence | innocence) with Pr(innocence | evidence). The chapter then introduces the likelihood ratio — Pr(evidence | hypothesis A)/Pr(evidence | B) — as "the statistical quantity that is allowed in court," notes that judges and lawyers are increasingly trained on it, and records that Bayes' theorem itself is "essentially prohibited from British courts."

**Use.** Jury-facing framing for the machinery this skill already holds at ⁹ (prosecutor's fallacy) and ²⁰⁰ (Bayes factors): present the tree, then the likelihood ratio, and keep the prior odds explicitly the jury's property — the expert testifies to the LR, never to the posterior. For US admissibility practice and the case law behind the UK position (R v T and successors), pull primary legal sources through CourtListener — this book is the primer, not the authority.

## Extension queue for this book

Nothing further queued. If a fourth passage ever earns entry, the Shipman opening (time-of-death pattern; the inquiry's sequential monitoring) is the candidate, and its methods live in the SPC/CUSUM literature, which would need its own primary sources.
