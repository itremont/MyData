# Kronthaler and Held 2026: prediction intervals for random-effects meta-analysis from confidence distributions and Edgington's method

**Loaded by `biostat-methods` (meta-analysis, heterogeneity, confidence distributions) and `redo-bayes` (the prior-free cross-check of the pooled prior in `prior_pool.R`).**

## Citation stub

Kronthaler D, Held L. Prediction intervals for random-effects meta-analysis based on confidence distributions and Edgington's method. *Biometrics*. 2026;82(4):ujag167. doi:10.1093/biomtc/ujag167. Published October 7, 2026; received October 19, 2025; accepted September 3, 2026. Open access (CC BY-NC 4.0). Crossref-verified October 11, 2026 (Biometrics, volume 82, Kronthaler first author). Not yet in PubMed on that date; preprint arXiv:2510.13216. Software: the `edgemeta` R package (github.com/davidkronthaler-dk/edgemeta, version 1.0, April 29, 2025) and the `sim-edgemeta` repository.

## Provenance

Read in full from the publisher's PDF on October 11, 2026: sections 1 to 4 (introduction, methods including Algorithm 1, the corticosteroid example, the ADEMP simulation study, discussion) and the reference list. Web Appendices A to F and Web Tables 3 to 6 were not read; the numbers below that come from them are quoted as the main text quotes them and are marked. The `edgemeta` package was installed and its `PredDist()` run on the paper's example (see "Reproduced").

## What this file holds that no other file holds

The frequentist predictive distribution for a future trial built without a prior: Edgington's combined p-value function as a confidence distribution for the average effect, integrated over a confidence distribution of the heterogeneity variance implied by the generalized Q statistic (Viechtbauer's Q-profile). Three variants (PCD-fixed, PCD-simplified, PCD-full), their Monte Carlo algorithm, the corticosteroid-in-COVID-19 worked example with every number, the simulation verdict on which prediction-interval methods hold coverage with few studies, and the "confidence probability" of a future effect as the frequentist twin of a posterior predictive probability. No other file in the library carries a prediction interval for a new trial that uses no prior, and none carries a calibration verdict on the Higgins-Thompson-Spiegelhalter interval against alternatives.

## What it deliberately does not restate

- Random-effects meta-analysis itself, the DerSimonian-Laird and REML estimators, I², tau², the Higgins-Thompson-Spiegelhalter prediction interval and the HKSJ confidence interval: `biostat-methods/references/bayesian-priors-and-elicitation.md` (empirical priors from the Cochrane database) and `statistical-practice-papers.md` own the meta-analytic apparatus; this file adds only what Edgington's method changes.
- Confidence distributions as a concept for a single trial (Marschner 2024, "posteriors without priors"): held in `redo-bayes` (`references/priors.md` and the `confidence_distribution` block of `reanalyze.R`, v2.3). This file is the meta-analytic extension.
- The Bayesian predictive distribution for a new trial as a prior (the predictive distribution, not the pooled mean, is the prior; Schmidli 2014 robust MAP): `redo-bayes/references/priors.md`. This file supplies the prior-free comparator, not a replacement.
- Empirical heterogeneity priors (Turner 2015): `bayesian-priors-and-elicitation.md`.
- MCMC diagnostics: `bayesian-workflow-computation.md`. Nothing here is MCMC; Algorithm 1 draws independent samples.

## The method, as the paper states it

**The model.** Random effects: true effects θᵢ ~ N(μ, τ²), estimates θ̂ᵢ | θᵢ ~ N(θᵢ, σ̂ᵢ²), which collapses to θ̂ᵢ ~ N(μ, τ² + σ̂ᵢ²) (their equation 1). A future effect θ_new ~ N(μ, τ²) under exchangeability. The authors stress that under a fixed-effects model θ_new and θᵢ are not connected, so a predictive distribution has no meaning there (Rice et al 2018).

**p-value functions and confidence distributions.** For each study the one-sided p-value function p₁ₛ,₊,ᵢ(μ) = 1 − Φ{Zᵢ(μ)}, Zᵢ(μ) = (θ̂ᵢ − μ)/√(τ² + σ̂ᵢ²). Edgington combines p-values by their sum: for k < 12 the Irwin-Hall distribution of the sum of k uniforms (their equation 3), for k ≥ 12 a normal approximation Φ[√(12k){s(μ)/k − 1/2}]. The combined p-value function is a confidence distribution for μ (Xie et al 2011); its 95% interval is read off at 0.025 and 0.975. They chose Edgington because it is invariant to the orientation of the alternative, yields nearly unbiased point estimates, gives close-to-nominal coverage that adapts to skewness of the study estimates, and preserves asymmetry (Held et al 2025 established these properties). The weighted Stouffer method with inverse-variance weights recovers the classical random-effects estimator; Edgington does not, and that is the point.

