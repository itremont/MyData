# Bayesian tests and models

The applied inventory: what Bayesian trial designs exist, what the standard tests are, what software runs them, and where each breaks. Weighted toward clinical use rather than toward the psychology methods literature the sources mostly come from.

**Provenance.** Full entries were written from the complete text of their sources. Compact entries were written from the abstract and first pages and are labeled `[abstract-level]`. Reference numbers run in the 200-series; see the provenance note at the head of `bayes-factors-and-evidence.md`.

**Cross-reference.** Adaptive design mechanics (stopping boundaries, sample-size re-estimation, platform trials, regulatory guidance) live in `adaptive-bayesian-trials.md`. This module covers what the newer sources add and does not repeat that file.

---

## What Bayesian trials actually look like in practice

**Citation stub:** ²²⁵ Lee JJ, Chu CT | Stat Med | 2012;31(25):2955-2972 | doi:10.1002/sim.5404 | PMID 22711340

**One-line claim:** A systematic review of the published Bayesian clinical trial literature shows where the paradigm is actually used, and the profile is not what the methodological literature implies: small, oncology-heavy, informative-prior, and almost never interim-monitored.

**Core mechanics**

- Search and screening: 2,012 initial articles reduced through duplicate removal (232 electronic, 80 manual) to 1,700, then by journal type to 1,257, then by subject exclusions (256 statistical journals, 141 meta-analyses, 224 reviews and opinions, 79 observational and database studies, 479 methodology papers, 175 pharmacokinetics and pharmacodynamics, among others) to 159, then further exclusions to **121 remaining articles**.
- Before 1990 only three clinical trials using Bayesian methods appear.
- Purpose of use: 62% efficacy testing, 12% safety testing, 12% medical decision making or cost-benefit analysis, 10% association studies.
- Field: **oncology 30%**, cardiovascular 16%, central nervous system 10%.
- Design: two-arm 57%, one-arm 32%; about 50% had a control group; about 60% randomized, of which 47% equal allocation and 6% fixed unequal; **only 5% used adaptive randomization**.
- Sample size: 24% at or below 30 patients, 27% between 31 and 99, 35% between 100 and 499, 8% between 500 and 999, **only 6% at 1,000 or more**.
- Accrual: 46% enrolled within two years, 40% took two to five years, 15% took six to eight years.
- Primary endpoint type: continuous 45%, binary 31%, ordinal 12%, **time-to-event 12%**.
- Methods used: estimation 28%, hypothesis testing 22%, prediction 12%, regression 9%, hierarchical modeling 8%, model selection 7%, sensitivity analysis 4%, decision-theoretic 3%, Bayesian network 2%.
- Priors: **informative in 45%, noninformative in 24%, and 31% did not provide enough information to tell.**
- **87% specified no interim analysis at all.** Only 7% had one, 3% had two, and 4% had three to seven.
- Where the Bayesian framework is used most: dose finding, efficacy monitoring, toxicity monitoring, diagnosis and decision making, pharmacokinetics and pharmacodynamics.
- Conceptual points the paper makes that are worth carrying: the predictive probability factors in uncertainty about θ whereas conditional power treats θ as fixed; frequentist group sequential properties are directly affected by the number and timing of interim analyses whereas Bayesian monitoring is not; three distinct Bayesian postures exist (empirical Bayes deriving the prior from the data, reference Bayes using an objective prior, proper Bayes using informative priors and reporting posteriors without an explicit utility function).
- Warning the paper raises about reference priors: two models with similar proportional likelihoods can carry different reference priors and therefore produce different conclusions.

**Decision rule**

- Cite this when arguing that Bayesian design is established rather than exotic in oncology, and cite the 30% figure specifically.
- Cite the 31% figure when arguing that reporting standards for priors are inadequate. Nearly a third of published Bayesian trials do not say what prior they used.
- Cite the 87% figure when arguing that the continuous-monitoring advantage of the Bayesian framework is largely unused in practice, which means it is available as a design differentiator.

**Failure modes**

