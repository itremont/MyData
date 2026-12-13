# van Zwet, Gelman, Greenland, Imbens, Schwab, Goodman 2024: what a P value means in a typical randomized trial (Cochrane calibration)

## Citation stub

van Zwet E, Gelman A, Greenland S, Imbens G, Schwab S, Goodman SN. A new look at P values for randomized clinical trials. *NEJM Evid*. 2024;3(1):EVIDoa2300003. doi:10.1056/EVIDoa2300003. PMID 38320512. Published online December 22, 2023 (the PDF header reads "2023;3(1)"; PubMed dates the issue January 2024; cite the PubMed form). Updated online January 16, 2024. Eight pages, 3 tables, 3 figures, 24 references. Verified in PubMed November 25, 2026.

## Provenance

Read in full on November 25, 2026, from the NEJM Evidence PDF supplied by Ivo (downloaded through AdventHealth Orlando). The Supplementary Appendix was not supplied and was not read. Every number in Tables 1 to 3 below was reproduced on November 25, 2026 by a 10^6-draw Monte Carlo simulation from the published Table 1 mixture (seed 1): median power 13.2%, 11.7% of trials at 80% power or more, and the Table 2 and Table 3 rows checked agree within 0.01.

## What this file holds that no other file holds

The empirical lookup table that converts a trial's two-sided P value into four numbers a clinician or a jury can use: how much the effect is probably exaggerated, how often the 95% confidence interval actually covers, the probability the direction is right, and the probability that an identical replication reaches P < .05 in the same direction. It also holds the four-component signal-to-noise mixture fitted to 23,551 Cochrane trials, which is the empirical prior behind those numbers.

## What it deliberately does not restate

- Type S and type M errors, the significance filter, retrospective design analysis: `gelman-inference-and-design.md`.
- The two-component Cochrane corpus prior used by `redo-bayes` (theta/SE ~ 0.42 N(0, 1.5^2) + 0.58 N(0, 3.5^2)): `redo-bayes` `references/priors.md`. **Not superseded.** That prior and this file's four-component mixture are separate fits by overlapping authors. Use the two-component prior as the `redo-bayes` default; use this file's table for interpreting a single P value.
- Ioannidis, Button, and the low-power literature: `biostat-methods` `research-integrity.md`.
- The ORBITA reanalysis under the corpus prior: `bayesian-workflow-generalization-and-decision.md`.
- P-value definitions and misinterpretations (Greenland and colleagues): `causal-bias-audit` probability module.

---

## 1. The method in plain terms

A z statistic equals the true signal-to-noise ratio (SNR, the true effect divided by its standard error) plus standard normal noise. Collect the absolute z statistics of the primary efficacy outcome of 23,551 Cochrane trials, fit a mixture of zero-mean normals, and subtract 1 from each component's variance: what remains is the distribution of the true SNRs ("deconvolution," an empirical Bayes step). Power, exaggeration, coverage, sign, and replication are all functions of the SNR, so they can be computed for the whole corpus and stratified by the observed P value.

**Table 1, the fitted mixture.**

| Component | 1 | 2 | 3 | 4 |
|---|---|---|---|---|
| Proportion | 0.32 | 0.31 | 0.30 | 0.07 |
| SD of z | 1.17 | 1.74 | 2.38 | 5.73 |
| SD of SNR | 0.61 | 1.42 | 2.16 | 5.64 |

Power against the true effect = Phi(-1.96 - SNR) + 1 - Phi(1.96 - SNR). **Median power across the corpus is 13%; only 12% of trials reach 80%.** A trial designed with 90% power at two-sided alpha 0.05 assumes an effect of 3.2 standard errors; the corpus says the typical true effect is far smaller.

## 2. The lookup table (Table 3, selected strata)

Exaggeration = |estimate / true effect|, given as quartiles. Coverage = probability the nominal 95% interval contains the true effect. Replicate = probability an exact replication (same effect, same standard error) gives P < .05 in the same direction.

| P stratum | Share of trials | Exaggeration Q25 / Q50 / Q75 | Coverage | Correct sign | Replicate |
|---|---|---|---|---|---|
| 0.9 to 1 | 0.06 | 0.06 / 0.12 / 0.29 | 0.99 | 0.52 | 0.06 |
| 0.5 to 0.6 | 0.06 | 0.67 / 1.19 / 2.55 | 0.99 | 0.66 | 0.10 |
| 0.1 to 0.5 | 0.33 | 0.95 / 1.67 / 3.59 | 0.97 | 0.79 | 0.15 |
| 0.05 to 0.1 | 0.07 | 1.06 / 1.74 / 3.51 | 0.94 | 0.91 | 0.26 |
| 0.01 to 0.05 | 0.10 | 1.05 / 1.56 / 2.81 | 0.90 | 0.95 | 0.37 |
| 0.005 to 0.01 | 0.03 | 1.04 / 1.41 / 2.25 | 0.87 | 0.98 | 0.48 |
| 0.001 to 0.005 | 0.04 | 1.04 / 1.35 / 1.95 | 0.87 | 0.99 | 0.58 |
| 0 to 0.001 | 0.11 | 1.00 / 1.16 / 1.44 | 0.89 | 1.00 | 0.86 |

