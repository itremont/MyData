# Bayesian priors and elicitation

Where a prior comes from, how to defend it, how to elicit it from an expert, how to derive it empirically from half a million trial outcomes, and what happens when it is wrong.

**Provenance.** Full entries were written from the complete text of their sources. Compact entries were written from the abstract and first pages and are labeled `[abstract-level]`. Reference numbers run in the 200-series; see the provenance note at the head of `bayes-factors-and-evidence.md` for why.

---

## Why this matters, in plain terms

A prior is not a nuisance to be minimized. It is the quantitative statement of what the alternative hypothesis actually claims, and a Bayes factor cannot be computed without one. Three routes to a defensible prior appear below, in increasing order of how much they will withstand a hostile reviewer:

1. **Default priors** derived from stated desiderata (predictive matching, information consistency), not from convenience.
2. **Elicited priors** obtained from a named domain expert by a documented procedure.
3. **Empirical priors** estimated from a large body of prior trials in the same medical subdiscipline.

The failure mode that ends careers is the fourth route: a prior chosen after seeing the data, or a prior pointing the wrong way. Entry 219 quantifies exactly how bad the fourth route gets.

## Assessing a prior before defending it

Added 1 October 2026 from Martin, Kumar and Lao⁷⁰⁰ (700-series; full entries in `references/bmcp-modeling-computation.md`). The three routes above say where a prior comes from; these four checks say whether the one chosen can survive inspection, and each is cheap to run before a reviewer runs it for you.

- **Run the prior predictive check first.** Simulate data from the prior and the likelihood together and judge the result in observable units, where domain knowledge actually operates: "the computer does the work of translating choices made in the parameter space into samples in the observed variable space."⁷⁰⁰ A prior that generates impossible data (negative masses, event rates above 1, three-hour flight delays arriving early) is refuted on the model's own terms. This is also BARG step 1's required justification device⁵⁰³ and the worked centerpiece of Gabry et al.³²⁷
- **"Broad" is a claim about scale, not a property of the distribution.** Confirm a prior intended to be weakly informative is broad on the scale of these data; the same Normal(2, 1) that is vague for human height in meters is a strong claim about giraffes.⁷⁰⁰ State the scale reasoning, not just the parameters.
- **Marginally innocent priors can be jointly extreme.** In a logistic regression with Normal(0, 1) priors on each coefficient, the induced prior on the predicted proportion is reasonable with 2 predictors, near-Uniform with 5, and piles up at 0 and 1 with 15.⁷⁰⁰ The same demonstration, at 15 covariates, is in Gelman et al's workflow paper.³²² Check the joint prior predictive whenever the model has more than a handful of parameters; a reviewer who finds the pile-up first owns the analysis.
- **Reparameterization is not neutral.** Jeffreys priors are the ones invariant under reparameterization; any other "flat" prior is flat in one parameterization and informative in another, and the expectation behind the Jeffreys construction violates the likelihood principle, which is its own disclosed cost.⁷⁰⁰ A flat prior on θ is not a flat prior on the odds; say which scale the flatness lives on.

---

---

## Informed priors and how to elicit one

**Citation stub:** ²¹⁶ Gronau QF, Ly A, Wagenmakers EJ | Am Stat | 2020;74(2):137-143 | doi:10.1080/00031305.2018.1562983 | not indexed in PubMed; verified against publisher DOI metadata

**One-line claim:** The default Bayes factor t test can be generalized to any proper prior on standardized effect size, and a t-distribution prior with elicited location, scale, and degrees of freedom lets expert knowledge enter the test in a form a reviewer can inspect.

**Core mechanics**

- Jeffreys's construction rests on three ideas, all retained here: parameterize in terms of grand mean and effect size; place the right Haar prior π₀(μ, σ) ∝ σ⁻¹ on the nuisance parameters common to both models; decompose π₁(μ, σ, δ) = π₀(μ, σ)π(δ) so the models differ only in the test-relevant prior.
- With π₀(μ, σ) ∝ σ⁻¹, the null model's marginal likelihood is proportional to the density of a standard t distribution at the observed t value, and the Bayes factor reduces to BF₁₀(d) = ∫ T_ν(t | √n_δ δ) π(δ) dδ / T_ν(t), where T_ν(t | a) is the noncentral t density. **Any proper prior for δ can be substituted into that integral**, which is what makes informed testing practical.
- Notation: ν = n₁ + n₂ − 2, effective sample size n_δ = (1/n₁ + 1/n₂)⁻¹, and the two-sample t computed from the pooled sums of squares. The one-sample case follows by replacing n_δ with n and ν with n − 1. A practitioner who can compute a classical t test can compute this.
- Existing objective options and their defects. Gönen et al assign δ ∼ N(μ_δ, g), a g-prior; when μ_δ = 0 this is Zellner's g-prior on the mean difference. Wang and Liu showed these are **information inconsistent**: the Bayes factor for the alternative does not go to infinity as the observed t grows without bound. Their fix is a Pearson type VI (beta prime) hyper-prior on g. Rouder et al instead replace the normal with a Cauchy of scale γ, following Jeffreys's γ = 1.
- The limitation that motivates the paper: all these objective priors are centered at zero and therefore cannot express a directional expert expectation.
- Proposed solution: π(δ) = a shifted, scaled t distribution with location μ_δ, scale γ, and κ degrees of freedom. Two diagnostics accompany it, quantifying departure from predictive matching and from information consistency, so an informed prior's cost in desiderata is reported rather than hidden.
- Directional tests use the transitivity identity BF₊₀(d) = BF₊₁(d) × BF₁₀(d).