- The survey ends in 2012 and the field has moved. Treat the proportions as a historical baseline, not a current description.
- The 121 retained articles reflect the search strategy's exclusions, notably 479 methodology papers, so the sample is trials rather than methods.
- Counting a trial as "Bayesian" covers designs, analyses, and reanalyses, which are different things; the paper separates them (Bayesian design and analysis 25.6%, frequentist design with Bayesian analysis 59.5%, Bayesian reanalysis 14.9%), and the second category dominates.

**Mitigations**

- Where a current figure is needed, update the search rather than quoting 2012 percentages as present-day facts.
- When citing the 45%/24%/31% prior breakdown, note that the majority category is informative priors, which is the opposite of what critics usually assume.

**What it kills in review**

- A reviewer's assertion that Bayesian trial design is unusual in oncology.
- A protocol that adopts a Bayesian analysis but keeps a fixed sample size and no interim look, thereby paying the framework's costs and taking none of its benefits.

---

## Bayesian adaptive design, mapped

**Citation stub:** ²²⁶ Giovagnoli A | Int J Environ Res Public Health | 2021;18(2):530 | doi:10.3390/ijerph18020530 | PMID 33435249

**One-line claim:** Bayesian adaptive designs divide into utility-based, probability-only, and predictive approaches, applied to four distinct kinds of adaptation, and the label "Bayesian" is sometimes attached to designs that use neither prior nor posterior.

**Core mechanics**

- Four types of adaptation, worth keeping separate in any protocol: adaptive allocation rule (changing the randomization proportion), adaptive sampling rule (changing the sample size), adaptive stopping rule, and adaptive decision rule.
- Three methodological approaches to Bayesian adaptation: utility-based (a decision-theoretic loss or gain function), probability-only (functions of the posterior probability of superiority without a utility), and predictive (functions of the predictive probability of the eventual trial outcome).
- In the binary case, using posterior probabilities directly corresponds to the simplistic utility of 1 for success and 0 for failure. Making that identity explicit exposes what a "probability-only" design implicitly values.
- Thompson's 1933 rule, quoted, is the origin of Bayesian adaptive randomization and remains in use: if P is the posterior probability that one treatment is better, allocate a fraction f(P) to it, with 0 ≤ f(P) ≤ 1. When f(P) = P this is **randomized probability matching**, which the author judges ethical from the patient's viewpoint but indifferent to inference.
- Classical antecedents: Play-the-Winner and Randomized Play-the-Winner; Efron's biased coin; the ERADE family; the Bayesian doubly-adaptive biased coin design using posterior probabilities of p_A > p_B and p_B > p_A.
- Jennison and Turnbull showed that for some models response-adaptive randomization can be incorporated into a general family of group sequential tests **without affecting the error probabilities**, which is the technical answer to the usual objection.
- Sequential stopping: Thall and Simon in 1994 developed continuous monitoring until a high posterior probability is reached that a drug is promising or not promising, or a maximum sample size is hit. Lee and Liu give continuous monitoring by predictive probability under a beta-binomial model with a fixed maximum sample size, recursively computing the predictive probability of eventually rejecting no efficacy.
- Phase III context: multicenter studies of 300 to 3,000 or more patients against the current standard.
- The author's own caution: some designs described as Bayesian, such as the Bayesian biased coin design of Atkinson and Biswas, make no use of priors or posteriors at all.
- The response-adaptive randomization controversy is flagged as live and, at the time of writing, not specifically directed at Bayesian methods.

**Decision rule**

- Name which of the four adaptations the protocol uses. A protocol saying only "adaptive Bayesian design" has not specified anything.
- State the approach: utility-based, probability-only, or predictive. If probability-only, state the implicit utility.
- Where response-adaptive randomization is proposed, cite Jennison and Turnbull for the error-rate argument and address the ethical controversy explicitly rather than assuming it settled.
- Prefer predictive probability over conditional power for interim futility, and say why: conditional power fixes θ, predictive probability integrates over it.

**Failure modes**

- Calling a design Bayesian because it is adaptive.
- Randomized probability matching adopted for its ethical appeal without acknowledging that it degrades the inference the trial exists to produce.
- Treating the review as a technical manual. It is explicitly "a bird's eye view... for statistically not so sophisticated readers" and points to further reading rather than supplying derivations.

