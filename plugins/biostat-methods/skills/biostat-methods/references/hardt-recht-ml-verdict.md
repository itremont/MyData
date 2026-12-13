# Hardt and Recht, Patterns, Predictions, and Actions: partial-keep verdict

## Citation stub

Hardt M, Recht B. *Patterns, Predictions, and Actions: Foundations of Machine Learning*. Princeton University Press; 2022. ISBN 978-0-691-23373-4. The uploaded PDF is the open preprint, arXiv:2102.05242v2, compiled October 26, 2021, 309 pp, CC BY-NC-ND 4.0, also at https://mlstory.org. Page numbers below are the preprint's printed page numbers; check against the Princeton edition before quoting.

## Provenance

Read in full October 25, 2026: chapter 2 from "Types of errors and successes" through its chapter notes (pp 21-32); chapter 8 introduction, "The scientific basis of machine learning benchmarks," "Longevity of benchmarks," and "Limits of data and prediction" (pp 145-148, 158-167, 175-176); chapter 10, "Limitations of causal inference in practice" (pp 215-217). Mapped only from the table of contents: chapters 1, 3-7 (perceptron, features, optimization, generalization theory, deep learning), the dataset tour and data-harms sections of chapter 8, chapter 9 (causality), the rest of chapter 10, and chapters 11-13 (dynamic programming, reinforcement learning). Do not quote unread sections.

## Verdict

Partial keep. A graduate machine learning text from computer science. Most of it duplicates files held at equal or higher rigor, or sits outside clinical work (gradient descent, deep nets, the perceptron). Kept: four items no other file holds, each with a clinical or forensic use: the three-way fairness impossibility, the quantitative cost of test-set reuse with its empirical replication, the Fragile Families predictability ceiling, and the authors' warning that causal assumptions are not testable from the sample.

## What it deliberately does not restate

- Optimism of training error, the vaulted test set, cross-validation, the .632+ bootstrap: `esl-prediction-model-audit.md`. This file adds only the adaptivity bound and the replication evidence.
- Sensitivity, specificity, likelihood ratios, ROC and thresholds for clinical tests: `hunink-thresholds-and-test-value.md`; calibration slope and NRI: `hunink-calibration-and-uncertainty.md`.
- Potential outcomes, SUTVA, propensity scores, instruments, regression discontinuity, difference-in-differences: `gelman-causal-structure.md`; Pearl structural models: `causal-bias-audit`.
- Markov decision processes, POMDPs, value iteration: `kochenderfer-utility-and-sequential-decisions.md`.
- ML methods and R entry points: `esl-methods-toolkit.md`.
- Nothing is superseded.

## Declined, and why

Chapters 3-7 (learning theory, optimization, deep learning): owned by `esl-methods-toolkit.md` for anything clinical; the remainder is engineering. Chapter 9 (causal graphs, do-calculus, counterfactuals): a clean textbook account of material `causal-bias-audit` and `gelman-causal-structure.md` own from primary sources. Chapters 11-13 (control and reinforcement learning): Kochenderfer owns the decision layer; bandits and regret bounds have no current use in my work. The dataset tour (TIMIT, MNIST, ImageNet): history, no clinical attack line.

## Kept 1. Three fairness criteria, and why no score satisfies all three (pp 26-31)

With protected attribute A, score R, outcome Y: **independence** R ⊥ A (equal acceptance rates), **separation** R ⊥ A | Y (equal false positive and false negative rates), **sufficiency** Y ⊥ A | R (calibration within each group: a score of r means the same risk in every group). Any two are mutually exclusive except in special cases, chiefly equal base rates or a perfect predictor (Kleinberg, Mullainathan, and Raghavan; Chouldechova 2017).

COMPAS is the worked case: ProPublica showed higher false positive rates for Black defendants (separation fails); Northpointe showed equal recidivism at each score (sufficiency holds). Both were right, and with unequal base rates both cannot hold at once. The authors add that the outcome label itself (rearrest) depends on policing patterns, so the statistical framing omits structural bias.

Two further points with forensic use. Accuracy alone does not prevent discrimination, and deleting the sensitive attribute does not either (the parental-leave hiring example, p 28). US law offers two doctrines, disparate treatment (intent, procedure) and disparate impact (unjustified harm, distribution), and they are in recognized tension (p 29).

**Use.** Any clinical risk score applied across groups with different base rates (race-adjusted eGFR, pulmonary function reference equations, sepsis or deterioration alerts, a glioma prognostic calculator built on a referral cohort) must choose which criterion it gives up. In peer review, ask which criterion the authors claim and show the other two. In an expert report on an algorithmic triage or screening failure, the impossibility result defeats both "the tool is fair because it is calibrated" and "the tool is unfair because error rates differ" as complete arguments. Mitigation for the side relying on the tool: state in advance which criterion matters for this decision and why.

## Kept 2. Test-set reuse has a computable cost, and the empirical cost is smaller (pp 145-147, 158-166)

A fresh test set of size n estimates the error of k fixed models to within O(√(log k / n)). If the models are chosen adaptively, each after seeing the previous test scores, a simple attack (majority vote over random classifiers that happened to score better than chance) produces a classifier whose test error looks better than chance by Ω(√(k/n)) while its true error is exactly 1/2 (Proposition 9). The general upper bound is O(√(k log(n+1)/n)) (Proposition 10). The guarantee degrades with k instead of log k: an exponential loss.

