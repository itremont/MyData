---
name: biostat-methods
description: "Quantitative reference for study design, Bayesian and adaptive trial design, Bayes factors, prior elicitation, survival analysis, causal inference, regression, diagnostics, hierarchical models, and research integrity. Built from 169 verified sources. Use when designing or critiquing a trial, defending a statistical test, auditing statistics in peer review, interpreting P values, credible intervals, Bayes factors, or hazard ratios, eliciting or defending a prior, or preparing statistical opinions for expert-witness work. Triggers on: attack my design, review these statistics, pseudoreplication, multiple comparisons, prior elicitation, posterior, Bayes factor, evidence of absence, interval null, equivalence, Jeffreys-Lindley, adaptive design, interim analysis, adaptive randomization, basket trial, model averaging, JASP, jamovi, hazard ratio, censoring, propensity score, ROC, measurement error, underpowered, P-hacking, objective prior, reference prior, severity, forensic likelihood ratio, DIC."
---

# Biostatistics Methods Reference

A working reference of design and inference methods, each entry carrying the exact formulas, thresholds, and worked numbers from its primary source. Entries are written for three moments: designing a study, defending a method, and dismantling someone else's.

One hundred and thirty-six primary sources read in full across twenty topic modules: one hundred and twenty-six in the nineteen core modules, the newest being the January 2026 FDA Bayesian draft guidance, and ten more in the twentieth, the cross-disciplinary counterweight, which also holds thirty-four abstract-level locators. Plus the reference list; seven more sources verified and queued. Citations resolve.

## Operating rules

1. **Quote the number, not the vibe.** Every claim here carries the source's actual quantity: the multiplier, the degrees of freedom, the simulated power, the exact P value. Carry those numbers into the answer. "Underpowered" is an assertion; "power 0.21, and 24 animals per group were needed for 0.80" is an argument.
2. **Name the failure before the fix.** Each entry lists failure modes and the specific reviewable error it refutes. Lead with what breaks.
3. **Cite at the point of claim.** Superscript numerals in order of appearance, no parentheses or brackets. The AMA reference list lives in `references/citations-ama.md` and imports into Zotero or EndNote.
4. **Never state a limitation without a mitigation.** 116 of the 117 full-reading entries carry a Mitigations block: 106 of the 107 in the nineteen full-reading modules, plus all ten of the entries read in full in `bayes-across-disciplines.md` (329, 330, 331, 333, 335, 336, 337, 341, 342, 343). The one exception is *Statistical decision theory* in `bayes-foundations-and-critiques.md`, which does the same work under its "Decision rule" and Provenance headings. The remaining 34 entries in `bayes-across-disciplines.md` carry none, because they are abstract-level locators rather than read entries. A mitigation is only as good as its match to the stated failure mode: in about a quarter of the blocks at least one stated failure mode has no answering bullet, and in roughly ten the answer is "retrieve the full text," which bounds the citation without closing the gap. `VERIFICATION.md` carries the entry-by-entry grading. When an entry's mitigations do not reach one of its failure modes, say so in the answer rather than implying the limitation was handled.
5. **Bayesian methods get plain-language justification.** State the soundness, the advantage over the frequentist alternative, and the prior sensitivity, without abbreviations, with the reference attached.
6. **Never present an unverified citation as confirmed.** If a reference cannot be resolved, say so explicitly. Items marked UNVERIFIED or `[abstract-level]` are not citable until checked.
7. **Source errata are marked, not silently corrected.** Several numbers across the entries are internally inconsistent in the original publications: among them a rank-sum mean printed for a shifted statistic, an F1 score exceeding both its inputs, an asymmetric confidence interval, a hazard-to-survival conversion quoted two ways, asymmetric percentage reductions from a multiplicative model, two Viterbi path probabilities off by three orders of magnitude. Each is reproduced as printed with a clause naming the problem. Never quote one in an argument without checking the flag.
8. **Provenance is graded, and the stub grades the bibliography rather than the content.** Peer-reviewed primary sources carry a citation stub. Course notes and unpublished material are labeled as such and carry no stub anywhere. Where a source's bibliographic record was verified but only its abstract was read, the stub stands and every claim drawn from it carries `[abstract-level, verify against full text before citing]`; a source whose bibliography itself could not be resolved carries `UNVERIFIED`. `adaptive-bayesian-trials.md` mixes all these grades and says so at the top and again at the head of Part 5. Each of the four Bayes modules states at its head which of its entries were written from full text and which from the abstract.
9. **Four numbering namespaces, not one.** References 1-59 cover the original corpus. The 100-series belongs to Part 5 of `adaptive-bayesian-trials.md`. The 200-series covers the Bayesian corpus in the four Bayes modules. The 300-series covers the cross-disciplinary corpus in `bayes-across-disciplines.md`, opened as a separate namespace so that nothing in it can be mistaken for recovery of the 200-series numbering. Superscripts across the whole skill are therefore not one ascending sequence, and the module a numeral belongs to must be read from context. Do not merge the four lists without re-checking each item.
10. **The 300-series has two tiers, and the tier decides whether you may quote it.** Ten entries in `bayes-across-disciplines.md` were read in full from the published text and carry a bracketed note naming the source: **329, 330, 331, 333, 335, 336, 337, 341, 342, 343**. Numbers, pages and verbatim phrases may be quoted from those ten, with the construction that produced them. Every other entry in the series was written from an abstract: its bibliography is verified, its content is not. Use it to find the source that settles an argument, then read that source, and never quote a number, a page, or a verbatim phrase from it in a report, a manuscript, or testimony. Two abstract-level entries say in their own text which full reading stands in for them: 332 points to 342, and 334 points to 343. Reference 342 is read in full but is an unrefereed preprint, so cite it as one.

