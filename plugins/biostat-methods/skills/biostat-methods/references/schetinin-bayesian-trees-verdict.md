# Schetinin, Jakaite, and Krzanowski 2013: Bayesian decision trees for trauma survival (partial-keep verdict)

## Citation stub

Schetinin V, Jakaite L, Krzanowski WJ. Prediction of survival probabilities with Bayesian decision trees. *Expert Syst Appl*. 2013;40(14):5466-5476. doi:10.1016/j.eswa.2013.04.009. Not indexed in PubMed (computer-science journal); citation confirmed against the University of Bedfordshire research portal on November 7, 2026. The PDF held is the author preprint "submitted to Expert Systems With Applications April 22, 2013" (33 pages); page numbers below are preprint pages, not journal pages.

## Provenance

Read November 7, 2026: abstract, sections 1 (Introduction), 4 (Trauma Data), 5 (Experiments, results paragraphs and Table 2 text), 7 (Calculator), 8 (Discussion), 9 (Conclusion), and the appendix on MCMC settings. Mapped only: section 2 (related work) and section 3 (the reversible-jump sampler and sweeping strategy). Do not quote sections 2 and 3.

## Verdict

**Partial keep.** The method (Bayesian model averaging over classification trees by reversible-jump Markov chain Monte Carlo, trained on National Trauma Data Bank patients) is a 2013 engineering variant of Bayesian CART, since overtaken by Bayesian additive regression trees, and the clinical domain is trauma, not neurology. The comparison design is weak (below). Three items are worth keeping: one teaching and testimony idea, and two attack lines that recur whenever a Bayesian or machine-learning risk tool is offered against a regression benchmark.

## What this file holds that no other file holds

A worked clinical example of a **per-patient posterior predictive distribution** displayed instead of a single probability, including the case where that distribution is multimodal, and a ready-made audit of a published "Bayesian beats the standard score" claim whose comparison was unfair. Nothing else in the library uses a trauma or Glasgow Coma Scale-based tool as the specimen.

## What it deliberately does not restate

- Optimism, cross-validation, selection-before-validation, the nine-row audit for any machine-learning risk tool: `esl-prediction-model-audit.md`.
- Calibration slope, calibration-in-the-large, net reclassification: `hunink-calibration-and-uncertainty.md`.
- Tree methods, random forests, boosting with R entry points: `esl-methods-toolkit.md`.
- Posterior predictive checks and model averaging as workflow: `bayesian-workflow-modeling.md` and `bayesian-workflow-computation.md` (acceptance-rate and convergence thresholds live there; this paper's settings are not standards).
- Credible versus confidence interval in plain language: `bayes-plain-language` skill.
- Proper scoring rules (Brier, log score): `de-finetti-foundations.md`.

## The three items kept

**1. The predictive density as the answer to "what was this patient's chance."** For patient 11311 the TRISS probability was 0.680 and the Bayesian calculator's mean 0.605, but the posterior predictive distribution put visible mass below 0.5 and showed a secondary mode near 0.51 (preprint pp 14-16). The authors' reading: a wide or multimodal distribution flags a patient whose prognosis the data do not pin down. *Use.* In a loss-of-chance or prognosis dispute (for example survival after delayed treatment of a brain tumor or a traumatic brain injury), a single number from a calculator conceals how uncertain that number is for this patient. Present the whole predictive distribution and the probability mass on each side of the legally relevant line (for example, 0.5 for "more likely than not"). *Attack.* "The spread just reflects your model's noise." *Counter.* The spread is the model's honest statement of what the data support for patients like this one; a point estimate with no interval claims a precision nobody has.

**2. Mislabeling and overclaiming: the "regression cannot give a predictive density" error.** The paper says TRISS, "based on a regression model, ... cannot provide the estimates of predictive probability density that is required to evaluate confidence intervals" (p 17), and calls its own Bayesian intervals "confidence intervals" throughout. Both statements are wrong: Bayesian logistic regression yields a full posterior predictive distribution, and frequentist logistic regression yields standard errors and intervals for a predicted probability. The advantage claimed belongs to the Bayesian framework, not to trees. *Use.* Peer review and cross-examination: when an expert credits a model class with a property of the inferential framework, separate the two. When a Bayesian interval is called a confidence interval, ask which one is meant, since the interpretations differ.

**3. A benchmark set up to lose.** The comparison was run on the 14,840 patients with 11 to 15 injuries, a group TRISS was never designed for (it scores at most three injuries), without recalibrating TRISS to the data set, under 3-fold internal cross-validation only (preprint pp 8-11). Fit was judged by the Hosmer-Lemeshow statistic, which fell from 3680.5 to 93.4; at this sample size the statistic rejects almost any model and its magnitude depends on n and grouping.^1 Discrimination was judged by accuracy at a 0.5 cutoff, about 6% higher for the Bayesian model, while TRISS had the lower false-negative rate (0.024 against 0.129, p 11), which is the error that matters when a missed death is costly. *Use.* Standing check for any "new model beats the standard score" paper or report: (a) was the comparator recalibrated on the same data, (b) was it used inside its design population, (c) was validation external, (d) was performance scored with a proper rule and calibration measures rather than thresholded accuracy, (e) which error type does the claimed gain trade away. Each "no" is a mitigable finding: request recalibration, external validation, Brier score with calibration slope, and decision curves.

## Teaching note

Analogy: a weather app that says "60% rain" versus one that shows the spread of its forecast models. If half the models say 90% and half say 30%, the 60% average is real, but planning a picnic on it is not. The spread is the information.

## Verified sources

1. Kramer AA, Zimmerman JE. Assessing the calibration of mortality benchmarks in critical care: the Hosmer-Lemeshow test revisited. *Crit Care Med*. 2007;35(9):2052-2056. PMID 17568333.
2. Boyd CR, Tolson MA, Copes WS. Evaluating trauma care: the TRISS method. *J Trauma*. 1987;27(4):370-378. PMID 3106646.
3. Chipman HA, George EI, McCulloch RE. BART: Bayesian additive regression trees. *Ann Appl Stat*. 2010;4(1):266-298. doi:10.1214/09-AOAS285 (resolved via doi.org; not in PubMed).
4. Schetinin V, Jakaite L, Krzanowski WJ. Prediction of survival probabilities with Bayesian decision trees. *Expert Syst Appl*. 2013;40(14):5466-5476. doi:10.1016/j.eswa.2013.04.009.

## Cited as the source cites them and not independently verified

The paper's related-work references (its section 2, refs 1-53, including the neural-network and Bayesian-network TRISS comparisons on 533, 8,509, 13,164, and 22 patients). Verify before any of them enters a submitted reference list.