Two-stratum summary (Table 2): P > .05 holds 71% of trials (median exaggeration 1.20, coverage 0.97, correct sign 0.71, replicate 0.13); P ≤ .05 holds 29% (median exaggeration 1.29, coverage 0.89, correct sign 0.98, replicate 0.60).

**The sentence to quote.** For a trial with P between .01 and .05, the authors estimate a 75% probability that the effect is overestimated by at least 5%, 50% by at least 56%, and 25% by at least 181%.

## 3. What the table overturns

1. **"Significant, so the effect is about right."** At P = .01 to .05 the median estimate is 1.56 times the true effect. Shrink before using it in a sample size, a prior, or a damages model.
2. **"The 95% interval covers 95% of the time."** Near P = .05 it covers about 90%: double the nominal error. It over-covers for large P.
3. **"The replication failed, so the first trial was a fluke."** Even with an initial P of .001 to .005, an identical replication reaches P < .05 only 58% of the time. A nonsignificant replication is the expected outcome of low power, and is weak evidence against the original.
4. **"Nonsignificant means no effect."** In the 0.1 to 0.5 stratum the sign is still right 79% of the time and the median exaggeration exceeds 1: real effects sit in nonsignificant trials.
5. **"A small P proves the trial was well powered."** Under real 80% power, P values would range from 0.42 to 0.0000016 and fall below .0005 at least a quarter of the time; the corpus looks nothing like that.

## 4. Limits, stated by the authors and found here

- **Exchangeability is the load-bearing assumption.** The numbers apply to a trial with no known reason to differ from a randomly chosen Cochrane trial. Disease, intervention, sponsor, and design information breaks exchangeability; then a context-specific prior is better. Mitigation: use the table as a first-pass calibration, then run a targeted Bayesian analysis.
- **Cochrane is not a random sample of trials.** Inclusion depends on reviewer interest, with no fixed criteria. Bias direction unknown.
- **Two-sided only.** The authors could not tell which direction favored treatment, so the table says nothing about benefit versus harm; it speaks to magnitude, coverage, and replication.
- **Half-normal mixture shape** forces a decreasing density of |SNR|: small effects assumed more common than large. Defended in their 2021 paper; contestable for fields with a few very large effects.
- **Systematic error ignored.** The z statistic is treated as unbiased for the targeted effect. Biased trials would worsen every column.
- **Neuro-oncology caution (inferred).** Glioma trials are small, often single-arm before phase 3, and use time-to-event endpoints; the corpus is dominated by other fields. Use the table qualitatively for a neuro-oncology trial and say so.

## 5. Use sections

- **Peer review.** When a manuscript plans its next trial from an effect observed at P = .03, cite the median exaggeration of 1.56 and ask for a shrunken effect or a design analysis. When authors call a nonsignificant replication a refutation, cite the 37% to 58% replication rates.
- **Expert witness, causation.** An opposing expert who treats one P < .05 trial as establishing the size of a drug's effect is relying on an estimate that is, in the typical trial, about 50% too large; one who dismisses a P = .08 trial as "no effect" ignores a 91% chance the direction is right. Both attacks are page-citable to Table 3. Steelman for the other side: the table is an average over medicine, and the specific trial may be better powered than average; answer with that trial's own design power and its prior evidence.
- **Protocol writing.** Sample sizes built on a pilot or phase 2 effect inherit the exaggeration. Divide the pilot effect by the stratum's median exaggeration as a sensitivity case.
- **redo-bayes.** Report this table's row beside every reanalysis of a published P value, labeled "typical-trial calibration," and keep the two-component corpus prior as the formal prior. Frequentist parallel: the same numbers arise from a pure simulation with no prior language, which makes them easy to teach.
- **Teaching (Bayes manual).** Analogy: a school's tallest students on picture day. If you only photograph students who stand above a line on the wall, the photographed heights overstate the class average, and the lower the line sits relative to the true heights (low power), the worse the overstatement. Pitfall: reading the table as the probability a specific drug works.

## Verified sources (PubMed, November 25, 2026)

1. van Zwet E, Gelman A, Greenland S, Imbens G, Schwab S, Goodman SN. A new look at P values for randomized clinical trials. *NEJM Evid*. 2024;3(1):EVIDoa2300003. doi:10.1056/EVIDoa2300003. PMID 38320512.
2. van Zwet E, Schwab S, Senn S. The statistical properties of RCTs and a proposal for shrinkage. *Stat Med*. 2021;40(27):6107-6117. doi:10.1002/sim.9173. PMID 34425632.

Cited as the paper cites them and not independently verified: van Zwet and Goodman 2022 (*Stat Med* 41:3090-3101, replication sample size); van Zwet, Schwab, Greenland 2021 (*Significance* 18:16-21); Gelman and Carlin 2014 (*Perspect Psychol Sci* 9:641-651); Schwab 2020 Cochrane z-statistic dataset (OSF, osf.io/xjv9g). Verify before any enters a submitted reference list.