**Mitigations**

- Pair this map with the operating-characteristics requirements in `adaptive-bayesian-trials.md`; the two are complementary, and neither substitutes for simulation.
- For allocation targets, go to the primary sources the review names (Hu and Rosenberger; Rosenberger and Lachin; Sverdlov) rather than to the review.

---

## Bayesian phase II designs that also control frequentist error

**Citation stub:** ²²⁷ Wang YG, Leung DH, Li M, Tan SB | Stat Methods Med Res | 2005;14(5):445-456 | doi:10.1191/0962280205sm410oa | PMID 16248347

**One-line claim:** A Bayesian version of Simon's two-stage design can be constructed to control conventional type I and type II error rates as well as two posterior-probability error rates, and existing Bayesian phase II designs that do not attempt this leave some of those error rates badly inflated.

**Core mechanics**

- The setting is the phase II single-arm question: is the response rate θ high enough above a standard θ₀ to warrant further study, against a target θ_u.
- Two families of error rate are distinguished. The conventional pair, here (γ₁, γ₂), are frequentist. The Bayesian pair are posterior probabilities: ε₁ = P(θ < θ_u | accept), the probability that an accepted treatment is in fact non-promising, and ε₂ = P(θ ≥ θ_u | reject), the probability that a rejected treatment was in fact promising. Lee and Zelen argue the conditional pair (ε₁, ε₂) is the more relevant, because it conditions on the decision actually made.
- Prior: a conjugate beta(a₀, b₀) on the response rate, with the vague specification a₀ = 1 + m(π₀) and b₀ = 2 − m(π₀), where m(π₀) is the prior mode, set to (θ₀ + θ_u)/2. The posterior is beta, so the stopping probabilities are incomplete beta functions.
- **Exact error rates for two existing Tan and Machin designs, computed rather than simulated: (ε₁, ε₂, γ₁, γ₂) = (0.014, 0.317, 0.027, 0.188) and (0.017, 0.244, 0.036, 0.130).** In both, ε₁ and γ₁ are small and adequately controlled while ε₂ and γ₂ are far too large. A design that rejects a promising treatment 24% to 32% of the time is not controlling anything that matters in phase II.
- The authors' point about those designs is fair rather than hostile: Tan and Machin did not set out to control these error rates; they controlled the posterior tail probability of θ instead. The consequence is nonetheless that the error rates are what they are.
- Extending Simon's two-stage design to three stages yields about a 10% efficiency gain.
- Illustrated on a nasopharyngeal carcinoma trial.

**Decision rule**

- For any single-arm phase II design, compute all four error rates and report them, not only the one the design was built to control.
- Report ε₂ specifically. The probability that a rejected agent was in fact promising is the number that determines how many active drugs the program discards.
- Use exact computation from the conjugate beta form where the model allows it; simulation is unnecessary here and less precise.

**Failure modes**

- Adopting a published Bayesian phase II design on the strength of its posterior-probability threshold without computing its frequentist operating characteristics.
- Reporting only the type I error analogue.
- Treating a vague beta prior as neutral; the specification a₀ = 1 + m(π₀), b₀ = 2 − m(π₀) still centers the prior at the midpoint of θ₀ and θ_u, which is a substantive choice.

**Mitigations**

- Tabulate (ε₁, ε₂, γ₁, γ₂) across a range of prior modes, as the paper does, and present the table in the protocol.
- Where ε₂ is unacceptable, move to three stages for the efficiency gain, or raise the maximum sample size.

**What it kills in review**

- A phase II protocol quoting a posterior probability threshold with no error rates.
- A claim that a Bayesian design "does not need" type I error control. It may not need it philosophically, but a regulator will ask, and the quantity is computable.

---

## Informed Bayesian survival analysis

**Citation stub:** ²²⁸ Bartoš F, Aust F, Haaf JM | BMC Med Res Methodol | 2022;22(1):238 | doi:10.1186/s12874-022-01676-9 | PMID 36088281

**One-line claim:** Model-averaging across parametric survival families, with historical data entering through the prior and evidence monitored by Bayes factor, reached a decision in about half the time of the frequentist counterpart at matched power, and would have stopped a colon cancer trial 10.3 months earlier.