Replication evidence: new CIFAR-10 and ImageNet test sets built by the original protocol cut the accuracy of every model, by 3% to 15% on CIFAR-10 and 11% to 14% on ImageNet (Recht et al, arXiv:1902.10811). Yet the ranking held: models better on the old set were better on the new one, along a straight line. Two explanations offered: model similarity (models fail on the same hard cases) and the leaderboard principle (only improvements get published); the Ladder algorithm limits leakage by reporting a new score only when it beats the best by a margin, giving leaderboard error O(log^(1/3)(kn)/n^(1/3)) (Theorem 9). The lesson the authors draw (p 163): generalization means doing well on more data from the same source, "decidedly not" on data from other sources.

**Use.** For any AI imaging or pathology tool: ask how many models and settings were scored against the reported test set; k comparable to n voids the holdout guarantee. A 10-point drop on a fresh test set built the same way is the expected case, not a scandal, so external validation is mandatory and the claim "it beat radiologists on the benchmark" proves ranking at best. Opposing attack on my side: the drop in Recht et al came with preserved rankings, so a model that ranked first internally probably ranks first externally. Concede ranking, contest absolute accuracy, which is what a clinical threshold uses.

## Kept 3. The predictability ceiling: Fragile Families (pp 175-176)

160 teams built models for six age-15 outcomes from 4,242 families and 12,942 variables (about 73% of entries missing) collected from birth to age 9. The best predictions were "not very accurate and were only slightly better than those from a simple benchmark model" (Salganik et al 2020). Prediction error tracked the family being predicted, not the technique. The authors' reading: machine learning "works best in a static and stable world where the past looks like the future."

**Use.** Rebuttal to an expert who projects lifetime outcomes (life expectancy, earning capacity, functional trajectory after a brain tumor) from a rich model: more variables and better algorithms did not move a well-run prediction above a baseline over a six-year horizon. Mitigation for my own prognostic opinions: anchor to the simple baseline (median survival by molecular class) and state the interval, not a model-specific point estimate.

## Kept 4. Causal assumptions are not testable from the sample (pp 215-217)

The authors call the practice of causal inference "almost model-free" in appearance: it reduces to pattern classification under assumptions that "are not verifiable from data." Resampling and leave-one-out checks address generalization, never causal validity. "The validity of a causal claim cannot be established solely based on a sample." The record is domain dependent: in medicine, Benson and Hartz (136 reports, 19 treatments; in only 2 of 19 did the pooled observational estimate fall outside the trial 95% CI) and Concato et al (99 reports, 5 topics; BCG relative risk 0.49 in trials against odds ratio 0.50 in case-control studies) found observational designs did not systematically overstate effects; in online advertising, observational methods failed to reproduce randomized results even with extensive covariates (Gordon et al). The authors' explanation for medicine: careful design built on prior domain knowledge (Freedman's "shoe leather," Snow and cholera). SUTVA failure example: better fishing nets raise one fisherman's yield and, scaled to the town, cause overfishing.

**Use.** On cross-examination of a causal opinion from registry or claims data: robustness checks do not validate the no-unmeasured-confounding assumption, only external knowledge does. Defending my own observational evidence: Benson-Hartz and Concato support well-designed medical observational studies, but they compared designs published 1985-1998 and 1991-1995 and cannot certify any particular study; pair them with an E-value or bias analysis (`greenland-bias-analysis.md`).

## Verified sources

1. Hardt M, Recht B. *Patterns, Predictions, and Actions: Foundations of Machine Learning*. Princeton University Press; 2022. ISBN 978-0-691-23373-4. Preprint: arXiv:2102.05242
2. Chouldechova A. Fair prediction with disparate impact: a study of bias in recidivism prediction instruments. *Big Data*. 2017;5(2):153-163. doi:10.1089/big.2016.0047. PMID: 28632438
3. Recht B, Roelofs R, Schmidt L, Shankar V. Do ImageNet classifiers generalize to ImageNet? arXiv:1902.10811. Preprint; verify the ICML 2019 proceedings record before citing as published.
4. Salganik MJ, Lundberg I, Kindel AT, et al. Measuring the predictability of life outcomes with a scientific mass collaboration. *Proc Natl Acad Sci U S A*. 2020;117(15):8398-8403. doi:10.1073/pnas.1915006117. PMID: 32229555
5. Benson K, Hartz AJ. A comparison of observational studies and randomized, controlled trials. *N Engl J Med*. 2000;342(25):1878-1886. doi:10.1056/NEJM200006223422506. PMID: 10861324
6. Concato J, Shah N, Horwitz RI. Randomized, controlled trials, observational studies, and the hierarchy of research designs. *N Engl J Med*. 2000;342(25):1887-1892. doi:10.1056/NEJM200006223422507. PMID: 10861325

## Cited as the book cites them and not independently verified

Kleinberg J, Mullainathan S, Raghavan M, inherent trade-offs in the fair determination of risk scores (ITCS 2017); Angwin J et al, "Machine bias," ProPublica 2016; Gordon BR, Zettelmeyer F, Bhargava N, Chapsky D, comparison of approaches to advertising measurement (*Marketing Science* 2019); Mania H et al, model similarity mitigates test set overuse; Freedman DA, statistical models and shoe leather (*Sociological Methodology* 1991); Duda and Hart 1973. Verify before any enters a submitted reference list.
