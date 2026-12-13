# Gelman, Carlin, Stern, Dunson, Vehtari, and Rubin, *Bayesian Data Analysis*, 3rd ed: hierarchical models, partial pooling, and priors for the parameters nobody can elicit

## Citation stub

Gelman A, Carlin JB, Stern HS, Dunson DB, Vehtari A, Rubin DB. *Bayesian Data Analysis*. 3rd ed. Boca Raton, FL: Chapman and Hall/CRC; 2013. xiv + 661 pp. doi:10.1201/b16018 (Crossref-verified November 29, 2026). Not indexed in PubMed (book). Free electronic edition for non-commercial use, dated January 20, 2025, at https://users.aalto.fi/~ave/BDA3.pdf (677 PDF pages). Winner of the 2016 DeGroot Prize (ISBA).

## Provenance

Read November 29, 2026 from the electronic edition of January 20, 2025. Page offset: printed page = PDF page minus 10. Page numbers below are printed pages.

Read in full: sections 2.4 (informative priors, placenta previa), 2.7 (kidney cancer rates), 2.8 (noninformative priors), 2.9 (weakly informative priors), 4.4 and 4.5 (frequency evaluation; Bayesian readings of classical methods), 5.1 (logic of combining information, partial), 5.2 (exchangeability), 5.5 (eight schools), 5.6 (beta-blocker meta-analysis), 5.7 (priors for variance parameters; re-read to confirm pages, content owned by `bda3-map.md`), 11.4 and 11.5 (convergence thresholds only, for the supersession below), 16.3 (weakly informative priors for logistic regression), 17.1, 17.2 (partial), and 17.4 (robust inference).

Mapped only, never to be quoted from this file: chapters 1 to 3 outside the sections named, 4.1 to 4.3, 5.3 and 5.4 (algebra of the normal hierarchical model), 10 to 13 (computation), 14, 15, 16 outside 16.3, 19 to 23. Chapters 1, 6 to 9, and 18 are distilled in the companion file `bda3-data-collection-and-decision.md`.

## Supersession, stated first

**BDA3's convergence thresholds are superseded and must never be quoted as current.** BDA3 says "we generally have been satisfied with setting 1.1 as a threshold" for the potential scale reduction factor and suggests running "until n̂eff is at least 5m," the equivalent of 10 independent draws per split chain (p 287). `bayesian-workflow-computation.md` governs every R-hat and effective-sample-size threshold, as it already governs `kruschke-dbda.md`. BDA3 was not wrong in 2013; the rank-normalized R-hat and the stricter thresholds came later from the same authors.

**One convention clash, not a supersession.** BDA3 reads a Beta(α, β) prior as "equivalent to α − 1 prior successes and β − 1 prior failures" and says "α + β − 2 is, in some sense, equivalent to the number of prior observations" (p 34, 38). Ivo's standing decision of October 24, 2026 reports prior effective sample size as α + β. Both conventions are in the literature; state which one a report uses whenever a prior is called "worth n patients," and never mix them in one document.

## What this file holds that no other file holds

The canonical worked cases of partial pooling (eight schools; 22 beta-blocker trials; kidney cancer maps) with their exact numbers; the argument for exchangeability as a modeling judgment rather than an assumption of identity; the application of the §5.7 variance-prior results to small neuro-oncology meta-analyses; the Cauchy(0, 2.5) logistic default and its derivation; the t-population robust model; and BDA3's readings of unbiasedness, confidence coverage, point nulls, and multiple comparisons.

## What it deliberately does not restate