**Core mechanics**

- Three claimed benefits, each with a stated safeguard: seamless incorporation of external knowledge (safeguard: meta-analytic predictive priors that carry between-study heterogeneity and adjust for dissimilarity); continuous evidence monitoring (safeguard: Bayes factors, not posterior distributions, which the paper notes cannot be continuously monitored despite frequent claims otherwise); and uncertainty about the data-generating process handled by averaging over five parametric families rather than selecting one.
- Model averaging is done properly, on marginal likelihoods, not the "pseudo" model averaging based on information criteria found in parts of the empirical Bayes literature. This matters because only the marginal-likelihood version can incorporate prior information and test informed hypotheses.
- Because both models carry the same priors on the shape and scale parameters α_d and γ_d, the Bayes factor depends only on the prior for β, the treatment effect. That isolates the prior that has to be defended.
- The inclusion Bayes factor for the treatment effect pools all five families assuming an effect against all five assuming none.
- **Worked reanalysis.** A randomized colon cancer trial of adding cetuximab to FOLFOX6 in resected stage III disease: 2,968 patients attending, experimental arm n = 1,251, control arm n = 1,247. Historical information from k = 3 data sets on disease-free survival, combined n = 2,860.
- Result: **BF₀₁ = 62.5**, strong evidence for the absence of a positive treatment effect.
- Sequential behavior against calibrated boundaries: the lower boundary calibrated for a 10% false-negative rate (BF₀₁ = 4.4) was crossed at 3 months from trial start; the strong-evidence boundary (BF₀₁ = 10) at 6 months. **The Bayesian sequential analysis would have terminated the trial 10.3 months earlier than the standard frequentist analysis.**
- Calibration of decision criteria is reported explicitly: symmetric boundaries at BF₁₀ = 10 and BF₀₁ = 10 for strong evidence, with fixed-n criteria calibrated to BF₀₁ = 2.72 and sequential to BF₀₁ = 4.4 to match frequentist error properties.
- Simulation study across fixed-n designs at N = 50, 200, and 1,000 and a sequential design. Findings: in sequential designs the Bayesian framework reached a decision in on average almost half the time at the same power and an appropriate false-positive rate. **Under model misspecification it produced a higher false-negative rate than the frequentist counterparts, and a higher proportion of undecided trials.** In fixed-n designs it showed slightly higher power, slightly elevated error rates, and lower bias and root mean squared error in small samples. No noticeable difference in survival predictions.
- Implemented in the R package RoBSA.

**Decision rule**

- Where historical survival data exist, this is the design that uses them without discarding the randomized evidence.
- Monitor with Bayes factors, never with posterior distributions; the paper is explicit that the latter is not valid continuous monitoring.
- Calibrate the stopping boundaries to a stated false-negative rate and report the calibration, as here (4.4 for 10%).
- Report the proportion of undecided trials in the design simulation. A design that stops early often also stops undecided often.

**Failure modes**

- Model misspecification is the identified weak point: the higher false-negative rate and the undecided trials both arise there. A survival model averaged over the wrong five families is still wrong.
- Historical data that differ systematically from the current trial population will bias the borrowing; this is the same hazard quantified in entry 219.
- Treating "reached a decision in half the time" as a general claim rather than a simulation result under specific assumptions.

**Mitigations**

- Use meta-analytic predictive priors rather than raw historical pooling, so heterogeneity discounts the borrowed information.
- Report posterior model probabilities across the five parametric families. If one family dominates, the averaging bought nothing and the misspecification risk is concentrated.
- Pre-specify the maximum duration so undecided trials terminate rather than run indefinitely.

**Expert-witness note.** The colon cancer reanalysis is directly usable as a demonstration that a trial reported as negative can carry quantifiable strong evidence of absence (BF₀₁ = 62.5) rather than mere failure to reject, and that the evidence was available 10.3 months before the trial stopped. Both halves matter in a standard-of-care argument.

---

## Bayesian model-averaged meta-analysis in JASP