**Heterogeneity uncertainty.** The generalized heterogeneity statistic Q(τ²) = Σ wᵢ(τ²){θ̂ᵢ − μ̂_IVW(τ²)}², wᵢ(τ²) = (τ² + σ̂ᵢ²)⁻¹, is a pivot with a χ²_{k−1} distribution under the model (their equation 5), so it is a confidence distribution for τ²; a confidence interval from it is Viechtbauer's Q-profile method. Treating the whole distribution as a confidence distribution, rather than one interval, is the extension. It is exact only because within-study variances are taken as known, so it is an approximate confidence distribution in practice.

**Three predictive distributions** (their equations 4, 6, 7, and Algorithm 1):

| Name | μ uncertainty | τ² uncertainty | How a draw is made |
|---|---|---|---|
| PCD-fixed | Edgington CD at plug-in τ̂² | none | U ~ U(0,1); μ* = root of C(μ ∣ τ̂²) = U; θ*_new ~ N(μ*, τ̂²) |
| PCD-simplified | Edgington CD at plug-in τ̂² | CD from Q(τ²) | W ~ χ²_{k−1}; τ²* = root of Q(τ²) = W; μ* as above at τ̂²; θ*_new ~ N(μ*, τ²*) |
| PCD-full | Edgington CD conditional on each τ²* | CD from Q(τ²) | τ²* as above; μ* = root of C(μ ∣ τ²*) = U; θ*_new ~ N(μ*, τ²*) |

The authors recommend B = 100 000 draws (four to eight seconds for 3 to 50 studies). Samples of μ* from PCD-full, conditional on τ²*, also give the **CD-Edgington estimator** of μ, which extends the Edgington point estimate by integrating over heterogeneity uncertainty; it can be computed by adaptive quadrature as well (Web Appendix B).

**Confidence probability.** Following Marschner 2024 they call Conf(θ_new ≥ δ) ≈ (1/B) Σ 1{θ*_new ≥ δ} the confidence probability of a future effect at least δ, to mark its epistemic reading. In an intervention meta-analysis this is the frequentist twin of the posterior predictive probability that the next trial will show benefit, with no prior.

**Intervals.** Equi-tailed and highest confidence density prediction (HCDP) intervals; they differ because the predictive distribution inherits the skewness of Edgington's confidence distribution. The paper uses equi-tailed throughout.

## The worked example: corticosteroids and mortality in hospitalized COVID-19 (WHO REACT Working Group 2020)

Seven randomized trials (DEXA-COVID 19, CoDEX, RECOVERY, CAPE COVID, COVID STEROID, REMAP-CAP, Steroids-SARI), log odds ratios 0.69, −0.22, −0.53, −0.78, 1.39, −0.34, −0.09 with 95% confidence intervals as in their Figure 1 (N = 19, 256, 1007, 148, 29, 197, 47). Paule-Mandel τ̂² = 0.03 (95% CI 0.00 to 2.13 by Jackson 2013; I² = 14.01%).

| Estimator of μ | Estimate | 95% CI | Note |
|---|---|---|---|
| HKSJ | −0.36 | −0.72 to −0.004 | p = 0.048, interval skewness 0.00 |
| Edgington (fixed τ̂²) | −0.24 | −0.54 to 0.22 | |
| CD-Edgington | −0.18 | −0.61 to 0.46 | p = 0.39, interval skewness 0.20; "considerably wider" because heterogeneity uncertainty is carried |

Confidence densities of the average effect: HKSJ symmetric; CD-Edgington has Fisher skewness 0.90 and gives a confidence probability of **0.80** that the average effect is negative (favors corticosteroids), against **0.98** under HKSJ.

Predictive distributions for a future trial, confidence probability that the future effect is zero or larger (Figure 2): HTS 0.088; parametric bootstrap (Nagashima 2018) 0.137; PCD-fixed 0.182; PCD-simplified 0.245; **PCD-full 0.262**. Fisher skewness of the predictive distributions: PCD-fixed 0.90, PCD-simplified 0.03, PCD-full 0.50, bootstrap 0.37. The reading: future effects are most often predicted to be beneficial, with a notable chance of effects in the opposite direction, even large ones, once heterogeneity uncertainty is honored. PCD-fixed is the narrowest because it ignores that uncertainty.

