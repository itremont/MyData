# Bayesian Data Analysis, third edition: the reference-work map

**Citation stub:** ³¹³ Gelman A, Carlin JB, Stern HS, Dunson DB, Vehtari A, Rubin DB | *Bayesian Data Analysis*, 3rd ed | Chapman & Hall/CRC, 2013 | Book, not indexed in PubMed. **Held in full:** the authors' free electronic edition (677 pp, "errors fixed as of 6 April 2021," non-commercial use), supplied by Ivo on 8 August 2026.

**Status, stated plainly.** This is the standard graduate reference for Bayesian modeling and computation, held as a complete PDF. The title pages, preface, and full table of contents were read on 8 August 2026; the same day, **§5.7, chapter 6, and chapter 7 were read in full and written into the entries at the bottom of this file**; those three are citable. On November 29, 2026 a further set of sections was read into two bundled files (see the extension queue below). Chapters not listed there as read remain unread, and nothing in the map licenses quoting a number or claim from an unread chapter. This file is a routing map: it tells you which chapter answers which question, with the book's own page numbers, so a chapter can be pulled and read when an entry or an argument needs it. Do not cite "Gelman et al. 2013" for a specific claim without opening the chapter.

**Why a map and not entries.** The skill's extension protocol forbids summarizing sources away and forbids entries written without reading the full text. A 677-page textbook is incorporated honestly the same way the 200-series handles its library: indexed, graded, and mined chapter-by-chapter on demand.

## Chapter map, keyed to this skill's modules

| Question in this skill | BDA3 chapter | Pages | Companion module here |
|---|---|---|---|
| Priors, posteriors, conjugacy, single-parameter updating | 1-2 (three steps of Bayesian analysis; binomial; normal; informative, noninformative, weakly informative priors) | 3-61 | `bayesian-inference.md` |
| Nuisance parameters, multiparameter and multivariate models | 3 | 63-81 | `bayesian-tests-and-models.md` |
| Large-sample behavior, frequency evaluation of Bayesian procedures, counterexamples to asymptotic theorems | 4 | 83-99 | `bayes-foundations-and-critiques.md` |
| Hierarchical models, exchangeability, eight schools, meta-analysis, weakly informative priors for variance parameters (the Gelman 2006 caveat in book form, §5.7) | 5 | 101-137 | `hierarchical-and-genomic.md`, `bayesian-priors-and-elicitation.md` |
| Posterior predictive checking, graphical checks | 6 | 141-163 | `bayes-foundations-and-critiques.md` (Bayesian model checking) |
| Predictive accuracy, WAIC and cross-validation, model comparison, including the Bayes-factor treatment in §7.4 | 7 | 165-195 | `bayes-factors-and-evidence.md` |
| Data collection, ignorability, surveys, designed experiments, randomization's role in a Bayesian analysis | 8 | 197-236 | `design-and-variance.md`, `survival-and-causal-inference.md` |
| Bayesian decision theory, multistage medical screening decisions | 9 | 237-258 | `bayes-foundations-and-critiques.md` (decision theory) |
| Posterior simulation basics, how many draws | 10 | 261-273 | R-sandbox practice rules in `CLAUDE.md`/SKILL.md |
| Gibbs, Metropolis-Hastings, convergence, R̂ and effective sample size | 11 | 275-292 | the skill's MCMC reporting rule (ESS and R̂) |
| Hamiltonian Monte Carlo, Stan | 12 | 293-310 | Stan/JAGS toolchain goals |
| Modes, EM, variational inference, expectation propagation, boundary-avoiding priors | 13 | 311-350 | none |
| Bayesian regression, regularization, unequal variances | 14 | 353-380 | `linear-regression.md` |
| Hierarchical linear models | 15 | 381-403 | `hierarchical-and-genomic.md` |
| Generalized linear models, weakly informative priors for logistic regression, overdispersed Poisson | 16 | 405-442 | `odds-ratios.md` (count data, logistic) |
| Robust inference with t errors, overdispersed models | 17 | 435-448 (part IV) | `regression-robustness.md` |
| Missing data, multiple imputation | 18 | 449-478 | none |
| Parametric nonlinear models (serial dilution, toxicokinetics) | 19 | 481-508 | none |
| Basis functions and splines; Gaussian processes; finite mixtures; Dirichlet processes | 20-23 | 487-560 (part V) | `bayesian-survival.md` (the Dirichlet-process machinery behind entry 307) |
| Standard distributions; proofs; R and Stan code | Appendices A-C | 575-end | none |