## Routing

| The question is about | Read |
|---|---|
| Sampling distributions, standard error, error bars, what a P value is and is not, type I and type II error, power, sample size | `references/foundations.md` |
| Priors, posteriors, credible intervals, Bayes factors, sequential updating, prior sensitivity, diagnostic reasoning from a positive test, probabilistic graphical models, explaining away | `references/bayesian-inference.md` |
| What a Bayes factor means and how to grade it, evidence for the null, absence of evidence against evidence of absence, interval nulls and equivalence, optional stopping, replication Bayes factors, reporting standards | `references/bayes-factors-and-evidence.md` |
| Where a prior comes from, default against informed priors, expert elicitation, empirical priors from the Cochrane database, borrowing from nonrandomized or historical data, prior-data conflict | `references/bayesian-priors-and-elicitation.md` |
| Applied Bayesian trial designs, phase II error rates, basket trials, Bayesian survival analysis, model-averaged meta-analysis, contingency tables and two proportions, rank-based and correlation tests, marginal-likelihood computation, JASP and jamovi | `references/bayesian-tests-and-models.md` |
| The Jeffreys-Lindley paradox, what a confidence interval does not mean, Bayesian model checking, statistical decision theory and loss functions, the case against Bayesianism | `references/bayes-foundations-and-critiques.md` |
| Adaptive designs, interim analyses, stopping boundaries, sample-size re-estimation, response-adaptive and covariate-adaptive randomization, enrichment, seamless and platform trials, Bayesian predictive probability, borrowing strength, Bayesian dose-finding, regulatory guidance | `references/adaptive-bayesian-trials.md` |
| Replicates, nested and hierarchical noise, factorial and interaction designs, blocking, variance components, effective sample size, cost-optimal allocation, pseudoreplication | `references/design-and-variance.md` |
| Whether to standardize or heterogenize conditions; single-laboratory precision against multi-laboratory reproducibility | `references/standardization-fallacy.md` |
| t-tests, paired against unpaired, Welch, rank-based tests, multiplicity, family-wise error, false discovery rate, q values | `references/comparison-and-multiplicity.md` |
| Standard errors, bootstrap, sampling distributions, bias, box plots and figure conventions | `references/estimation-and-display.md` |
| Correlation coefficients, spurious association, confounding, what a correlation licenses | `references/association-and-causation.md` |
| Time-to-event outcomes, censoring, Kaplan-Meier, log-rank, Cox proportional hazards, hazard ratios, propensity score matching, unmeasured confounding | `references/survival-and-causal-inference.md` |
| Ordinary least squares, slope inference, R², collinearity, interaction and categorical predictors, leverage, Cook's distance, influential points | `references/linear-regression.md` |
| Outliers, robust and M-estimation, quantile regression, measurement error in predictors, regression dilution | `references/regression-robustness.md` |
| Sensitivity, specificity, predictive values, screening for rare conditions, ROC and precision-recall curves, class imbalance, classifier baselines | `references/diagnostics-and-classifiers.md` |
| Multilevel and mixed models, intraclass correlation, empirical Bayes shrinkage, genome-wide association, population stratification, genome-wide significance thresholds, case-control quality control | `references/hierarchical-and-genomic.md` |
| Markov chains, hidden Markov models, model training and evaluation, neural networks, convolutional networks | `references/sequence-and-learning-models.md` |
| Reproducibility, P-hacking, the instability of the P value on replication, median power in a literature, winner's curse, preclinical reporting standards, circular analysis and double dipping | `references/research-integrity.md` |
| Objective Bayes and reference priors, the frequentist and error-statistical reply to Bayes factors, severity, the Bayesian critique of the Bayes factor as default, Bayesian model averaging and DIC, and the Bayesian literature of sociology, political science, economics, ecology, epidemiology, law and forensic science; also "is this critique only a psychology problem?" and "how strong is your prior, in observations?" | `references/bayes-across-disciplines.md` |
| Full citations, verification status | `references/citations-ama.md` |