**Reproduced on October 11, 2026.** `edgemeta::PredDist(es, se, method = "PCD-full", B = 100000, seed = 7)` on these seven studies gave Conf(θ_new ≥ 0) = 0.259 and a 95% prediction interval of −1.42 to 1.25 on the log odds ratio scale; the paper's 0.262 is within Monte Carlo error (B = 100 000; different seed). `redo-bayes` self-test E1 now checks this to 0.01 on every rebuild.

## The simulation verdict (ADEMP; sections 3.1 to 3.4)

Design: k ∈ {3, 5, 10, 20, 50}; ι² ∈ {0, 30, 60, 90%} (the parametric counterpart of I², defined through τ²/(τ² + σ̄²)); 0, 1, or 2 large studies (n = 500 against n = 50); true effects normal or left-skewed skew-normal (α = −4); 4000 iterations per scenario; 10 000 future effects per iteration; B = 100 000. Methods compared for prediction: HTS, parametric bootstrap via `meta`, PCD-fixed, PCD-simplified, PCD-full.

- **Coverage** (their Figure 3). Under no heterogeneity every method covers at 100%, as expected, because the future effect equals the common effect. Under heterogeneity, HTS shows a U-shape at ι² = 30% and 60%: over-covers with three studies, under-covers with 5 to 50 studies, and performs well only under large heterogeneity with at least five studies. **PCD-fixed consistently undercovers, often below 80% with three studies**, and reaches nominal coverage only with 50 studies and large heterogeneity. PCD-full, PCD-simplified, and the bootstrap are close to nominal overall; the bootstrap is closest at ι² = 30% and 90% with three studies, PCD-full slightly better at ι² = 30% with five to ten studies and at ι² = 60% with three.
- **The authors' own summary** (section 3.3): PCD-full and PCD-simplified "are typically well calibrated for more than three studies," often outperform HTS in coverage, and perform comparably to the bootstrap while "sometimes yielding narrower intervals for few studies." PCD-fixed "is unlikely to be useful in practical applications."
- **Skewness tracking** (Figure 4): PCD-full's prediction-interval skewness correlates moderately to strongly with the skewness of the study estimates for fewer than 50 studies; PCD-simplified weakly; the bootstrap's correlation is driven by the number of large studies.
- **Width**: with three studies HTS is substantially wider than every alternative (heavy t tails at low degrees of freedom); PCD-fixed is consistently the narrowest; PCD-full, PCD-simplified and the bootstrap are similar.
- **CRPS**: Edgington-based predictive distributions outperform HTS when studies are few or heterogeneity low; from ten studies on CRPS is nearly identical across methods.
- **Estimation** (section 3.4): the CD-Edgington estimator is unbiased under normal effects, its 95% CI approaches nominal coverage with more than three studies and heterogeneity, over-covers under no heterogeneity (expected, since it always propagates heterogeneity uncertainty), and is "generally wider" than the fixed-τ̂² Edgington interval. HKSJ undercovers with unequal study sizes at ι² = 30% with ≤ 20 studies, 60% with ≤ 10, and 90% with three, which the authors note "may require clarification" of the Cochrane Handbook recommendation; with three studies HKSJ intervals are "typically very wide" (t₂ tails).

## How it is used

**In `redo-bayes` (v2.3).** `prior_pool.R` fits the Bayesian predictive distribution for a new trial that becomes the prior; since v2.3 it also calls `edgemeta::PredDist(method = "PCD-full")` and writes the prior-free prediction interval beside it, with a width ratio and a reading. With more than three trials a Bayesian interval 1.5 times wider than the prior-free one means the half-normal prior on τ, not the trials, is setting the width, and the report says so and asks for a `tau_scale` sensitivity (Turner 2015 empirical priors are the published alternative). With three or fewer trials the paper's own evidence does not establish calibration for either method, so the reading says only that they disagree. The forest plot carries the green prior-free row; the Word report cites this paper in the prior section.

**On cross-examination.** "Your prior manufactured the width of the predictive interval." Answer with the prior-free interval beside it: same trials, no prior, nominal coverage in the source's simulations for more than three studies. If the two agree, the width is the trials'; if they do not, the disagreement is reported with the τ sensitivity, which is the honest answer and the one an opponent cannot improve on.

**In peer review of a meta-analysis.** A prediction interval reported by HTS with three to ten studies and moderate heterogeneity is in the region where the paper shows HTS over- or under-covering; ask for a PCD-full or bootstrap interval as well, or for the authors to state which was used and why. A paper that reports a confidence interval for the average effect with three studies and HKSJ is reporting a t₂ interval; the CD-Edgington interval is the comparator that keeps skewness.