*Page ranges are from the third-edition table of contents; parts IV-V ranges are approximate at the boundaries; confirm against the PDF when citing pages.*

## Known intersections with existing entries

- §5.7 is the book-length home of the warning already carried here via the FDA guidance entry and Gelman 2006: default priors on variance parameters can dominate when data are thin.
- Chapter 7's treatment of model comparison sits in deliberate tension with the 200-series corpus's Bayes-factor program, now read in full and carried as an entry below, closing part of the SKILL.md "known limits of the 200-series corpus" gap with a primary source.
- Chapter 11's convergence and effective-sample-size material is the primary-source backing for this skill's operating rule that every MCMC result reports ESS and R̂. **Its numbers are superseded** (checked November 29, 2026): BDA3 accepts R̂ below 1.1 and n_eff of at least 5m (p 287); `bayesian-workflow-computation.md` (the computation gate in SKILL.md) governs every threshold. Never quote the 2013 values as current.

## Extension queue for this book

**Done 8 August 2026:** §5.7, chapter 6, chapter 7 (entries below). **Done November 29, 2026** (from the electronic edition of January 20, 2025; pages agree with the 2021 printing for every section cross-checked): §2.4, 2.7 to 2.9, 4.4 to 4.5, 5.1 to 5.2, 5.5 to 5.6, 16.3, and 17.1 to 17.4, read into the bundled `bda3-hierarchical-models-and-priors.md`; §1.5 to 1.7, 7.5 (opening), 8.1 to 8.2, 8.4 to 8.7, 9.1, 9.3 to 9.5 (part of 9.4), and 18.2, read into the bundled `bda3-data-collection-and-decision.md`. Neither file restates the three entries below. Remaining: ch 21 to 23 (nonparametrics behind the survival module).

---

## Entries read into the skill, 8 August 2026

The three chapters below were read in full from the held PDF and are citable as full entries. Cite as reference 313 with the section number.

### Weakly informative priors for variance parameters (§5.7, pp 128-132)

**One-line claim:** The inverse-gamma(ε, ε) prior on a hierarchical variance has no proper limiting posterior as ε → 0, so inferences stay sensitive to ε no matter how small it is set: "it cannot simply be comfortably set to a low value such as 0.001"; while a uniform prior on τ is proper for J ≥ 3 groups and a half-Cauchy with a scale set from subject-matter knowledge is the repair when J is small.

**Core mechanics**
- Improper priors must be defined as limits of proper ones. Uniform(0, A) on τ yields a proper limiting posterior as A → ∞ for J ≥ 3; inverse-gamma(ε, ε) on τ² yields none. Uniform on log τ is always improper (the marginal likelihood does not go to zero as τ → 0: hierarchical data can never rule out zero group-level variance). Uniform on τ² needs J ≥ 4 and miscalibrates worse.
- Calibration, the Bayesian analogue of bias: miscalibration of the posterior mean is E(θ|θ̂) − θ̂. The uniform-on-τ prior carries a positive miscalibration (it overestimates τ), tolerable at J = 8, harmful at J = 3 or 4 where the heavy right tail underpools the group estimates.
- Eight-schools demonstration: with uniform-on-τ the posterior supports τ < 20 with a modest tail; with inverse-gamma(1, 1) the posterior simply reproduces the prior, concentrated in [0.5, 5], because the likelihood is flat there; with inverse-gamma(0.001, 0.001) the posterior spikes near zero. The prior that advertises itself as noninformative is the most informative of the three.
- The plotting-scale trap: on the log τ scale the inverse-gamma(0.001, 0.001) prior looks flattest. Flat on some scale is not noninformative on the scale that matters.
- Three-schools demonstration: uniform prior gives an unreasonably long right tail; half-Cauchy with scale A = 25 (chosen because effects beyond 100 test points are impossible) constrains the tail without distorting the region of high likelihood.
- Operating stance worth quoting: any weakly informative prior is "inherently provisional": if the posterior looks wrong, that is external knowledge not yet in the model, and the prior should be revised.

**What it kills in review**
- Any protocol or manuscript specifying Gamma(0.001, 0.001)-type precision priors as "noninformative", the exact default this skill flagged in the Bartolucci entry³¹¹ and that the FDA draft guidance warns about through its Gelman 2006 citation. This section is the primary source behind both.
- A sensitivity analysis that varies ε over orders of magnitude and calls stability across ε = 0.01 and 0.001 reassuring while the posterior for τ hugs the prior throughout.