**Reading order inside the Bayes cluster.** `bayes-factors-and-evidence.md` first: its reporting standard is the format the other three assume. Then `bayesian-priors-and-elicitation.md`, because every Bayes factor depends on a prior. Then `bayesian-tests-and-models.md` for the applied inventory, and `bayes-foundations-and-critiques.md` when an argument needs the paradoxes or the objections. `adaptive-bayesian-trials.md` remains the home for adaptive design mechanics and is not duplicated by the new modules. `bayes-across-disciplines.md` sits outside this reading order and is read last or not at all: it supplies breadth, not mechanics, and nothing in it may be quoted for a number.

## Fast triage: the errors worth checking first

Run these against any protocol, manuscript, or opposing expert's analysis. Each maps to an entry that supplies the arithmetic.

1. **Is the reported n the effective n?** Measurements nested inside a few top-level units are not independent replicates. Forty-eight measurements from one animal has an effective sample size near 2.⁵ Aarts et al supply the type I error inflation that follows.⁴⁸
2. **Was a null result produced by a design that could never have detected the effect?** Compute the power the design actually had before accepting "no difference."⁶˒³³ Then compute the Bayes factor, which separates evidence for the null from data insensitivity in a way power cannot.²⁰³˒²⁰⁴
3. **Are matched observations analyzed as unmatched?** The same data can move from P = 0.073 to P = 0.02 on pairing alone.²
4. **Are correlated observations fed to a test that assumes independence?** A correlation of only −0.1 pushes the true type I error above 0.08 while the analyst believes it is 0.05.²
5. **How many tests were run, and was the P value adjusted?** At 10% effect prevalence across 10,000 tests, the realized false discovery rate at nominal P < 0.05 is about 36%.³
6. **Was a rank test run where the target significance level is arithmetically unreachable?** Groups of 4 and 3 have a minimum attainable two-tailed P of 0.057.⁴
7. **Is a confidence interval being read as a probability statement about the parameter?** That reading requires a prior and produces a credible interval.¹⁰ Three separate errors are involved, and each has a name and a counterexample.²⁵⁰
8. **Does a diagnostic or biomarker claim invert the conditional?** High sensitivity is not high positive predictive value; without prevalence the posterior is undefined.⁹˒²⁰
9. **Is an interaction term present where two agents were combined?** Factors studied separately cannot support a synergy claim.⁷
10. **Is a correlation coefficient carrying a causal or a magnitude claim?** Report r², a confidence interval, and the scatter plot; P is not an effect size.¹³
11. **Was censoring assumed non-informative, and was that assumption tested?** Patients lost to follow-up because they were deteriorating break the estimator.²³
12. **Was proportional hazards checked, or only assumed?** A hazard ratio reported without that check is a single number standing in for a time-varying quantity.²⁴
13. **Does an observational comparison acknowledge that only measured confounders can be adjusted?** Propensity methods buy balance on what you measured and nothing more.²⁹
14. **Is a predictor measured with error, and is the slope therefore attenuated toward zero?** Regression dilution biases downward, which matters when the argument is that no effect exists.²⁷
15. **Is classifier accuracy reported without a baseline, or on an imbalanced data set?** Accuracy against no comparator is uninterpretable.²²˒²⁸
16. **Was the analysis chosen after seeing the data, or the region of interest selected on the same data used to test it?** That is circular analysis, and it manufactures effects from noise.³⁷
17. **Is a single P value near 0.05 carrying the conclusion?** The P value is unstable on replication; a lone P = 0.05 is weak evidence, not a finding.⁴³˒⁴⁴
18. **Does an adaptive design report its type I error from simulation, and are the simulation assumptions stated?** No closed-form expression exists for these designs; an unsimulated adaptive protocol has no known operating characteristics.⁵²
19. **Were randomization, blinding, sample-size estimation, and exclusion handling reported at all?** Their absence is the documented reason preclinical results fail to translate.³⁸
20. **Is leverage or influence driving the fit?** One high-leverage point can set a slope; check Cook's distance before believing a regression coefficient.³⁶
21. **Is a Bayes factor reported without its prior?** The number is unreproducible without the prior distribution and its scale parameter, and a robustness curve across widths is the minimum accompaniment.²⁰⁰
22. **Is a published null result being cited as evidence of absence on the strength of its P value?** Across 43 null results in one NEJM volume the P value explained 8.39% of the variance in the log Bayes factor, and the strength ranged from 2.42 to 560.9.²⁰⁵
23. **Is a significant result in a very large study being read as support for a specific effect size?** Check whether the observed estimate is closer to the null than to the asserted alternative. At n = 16,700 a proportion of 0.51 reaches P ≈ 0.01 while supporting the null against a rival of 0.57.²⁴⁹
24. **Does the analysis borrow from historical or observational data, and was a prior-data conflict simulated?** Where the prior contradicts the trial, type 1 error can reach 100% and power 0%.²¹⁹
25. **Was fixed or random effects chosen on a heterogeneity test?** Those tests have low power; model-average instead and report both inclusion Bayes factors.²²⁹

