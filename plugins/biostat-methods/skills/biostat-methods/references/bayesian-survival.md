# Bayesian survival analysis

The applied inventory for time-to-event work done in the Bayesian frame: the model catalog and its BUGS/JAGS implementations, nonproportional-hazards machinery that lets survival curves cross, bounded relative risk, tree-based nonparametrics, parametric random-effects prediction, and formal discrimination between survival families. Frequentist survival fundamentals (censoring, Kaplan-Meier, Cox, propensity) live in `survival-and-causal-inference.md`; the informed parametric AFT framework with Bayes factors and model averaging (Bartoš, RoBSA) already has its full entry in `bayesian-tests-and-models.md`²²⁸ and is not duplicated here.

**Provenance.** Entries 306-312 were written from the supplied PDFs on 8 August 2026; citations verified against PubMed or Crossref the same day. Three PDFs are not the version of record — the Alvares file is the arXiv v1 of a paper published in *Statistics in Medicine*, the Assane file is the arXiv v1 of a paper published in *Communications in Statistics — Theory and Methods*, and the De Iorio file is the NIH author manuscript of the *Biometrics* paper. Entries flag where the mathematics or results were read at survey depth rather than line-by-line; quantities so flagged carry `[verify against full text before citing]`.

---

## Bayesian survival analysis with BUGS

**Citation stub:** ³⁰⁶ Alvares D, Lázaro E, Gómez-Rubio V, Armero C | Stat Med | 2021;40(12):2975-3020 | doi:10.1002/sim.8933 | PMID 33713474. *Read from arXiv:2005.05952v1; the published version is longer (the journal abstract adds multi-state models). Verify any section-specific claim against the journal text.*

**One-line claim:** The working catalog of Bayesian survival models — accelerated failure time, proportional hazards, mixture cure, competing risks, frailty, and joint longitudinal-survival models — each with runnable BUGS code executed through JAGS and rjags on datasets available in R packages.

**Core mechanics**

- One model class per section, each with the likelihood, standard prior choices, the BUGS implementation, posterior summaries, and derived quantities (survival probabilities, median event times, predictive event times) read directly as probability statements.
- Covers the two ways censoring enters the BUGS likelihood and the practicalities that break naive implementations; convergence checked with Brooks-Gelman-Rubin diagnostics (multivariate psrf reported in the worked traces).
- The paper is the natural implementation companion to this skill's R-sandbox rule that BUGS-language models run through JAGS: every listed model is written in exactly that dialect.

**Decision rule**

- Start from the matching template here rather than writing a survival likelihood from scratch; adapt priors and report the convergence diagnostics the worked examples report.

**Failure modes**

- Template-copying without checking that the censoring scheme matches; cure models fitted to data with no biological cure fraction; frailty terms absorbing model misfit.

**Mitigations**

- Fit the simpler nested model alongside; compare with the model-averaging framework²²⁸ when family choice is in doubt.

**What it kills in review**

- "Bayesian survival analysis is impractical to implement" as an excuse; an unreproducible model description with no code.

---

## Dependent Dirichlet process survival regression: letting survival curves cross

**Citation stub:** ³⁰⁷ De Iorio M, Johnson WO, Müller P, Rosner GL | Biometrics | 2009;65(3):762-771 | doi:10.1111/j.1541-0420.2008.01166.x | PMID 19210742 | PMC2748143. *Read from the NIH author manuscript; pagination differs from the version of record.*

**One-line claim:** A dependent Dirichlet process mixture on log survival times frees the analysis from proportional hazards entirely — survival curves may cross, or not, as the data dictate — and in the 761-patient cancer trial it shows high-dose treatment worse for the first 20 months and better after, a structure Cox, AFT, and proportional-odds models cannot represent without patching.

**Core mechanics**