**In trial design.** The predictive distribution, not the pooled mean, is what to size the next trial against (assurance, `redo-bayes` step 6); this paper gives the frequentist version of that distribution with heterogeneity uncertainty included, and its PCD-fixed result is the warning against sizing against a plug-in τ̂².

## Where it is contestable, and the attack lines

1. *Edgington's combination does not weight by precision.* True by construction; the weighted extension (Held 2024, Web Appendix F) yields point estimates and predictions closer to RECOVERY's and the authors say its operating characteristics with different weights "need more research." A reviewer who wants inverse-variance weighting is asking for the Stouffer method, which recovers the classical estimator and its known coverage problems.
2. *Three studies.* The calibration claim is "for more than three studies" and the simulations jump from k = 3 to k = 5. Nothing in the paper supports a claim at k = 4, and at k = 3 the bootstrap is marginally closer to nominal in two of the scenarios reported. Say "more than three" and nothing finer.
3. *The τ² confidence distribution is exact only with known within-study variances.* The authors say so; with small studies the σ̂ᵢ² are estimates and the Q pivot is approximate.
4. *Unimodal normal effect distribution.* The method cannot represent a bimodal effect distribution; the authors sketch a skew-normal extension (Negeri and Beyene 2020) and say incorporating uncertainty in its shape "remains unclear."
5. *The bootstrap (Nagashima 2018) is the established competitor* with more independent evaluations; the authors concede it "currently has stronger empirical support." PCD-full's advantage is direct access to samples of the whole predictive distribution and the preserved skewness, not a coverage win.

## Verified sources

1. Kronthaler D, Held L. Prediction intervals for random-effects meta-analysis based on confidence distributions and Edgington's method. *Biometrics*. 2026;82(4):ujag167. doi:10.1093/biomtc/ujag167 (Crossref, October 11, 2026)
2. Marschner IC. Confidence distributions for treatment effects in clinical trials: posteriors without priors. *Stat Med*. 2024;43(6):1271-1289. doi:10.1002/sim.10000. PMID 38205556 (PubMed, October 11, 2026)
3. Turner RM, Jackson D, Wei Y, Thompson SG, Higgins JPT. Predictive distributions for between-study heterogeneity and simple methods for their application in Bayesian meta-analysis. *Stat Med*. 2015;34(6):984-998. doi:10.1002/sim.6381. PMID 25475839 (PubMed, October 11, 2026)

## Cited as the paper cites them and not independently verified

Verify before any enters a submitted reference list.

- Edgington ES. An additive method for combining probability values from independent experiments. *J Psychol*. 1972;80:351-363.
- Higgins JPT, Thompson SG, Spiegelhalter DJ. A re-evaluation of random-effects meta-analysis. *J R Stat Soc Ser A*. 2009;172:137-159. (Already verified elsewhere in the library as PMID 19381330; cited here as the paper cites it.)
- Nagashima K, Noma H, Furukawa TA. Prediction intervals for random-effects meta-analysis: a confidence distribution approach. *Stat Methods Med Res*. 2019;28:1689-1702.
- Viechtbauer W. Confidence intervals for the amount of heterogeneity in meta-analysis. *Stat Med*. 2007;26:37-52.
- Xie M, Singh K, Strawderman WE. Confidence distributions and a unifying framework for meta-analysis. *J Am Stat Assoc*. 2011;106:320-333.
- Held L, Hofmann F, Pawel S. A comparison of combined p-value functions for meta-analysis. *Res Synth Methods*. 2025;16:758-785.
- IntHout J, Ioannidis JPA, Rovers MM, Goeman JJ. Plea for routinely presenting prediction intervals in meta-analysis. *BMJ Open*. 2016;6:e010247.
- Mátrai P, Kói T, Sipos Z, Farkas N. Assessing the properties of the prediction interval in random-effects meta-analysis. *Res Synth Methods*. 2026;17:517-537.
- WHO REACT Working Group. Association between administration of systemic corticosteroids and mortality among critically ill patients with COVID-19: a meta-analysis. *JAMA*. 2020;324:1330-1341.
- Hartung J, Knapp G. A refined method for the meta-analysis of controlled clinical trials with binary outcome. *Stat Med*. 2001;20:3875-3889.
- Rice K, Higgins JPT, Lumley T. A re-evaluation of fixed effect(s) meta-analysis. *J R Stat Soc Ser A*. 2018;181:205-227.