## Applying this to trial design

- **Allocation before enrollment.** The variance of a mean divides each noise source by the number of times that source is independently sampled. Only the top layer divides every term, so top-layer units dominate. Decide allocation from the variance components, not from convenience.⁵˒⁶
- **Block at the highest layer available.** Blocking a nuisance source at the top layer buys more effective sample size than shrinking any lower-layer variance. In the worked example, halving top-layer variance moved effective n from 15 to 20 and power from 0.65 to 0.79; a proportional reduction one layer down moved n only to 19.⁸
- **Do not confuse tight control with reproducibility.** Standardizing away variability raises precision inside one laboratory and can lower the chance the result replicates elsewhere.¹⁹
- **Time-to-event endpoints.** Specify the event, the censoring mechanism, and the proportional-hazards check in the protocol, not in the response to reviewers.²³˒²⁴
- **Adaptive designs.** Pre-specify every adaptation, the interim schedule, the burn-in, and who sees unblinded data. Establish operating characteristics by simulation and put the simulation report in the protocol. Treat the ethical case for response-adaptive randomization as contested, not settled.⁵²˒²²⁶
- **Bayesian designs.** State the prior as a claim about this system, show it as pseudo-observations where a conjugate form allows it, and report prior sensitivity as a design element rather than a concession. A continuous prior cannot test a point null, say so before someone else does.¹⁰
- **Name which adaptation you mean.** Allocation rule, sampling rule, stopping rule, and decision rule are four different things, and a protocol saying only "adaptive Bayesian design" has specified none of them.²²⁶
- **Phase II single-arm designs need all four error rates.** Report the two frequentist rates and the two posterior-probability rates. Published designs controlling only one have left another at 24% to 32%.²²⁷
- **Where historical data exist, decide explicitly whether to borrow, and simulate the conflict case.** Meta-analytic predictive priors discount for heterogeneity; raw pooling does not.²¹⁹˒²²⁸
- **Generalization is licensed only across factors actually varied.** A conclusion about a population requires that the population layer was sampled.⁸

## Applying this to expert-witness work