**The elicitation procedure, worked**

The paper's own elicitation is reproducible and should be treated as the template.

- The expert was named (Dr Suzanne Oosterwijk, social psychologist, University of Amsterdam) and asked to set aside knowledge of the failed replication before starting.
- The goal was stated explicitly as a prior for δ **under H₁**, that is, conditional on the effect being present. Skipping this step elicits a mixture with a point mass at zero, which is a different object.
- Steps of increasing sophistication: first agree that the theory specifies a direction, making the test one-sided; then elicit the median effect size (0.35); then the 33rd and 66th percentiles (0.25 and 0.45).
- The MATCH Uncertainty Elicitation Tool was used to finesse and validate the distribution, and R plotting to elicit degrees of freedom.
- Total time: approximately one hour. Result: **t distribution with location 0.350, scale 0.102, and 3 degrees of freedom.**
- Reported cost: departure from predictive matching of ±0.0198, and information consistency missed by two samples. The paper's position is that the elicitation should reflect the expert's knowledge without being constrained by desiderata, but that an elicitation emphasizing desiderata could fix the degrees of freedom at one and elicit only location and scale.
- Context for the reanalysis: a 17-lab Registered Replication Report of the facial-feedback effect. Classical random-effects meta-analysis gave a mean difference of 0.03 (95% CI −0.11 to 0.16); one-sided default Bayes factors with a zero-centered Cauchy of scale 1/√2 favored the null in all 17 studies, and exceeded 3 in 13 of the 17.
- The reanalyzed lab: 53 participants in the smile condition (mean funniness 4.63, SD 1.48) against 57 in the pout condition (mean 4.87, SD 1.32), giving t(108) = −0.90.

**Decision rule**

- Elicit before data collection, from a named expert, and record the procedure and the elicited quantiles in the protocol.
- Elicit conditional on the effect existing. State that instruction to the expert verbatim.
- Where the theory is directional, elicit a one-sided prior; the resulting test is more diagnostic.
- Report the departure from predictive matching and information consistency alongside the Bayes factor.

**Failure modes**

- Eliciting an unconditional prior, which silently mixes in the null.
- Letting the expert see the data, or the failed replication, before elicitation.
- Using an objective zero-centered prior to test a directional clinical hypothesis, then reporting the result as though it tested the clinician's actual expectation.
- Fixing degrees of freedom without saying so; the shape of the tail determines information consistency.

**Mitigations**

- Elicit from more than one expert and report the range of resulting Bayes factors, which is a robustness check with clinical rather than mathematical content.
- Where elicitation is impossible, use the empirical priors of entry 217 for the relevant subdiscipline.
- Report the default and informed analyses side by side. The reader then sees what the expert knowledge bought.

**What it kills in review**

- An "informed prior" with no stated provenance.
- A directional clinical claim tested against a symmetric zero-centered alternative.
- A prior described only as "weakly informative" with no parameters given.

---

## Empirical priors from the Cochrane database

**Citation stubs:** ²¹⁷ Bartoš F, Otte WM, Gronau QF, Timmers B, Ly A, Wagenmakers EJ | arXiv:2306.11468 [stat.ME] | 2023 | doi:10.48550/arXiv.2306.11468 | **PREPRINT, still not peer reviewed as of 13 December 2026; see the publication-status note below** · ²¹⁸ Bartoš F, Gronau QF, Timmers B, Otte WM, Ly A, Wagenmakers EJ | Stat Med | 2021;40(30):6743-6761 | doi:10.1002/sim.9170 | PMID 34705280

**One-line claim:** Priors for treatment effect and between-study heterogeneity can be estimated from the Cochrane Database of Systematic Reviews rather than asserted, and the resulting distributions differ enough by subdiscipline and by outcome type that using a generic default is a choice requiring defense.