- Construction: ANOVA-DDP point masses θ_xh = m_h + A_{v,h} extended to continuous covariates by a linear term β_h z (LINEAR DDP); the sampling model is a DP mixture of (log-)normal linear models with conjugate base measure and Gamma prior on the DP mass M.
- Theory: DP mixtures of normals converge in L1 to the true density, and the paper's Proposition 1 transfers that to survival and hazard functions on any interval where S(t) ≥ ε — the mixture can approximate any survival model, including crossing hazards.
- Simulation: low-dose log-times N(3, 0.8²) against a high-dose mixture 0.4N(4,1)+0.6N(2,0.8²), survivor functions crossing near y = 3.4, n = 25 to 500 per group; the DDP recovers the crossing smoothly where the proportional-hazards fix (a time-dependent indicator with a change point chosen by profile partial likelihood) forces a jump. With 23% censoring the authors had to fix the base-measure scale S = 1.0 at its prior mean — without it the chain trapped in clusters of imputed event times.
- Cancer trial (Rosner 2005): event-free survival, 761 women, 53% censored; covariates dose (±1), estrogen-receptor status, standardized tumor size, dose×ER. Curves cross at about 20 months in both the dose-only and full models. The mixture-of-Polya-trees AFT comparator produced two practically indistinguishable curves — the constrained model erased the effect structure.
- Software: R package ddpanova, function ddpsurvival().

**Decision rule**

- When early harm and late benefit are biologically plausible — aggressive regimens, transplant, toxic induction — fit a model that permits crossing before concluding "no difference"; a hazard ratio averaged over a crossing is a number about nothing.

**Failure modes**

- Conjugacy constraints on kernel and base measure; MCMC pathology under heavy censoring unless hyperparameters are pinned; no closed-form effect summary — inference is the whole curve.

**Mitigations**

- Report the survival-difference function with credible bands at named times (the paper's Figure 4c pattern); fix or tightly prior the scale hyperparameter under heavy censoring and say so.

**What it kills in review**

- A single hazard ratio reported where curves cross — the same error this skill's proportional-hazards entry²⁴ attacks from the frequentist side, here with the constructive Bayesian repair.

---

## Proportional hazards with logistic relative risk: bounding the risk function

**Citation stub:** ³⁰⁸ De Blasi P, Hjort NL | Scand J Stat | 2007;34(1):229-257 | doi:10.1111/j.1467-9469.2006.00543.x | Not indexed in PubMed; Crossref-verified. *Read from the authors' preprint ("Scand J Statist xx"); the theory sections were read at survey depth — `[verify against full text before citing]` applies to the asymptotic details.*

**One-line claim:** Replace Cox's unbounded relative risk exp(x'β) with the bounded logistic form exp(x'γ)/(1+exp(x'γ)) and the model stops overdramatising hazards for extreme covariates; the machinery — partial likelihood on the frequentist side, a Beta process prior on the cumulative baseline hazard on the Bayesian side — carries over, with a Bernstein-von Mises theorem guaranteeing asymptotic normality of the posterior.

**Core mechanics**

- Motivation: any bounded relative-risk function can be rescaled into [0,1], so the logistic form is the canonical bounded alternative; for individuals with unusual covariates the exponential form's unbounded risk is the artifact.
- Frequentist track: partial likelihood with the Prentice-Self regularity conditions covering consistency and asymptotic normality of the maximum partial likelihood estimator.
- Bayesian track: Beta process prior on the cumulative baseline hazard (Hjort 1990) with any smooth prior on γ; posterior via Lévy-process machinery with a stated simulation recipe; Bernstein-von Mises for the joint posterior.
- Worked data: Danish melanoma series, n = 205, tumour thickness as covariate. A one-parameter bridge between exponential and logistic risk gives κ̂ = 1.008 — the data sit at the logistic end. Posterior of γ matches its large-sample normal approximation; 90,000 posterior draws; the paper reports posterior distributions of median remaining lifetime for a patient with 3.92 mm thickness having survived 0, 1, 2 years: means 6.76, 6.62, 7.15 years with 90% credible intervals near (5.3, 11.8) and wider.
- The estimand style is the one worth stealing for clinic-facing work: median remaining life given survival to t₀, with credible intervals, rather than a hazard ratio.

**Decision rule**

- When covariates range widely and risk saturation is plausible (dose beyond receptor saturation, thickness beyond a threshold), test the bounded form against the exponential; the κ bridge makes that a one-parameter check.

**Failure modes**

- Bounded risk is a modeling assumption too; proportionality over time is still assumed — this fixes the covariate axis, not the time axis (for crossing hazards see ³⁰⁷).

**Mitigations**

- Fit both risk forms and report the bridge parameter; keep the nonproportionality checks²⁴ regardless.

**What it kills in review**

- A Cox extrapolation quoting enormous relative risks at covariate extremes as if the exponential form were data rather than assumption.