- **The prosecutor's fallacy** is the most common probabilistic error in litigation, and the rebuttal is arithmetic: demand the base rate, compute the marginal, show the posterior.⁹
- **The fundamental confidence fallacy** is its interval-estimate counterpart: testimony that a 95% confidence interval means 95% certainty the true value lies within it misstates the statistic, and Neyman's own definition is the correction.²⁵⁰
- **A correlation offered as causation** is answered by naming a candidate common cause and demanding it be measured.¹³
- **The absence of a significant correlation offered as proof of no relationship** is answered by showing that a perfectly deterministic relation yields a non-significant coefficient of 0.42 under moderate noise at n = 20.¹³
- **A non-significant study offered as proof of safety** is answered by computing the Bayes factor from the reported mean and standard error and showing where it sits. A Bayes factor between 1/3 and 3 means the study was insensitive, not that the exposure was harmless.²⁰³˒²⁰⁴
- **A significant result in a large database offered as support for a specific effect magnitude** is answered by asking whether the observed estimate is nearer the null than the asserted value.²⁴⁹
- **A hazard ratio offered as a constant effect** is answered by asking whether proportional hazards was tested.²⁴
- **An observational study offered as causal proof** is answered by asking which confounders were measured and which were not.²⁹
- **A Bayesian reanalysis offered by an opposing expert** is answered by asking what prior variance was used, whether it was scaled to the trial or to the external data, and what a skeptical prior at four times the trial variance does to the conclusion.²¹⁹
- **A negative exposure-response slope offered as evidence of no dose effect** is answered by asking how the exposure was measured, since measurement error attenuates the slope toward zero.²⁷
- **A single published P value offered as established fact** is answered from the reproducibility literature: the P value is unstable on replication, median power in whole literatures is low, and low power inflates the effect sizes of the studies that do reach significance.⁴⁰˒⁴³˒⁴⁴
- **A finding drawn from a subgroup or region selected on the same data** is answered with the circular-analysis literature.³⁷

`references/research-integrity.md` closes with a section written specifically as cross-examination material.

## Extending this skill

New primary sources are added, never summarized away.

1. Extract the source's own numbers: formulas, degrees of freedom, simulated power, exact P values, sample sizes. Paraphrase loses the argument.
2. **Read the full text before writing a full entry.** Abstract-and-first-page extraction has produced a fabricated source-errata note in this skill's history; regex over partial text truncates numbers silently. Where only the abstract was read, the entry must be compact and labeled `[abstract-level]`.
3. Write the entry against the standard template: citation stub, one-line claim, core mechanics, decision rule, failure modes, mitigations, what it kills in review.
4. Verify the citation resolves before adding it. Record the PubMed identifier when one exists and state plainly when one does not. Distinguish preprints from published versions explicitly, including where the supplied PDF is a preprint of a paper that has since appeared.
5. Update `references/citations-ama.md` and the coverage ledger below, using the correct numbering namespace.
6. Where the new source contradicts or refines an existing entry, edit that entry rather than appending a second account.
7. Grade the provenance. Peer-reviewed source, unpublished notes, preprint, or abstract-level assembly: label it.

## Coverage ledger

Reference numbers match `references/citations-ama.md`.