**Core mechanics**

- The framework is Bayesian model-averaged meta-analysis over four models formed by crossing presence and absence of the effect with presence and absence of heterogeneity: H₀ᶠ (μ = 0, τ = 0), H₁ᶠ (μ ∼ g, τ = 0), H₀ʳ (μ = 0, τ ∼ h), H₁ʳ (μ ∼ g, τ ∼ h). Prior model probabilities may each be set to 1/4 for equipoise.
- The contrast with classical practice is the argument's core: conventional meta-analysis selects one model, usually on an underpowered test for residual heterogeneity, and then commits to it entirely. Model averaging keeps all four and weights them by predictive performance.
- Evidence is summarized by **inclusion Bayes factors**: BF₁₀ is the change from prior to posterior inclusion odds for the effect, pooling H₁ᶠ and H₁ʳ against H₀ᶠ and H₀ʳ; BF_rf does the same for heterogeneity, pooling the random-effects models against the fixed-effect ones.
- Jeffreys's ordering is invoked as the justification: the testing question precedes the estimation question, because assigning continuous priors to μ and τ presupposes that the treatment works and the studies are heterogeneous. Jeffreys, quoted: "Until such evidence is actually produced the simpler hypothesis holds the field; the onus of proof is always on the advocate of the more complicated hypothesis."
- Method: 50% of the Cochrane database was used to estimate candidate parametric families, the other 50% to select among them by predictive accuracy, and the complete database (close to half a million trial outcomes) to produce the final recommendations.
- Outcome measures and models. Log odds ratio, log risk ratio, risk difference, and log hazard ratio are modeled with a normal-normal meta-analytic model, y_i ∼ Normal(γ_i, se_i), γ_i ∼ Normal(μ, τ). For log OR a binomial-normal logistic model is preferred because it handles zero cells natively: a_i ∼ Binomial(π₁ᵢ, n₁ᵢ), logit(π₁ᵢ) = β_i + γ_i/2, logit(π₂ᵢ) = β_i − γ_i/2.
- **The zero-cell problem is not rare: 22.7% of binary-outcome meta-analyses in the Cochrane database contain at least one cell with zero events.** Continuity corrections bias the estimate, especially in unbalanced designs.
- Empirical findings. Most binary-outcome meta-analyses are more consistent with the **absence** of a meta-analytic effect or heterogeneity; time-to-event meta-analyses are more consistent with the **presence** of both.

**The proposed priors, maximum likelihood, complete database**

| Effect measure | Prior on μ | Prior on τ |
|---|---|---|
| log odds ratio | Student-t(0, 0.58, 4) | Inv-Gamma(1.77, 0.55) |
| log risk ratio | Student-t(0, 0.32, 3) | Inv-Gamma(1.51, 0.23) |
| risk difference | Student-t(0, 0.03, 1) | Normal₊(0, 0.10) |
| **log hazard ratio** | **Student-t(0, 0.13, 2)** | **Inv-Gamma(2.42, 0.30)** |

Subdiscipline-specific priors are given for 46 Cochrane fields. Examples: Acute Respiratory Infections, μ ∼ Student-t(0, 0.48, 3), τ ∼ Inv-Gamma(1.67, 0.45); Breast Cancer, Student-t(0, 0.39, 3) and Inv-Gamma(1.59, 0.48); Anaesthesia, Student-t(0, 0.79, 6) and Inv-Gamma(2.12, 0.86); Childhood Cancer, Student-t(0, 0.47, 4) with heterogeneity not estimable from a single review.

Note the log hazard ratio prior. Its scale of 0.13 is the narrowest of the four, meaning the empirical evidence says survival treatment effects in the trial literature are small. Any protocol assuming otherwise is asserting something the database does not support and should say so.

**Worked example**

A Cochrane review of honey against no treatment for acute cough in children, adverse events (nervousness, insomnia, hyperactivity), analyzed in JASP with the Acute Respiratory Infections priors: inclusion Bayes factor for the effect BF₁₀ = 2.64, weak; inclusion Bayes factor for heterogeneity BF_rf = 1.30, essentially no evidence either way. Reported honestly, this is a study that settled nothing, which is the correct conclusion and one a P value would not have delivered.

**Decision rule**

- For a meta-analysis in a defined Cochrane subdiscipline, use that subdiscipline's empirical prior and cite the table. This converts "we chose a weakly informative prior" into a falsifiable claim.
- For survival outcomes, use the log hazard ratio priors; do not import a Cohen's d prior scaled for continuous outcomes.
- Report both inclusion Bayes factors, for effect and for heterogeneity. Reporting only the effect hides whether the pooling was justified.
- Where zero cells occur, use the binomial-normal model rather than a continuity correction.