**Mitigations:** half-Cauchy or half-t on the standard deviation scale with a scale parameter defensible from the science; report the posterior of τ against its prior on the τ scale, not the log scale.

### Model checking by posterior predictive simulation (chapter 6, pp 141-163)

**One-line claim:** If the model is right, replicated data drawn from the posterior predictive distribution should look like the observed data; the Bayesian p-value pB = Pr(T(y_rep, θ) ≥ T(y, θ) | y) formalizes the comparison for any test quantity, which, unlike a classical test statistic, may depend on parameters as well as data; and the sharpest results come from test quantities chosen for scientific relevance, not statistical convenience.

**Core mechanics**
- Replication notation: y_rep is data from a replication of the same experiment with the same covariates; ỹ is any future observable. The p-value averages over the joint posterior of (θ, y_rep); no nuisance-parameter machinery, no pivots, no asymptotics.
- Newcomb's speed of light: 66 measurements modeled as normal; the minimum observation, −44, sits far below the minima of all 20 posterior predictive replications: the normal model fails in the tail. The sample variance makes a useless test statistic (it is sufficient, so its check is guaranteed to pass, p ≈ ½); a center-asymmetry quantity T = |y(61) − θ| − |y(6) − θ| gives p = 0.26: the model fails for extremes, passes for central asymmetry. A model is inadequate for some purposes and adequate for others.
- Autocorrelation example: twenty binary outcomes with T = number of switches; observed 3 against a posterior predictive centered near 9; Pr(T_rep ≤ T) = 0.028. The check detects dependence the exchangeable model cannot see through its sufficient statistic.
- Hierarchical regression example, 2,000 Australian adolescents: both the logistic model and its never-smoker mixture expansion reproduce never-smokers and always-smokers but underpredict incident smokers (p = 0.005 and 0.004): the checks localize what to fix, they do not just reject.
- Multiple comparisons: the authors deliberately decline to adjust (an adjustment would move 0.005 to roughly 0.015), because the goal is discovery of misfit, not error-rate-controlled rejection.
- p-values against u-values: a posterior predictive p-value is generally not uniform under the true model: posterior propagation concentrates it toward 0.5 ("stochastically less variable than uniform"). The authors' position: interpret it directly as a posterior probability about tomorrow's replication, not as a calibrated tail area. Carry both halves of this honestly; critics call the checks conservative; the authors call the label unhelpful.
- Model checking and the likelihood principle: four data-collection rules (fixed n, random stopping, fixed time, stop-at-significance) give identical likelihoods and identical posteriors, but different replication distributions. Inference ignores the stopping rule; model checking legitimately does not. This is the disciplined answer to "Bayesians may ignore optional stopping": for parameter inference under the assumed model yes, for checking the model no.
- Marginal checks: per-observation p_i = Pr(y_i,rep ≤ y_i | y) (mid-p for discrete data); concentration near 0 and 1 signals overdispersion relative to the model, near 0.5 underdispersion; the cross-validation version is uniform when calibrated; conditional predictive ordinate CPO_i = p(y_i | y_−i) flags unlikely observations.
- Graphical checks: direct display of data beside replications (with ordering applied; the identical display unordered hides the misfit completely); a single posterior draw of a parameter batch histogrammed against its prior is itself a predictive check (the psychometric example: 90 + 69 Beta(2,2) parameters visibly contradicting their prior, prompting a mixture prior); binned residuals for discrete outcomes with implicit 95% reference bounds.
- Eight schools, checked: four test statistics all comfortable; the surviving sensitivity is the prior on τ: inference shifts only if the prior piles mass on τ > 10.

**What it kills in review**
- A Bayesian analysis with no predictive check anywhere; in the chapter's own words: prior-to-posterior inference "can yield misleading inferences when the model is poor."
- A reassuring check built on a sufficient or near-sufficient statistic.
- The claim that stopping rules never matter to a Bayesian; and the opposite claim that posterior predictive p-values can be read as calibrated frequentist p-values.

**Mitigations:** choose test quantities aimed at the scientifically load-bearing features; check several and report all; pair global checks with marginal or cross-validation checks when calibration matters.

### Predictive accuracy, information criteria, and the case against Bayes factors (chapter 7, pp 165-195)