**Citation stub:** ²²⁹ Berkhout SW, Haaf JM, Gronau QF, Heck DW, Wagenmakers EJ | Behav Res Methods | 2024;56(3):1260-1282 | doi:10.3758/s13428-023-02093-6 | PMID 37099263

**One-line claim:** Model-averaged meta-analysis removes the fixed-versus-random-effects decision, which conventional practice makes on an underpowered heterogeneity test, and replaces it with two inclusion Bayes factors reported side by side.

**Core mechanics**

- The fixed-versus-random choice is normally made with heterogeneity statistics that have low power and are, on the authors' citation of Stijnen, White and Schmid, not recommended as a basis for the decision. Model averaging does not make the decision at all.
- BF_rf is the Bayes factor for the random-effects model over the fixed-effects model. BF_rf = 6 means the data are six times more likely under random effects; BF_rf = 1/6 ≈ 0.17 means six times more likely under fixed effects; BF_rf ≈ 1 means inconclusive.
- Two inclusion Bayes factors are reported. The one for effect size pools fixed-H₁ and random-H₁ against fixed-H₀ and random-H₀. The one for heterogeneity pools the two random-effects models against the two fixed-effects models.
- Prior on the overall effect in JASP: Cauchy with location 0 and scale 0.707, with a directional version truncated for one-sided hypotheses.
- Running example on language development in children. Reported directional Bayes factors across the analyses include BF₊₀ = 89.57 (strong), BF₊₀ = 9.37, and BF₊₀ = 33.14, with the model-averaged effect size reported alongside.
- The credible-interval contrast is stated plainly and is worth reusing verbatim in teaching: a 95% credible interval means there is a posterior probability of 95% that the parameter falls in it; a 95% confidence interval means that across infinitely many repeated samples, 95% of such intervals would include the parameter.
- Results presented as posterior medians with 95% highest density intervals for every effect-size estimate, alongside the Bayes factors and the P values.

**Decision rule**

- Report both inclusion Bayes factors. Reporting the effect without the heterogeneity evidence hides whether pooling was warranted.
- Do not select fixed or random effects on a heterogeneity test. Average.
- Where the meta-analysis is medical, replace the psychology default Cauchy(0, 0.707) with the empirical priors of entry 217 for the relevant subdiscipline and outcome measure.

**Failure modes**

- Carrying the psychology default prior into a clinical meta-analysis without adjustment.
- Reporting BF_rf near 1 as evidence for the fixed-effect model.
- Presenting the model-averaged estimate without the conditional estimates, so the reader cannot see what the averaging did.

**Mitigations**

- Report conditional and model-averaged estimates together.
- Run the analysis under the field-general and subdiscipline empirical priors and report the range.

---

## A nonparametric Bayesian basket trial design

**Citation stub:** ²³⁰ Xu Y, Müller P, Tsimberidou AM, Berry D | Biom J | 2019;61(5):1160-1174 | doi:10.1002/bimj.201700162 | PMID 29808479

**One-line claim:** A basket trial can allocate patients adaptively and identify the benefiting subpopulation in one decision-theoretic framework, using a nonparametric Bayesian survival regression over a random covariate-dependent partition of patients and a utility function that encodes a minimum clinically meaningful difference in log hazard.

**Core mechanics**