**Failure modes**

- Using the psychology default (Cauchy with scale 1/√2 on Cohen's d) for a medical binary or time-to-event outcome. The scales are not comparable.
- Selecting fixed-effect or random-effects on a heterogeneity test and reporting the selected model as if the selection carried no uncertainty.
- Reading a weak inclusion Bayes factor as a null result.
- Citing the arXiv preprint as though it were peer reviewed.

**Mitigations**

- Run the field-general and the subdiscipline-specific priors and report both. Divergence is a finding about the subdiscipline.
- Report the four model posterior probabilities, not only the averaged result.
- Check whether the published version of the 2023 preprint has appeared before citing it in a manuscript or an expert report.

**Provenance warning.** Entry 217 is an arXiv preprint and has not been peer reviewed. The companion continuous-outcome paper, entry 218, is published in *Statistics in Medicine* and is citable without qualification. Do not blur the two.
**Publication status, checked 13 December 2026.** Entry 217 was re-checked for a journal version through six independent routes and **no published version was found**: the arXiv record for 2306.11468 carries no journal-reference field and shows a single v1 submission dated 20 June 2023; three PubMed searches (by author and title, by author and topic, and by the title phrase `empirical prior distributions[Title]` across all authors) returned no matching record, although PubMed indexes *Research Synthesis Methods* currently, including a November 2026 paper by the same first author; an academic-index lookup (Consensus, drawing on Semantic Scholar, OpenAlex and PubMed) returns the item classified as a preprint with an OSF DOI and no journal; and two web searches, one extended, found only arXiv, ResearchGate, ADS and conference-slide mirrors of the preprint plus RoBMA package documentation that still cites it without journal details. **Under operating rule 6 the preprint flag therefore stays.** If you hold the journal citation, supply it and this entry, the 217 line in `references/citations-ama.md`, and this note can be updated in one pass. Until then, cite it as arXiv:2306.11468 and say in the text that it is a preprint, which is the position that survives cross-examination either way.


---

## Borrowing from nonrandomized studies, and what it costs

**Citation stub:** ²¹⁹ Schmidt AF, Klugkist I, Klungel OH, Nielen M, de Boer A, Hoes AW, Groenwold RHH | J Clin Epidemiol | 2015;68(4):387-396 | doi:10.1016/j.jclinepi.2014.11.015 | PMID 25554520

**One-line claim:** Incorporating nonrandomized study results as informative priors in a postlaunch randomized trial buys power to detect treatment effect modification, at the price of bias, and when the prior points the wrong way the type 1 error rate can reach 100% and power can fall to 0%.

**Core mechanics**

- Motivating problem: randomized trials are usually underpowered to detect adverse events or treatment effect modification, and the nonrandomized evidence that triggered the trial is conventionally discarded at analysis.
- Empirical anchor, thiazolidinediones and bone fracture. Randomized data: odds ratio 1.00 (95% CI 0.73 to 1.39) in men, 2.23 (1.65 to 3.01) in women, interaction 0.45 (0.29 to 0.70). Individual-participant-data meta-analysis of nonrandomized studies, confounding-adjusted: 1.05 (0.96 to 1.14) in men, 1.44 (1.35 to 1.53) in women, interaction 0.73 (0.66 to 0.81).
- Implementation: gender-specific normal conjugate priors N(ω_i, t_i²) on ln(OR), combined with gender-specific likelihoods; posterior mean and variance in closed form; 95% credible intervals from the 2.5th and 97.5th percentiles.
- Four priors compared, and the scaling rule is the transferable part. Noninformative: ω_i = 0, t_i² = 10⁶. **Skeptical: t_i² = 4 × s_i²**, four times the variance of the trial estimate. **Equivalent: t_i² = 1 × s_i²**, equal to it. Optimistic: t_i² = 0.027, matched to the precision of the original meta-analysis. Setting the prior variance proportional to the trial's own variance is what prevents the prior from overwhelming the data.
- Simulations at sample sizes 1,000, 5,000, and 10,000 across four scenarios, varying the true subgroup ORs and the direction of the prior.
- Results: informative Bayesian analyses were more biased than noninformative Bayesian or frequentist analyses, as expected, but more powerful because of the reduction in posterior variance.
- **The catastrophic case, scenario IV: when the informative prior contradicts the trial data, type 1 error rates reached 100% and power reached 0%.** Both numbers, not one.
- Robustness note from the authors: if both risk ratios were biased upward by 40% through confounding, the interaction effect would still be (1.00 × 1.40)/(2.00 × 1.40) = 0.50, because the multiplicative bias cancels in the ratio. Interaction estimates are more robust to this kind of confounding than main effects.

**Decision rule**

- Borrow only when the nonrandomized evidence is directionally credible, and pre-specify the direction in the protocol so the claim is falsifiable.
- Scale the prior variance to a multiple of the anticipated trial variance rather than to the external study's precision. Four times is the paper's skeptical setting.
- Run the noninformative analysis as the primary and the informative analysis as secondary, or justify the reverse explicitly.
- Report the operating characteristics under a prior-data conflict scenario. If that scenario is not simulated, the design has no known error rates.

**Failure modes**

- Borrowing from confounded observational data whose bias runs opposite to the true effect. The 100%/0% result is the whole risk in two numbers.
- Setting the prior variance from the external study's own precision, which lets a large observational database dominate a randomized trial.
- Reporting only the informative analysis.
- Assuming interaction effects inherit the confounding of the main effects; they may not, for the multiplicative reason above.

**Mitigations**

- Meta-analytic predictive priors, which carry between-study heterogeneity forward and discount for dissimilarity to the current trial.
- A prior-data conflict check specified in the protocol, with a pre-agreed rule for reverting to the noninformative analysis.
- A tipping-point analysis: report how much prior weight the conclusion tolerates before reversing.

**What it kills in review**

- A protocol borrowing from registry data with no simulation of the prior-data conflict scenario.
- A claim that informative priors "increase efficiency" with no statement of the bias incurred.
- An expert opinion resting on a Bayesian reanalysis whose prior came from the very observational literature at issue.

**Expert-witness note.** Where an opposing expert has combined observational evidence with trial evidence, the questions are: what prior variance was used, was it scaled to the trial or to the observational study, and what happens to the conclusion if the prior is set skeptical at four times the trial variance. If the answer to the last question reverses the conclusion, the analysis is prior-driven.

---

## Compact entries

These were written from the abstract and first pages. Every quantity is `[abstract-level, verify against full text before citing]`.

**Informed Bayesian inference for the A/B test.**²²⁰ Gronau QF, Raj KN A, Wagenmakers EJ, *J Stat Softw* 2021;100(17), doi:10.18637/jss.v100.i17. A Bayesian procedure for comparing two success rates, built on Kass and Vaidyanathan, that monitors evidence for three hypotheses (positive effect, negative effect, no effect) and admits expert knowledge both about the relative prior plausibility of the hypotheses and about the expected effect size given that it is non-zero. Implemented in the R package `abtest`, illustrated with a business example and a medical one. The three-way structure is the useful part clinically: "no effect" and "harm" are different conclusions and most designs cannot separate them.

**A cautionary note on estimating effect size.**²²¹ van den Bergh D, Haaf JM, Ly A, Rouder JN, Wagenmakers EJ. Focusing on effect-size estimation while ignoring the null hypothesis, described as "null hypothesis neglect," produces effect-size estimates that are overly optimistic. The remedy is to incorporate the plausibility of the null, that is, to report the model-averaged (unconditional) posterior rather than the posterior conditional on H₁. Directly relevant wherever a small trial reports a point estimate and confidence interval with no test. **Publication status not independently verified.**

**How to become a Bayesian in eight easy steps.**²²² Etz A, Gronau QF, Dablander F, Edelsbrunner PA, Baribault B. An annotated reading list of eight sources covering the theoretical and practical cornerstones, plus 32 further articles and books, aimed explicitly at reviewers and editors who must judge Bayesian manuscripts without a background in the methods. Useful as the reading list to hand a co-investigator or a journal editor. **Publication venue not independently verified.**

**Combine statistical thinking with open scientific practice.**²²³ Sarafoglou A, van der Heijden A, Draws T, Cornelisse J, Wagenmakers EJ, Marsman M. A protocol describing a Bayesian research project run with three undergraduates lacking formal mathematical training, covering ordered binomial probabilities, the encompassing-prior approach, replication, and preregistration. Its value here is as a template for teaching the workflow rather than the theory. **Publication venue not independently verified.**

**An introduction to Bayesian inference.**²²⁴ Spanos A. PHIL 6334 lecture notes, Spring 2019. Compares Bayesian to frequentist inference on the Bernoulli model, framing the Bayesian modification as two moves: treating θ as a random variable with a prior, and reinterpreting the sampling distribution as conditional on θ. Written from a position critical of Bayesian inference, which makes it useful as a source of the strongest objections. **Unpublished course notes; carries no citation stub under this skill's provenance grading and must not be cited as a peer-reviewed source.**