- The five-level prior ladder, prior predictive checking, power-scaling diagnostics, and LOO comparison: `bayesian-workflow-modeling.md`.
- MCMC diagnostics and thresholds: `bayesian-workflow-computation.md` (governs; see the supersession above).
- Prior selection for a reanalysis of a published trial: `redo-bayes/references/priors.md`. This file supplies sensitivity priors for τ, never the default. The redo-bayes half-normal(0, 0.5) heterogeneity default stands.
- Penalized-complexity priors for heterogeneity: `baio-hta-priors-and-survival.md`.
- Prior-data conflict theory and heavy-tailed priors as a conflict device: `ohagan-priors-and-conflict.md`, which also holds the warning that an arbitrary Cauchy does not deliver a specified resolution.
- Reference and Jeffreys priors as objective Bayes machinery: `bernardo-reference-analysis.md`.
- Frequentist random-effects meta-analysis, DerSimonian-Laird bias, funnel plots, and the Gelman-Price map artifact in its epidemiological setting: `ahrens-pigeot-epi-methods.md`. Disease mapping models: `spatial-bayes.md`.
- Separation as an explanation for absurd subgroup odds ratios: `gelman-probability-scale.md`. This file adds only the prior that cures it.
- Regression to the mean in testimony (mothers and daughters, slope 0.54): `gelman-testimony-traps.md`. This file adds only BDA3's unbiasedness counterexample.
- Exchangeability as a foundation (de Finetti's theorem): `de-finetti-foundations.md`.
- The §5.7 prior catalog and its demonstrations, chapter 6 (posterior predictive checking), and chapter 7 (WAIC, LOO, and the case against Bayes factors): `biostat-methods/references/bda3-map.md`, read August 8, 2026 from the April 2021 printing.

---

## 1. Prior distributions: what they are for

**Two readings of a prior (p 34).** The *population* interpretation treats the prior as the distribution of real parameter values from which this one was drawn. The *state of knowledge* interpretation treats it as uncertainty expressed as if the parameter were a random draw. For most clinical questions there is no literal population of θ's, "except in hypothetical contemplation." The practical rule that follows: a prior "should include all plausible values of θ, but the distribution need not be realistically concentrated around the true value."

**Conjugate priors as pseudo-data (p 34 to 36).** The posterior mean for a binomial with Beta(α, β) prior is (α + y)/(α + β + n), always between the prior mean and the sample proportion. Conjugacy is convenience, not truth: "If information is available that contradicts the conjugate parametric family, it may be necessary to use a more realistic, if inconvenient, prior distribution."

**Placenta previa worked case (p 37 to 39).** 437 girls in 980 births. Uniform prior: posterior Beta(438, 544), mean 0.446, SD 0.016, 95% interval [0.415, 0.477] (recomputed November 29, 2026, exact). Table 2.1 concentrates the prior on 0.485 with increasing weight: the interval does not move until the prior carries 100 to 200 births' worth of information, and even then excludes 0.485. A nonconjugate prior with 40% of its mass outside [0.385, 0.585] gives median 0.448 and [0.419, 0.480]. Use: the cleanest demonstration that a large dataset makes the choice among reasonable priors irrelevant, and that the sensitivity table, not an argument, is how one shows it.

**The weaknesses of "noninformative" (p 51 to 54).** Four quotable points:
- "Searching for a prior distribution that is always vague seems misguided: if the likelihood is truly dominant in a given problem, then the choice among a range of relatively flat prior densities cannot matter."
- Flatness is scale-dependent. A density uniform for σ² is not uniform for log σ²; this is Laplace's principle of insufficient reason failing on "on what scale should the principle apply?"
- For a binomial proportion, Jeffreys is Beta(½, ½), Bayes-Laplace is Beta(1, 1), and uniform on the logit is the improper Beta(0, 0), which gives an improper posterior if y = 0 or y = n. The difference between Beta(0, 0) and Beta(1, 1) is one success and one failure.
- Improper priors are approximations "in situations where the likelihood dominates," and every posterior from one must be checked for a finite integral.

**Weakly informative priors (p 55 to 56).** Definition: proper, and "set up so that the information it does provide is intentionally weaker than whatever actual prior knowledge is available." The scale anchor used throughout the authors' later work: on the log or logit scale with standardized predictors, effects above 10 are implausible, since 10 on the log scale is a factor of exp(10) ≈ 20,000 and on the logit scale moves a probability from 0.01 to 0.99. Two construction routes: start flat and add just enough to keep inferences reasonable, or start informative and widen for doubt about the source.

**The rare-disease trap (p 55 to 56).** A U(0, 1) prior on the prevalence of a rare disease with 0 cases in 100 grossly overestimates prevalence when the truth is known to be below 1 in 10,000. A "noninformative" starting point can be too strong. Use: when an opposing expert reports a posterior for a rare adverse event under a uniform prior, the posterior mean is (0 + 1)/(100 + 2) ≈ 1%, a number manufactured by the prior.

**The fairness argument against a favorable prior (p 56).** Even a scientifically reasonable prior leaning toward the investigator's hypothesis "seems potentially risky if it is part of the analysis of an experiment designed to test the scientist's theory. If anything, one might want a prior distribution that leans against an experimenter's hypothesis in order to require a higher standard of proof." This is the textbook basis for the skeptical prior as the primary analysis in a confirmatory trial and for Ivo's standing rule against tuning a prior to a wanted result.

## 2. The kidney cancer maps: small numbers make extremes

**The story (p 47 to 48).** The U.S. counties with the highest 10% of age-standardized kidney cancer death rates (white males, 1980 to 1989) cluster in the Great Plains. So do the counties with the lowest 10%. A county of 1000 people usually has zero deaths in a decade (lowest rate); one death gives 1 per 10,000 per year, about twice the national rate (highest decile). "There is no evidence from these maps that cancer rates are particularly high there."

**The model and its numbers (p 48 to 51).** yⱼ ~ Poisson(10nⱼθⱼ), prior θⱼ ~ Gamma(20, 430,000), mean 4.65 × 10⁻⁵, SD 1.04 × 10⁻⁵. For nⱼ = 1000: 0, 1, and 2 deaths give posterior means 4.55, 4.77, and 5.00 × 10⁻⁵ against raw rates of 0, 10 × 10⁻⁵, and 20 × 10⁻⁵ (recomputed). For nⱼ = 1 million the data dominate: 393 deaths give 3.96 × 10⁻⁵ against a raw 3.93. The prior was set by matching moments of the 3071 county rates, which the authors call "somewhat sloppy" and an approximation to a full hierarchical model.

**Use.** Cancer clusters, institution league tables, surgeon-level complication rates, and county maps of glioma incidence or of unproven-therapy clinics per capita all carry this artifact. The audit question for any ranked map or league table: are the extreme units also the smallest? If yes, the ranking is mostly sample size. The repair is partial pooling, never a table of raw rates.

## 3. Exchangeability: the judgment that licenses pooling

**Definition and its source (p 104).** Parameters are exchangeable if their joint distribution is unchanged by permuting the labels. "If no information, other than the data y, is available to distinguish any of the θⱼ's from any of the others, and no ordering or grouping of the parameters can be made, one must assume symmetry." "In practice, ignorance implies exchangeability," with the caveat that this "is not, we hasten to add, a good reason to limit our knowledge of a problem."

**The rat tumor thought experiment (p 104).** Two experiments, each 2 tumors in 20 rats, prior centered near 0.15. Learning after the analysis that θ₂₆ = 0.10 exactly should lower the estimate for θ₂₇. Parameters with identical data are informative about each other, so analyzing them separately throws information away. This is the shortest argument against "each trial must stand on its own."

**The divorce-rate example (p 105 to 106).** Seven Mountain-state rates near 6.5 per 1000. Knowing the eighth is from a set including Utah and Nevada keeps the prior exchangeable but long-tailed; knowing the unsampled state *is* Nevada breaks exchangeability (its true 1981 rate was 13.9). Use in teaching and on cross-examination: exchangeability is relative to what you know, and a known distinguishing covariate must enter the model, not be ignored.

**Partial and conditional exchangeability (p 106).** When units carry information, exchangeability is restored conditionally: group-level hierarchies for batches (different laboratories), or a regression on covariates xⱼ. Pooling trials of different doses, populations, or eras without covariates is the misuse; pooling them with covariates in a hierarchical regression is the repair.

**Empirical Bayes (p 104).** The authors avoid the term "because it misleadingly suggests that the full Bayesian method ... is not 'empirical,'" and treat plugging in estimated hyperparameters as an approximation to the full hierarchical analysis.

## 4. Eight schools: the canonical partial-pooling case

**Data (Table 5.2, p 120).** Coaching effects on SAT-Verbal with standard errors, eight separate randomized experiments: A 28 (15), B 8 (10), C −3 (16), D 7 (11), E −1 (9), F 1 (11), G 18 (10), H 12 (18).

**Complete pooling (p 120).** Precision-weighted mean 7.7, posterior variance 16.6, SE 4.1; the book's interval [−0.5, 15.9] is the mean ± 2 SE (± 1.96 SE gives [−0.3, 15.7]). The homogeneity statistic is "less than its degrees of freedom ... = 4.6"; recomputed from Table 5.2 it is 4.71, a rounding difference that changes nothing. Under a common effect of 8 with SD 13, the expected ordered values of eight draws are about 26, 19, 14, 10, 6, 2, −3, −9, "consistent with the set of observed effect sizes." A 28 in one school is what eight noisy studies of the same effect produce.

**Why both extremes fail (p 120).** Separate analysis implies "the probability is ½ that the true effect in A is more than 28.4." Complete pooling implies "the probability is ½ that the true effect in A is less than 7.7" and that A is as likely as not to be worse than C. Neither is a believable summary.

**Hierarchical results (p 121 to 123).** With uniform priors on μ and τ: τ = 0 is the posterior mode, values above 10 are less than half as likely, Pr(τ > 25) ≈ 0. Even at τ = 10, Pr(θ_A < 28) = Φ((28 − 14.5)/9.1) = 93%. Table 5.3 medians run 5 to 10 with 95% intervals roughly twice as wide as the pooled one. Pr(max θⱼ > 28.4) ≈ 22/200; Pr(θ_A > θ_C) ≈ 141/200 = 0.705.

**Conditioning on the mode of τ is wrong (p 122).** At the mode τ = 0 every school gets 7.7 ± 4.1. "We do not obtain an accurate summary of the data if we condition on the posterior mode of τ," especially when that mode sits on the boundary.

**Multiple comparisons dissolved (p 96).** 8·7/2 = 28 pairwise comparisons, none near significance, because τ is small. Partial pooling "automatically addresses the key concern of classical multiple comparisons analysis, which is the possibility of finding large differences as a byproduct of searching through so many possibilities." Use: the Bayesian answer to a reviewer who demands a Bonferroni correction on subgroup or site effects is a hierarchical model, not a smaller α.

## 5. The beta-blocker meta-analysis: a clinical template

**Data (Table 5.4, p 124).** 22 randomized trials of beta-blockers after myocardial infarction (Yusuf et al 1985), deaths/total in control and treated arms, with empirical log odds ratios yⱼ = log[y₁ⱼ/(n₁ⱼ − y₁ⱼ)] − log[y₀ⱼ/(n₀ⱼ − y₀ⱼ)] and variances 1/y₁ⱼ + 1/(n₁ⱼ − y₁ⱼ) + 1/y₀ⱼ + 1/(n₀ⱼ − y₀ⱼ) (p 125). All 22 log odds ratios and SDs were recomputed from the counts on November 29, 2026 and match the table to three decimals.

**Three estimands, chosen before fitting (p 125 to 126).** (1) The mean of the effect distribution, μ; (2) the effect in each observed trial, θⱼ; (3) the effect in a new, exchangeable trial, θ̃. Reports that give only μ answer the least useful question.

**Results (Table 5.5, p 127).** μ median −0.25, 95% interval [−0.37, −0.11], odds ratio [0.69, 0.90]. τ median 0.13, interval [0.02, 0.31]; τ = 0 has posterior density only about 25% below the mode. Predicted effect in a new trial: median −0.25, interval [−0.58, 0.11], with "just over 10% posterior probability" that the effect in a new study is harmful. Complete pooling (τ = 0) gives the narrower odds-ratio interval [0.70, 0.85], which the original publication itself called an "unusually narrow range of uncertainty." Fixing τ at 0.13 understates sd(μ | y) (0.060 against 0.071 when τ is averaged over).

**Use, peer review and expert reports.** A fixed-effect pooled odds ratio with a tight interval is an inappropriate model claiming all studies identical. Demand the predictive interval for a new setting (θ̃), not only the summary mean. For an expert witness: a meta-analysis cited for "the effect" in this plaintiff's setting should be read through θ̃, whose interval in this textbook case crosses 1. Attack line on your own side: τ is poorly estimated with few trials, so the predictive interval is prior-sensitive; show it under two τ priors (section 6).

**When exchangeability fails (p 126).** Covariates distinguishing studies (dose, era, population) call for hierarchical meta-regression, aiming "to estimate a response surface so that one could predict an effect based on known characteristics of a population."

## 6. Priors for the between-group standard deviation τ

This section is BDA3's most cited contribution to applied practice and the reason inverse-gamma(0.001, 0.001) disappeared from competent work (Gelman 2006, verified).

**Owned elsewhere.** The calibration argument, the full prior catalog (uniform on log τ, on τ, on τ²; inverse-gamma(ε, ε)), the eight-schools Figure 5.9 comparison, and the three-schools half-Cauchy(25) demonstration were read into `biostat-methods/references/bda3-map.md` on August 8, 2026 (§5.7 entry, reference 313) and are not restated here. Pages 128 to 132 agree between that file's 2021 printing and the January 2025 electronic edition used here. This section keeps only the application to Ivo's analyses.

**Use with Ivo's tools.**
- Meta-analyses of 3 to 6 neuro-oncology trials are the regime where the τ prior decides the predictive interval. Report μ and θ̃ under the redo-bayes default half-normal(0, 0.5) and under a half-Cauchy with a scale justified on the outcome scale, and say which one moves.
- Any published Bayesian meta-analysis using inverse-gamma(0.001, 0.001) or a uniform on log τ is a reportable methodological defect in peer review, with this section and Gelman 2006 as the citation.
- Attack and counter: an opponent who calls the half-Cauchy "arbitrary" is right that the scale is a choice; the answer is the sensitivity table, and the point that IG(ε, ε) is a stronger, hidden choice.

## 7. Weakly informative priors for logistic regression

**The problem (p 412 to 413).** In the 1964 pre-election poll none of 87 Black respondents supported Goldwater; glm returned a coefficient of −16.83 with SE 420.40, "essentially meaningless, being a function of how long the iterative fitting procedure goes before giving up." The maximum likelihood estimate is −∞, and a uniform prior inherits the failure.

**The default (p 415 to 417).** Standardize inputs: binary inputs centered and differing by 1; continuous inputs to mean 0, SD 0.5. Then independent Cauchy(0, 2.5) priors on every coefficient except the intercept, which gets Cauchy(0, 10). The scale comes from the likelihood of half a success and half a failure, close to a t₇ with scale 2.5; the Cauchy was chosen as "slightly more conservative." The implication: moving from one SD below to one SD above the mean of an input should shift the logit by less than 5, that is, from 0.01 to 0.5 or 0.5 to 0.99. The authors' own calibration example: lifetime lung cancer death risk about 1% for a nonsmoking man against under 50% for a heavy smoker. In the bioassay data (n = 4) the slope drops from 10.2 (SE 6.4) under glm to 5.4 (SE 2.2) under the prior.

**Current status, flagged.** Two held files record the costs of this 2008 default (Gelman, Jakulin, Pittau, Su; verified): a Cauchy on a weakly identified coefficient causes sampling pathology (`bayesian-workflow-computation.md`, thick-tails row), and an arbitrary heavy tail resolves prior-data conflict unpredictably (`ohagan-priors-and-conflict.md`). Cite Cauchy(0, 2.5) as the historical default that cured separation. Whether the authors' current software defaults still use it was not checked in this session (UNVERIFIED); confirm against the current rstanarm or brms documentation before calling it today's recommendation. For a reanalysis, `redo-bayes/references/priors.md` governs.

**Use.** A published odds ratio of 50 with a confidence interval spanning four orders of magnitude in a subgroup of 20 patients is separation until shown otherwise (`gelman-probability-scale.md` for the diagnosis); refitting with a standardized weakly informative prior is the repair to propose in peer review.

## 8. Robust hierarchical models: long tails instead of outlier deletion

**The argument (p 435 to 436).** Change school H's effect from 12 to 100. A normal population model then concludes τ is large and stops pooling all eight schools. A t or Cauchy population model instead reads 100 as an extreme draw and keeps pooling the other seven. "In the Bayesian framework, the two approaches [searching for outliers and robust procedures] should not be distinguished." Robustness does not replace checking 100 for a recording error.

**Degrees of freedom (p 437).** Estimate ν when fitting a genuinely long-tailed distribution with enough data. When the t is only a robustness device, fix ν small "but no smaller than prior understanding dictates": t₁ and t₂ have infinite variance and are rarely realistic in the far tails.

**The result (Table 17.1, p 442).** Eight schools refit with a t₄ population: "essentially identical, for practical purposes," with slightly less shrinkage for school A (median 11, interval [−2, 34] against 10, [−2, 31]). Use: a robustness refit that changes nothing is evidence for the original model, and it is cheap to report.

**Use, neuro-oncology.** One outlying site in a multicenter trial, or one dramatic responder in a case series pooled with others, should be handled by a long-tailed population or likelihood, with the posterior for that unit reported, not by silent exclusion.

## 9. BDA3 on classical methods (sections 4.4 and 4.5)

**Coverage (p 91 to 92, 95).** Under regularity, a 95% central posterior interval covers the true value 95% of the time in repeated samples. Even in small samples Bayesian intervals "often have close to" nominal coverage. Coverage alone is insufficient: an interval that is empty 5% of the time and the whole real line 95% of the time has exact 95% coverage.

**Against unbiasedness (p 94 to 95).** Mothers' and daughters' heights, means 160 cm, correlation 0.5. The posterior mean 160 + 0.5(y − 160) is biased conditional on the daughter's height; the unbiased estimator 160 + 2(y − 160) predicts that a mother 10 cm above average has a daughter 20 cm above average. "Requiring unbiased estimates will often lead to relevant information being ignored," and unbiased estimates of θ₁, ..., θⱼ yield an upwardly biased estimate of their variance. Bayesian analysis is "a logical extension of the principle of regression to the mean."

**Point nulls (p 95).** A point null on a continuous parameter needs a contrived prior spike. With y = 1 from N(θ, 1) and a flat prior, one-sided P = .16, two-sided P = .32, and Pr(θ > 0 | y) = 84%, "a more satisfactory and informative conclusion than the dichotomous verdict." The same 84% figure anchors the ORBITA arithmetic in `bayesian-workflow-generalization-and-decision.md`; do not restate the ORBITA numbers here.

**Statistical-significance variable selection (p 93).** Roughly a Bayesian analysis with a spike-and-slab prior on each coefficient; understanding the correspondence shows when it works and how to improve it (batching similar coefficients).

**Nonparametric methods (p 96 to 97).** Rank tests have no direct Bayesian counterpart, and without a probability model their assumptions cannot be checked; they remain useful for description and as an independent perspective. This is the authors' position, contestable: frequentists answer that a rank test's validity does not depend on a correctly specified model.

## Use summary

| Setting | Item | Where |
|---|---|---|
| Peer review of a Bayesian meta-analysis | IG(0.001, 0.001) or uniform-on-log τ is a defect; demand θ̃ | Sections 5 and 6 |
| Peer review of a league table, cluster, or map | Extreme units are the small units | Section 2 |
| Protocol, confirmatory trial | Prior should not lean toward the investigator's hypothesis | Section 1 |
| Reanalysis with 3 to 6 trials | Report μ and θ̃ under two τ priors | Section 6 |
| Expert report, subgroup odds ratio | Separation; weakly informative refit | Section 7 |
| Expert report, pooled estimate applied to one patient's setting | Predictive interval for a new study, about 10% harmful in the textbook case | Section 5 |
| Teaching (Bayes manual) | Eight schools, rat tumors, divorce rates, kidney maps | Sections 2 to 4 |

## Verified sources

1. Gelman A, Carlin JB, Stern HS, Dunson DB, Vehtari A, Rubin DB. *Bayesian Data Analysis*. 3rd ed. Chapman and Hall/CRC; 2013. doi:10.1201/b16018
2. Rubin DB. Estimation in parallel randomized experiments. *J Educ Stat*. 1981;6(4):377-401. doi:10.3102/10769986006004377
3. Yusuf S, Peto R, Lewis J, Collins R, Sleight P. Beta blockade during and after myocardial infarction: an overview of the randomized trials. *Prog Cardiovasc Dis*. 1985;27(5):335-371. doi:10.1016/s0033-0620(85)80003-7. PMID: 2858114
4. Gelman A. Prior distributions for variance parameters in hierarchical models (comment on article by Browne and Draper). *Bayesian Anal*. 2006;1(3):515-534. doi:10.1214/06-BA117A
5. Gelman A, Jakulin A, Pittau MG, Su YS. A weakly informative default prior distribution for logistic and other regression models. *Ann Appl Stat*. 2008;2(4):1360-1383. doi:10.1214/08-AOAS191

DOIs resolved through Crossref and PMID through PubMed on November 29, 2026.

Cited as the book cites them and not independently verified: Stein 1955; James and Stein 1960; Efron and Morris 1971, 1972; Robbins 1955, 1964; Good 1965; Mosteller and Wallace 1964 (all p 132); the 1980 to 1989 kidney cancer mortality data source. Verify before any of these enters a submitted reference list.