- Setting: IMPACT II. Patients with metastatic cancer of any tumor type and up to three prior therapies undergo biopsy and molecular profiling. Subpopulation-specific effects are assessed at the conclusion, six months after 400 patients accrue.
- A subpopulation is a set of mutation-tumor pairs, written for example as {(BRAF, Lung), (PIK3CA, Breast)}. Two special reports exist: A₀, no subpopulations and no overall treatment effect, and A₁, an overall effect but no subpopulations.
- The utility function is where the clinical judgment enters: u(A, θ) assigns u₀ for correctly reporting A₀ under H₀, u₁ for correctly reporting A₁ under H₁, and otherwise sums over the reported pairs a term log[HR(a, θ)] − β weighted by f_α(a), a function penalizing small subgroups. **β is a fixed threshold of minimum clinically meaningful difference in log hazard.** The tuning parameters are (u₀, u₁, α, β).
- Calibration of the design's operating characteristics runs through the utility constants: u₀ is fixed to achieve the desired type I error rate, defined as the fraction of repeat simulations under a simulation truth in H₀ that fail to report A₀; u₁ correspondingly for the true positive rate.
- **The design does not require prior point masses**, that is, positive prior probability on H₀ or H₁, which distinguishes it from Bayes factor formulations.
- Adaptive allocation uses the posterior probability of superiority for each patient's covariate profile.
- Simulation behavior. In a scenario where (BRAF, Lung) has a favorable treatment effect, 68% of such patients were allocated to targeted therapy; for (PIK3CA, BRCA) and (BRAF, Lung) the figures were 70% and 60%. For patients with a PTEN mutation, where no benefit existed, **only 51% were assigned to targeted therapy**, which is the design behaving correctly: near-even allocation where there is nothing to exploit.
- Comparators named in the paper's own framing: ISPY-2, which uses biomarker indicators and a MammaPrint risk score to define 14 subpopulations and graduates or drops them; Simon's optimal two-stage design; hierarchical models across subpopulations.

**Decision rule**

- Where a basket trial's purpose is subpopulation identification rather than an overall effect, specify the utility function first. The tuning constants, not a P value, are what set the operating characteristics.
- Set β from the clinical literature as a minimum meaningful log hazard difference and state it in the protocol.
- Calibrate u₀ and u₁ by simulation under H₀ and H₁ truths and report both rates.
- Penalize small subgroups explicitly through f_α(a) rather than by post hoc judgment.

**Failure modes**

- Reporting a subpopulation without the penalty function, which invites the same subgroup-fishing the design was built to control.
- Treating the nonparametric partition as assumption-free. The random partition model carries its own structure.
- Adaptive allocation reduces the information available about the arms it allocates away from, which is the standard response-adaptive randomization cost and applies here.

**Mitigations**

- Report the allocation proportions from the design simulations, as the paper does; the PTEN 51% figure is the evidence that the rule is not chasing noise.
- Report subpopulation-finding accuracy over repeat simulations, not only the point report from the observed trial.
- Pre-specify the maximum number of reportable subpopulations.

---

## Compact entries

These were written from the abstract and first pages. Every quantity is `[abstract-level, verify against full text before citing]`.

**Bayesian inference for psychology, Part II: example applications with JASP.**²³¹ Wagenmakers EJ, Love J, Marsman M, et al, *Psychon Bull Rev* 2018;25(1):58-76, doi:10.3758/s13423-017-1323-7, PMID 28685272. The applied companion to entry 201. Covers the t test, ANOVA, correlation, regression, and contingency tables, built on Morey and Rouder's BayesFactor R package. Worked example gives BF₁₀ = 6.33 with a corresponding posterior probability; the paper notes explicitly that the BayesFactor default r = 0.707 differs from Jeffreys's r = 1, and shows the consequence of using 0.707 instead of a preregistered 1. Directional tests use a folded Cauchy, H₊: δ ∼ Cauchy₊(0, 1).

**Default "Gunel and Dickey" Bayes factors for contingency tables.**²³² Jamil T, Ly A, Morey RD, Love J, Marsman M, Wagenmakers EJ, *Behav Res Methods* 2017;49(2):638-652, doi:10.3758/s13428-016-0739-8, PMID 27325166. Bayes factors for independence in R × C tables under four sampling models (Poisson, joint multinomial, independent multinomial, hypergeometric), following Gunel and Dickey 1974. The sampling model matters and is usually unstated in applied work. Implemented in BayesFactor and JASP. This is the test underlying the NEJM reanalysis in entry 205.

**Bayesian tests of two proportions.**²³³ Hoffmann T, Hofman A, Wagenmakers EJ, *Methodology* 2022;18(4):239-277, doi:10.5964/meth.9263. Two Bayesian A/B tests that monitor uncertainty about a difference in proportions as data accumulate. The recommendation is to assign a **dependent** prior to the two proportions by placing the prior on the log odds ratio rather than treating the rates as independent. Tutorial with R and JASP. Relevant to any two-arm binary-endpoint trial.