| # | Topic | Module |
|---|---|---|
| 30-33 | Uncertainty, error bars, P values and t-tests, power and sample size | foundations |
| 1, 11 | Box plots; bootstrap and sampling distributions | estimation-and-display |
| 2-4 | t-tests, rank tests, multiplicity and false discovery rate | comparison-and-multiplicity |
| 5-8 | Replication, nested designs, two-factor designs, sources of variation | design-and-variance |
| 19 | The standardization fallacy | standardization-fallacy |
| 9, 10, 12, 50, 41 | Bayes' theorem, Bayesian statistics, Bayesian networks, Eddy primer, the Nature correspondence | bayesian-inference |
| 52 + Part 5 (100-series) | Adaptive and Bayesian trial design; course notes; RAR controversy, platform trials, regulatory guidance, borrowing, dose-finding | adaptive-bayesian-trials |
| 200-215, 272 | Bayes factor as evidence, Jeffreys grading, reporting standards, non-significance decomposed, published null evidence in medicine, interval nulls, replication Bayes factors, martingales, the critics on reporting | bayes-factors-and-evidence |
| 216-224 | Informed priors and expert elicitation, empirical priors from the Cochrane database, borrowing from nonrandomized data, prior-data conflict, A/B testing, reading lists | bayesian-priors-and-elicitation |
| 225-248 | Bayesian trials in practice, adaptive design taxonomy, phase II error rates, basket trials, informed survival analysis, model-averaged meta-analysis, contingency tables, two proportions, correlations, rank-based tests, ANOVA, Savage-Dickey, bridge sampling, JASP and jamovi, seizure counting, ICU prognosis | bayesian-tests-and-models |
| 249-271 | Jeffreys-Lindley paradox, the confidence interval fallacy, Bayesian model checking, statistical decision theory, the critics, library index | bayes-foundations-and-critiques |
| 13 | Association, correlation, causation | association-and-causation |
| 23, 24, 29 | Censoring, Cox regression, propensity score matching | survival-and-causal-inference |
| 34-36 | Simple and multiple linear regression, influential outliers | linear-regression |
| 14, 15, 27 | Robust estimation, quantile regression, errors in predictors | regression-robustness |
| 20-22, 28 | Rare-condition testing, ROC and precision-recall, class imbalance, classifier baselines | diagnostics-and-classifiers |
| 45-49 | Empirical Bayes for omics, case-control quality control, mixed-model association, multilevel analysis, genetic power | hierarchical-and-genomic |
| 16-18, 25, 26, 51 | Markov chains, hidden Markov models, training and evaluation, neural networks, convolutional networks, Eddy primer | sequence-and-learning-models |
| 37-40, 42-44 | Double dipping, preclinical reporting, significance reporting, power failure, weak standards, statistical errors, the fickle P value | research-integrity |
| 300-343 | Objective Bayes and reference priors; the error-statistical reply and severity; sociology, political science, economics, ecology, epidemiology, law and forensic science; DIC and predictive information criteria; the Bayesian case against the Bayes factor as default; the misinterpretation guides. **Ten read in full (329, 330, 331, 333, 335, 336, 337, 341, 342, 343); the other 34 abstract-level** | bayes-across-disciplines |

**Queued**, verified to exist, PDF not yet supplied. Priority order: analysis of variance and blocking (53), two-level factorial experiments (54), propensity score weighting (55), symmetric alternatives to ordinary least squares (56), then the three epidemic-modeling columns (57-59). Full citations with DOIs in `references/citations-ama.md`.

**Gap closed, 13 December 2026:** the January 2026 FDA draft guidance *Use of Bayesian Methodology in Clinical Trials of Drug and Biological Products* (docket FDA-2025-D-3217) has been read in full and written into a complete entry at **section C.1 of `references/adaptive-bayesian-trials.md`**. Go there for the three routes to a Bayesian success criterion, the design-prior against analysis-prior distinction, the five factors for evaluating external information, the assumption taxonomy, the discounting methods, the effective-sample-size reporting FDA asks for by name, the explicit rejection of type I error rate as a measure of borrowing, and the reporting package down to the MCMC seed. Note that FDA names GBM AGILE by trial number as an instance of augmenting a randomized concurrent control. The document is a draft and is nonbinding, and it carries no worked arithmetic, so pair every citation to it with the primary method paper that supplies the numbers.

**Known limits of the 200-series corpus, and what the 300-series now covers.**

The 200-series is drawn overwhelmingly from one research group's output in psychological methods, so the Bayes factor is presented throughout as the natural instrument for hypothesis testing. That remains true of those four modules and cannot be edited away; the corpus is what it is. `bayes-across-disciplines.md` was built to sit beside it rather than inside it, and it closes the two gaps this section used to name:

- **The objective-Bayes school is now represented by primary sources.** Berger (300), Berger, Bernardo and Sun (301), Bernardo (302), Consonni and colleagues (303), Kass and Wasserman (304), and Gelman, Simpson and Betancourt (305). Robert appears as a co-author of reference 335.
- **The frequentist and error-statistical reply is now represented by primary sources.** Mayo's Bayes-factor critique (306) with the paper it answers (307), Murtaugh's defense of the P value (308), and the Bayes-frequentist compromises of Schnuerch and colleagues (309) and De Santis and colleagues (310). Senn is now present as a primary source: reference 341, the Greenland and Senn misinterpretation guide, read in full from PubMed Central.
- **The critique is now shown to be cross-disciplinary, not a psychology quarrel.** Sociology (312-315, including a three-way Raftery / Gelman-Rubin / Raftery exchange), political science (316-318), economics (319-321), ecology and wildlife biology (322-324), epidemiology (325-328) and law and forensic science (329-333).
- **A Bayesian case against the Bayes factor as default instrument** now exists in the skill: reference 335 holds that the problems are resolved neither by threshold changes, nor by confidence intervals, nor by Bayes factors; reference 334 is the model-comparison tool the applied Bayesian literature actually uses; reference 338 argues for posterior model probabilities over Bayes factors, and reference 340, co-authored by a member of the 200-series group, documents the misuse rates.

**What was missing here, and what was done about it (December 2026).**

- **No primary Senn source. Closed.** Reference 341, Greenland, Senn, Rothman, Carlin, Poole, Goodman and Altman, *Statistical tests, P values, confidence intervals, and power: a guide to misinterpretations*, *Eur J Epidemiol* 2016;31(4):337-350, was retrieved from PubMed Central and **read in full**. Senn is a named author of the twenty-five-item misinterpretation list, which is now the skill's primary instrument for auditing P value and confidence interval language.
- **No full reading of any 300-series item. Largely closed.** **Ten** are now read in full: 329, 330, 331, 333, 335, 336, 337, 341, 342 and 343, covering the whole of Part 8 bar one item and the whole of Part 9 bar one. Operating rule 10 was rewritten accordingly and now forbids quoting only from the thirty-four that remain abstract-level.
- **Two items resisted retrieval, and both have a named substitute.** Reference **332** is paywalled and the publisher's site refuses automated retrieval from this environment; reference **342**, an arXiv preprint by the same two authors on the same Bayes-factor-versus-likelihood-ratio problem, was read in full in its place and given its own number so nothing is misattributed. Reference **334**, the DIC paper, is paywalled with no open-access copy of clear reuse rights; reference **343**, Gelman, Hwang and Vehtari on predictive information criteria, was read in full from the authors' arXiv deposit and supplies DIC's derivation, its effective-parameter counts and its failure modes. Both substitutions are stated in the entries themselves.
- **Pagination. Closed for the ten, still open for the rest.** Volume, issue and pages are now recorded and individually sourced for all ten full readings, and for four further items from named secondary attestations. For the remaining thirty items the Crossref API is still unreachable from this environment and the DOI remains the only identifier this skill stands behind. Reference 332's pagination could not be attested from any reachable source and no figure is claimed for it.

**What is still missing.** Thirty of the forty-four 300-series entries are still abstract-level with unconfirmed pagination. The full text of references 332 and 334 has not been read, only substituted for. Reference 342 is read in full but unrefereed. Reference 217 in the 200-series is still a preprint: a six-route check on 13 December 2026 found no journal version, and the flag stays until one is produced.

**Verification arithmetic for the 200-series, recounted against the reference list.** The corpus is 73 documents, references 200-272. Seven of those (264-270) are a library index, held but not read, and one (271) is filed to the `causal-bias-audit` skill, leaving 65 incorporated. **Eight of the 65 are preprints** (212, 217, 236, 241, 246, 249, 256, 261), with a ninth preprint in the library index (264). Earlier versions of this file and of `INSTALL.md` gave "twelve of the 72" and "twenty-six of 73"; both figures disagreed with each other and with the list, and both are superseded by this count.

**Ten items carried unverified bibliographic details; nine are now confirmed.** On 13 December 2026 each of 213, 214, 221, 222, 223, 248, 254, 255, 257 and 258 was worked against PubMed and Consensus. Nine now carry their journal, year and DOI in `citations-ama.md`; 214, 222 and 223 are complete down to the pagination. **Only 258** (Piaser, an IPAG Business School working paper on Asterix and Tintin) resisted every check and remains unverified. Six of the nine still lack volume, issue and pages because `api.crossref.org` is blocked by this environment's network policy, and 255's pagination rests on the author's own later self-citation rather than a Crossref record: cite those six by DOI and never quote a page number from them. So the standing figure is **one of 65 incorporated 200-series items with unconfirmed bibliography**, not ten and not twenty-six.