---

## Discriminating between survival distributions with the Fully Bayesian Significance Test

**Citation stub:** ³⁰⁹ Assane CC, Pereira BB, Pereira CAB | Commun Stat Theory Methods | 2018;47(24):6095-6107 | doi:10.1080/03610926.2017.1406117 | Not indexed in PubMed; Crossref-verified. *Read from arXiv:1705.11073v1; the published version may differ — `[verify against full text before citing]` for exact table values.*

**One-line claim:** To choose among lognormal, gamma, and Weibull — separate, non-nested families where Neyman-Pearson does not apply — embed all three in a mixture with Dirichlet weights and test hypotheses on the weight space with the FBST e-value; on the 473-patient hemodialysis cohort the lognormal wins outright (e-values 0.874 against Weibull's 0.043).

**Core mechanics**

- The three densities are parametrized by the common population mean and variance, so the mixture has four parameters: two shared, two weights. Model choice becomes inference on the weights.
- The FBST e-value measures the evidence against a precise hypothesis as one minus the posterior mass of the tangent set — the region of parameter space with posterior density above the hypothesis's supremum. No Bayes factor, no point-null prior mass.
- Simulation, right-censoring at 10/30/50% and n = 100 to 500: correct-selection rates are high and rising with n for lognormal (84-93% at 10% censoring) and Weibull (86-100%), but poor for gamma at small n (35-45% at n = 100), improving to ~70% by n = 500 — the gamma sits between its rivals and is genuinely hard to identify.
- Hemodialysis application (Rio de Janeiro, four centers, 11-year follow-up, Alves 2014): pairwise e-values — lognormal 0.874 vs Weibull 0.043; lognormal 0.901 vs gamma 0.757; gamma 1.000 vs Weibull 0.113. Lognormal selected.

**Decision rule**

- When a parametric survival family must be chosen and defended, run the mixture-FBST discrimination or the model-averaging alternative²²⁸˒²²⁹ rather than eyeballing a Q-Q plot; report the e-values.

**Failure modes**

- Censoring above 30% and small n degrade selection sharply, worst for gamma; an e-value is not a posterior model probability and must not be reported as one.

**Mitigations**

- At high censoring, prefer model averaging over selection; check conclusions against the selection-rate table for the relevant n and censoring.

**What it kills in review**

- "We assumed Weibull because it is standard" in a parametric survival protocol; a reviewer's demand that non-nested families be compared with a likelihood-ratio test.

---

## BART-Survival: Bayesian additive regression trees for discrete-time survival in Python

**Citation stub:** ³¹⁰ Tiegs J, Raykin J, Rochlin I | J Open Source Softw | 2025;10(105):7213 | doi:10.21105/joss.07213 | Not indexed in PubMed; Crossref-verified. CDC authors; open review.

**One-line claim:** The BART survival algorithm — nonparametric, regularized, free of proportional-hazards and functional-form assumptions — packaged for Python on PyMC/PyMC-BART, closing the gap for analysts outside R, where the BART R package held the only implementation.

**Core mechanics**

- Discrete-time formulation following Sparapani's BART survival approach; the package automates the training/inference data expansion that is "conceptually complex and prone to being specified incorrectly if implemented from scratch," and pre-specifies the internal PyMC model behind a plain API.
- Claimed strengths carried from the BART literature: nonlinearities and interactions modeled adaptively, inherent regularization against overfitting, robustness to multicollinearity, minimal tuning.
- Validation status, stated plainly by the authors: a rigorous simulation study with real-data applications shows performance similar to the R implementation, but that manuscript was still under development at publication — the JOSS paper certifies the software, not the statistical performance.

**Decision rule**

- Reach for it when Cox assumptions fail in large, complex data and the workflow is Python; treat it as the exploratory, prediction-oriented complement to the estimand-driven models in this module.

**Failure modes**

- A software paper is thin evidence of statistical properties; discrete-time coarsening is a modeling choice; tree ensembles do not yield interpretable covariate effects without extra machinery.

**Mitigations**

- Benchmark against Cox and a parametric model on the same data; cite Sparapani 2016 for the method's properties rather than the JOSS paper.

**What it kills in review**

- The assumption that Bayesian machine-learning survival tools live only in R; conversely, any attempt to cite this paper as validation of BART's statistical performance.

---

## A Bayesian predictive Weibull survival model with random effects

**Citation stub:** ³¹¹ Bartolucci AA, Bae S, Singh KP | Math Comput Simul | 2008;78(2-3):328-334 | doi:10.1016/j.matcom.2008.01.035 | Not indexed in PubMed; Crossref-verified.

**One-line claim:** A Weibull survival model with log-scale regression on white-cell count and a five-level random effect for myelodysplastic-syndrome severity, fitted in WinBUGS on 230 AML trial patients, turns a null two-arm comparison (p = 0.5342) into a usable predictive model: median survival 12.65 months at WBC 1100 against 6.5 months at WBC 8400.

**Core mechanics**

- Model: F(t) = 1−exp[−(t/η)^β] with log(η) = β₀ + β₁log(WBC) + φ_k, φ_k ~ N(0, 1/σ²) over k = 1..5 MDS severity levels; priors β₀, β₁ ~ N(0, precision 0.001), shape β ~ Gamma(1, 0.3), τ ~ Gamma(0.001, 0.001).
- Data: Vogler et al. randomized AML trial, 230 patients, median survival 9.5 months (range 0.03-67.75), WBC median 8400 (1100-424,200). Two chains, convergence near 34,000 iterations, 60,000 retained samples.
- Posterior means (95% intervals): intercept 5.001 (3.49, 11.52); WBC coefficient −0.3285 (−0.61, −0.05); shape 2.148 (1.57, 2.81); τ 112.1 (0.038, 1007). Prior-sensitivity sweep moved the estimates only modestly (intercept 4.7-5.0; slope −0.37 to −0.33; shape 1.83-2.15) but τ ranged 26-112.
- Ignoring WBC, the fitted model's predicted median of 10.25 months sits close to the empirical 9.5; the raw WBC-survival correlation was −0.1171 (p = 0.079) — the modeled association is far more usable than the marginal one.
- **Source flaws, marked:** the paper reports the number of institutions as both 16 and 17; posterior intervals are labeled "confidence limits" throughout; the τ interval spanning (0.038, 1007) is described as leaving the authors "very confident." Quote none of these uncritically.

**Decision rule**

- The pattern to reuse is the demotion of a prognostic factor from fixed to random effect with a hierarchy over its severity levels, then prediction at named covariate values — not the specific priors, which are vague-by-convention 2008 WinBUGS defaults.

**Failure modes**

- The precision parameter of the random effect is essentially unidentified (interval spanning four orders of magnitude) with five levels; Gamma(0.001, 0.001) on a precision is exactly the default this skill's hierarchical entries warn about (Gelman 2006, cited in the FDA guidance entry as well).

**Mitigations**

- With few random-effect levels, put a half-Cauchy or half-normal prior on the standard deviation and show prior sensitivity; run in JAGS — WinBUGS is abandoned, per this skill's R-sandbox rule.

**What it kills in review**

- "The trial was negative, so nothing can be learned from it" — the covariate-and-random-effect structure extracts a clinically coherent dose-response from a null comparison. And, in the other direction, any modern protocol proposing Gamma(0.001, 0.001) precision priors because a 2008 paper did.

---

## Prediction of survival probabilities with Bayesian decision trees

**Citation stub:** ³¹² Schetinin V, Jakaite L, Krzanowski WJ | Expert Syst Appl | 2013;40(14):5466-5476 | doi:10.1016/j.eswa.2013.04.009 | Not indexed in PubMed; Crossref-verified October 11, 2026. *Read in full from the authors' preprint (submitted April 22, 2013; 33 pages, sections 1 to 9 and the appendix) on October 11, 2026; every figure below is the preprint's. Page numbers of the journal version may differ.*

**One-line claim:** Bayesian model averaging over decision trees, sampled by reversible-jump MCMC with a "sweeping strategy" against runaway tree growth in burn-in, beats the TRISS logistic model on 14,840 National Trauma Data Bank patients with 11 to 15 injuries: Hosmer-Lemeshow 3680.5 to 93.4, accuracy 0.832 to 0.894, every difference bootstrap p < 0.001, and, unlike TRISS, it returns a full predictive density per patient.

**Core mechanics**

- The target: TRISS, the standard trauma survival calculator, is a logistic regression on Revised Trauma Score, Injury Severity Score, and age dichotomized at 55 (Boyd 1984). Across the NTDB the observed survival falls from 0.98 with one injury to 0.71 with 20, the TRISS prediction sits below the observed curve throughout, and the gap grows with the number of injuries (their Figure 1). For 11 to 15 injuries the TRISS calibration curve lies above the 45-degree line, worst for predicted survival 0.1 to 0.5 (Figure 2). As a regression model it supplies a point probability and no predictive density, so no per-patient interval.
- Data: NTDB patients alive on arrival with TRISS computed; 17 screening tests as raw predictors (age, gender, injury type, blood pressure, respiration rate, three GCS components, nine regional severity scores 0 to 6; their Table 1), outcome discharge alive or dead. The 14,840-patient 11-to-15-injury group is the evaluation set; about 2% of records with missing values were dropped, not imputed. The 8,509 (traumatic brain injury, Bayesian logistic random effects) and 13,164 (neural network against logistic regression) cohorts that appear in the paper belong to the related work it reviews, not to the authors' experiments.
- Method: Bayesian averaging over classification-tree structures sampled by reversible-jump MCMC (Chipman, George, and McCulloch 1998; Denison et al 2002; Green 1995). The authors' sweeping strategy removes trees that split on weakly used predictors, which lowers the entropy of the model mix; it had outperformed restarting and restricting RJ-MCMC strategies and a random forest in their earlier benchmark work. Details and settings are in the preprint's appendix. Evaluation under 3-fold cross-validation.
- Results (Table 2, threshold t = 0.5 unless stated): accuracy TRISS 0.832, Bayesian 0.894; TRISS true positive 0.121, false negative 0.038, true negative 0.708, false positive 0.129, sensitivity 0.759, specificity 0.846; Bayesian 0.078, 0.082, 0.816, 0.024, 0.487, 0.971. Positive means died. The Bayesian model trades sensitivity for specificity; raising its threshold to t = 0.74 gives sensitivity 0.750 and specificity 0.890 at accuracy 0.867, still above TRISS with bootstrap p < 0.001. The restarting RJ-MCMC strategy on the same patients gave a Hosmer-Lemeshow 17% higher on average and a higher entropy of model mixing; its accuracy was not significantly lower.
- Variable importance from tree-use frequencies (Table 3): blood pressure 0.157, head severity 0.122, upper-extremity severity 0.115, age 0.107, spine 0.093, thorax 0.081; least respiration rate 0.006, neck severity 0.004, external severity 0.003. The authors read the last three as negligible for this group.
- A standalone calculator (Windows XP 32-bit or Linux 64-bit, 4 GB recommended) shows the predictive density as a histogram; the worked patient (No. 11311) had TRISS 0.680 and Bayesian 0.605 with a multimodal density and a visible mass below 0.5, which the authors read as a warning that the patient needs attention.

**Decision rule**

- Where an entrenched clinical score is a logistic regression on aggregated predictors, the upgrade path shown here is: model the raw screening tests, average over flexible structures, and report predictive densities; then argue calibration (Hosmer-Lemeshow 93.4 against 3680.5) rather than pedigree.

**Failure modes**

- Expert-systems venue, not a clinical journal; internal 3-fold cross-validation on one registry subgroup, no external validation, no temporal validation. Hosmer-Lemeshow at 14,840 patients rejects almost any model, so the comparison is of magnitudes, not of a pass. The sensitivity at t = 0.5 is 0.487: the headline accuracy gain comes with missing half the deaths at the default threshold, and the authors concede the threshold has to be moved. RJ-MCMC over trees is the setting where convergence claims need scrutiny (this skill's MCMC rules: report effective sample size and R-hat, verify against a simpler model); the preprint reports "a stationary distribution of the Markov chain and an efficient acceptance rate" without the numbers.

**Mitigations**

- Validate any such model against TRISS on an independent registry before clinical claims; report sensitivity and specificity at the operating threshold a clinician would use, not accuracy at 0.5; treat the sweeping strategy as an implementation device, not a guarantee; and ask for the chain diagnostics the preprint omits.

**What it kills in review**

- A trauma expert quoting TRISS survival probabilities as if calibrated for a multiply-injured patient (the paper's own numbers: Hosmer-Lemeshow 3680.5 over 30 bins for 11 to 15 injuries); the claim that ensemble methods are inherently uninterpretable black boxes (Table 3 is a ranked, quantitative importance list).