**How to quantify the evidence for the absence of a correlation.**²³⁴ Wagenmakers EJ, Verhagen J, Ly A, *Behav Res Methods* 2016;48(2):413-426, doi:10.3758/s13428-015-0593-0, PMID 26148822. A suite of Bayes factor tests for presence against absence of a correlation, applied to nine replication studies with over 3,000 participants that failed to replicate a published effect. Shows how the prior on the correlation coefficient can be adjusted to produce a two-sided test, a one-sided test, a sensitivity analysis, and a replication test, all answering complementary questions from the same data.

**Bayesian inference for correlations in the presence of measurement error.**²³⁵ Matzke D, Ly A, Selker R, Weeda WD, Scheibehenne B, Lee MD, Wagenmakers EJ, *Collabra Psychol* 2017;3(1):25, doi:10.1525/collabra.78. A hierarchical model, following Behseta and colleagues, that recovers the underlying correlation when observations are error-contaminated or parameter estimates are uncertain. The Pearson coefficient severely underestimates the true association in both cases. This is the Bayesian counterpart to regression dilution, and connects to `regression-robustness.md`.

**Analytic posterior and Bayes factor for Pearson partial correlations.**²³⁶ Kucharský Š, Wagenmakers EJ, van den Bergh D, Ly A. Analytic expressions for the Bayes factor and marginal posterior of a partial correlation, requiring only the sample size, the number of controlling variables, and the sample partial correlation. Under multivariate normality the partial correlation coincides with the conditional correlation, so this tests conditional independence, which is the quantity Gaussian graphical models are built from. **Preprint; publication status not verified.**

**Bayesian rank-based hypothesis testing.**²³⁷ van Doorn J, Ly A, Marsman M, Wagenmakers EJ, *J Appl Stat* 2020, doi:10.1080/02664763.2019.1709053. Rank-order problems have no explicit likelihood. The solution is a latent normal representation with data augmentation: observed ranks are treated as arising from latent normal scores, which converts an ordinal problem into a parametric one. Covers the rank sum test, the signed rank test, and Spearman's ρ. The latent normal choice is made for computational convenience and is an assumption, not a derivation. Implemented in JASP as the Bayesian Mann-Whitney and Wilcoxon tests, used as the robustness check in entry 200.

**A Bayesian analysis for the Mann-Whitney statistic.**²³⁸ Chechile RA, *Commun Stat Theory Methods* 2019, doi:10.1080/03610926.2018.1549247. An alternative route to the same territory as entry 237, targeting a parameter X defined as the integrated proportion of the experimental population exceeding the control population. The likelihood P(U | X) is approximated for small and large samples by Monte Carlo, and is free of distributional assumptions about the underlying variates. The parameter has a direct clinical reading as a probability of superiority, which the rank sum test statistic does not.

**Default Bayes factors for ANOVA designs.**²³⁹ Rouder JN, Morey RD, Speckman PL, Province JM, *J Math Psychol* 2012;56(5):356-374, doi:10.1016/j.jmp.2012.08.001. Multivariate generalizations of the Cauchy prior on standardized effects, invariant to linear transformation of the measurement units, with sampling algorithms. Covers fixed, random, and mixed effects including random interactions, for within-subject, between-subject, and mixed designs, and extends to regression with continuous covariates.

**Savage-Dickey density ratio.**²⁴⁰ Wagenmakers EJ, Lodewyckx T, Kuriyal H, Grasman R, *Cogn Psychol* 2010;60(3):158-189, doi:10.1016/j.cogpsych.2009.12.001, PMID 20064637. For nested models under plausible restrictions on the parameter priors, the Bayes factor equals the ratio of posterior to prior density evaluated at the null value. This converts a hard integration problem into reading two heights off one plot, and is the representation used throughout entry 208.

**A tutorial on bridge sampling.**²⁴¹ Gronau QF, Sarafoglou A, Matzke D, Ly A, Boehm U, Marsman M, Leslie DS, Forster JJ, Wagenmakers EJ, Steingroever H. arXiv:1703.05984. The marginal likelihood is usually analytically intractable. Bridge sampling is presented as reliable and relatively straightforward, introduced on the beta-binomial model and then applied to the Expectancy Valence reinforcement-learning model. Use when a model is complex enough that no closed-form Bayes factor exists. **The supplied PDF is an arXiv preprint; the published version appeared in *J Math Psychol* and page numbers must be checked before citing.**