**One-line claim:** Out-of-sample predictive accuracy (measured by log predictive density, estimated by WAIC or preferably Pareto-smoothed leave-one-out cross-validation) is the authors' instrument for comparing models; Bayes factors for continuous-parameter models are explicitly not recommended, because the marginal likelihood is "highly sensitive to aspects of the model that are typically assigned arbitrarily and are untestable from data."

**Core mechanics**
- The ladder of estimates for expected log predictive density: within-sample lppd overestimates; AIC subtracts k from the maximum-likelihood log density; DIC subtracts an effective parameter count pDIC = 2[log p(y|θ̂_Bayes) − E_post log p(y|θ)] (alternative: 2 var_post log p(y|θ)); WAIC subtracts pWAIC computed pointwise, with pWAIC2 = Σᵢ var_post log p(yᵢ|θ) the stabler choice; Bayesian LOO-CV is asymptotically equal to WAIC and is the preferred finite-sample tool via Pareto-smoothed importance sampling. The printed edition carries the authors' own postscripts on §7.2-7.3: "Instead of this Section we recommend to read Vehtari, Gelman, and Gabry (2017)."
- Asymptotic benchmark: the posterior of the log predictive density is a shifted −½χ²_k; in the 15-election regression the gap between maximum (−40.3) and posterior mean (−42.0) is 1.7 ≈ k/2 = 1.5 for k = 3.
- Eight schools, Table 7.1 (deviance scale, lower is better): no pooling AIC 70.6 (k = 8); complete pooling 61.4 (k = 1); hierarchical DIC 63.0 with pDIC = 2.8, WAIC 61.8 with pWAIC2 = 1.3, LOO 62.8 with p_loo = 1.8; complete pooling wins every corrected comparison (WAIC 61.2, LOO 60.8) because these data are consistent with τ = 0. And the authors still prefer the hierarchical model, because τ = 0 is not scientifically credible: predictive scores inform, they do not decide. Effective parameter counts are model-and-data quantities, not counts of symbols: eight nominal parameters shrink to between 1.3 and 2.8.
- Calibrating score differences: sampling variance of an estimated predictive-error difference is of order 1, so differences under about 1 are chance; a 50/50-versus-60/40 forecast improvement is worth 0.02n in log score: decisive at n = 1000, invisible at n = 10.
- Model-selection bias: correcting each model's estimate does not correct the selection; choosing the best of many models overfits, which is one reason the authors treat these tools "as an approach for understanding fitted models rather than for choosing among them."
- Stated failure modes of every tool: AIC fails under strong priors; DIC fails when the posterior mean is a poor summary and can give negative effective parameters; WAIC needs a defensible data partition and struggles with spatial and network dependence; cross-validation is expensive and ill-defined under dependence.
- §7.4, the Bayes-factor verdict. Where the models are genuinely discrete and both marginals proper, Bayes factors are fine: the hemophilia-carrier example accumulates evidence by multiplying odds (posterior odds 4). For continuous parameters they are "a distraction": in the eight schools, the no-pooling/complete-pooling Bayes factor is literally 0/0 under flat priors; replacing them with N(0, A²) makes the Bayes factor arbitrarily favor complete pooling as A grows (the Jeffreys-Lindley mechanism this skill holds at ²⁴⁹) and the answer also shifts with incidental dimensionality (8 schools versus 80). The recommended alternative is continuous model expansion: embed the discrete rivals as τ = 0 and τ = ∞ endpoints of a hierarchical model and infer τ.

**What it kills in review**
- A model chosen "because lowest WAIC/DIC" from a large candidate set, with no admission of selection bias, and any DIC reported where the posterior is multimodal or skew.
- A Bayes factor computed under diffuse or improper priors on a continuous treatment effect: the A²-sensitivity argument is the cross-examination script, and it comes from the most-cited Bayesian textbook rather than from a frequentist critic.
- Equally: a blanket "Bayes factors are invalid" claim: §7.4's own genetics example marks the boundary of the objection.

**Reconciliation with this skill's Bayes-factor corpus, stated honestly.** The 200-series program (Jeffreys, Wagenmakers and colleagues) answers part of the §7.4 objection by insisting on proper, informed, prespecified priors with robustness curves²⁰⁰; a Bayes factor under a defended prior is not the arbitrary object Gelman attacks. What §7.4 still denies is the wish to test a point null on a continuous scale at all, preferring expansion and estimation. Both positions are now in the skill from primary sources; deploy them per case, and expect an able opponent to quote whichever one you did not.