**Using MCMC chain outputs to estimate Bayes factors.**²⁴² Morey RD, Rouder JN, Pratte MS, Speckman PL, *J Math Psychol* 2011;55(5):368-378, doi:10.1016/j.jmp.2011.06.004. Computes Bayes factors from output a modeler already has, rather than requiring a separate integration. Complementary to entry 241 and lower in effort where an MCMC fit exists.

**JASP.**²⁴³ Love J, Selker R, Marsman M, et al, *J Stat Softw* 2019;88(2), doi:10.18637/jss.v088.i02. Free open-source package with a graphical interface covering t tests, ANOVA, linear regression, and contingency tables in both frequentist and Bayesian forms. Two design claims matter for reproducibility: results update immediately as options change, and analyses can be peer reviewed without a syntax file, so an annotated `.jasp` file is itself the audit trail. Analyses are implemented in R.

**Learning statistics with jamovi, chapter 16.**²⁴⁴ Navarro DJ, Foxcroft DR. Cambridge: Open Book Publishers; 2025. doi:10.11647/OBP.0333. CC BY-SA licensed. The Bayesian chapter of the jamovi textbook, at introductory level. Relevant because jamovi and JASP share the underlying R engine but differ in interface, and this is the citable teaching source for the jamovi path.

**Bayesian solutions to seizure counting.**²⁴⁵ Cook B, Cook M, *Epilepsia Open* 2019;4(2):235-236, doi:10.1002/epi4.12328, PMID 31168489. Commentary, two pages. Two related problems in epilepsy management are separated: the apparent unpredictability of events, and the difficulty of capturing them accurately through patient diaries. Implanted and ambulatory monitoring consistently show seizures are unrecognized and unreported, with focal impaired-awareness and sleep-related events particularly prone to under-reporting, compounded by diary fatigue. Long-term memory in the event series, inter-seizure interval structure, and circadian and ultradian rhythms have supported forecasting. The Bayesian framing treats reported seizure frequency as a noisy observation of a latent rate rather than as the rate itself, which is what justifies not escalating medication on an apparent fluctuation. **The nearest thing in this corpus to a directly neurological application, and the natural citation when arguing that a clinical count endpoint needs a measurement model.**

**Bayesian model-averaged logistic regression for intensive-care prognosis.**²⁴⁶ Dybowski R. medRxiv 2020.06.08.20124412. Logistic regression for ICU prognostic models ignores uncertainty in both model selection and coefficients; model averaging addresses this in principle. The honest result is negative: on this data set maximum likelihood was as effective as the Bayesian approach and model averaging did not improve performance. Data characteristics reported: of 11 × 327 cells, 75 (2%) were empty, giving 67 (20%) incomplete rows. Useful as a counterweight to the claim that model averaging always helps. **medRxiv preprint, NOT peer reviewed, and the posting explicitly states it should not be used to guide clinical practice.**

**Bayesian model selection for informative hypotheses.**²⁴⁷ van de Schoot R, Mulder J, Hoijtink H, van Aken MAG, Dubas JS, de Castro BO, Meeus W, Romeijn JW, *Eur J Dev Psychol* 2011;8(6):713-729, doi:10.1080/17405629.2011.621799. How to evaluate hypotheses stated as order constraints (μ₁ > μ₂ > μ₃) rather than as null and alternative. Relevant wherever a clinical theory predicts an ordering across dose levels or disease stages, which the conventional omnibus test cannot express.

**Application of implicit knowledge: deterministic or probabilistic?**²⁴⁸ Dienes Z, Kurz A, Bernhaupt R, Perner J. Contrasts a high-threshold model against a probability-matching model of how learned knowledge is applied, fitting one-parameter versions of both to three artificial grammar learning experiments; neither accounted for all features of the data. Included here as a worked example of Bayesian model comparison between substantive theories rather than against a null, which is the use case entry 203 argues for. **Publication venue not verified.**
