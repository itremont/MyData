# Breslow & Day Volume I: the analysis of case-control studies

**Source.** Breslow NE, Day NE. *Statistical Methods in Cancer Research. Volume I: The Analysis of Case-Control Studies*. IARC Scientific Publications No. 32. Lyon: International Agency for Research on Cancer; 1980.⁴⁰³ PMID 7216345, verified against PubMed 9 August 2026. This is the canonical monograph for classical case-control analysis; the Mantel-Haenszel apparatus, the stratified odds-ratio machinery, and conditional logistic regression are all stated here in their reference form.

**Provenance and OCR warning.** Read 9 August 2026 from a scanned PDF whose mathematical text layer is corrupt in many displayed equations; numbers quoted below were legible in running prose or in intact table rows, and formulas are reproduced only where the text was legible or the formula is standard and independently checkable. Verify any formula against the page image before it enters a manuscript, protocol, or report. Read in full: chapter 2 sections 2.4-2.9, chapter 3 sections 3.4-3.8, chapter 4 entire, chapter 5 entire, chapter 6 sections 6.1-6.5 and 6.10-6.12, chapter 7 sections 7.1-7.2 and 7.5-7.6. Skimmed or skipped: chapter 1 (narrative role of case-control studies), sections 2.1-2.3 (rates; superseded here by the Volume II module and `descriptive-epidemiology.md`), sections 3.1-3.3 (bias and causality narrative; covered by `epidemiology-definitions.md` and `quantitative-bias-analysis.md`), the worked-example sections 6.6-6.9, applications 7.3-7.4, and all appendices.

**Era caveats, read before citing.** The volume is 1980. Its statement that the Mantel-Haenszel estimator's "only major drawback is the lack of a robust variance estimate" was repaired in 1986 by Robins, Breslow and Greenland; use that variance, not the test-based or logit substitutes recommended here. Computing advice (GLIM, Fortran appendices) is obsolete; the estimators and tests are not. Nothing here covers propensity scores, g-methods, multiple imputation, or quantitative bias analysis as now practiced; cross-link to `survival-and-causal-inference.md` and `quantitative-bias-analysis.md` for those.

## 1. The odds ratio is the estimand a case-control study can reach, and the conditions are checkable

**Claim.** The exposure odds ratio from a case-control sample equals the disease odds ratio in the population (Cornfield's 1951 identity), and the disease odds ratio approximates the incidence-rate ratio when the disease is rare over the sampling interval.⁴⁰³

**Mechanics.** Worked arithmetic: with rates 0.02 and 0.01 per year over a three-year study, risks are P1 = 1 − exp(−0.06) = 0.05824 and P0 = 1 − exp(−0.03) = 0.02956, giving an odds ratio of 2.03 against a true rate ratio of exactly 2. The identity of exposure and disease odds ratios holds exactly and needs no rarity assumption; only the final step from odds ratio to rate ratio does.

**The sampling-fraction condition.** Sampling fractions for cases and for controls must not depend on exposure. In the worked example, sampling 10% of exposed controls but 5% of unexposed controls turns a true odds ratio of 2 into a computed 1.02. This is the arithmetic of selection bias in its simplest form; the general selection-probability correction lives in `quantitative-bias-analysis.md`.

**The rarity assumption is removable.** Partition the study period into short intervals and stratify on time: within intervals short enough, risks and rates coincide and the odds-ratio approximation error vanishes. The limiting form, intervals shrinking to instants, is incidence-density sampling: each case is compared with subjects disease-free at the moment of diagnosis, and the data must then be analyzed as matched. A control sampled early who later becomes a case is correctly entered as both; excluding either record biases the result.⁴⁰³

**What it kills in review.** "Odds ratios exaggerate relative risk" as a blanket objection: with incident cases and density-sampled or short-interval controls the odds ratio estimates the rate ratio without a rare-disease assumption. Also the reverse error: quoting an odds ratio from prevalent cases of a common condition as a rate ratio.

## 2. Additive against multiplicative effects, and interactions that a change of scale removes

**Claim.** Whether a data set shows "interaction" depends on the scale of measurement; only crossing or sign-reversing response patterns are essential interactions that no monotone rescaling removes.⁴⁰³

**Mechanics.** The excess-risk model adds a constant to stratum background rates; the relative-risk model multiplies them, and the multiplicative model is exactly an additive model in log rates. Parallel response curves on one scale become non-parallel on another; Breslow and Day's Figure 2.6 taxonomy distinguishes removable interaction (non-parallel but non-crossing, curable by log or root transform) from essential interaction (curves cross, or an effect changes sign across strata).

**Why cancer work defaults to ratios, on evidence rather than habit.** Iceland breast cancer, two birth cohorts: age-specific rate ratios 1.66 to 1.81 across a 50-year age span while the rate differences triple. Stomach cancer in three countries: log-log age-incidence lines parallel with slope about 5, so between-country ratios are age-constant. Ankylosing spondylitis irradiation: relative risk about 4.8 for leukemia and 1.5 for heavily irradiated sites, nearly constant in age at exposure, while absolute excess rises steeply with age. The counterexample is stated with equal care: for ischemic heart disease and smoking the relative risk falls markedly with age, and a ratio summary is the wrong compression there.⁴⁰³

**Decision rule.** Choose the scale on which the effect is nearest constant, then report the effect on that scale plus enough raw stratum-specific numbers for the reader to recompute the other. A single summary number is licensed by demonstrated constancy, never by convention.

**What it kills in review.** A "significant interaction" claim used qualitatively when the interaction is removable by scale change; and a pooled relative risk quoted where the stratum ratios visibly trend.

## 3. Joint effects of two exposures: what multiplicative and additive independence each predict

**Claim.** If the relative risk for factor A is the same at every level of factor B, the joint relative risk is the product r_AB = r_A × r_B; if the factors add on the rate scale, the joint relative risk is r_A + r_B − 1. The data can distinguish these.⁴⁰³

**Mechanics.** Oral cancer against alcohol and tobacco (Rothman and Keller): the 4 × 4 grid of age-adjusted relative risks, baseline 1.0 to a joint 15.6, is fitted well by the product of marginal effects (alcohol 1.0/1.8/2.9/4.2, tobacco 1.0/1.4/2.4/4.2). Asbestos and smoking (Hammond, Selikoff and Seidman): observed/expected lung-cancer ratios 4.40 in nonsmokers and 5.74 in smokers, so the asbestos multiplier is about the same in both and the joint effect is near-multiplicative. Counterexamples where an additive fit was better: bladder cancer with occupation and smoking (Cole), endometrial cancer with estrogens and obesity (Mack).

**Consequence for attributable fractions.** Under multiplicative joint action, attributable risks for the two factors can sum past 100%; in the worked asbestos-smoking construction the smoking attributable risk is 70.6%, asbestos 59.4%, and joint elimination 88.8%. Single-agent attribution percentages in a multifactorial disease are arithmetic conventions, not partitions of the cases.⁴⁰³

**What it kills in review.** "The attributable fractions sum to more than 100%, therefore someone's estimate is wrong": under joint causation they should. And a synergy claim tested only against an additive null when the biology and the data support a multiplicative baseline (cross-link: the threshold arithmetic for which null to test is in `epidemiology-definitions.md` under Rothman's component-cause model, and the Bayesian machinery for interaction estimation in `bayesian-tests-and-models.md`).

## 4. Attributable risk, the confounding risk ratio, and Cornfield's condition

**Claim.** The attributable-risk family and Cornfield's confounding bound are two faces of one decomposition of a crude rate ratio into an adjusted ratio times a confounding factor.⁴⁰³

**Mechanics.** Attributable risk among the exposed is (r − 1)/r. Levin's population attributable risk weights by exposure prevalence; in the Rothman-Keller data 81% of controls smoked and the overall AR for smoking is 72%, invariant to how smoking categories are grouped so long as the unexposed baseline is unambiguous. For continuous exposures the baseline choice is arbitrary and the AR moves with it; the relative attributable risk (difference-in-AR construction) is far less sensitive, and in the Boston-Tokyo breast-cancer example stays at 0.093-0.094 while the ARs shift from 0.38 to 0.20 with the baseline redefinition. The confounding risk ratio w = crude ratio / adjusted ratio quantifies how much of an observed association a third factor explains, and Cornfield's 1959 condition follows: to explain away an observed ninefold association a confounder must carry a relative risk above 9 and a prevalence ratio between exposure groups above 9. Spurious associations are always weaker than the genuine associations that produce them, on the ratio scale.

**Failure modes.** Attributable-risk language slides into causal language; the volume itself warns that "explain" means statistical association absent intervention evidence. Population AR is often quoted with a baseline category chosen after the fact to maximize it.

**Mitigations and cross-links.** Report AR beside its baseline definition and prevalence source; use the modern quantitative-bias grid in `quantitative-bias-analysis.md` (Cornfield-type bounds, E-values with their assumptions) when the argument is adversarial. The exact statement and worked bounds for odds ratios are in `odds-ratios.md`.

## 5. Confounding: conditions, magnitude, residual confounding after grouping, and the significance-testing trap

**Claim.** Confounding requires association of the factor with exposure among controls and with disease within exposure levels; its magnitude is computable, is usually modest, and is not diagnosable by significance tests.⁴⁰³

**Core numbers.**
- Magnitude: the tabulated confounding risk ratios show that a confounder with relative risk 2 barely moves the crude ratio for any prevalence pattern; generating a spurious ratio above about 2 requires the confounder to be strongly associated with both disease and exposure (relative risks of order 5-10 with large prevalence contrasts). "Biases have to be strong to generate relative risks greater than twofold."
- Residual confounding after grouping a confounder: with the Doll-Peto smoking risk grid, full stratification carries a confounding risk ratio of 1.93; grouping into 0, 1-9, 10-19, 20-29, 30-40 leaves essentially none; grouping into 0, 1-19, 20-40 leaves at most 1.16; grouping nonsmokers with 1-4 cigarettes/day leaves substantial residual confounding. Keep a clean unexposed category. With several independent confounders the joint confounding risk ratio is the product of the individual ones (1.93² = 3.72), and so is the residual after coarsening (1.15² = 1.32): coarse stratification gets worse as confounders multiply.
- Joint confounding (Fisher and Patil): two factors can each leave the odds ratio at 2.2 when adjusted singly, yet joint stratification collapses it to null. Single-variable adjustment checks do not certify a variable set.
- The significance-testing trap (Dales and Ury): in the worked example the exposure-confounder association gives chi-square 1.63, not significant, yet stratification moves the exposure odds ratio from a "significant" 1.73 to exactly 1. Screening confounders by P value leaves real confounding in place. Criteria instead: adjust for factors known from prior evidence to cause disease (age and sex nearly always); never adjust for factors on the causal pathway from exposure; always adjust for anything matched or balanced in the design.
- Measurement error manufactures confounding: with a true exposure E carrying odds ratio 100 and no confounding, a 10%-misclassified surrogate E* shows a stratum odds ratio of 9 and a confounding risk ratio of 2.54 for a correlate C that has no effect of its own. Adjusting an error-prone exposure for a cleaner correlate of the same construct redistributes the effect, it does not reveal confounding.⁴⁰³

**What it kills in review.** "We tested each covariate's association with outcome and included the significant ones" as a confounder-selection method; "adjustment did not change the estimate, so no confounding" when the adjustment used a coarsened confounder; and an opposing expert's claim that some weak correlate explains a large relative risk, answered from the magnitude table and Cornfield's condition.

## 6. Overmatching, in its three distinct senses

**Claim.** Adjustment or matching harms in three distinguishable ways, only two of which bias the estimate.⁴⁰³

**Mechanics.** (1) Adjusting for a variable caused by the exposure, on the pathway to disease: chronic cough between smoking and lung cancer; uterine bleeding between estrogens and endometrial cancer. Stratifying on it destroys the real effect. (2) Adjusting one measure of a construct for another measure of the same construct (two socioeconomic indices, two dietary-fiber measures): neither confounds the other, and the partition is arbitrary. (3) Matching or stratifying on a correlate of exposure unrelated to disease: no bias, pure variance inflation, information thrown away. A balanced design bounds the damage from unadjusted analysis: with frequency matching the pooled odds ratio lies between 1 and the stratum odds ratio, so ignoring the stratification is conservative, never sign-reversing. And matching on a variable does not disturb its interaction with exposure: modification is still estimable for matching factors even though their main effects are not.

**Cross-link.** The modern graph criteria for the same three cases (mediator, proxy, instrument-like correlate) are in `pearl-causal-apparatus.md`; M-bias, where adjustment itself creates confounding, is in `epidemiology-definitions.md`. Breslow and Day's taxonomy predates the graphs but the verdicts agree.

## 7. Nondifferential exposure misclassification, with the volume's own numbers

**Claim.** Equal misclassification of exposure in cases and controls attenuates the odds ratio, and the attenuation is large at practical error rates.⁴⁰³

**Mechanics.** With true exposure prevalences 0.30 in cases and 0.10 in controls (true relative risk 3.9), 10% misclassification in each direction yields an observed relative risk of 2.4; 20% yields 1.7. Control misdiagnosis (early cases among controls) works the same direction. Consequence stated by the authors: for poorly measured exposures such as diet, demonstrating any effect is nearly all a study can do, and the estimated relative and attributable risks are serious understatements.

**Cautions.** "Toward the null" holds for two exposure levels and nondifferential error independent of other errors; the multi-level and differential cases can move either way, with the worked grid in `quantitative-bias-analysis.md` (triage item 28 of the SKILL file). Categorizing an error-prone continuous exposure can create differential misclassification (same module).

**What it kills in review.** A null case-control result on a noisy exposure offered as evidence of no effect, without a sensitivity calculation at plausible error rates; and, cutting the other way, an expert's claim that misclassification "must have" produced an observed positive association, which the attenuation direction contradicts under nondifferential error.

## 8. Exact and approximate inference for one 2 × 2 table

**Claim.** Condition on both margins and the distribution of the exposed-case count depends on the odds ratio alone (noncentral hypergeometric); every classical test, estimate, and interval for a 2 × 2 table follows from it, identically for cohort and case-control sampling.⁴⁰³

**Mechanics worth carrying.**
- The conditional maximum likelihood estimate solves "observed a equals conditional expectation of a" and differs from the cross-product ratio ad/bc in small samples (worked toy table: conditional MLE 0.707 against empirical 0.667). Fisher's exact test is the null case; two-sided P as twice the smaller tail, with the noted alternative of adding opposite-tail probabilities not exceeding the observed one.
- The half-unit continuity correction exists to make the normal approximation track the exact conditional tail, not to be "conservative" per se; Breslow and Day recommend it precisely because the exact conditional test is the reference. Rule of thumb: all four expected cells at least 5 for P values near 0.05, considerably more for smaller P.
- Interval hierarchy on the Ille-et-Vilaine 2 × 2 (esophageal cancer, alcohol 80+ g/day; empirical odds ratio 5.64, uncorrected chi-square 110.14): Cornfield limits 3.94-8.07 are the standard the others approximate; Woolf logit limits 4.00-7.95 run too narrow, especially in small samples (Gart and Thomas); Miettinen test-based limits 4.08-7.79 use a variance valid only at the null and narrow further as the estimate departs from 1 (Halperin), acceptably for a quick look, never for a filed number. The Mantel-Fleiss accuracy check: the fitted means at each limit, plus and minus two standard deviations, must stay inside the possible range of a.

**What it kills in review.** Wald/logit intervals presented as exact in sparse tables; test-based intervals in a report where the odds ratio is far from 1; and an "exact" claim for a mid-P or uncorrected chi-square procedure without saying which reference distribution was used.

## 9. The stratified 2 × 2 series: Mantel-Haenszel test and estimator, competitors, and the homogeneity problem

**Claim.** For a series of 2 × 2 tables under a common odds ratio, the Cochran-Mantel-Haenszel test (sum of observed exposed cases against summed conditional means and exact variances, half-corrected) and the Mantel-Haenszel estimator (sum of a_i d_i /N_i over sum of b_i c_i /N_i) are the working standard: consistent under sparse-data asymptotics, computable by hand, and close to maximum likelihood when the data are ample.⁴⁰³

**The estimator field, ranked by failure mode.**
- Woolf logit estimator (inverse-variance weighted log odds ratios): undefined with zero cells; the add-half fix is unacceptably biased when combining many sparse strata (Gart; McKinlay). Not for general use.
- Unconditional MLE: biased away from the null with many small strata (numbers in the Volume I chapter 7 entry below).
- Conditional MLE: correct but historically burdensome; now routine, and preferred when software permits.
- Mantel-Haenszel: unaffected by zero cells, consistent in both asymptotic regimes; its weights b_i c_i /N_i approximate inverse variances near odds ratio 1. Variance: use Robins-Breslow-Greenland (1986), which postdates the volume.
- Worked convergence, Ille-et-Vilaine six age strata: MH 5.158, conditional MLE 5.251, unconditional MLE 5.312, logit 5.02; summary chi-square 83.2 (x = 9.12); Mantel-Fleiss check passed with null mean 48.9 against range 0-167.
- Mantel-Fleiss criterion for trusting the summary chi-square: the summed null means must sit at least 5 inside both extremes of the possible range of the summed exposed-case count.

**Homogeneity.** The global test sums squared deviations of observed from fitted exposed cases over their variances (chi-square on strata minus 1 df); with the unconditional MLE the deviations sum to zero by construction; MH fitted values give nearly the same statistic (9.32 against 9.28 in the worked example, P = 0.10). Three traps: the statistic misbehaves exactly where the unconditional MLE does (many sparse strata); it has poor power; and it ignores stratum ordering, so a monotone trend in odds ratios across ordered strata needs the single-df trend statistic (regression of a_i minus its fitted mean on stratum scores), or the grouped H-strata version when heterogeneity is suspected between blocks of strata. Named invalid tests: adding per-table chi-squares and subtracting the summary chi-square (Zelen) is not chi-square distributed under homogeneity unless all odds ratios are 1.

**What it kills in review.** A pooled table where stratified analysis was required (the collapsibility direction is bounded only under balance, section 6); a homogeneity P value of 0.10 from a low-power global test quoted as proof of constancy; heterogeneity tested with the Zelen statistic; and any sparse-strata analysis resting on the unconditional MLE.

## 10. The 2 × K table: global test, trend test, and the inconsistency of pairwise summaries

**Claim.** For exposure at K ordered levels, the single-df trend statistic (Armitage; Mantel), the regression of exposed-case deviations on dose scores with hypergeometric variance and continuity correction for equally spaced scores, is the primary test; the (K−1)-df global statistic wastes the ordering.⁴⁰³

**Worked numbers, Ille-et-Vilaine alcohol at four levels.** Unadjusted relative risks 1.0, 3.57, 7.80, 27.23; global chi-square 158.8 on 3 df, trend 151.9 on 1 df: the trend carries the association. Age-adjusted: 1.0, 4.27, 8.02, 28.57 (MH), global 141.4, trend 134.0. Tobacco: adjusted trend 34.2 of global 39.3.

**Two structural warnings.**
- Inconsistency: with stratified data, the MH summary of level 3 against level 1 divided by that of level 2 against level 1 does not equal the direct MH summary of 3 against 2 (worked: 28.57/4.27 = 6.69 against a direct 8.71). Only a model (logistic) forces consistency; when staying with classical summaries, take as baseline the level with most information (minimum sum of reciprocal case and control counts).
- Sparse joint categories quietly drop data: tables with a zero margin contribute nothing, and the age-adjusted estimate for the highest alcohol-tobacco cell (240.63) rests on 3 of 6 strata while the crude ratio was 93.3. Report how many strata actually informed each contrast.
- The unconditional MLE inflates thin top categories: 37.82 against conditional 34.90 and MH 28.57 for alcohol 120+.

**What it kills in review.** A dose-response claim from eyeballing monotone point estimates without the trend statistic; a trend statistic computed on collapsed data after seeing the pattern; and ratio-of-summary-odds-ratios arithmetic presented as if internally consistent.

## 11. Matched data: the conditional binomial core, McNemar, 1:M efficiency, and multi-level extensions

**Claim.** Under individual matching every informative comparison lives inside the matched set: for pairs, the discordant-pair count n10 given n10 + n01 is binomial with probability ψ/(1 + ψ), and everything (test, estimate, exact interval) follows.⁴⁰³

**Mechanics worth carrying.**
- McNemar test: (|n10 − n01| − 1)² / (n10 + n01); exact binomial tails when either discordant count is under about 10. MLE and MH estimate coincide at n10/n01. Exact intervals via binomial tail inversion (F-distribution form). Los Angeles endometrial-cancer study, estrogen ever-use, 63 pairs: 29 discordant with case exposed against 3, relative risk 9.67, P = 5 × 10⁻⁶, exact 95% interval 3.0-49.6.
- 1:M matching: information is carried by sets discordant at each exposed-count level; conditional probability that the case is the exposed one is mψ/(mψ + M − m + 1). Relative efficiency of M controls per case against unlimited controls is M/(M+1) near the null: 1 control 50%, 4 controls 80%, beyond 5-10 controls rapidly diminishing returns (Ury). With all four controls the endometrial estrogen conditional MLE is 7.95 with corrected chi-square 29.57 (uncorrected 31.16); the four-control design tightened the interval to 3.5-18.1 from the pairs' 3.0-49.6.
- Variable numbers of controls per case: compute each component (MH numerator, denominator, observed, expected, variance) within each case:control ratio and add; never discard sets short of the design ratio (worked: 59 sets of mixed 1:3 and 1:4 matching give MLE 5.53, with null variance 11.82 entering the summary test).
- K exposure levels in matched pairs: off-diagonal cells n_kh given N_kh are binomial in ψ_k/ψ_h; consistency ψ_kh = ψ_k/ψ_h is a testable model constraint (worked: dose of conjugated estrogen, ψ estimates 4.59, 3.55, 8.33; consistency test on 3 df gives P = 0.93; global null test 16.96 on 3 df, P = 0.001; trend 14.43 on 1 df, P = 0.0001, carrying nearly all of it).
- The cost of classical adjustment for a non-matched confounder is brutal: restricting to sets homogeneous for hypertension kept 32 of 63 pairs and 8 of 18 discordant pairs. That, not principle, is why the conditional model exists.

**What it kills in review.** Matched pairs analyzed with an unmatched chi-square; a claim that matching "controls" a variable whose interaction with exposure was never examined (interactions with matching factors remain estimable); and designs piling up more than 5-10 controls per case for a near-null effect.

## 12. Unconditional logistic regression, and what a coefficient means

**Claim.** The linear logistic model reproduces every classical stratified test as a score test, extends them to continuous and joint exposures, and can be fitted to case-control data as if prospective: the sampling fractions are absorbed into the intercept and the slope coefficients keep their log-odds-ratio meaning (Anderson; Prentice and Pyke).⁴⁰³

**Mechanics worth carrying.**
- The absorbed-intercept result requires sampling independent of exposure given disease status; the intercepts are meaningless when the design stratified the sampling, and absolute risks are not recoverable without external information.
- Discriminant-function estimation of the coefficients (multivariate-normal assumption) is severely biased for non-normal covariates; maximum likelihood replaced it for cause.
- Score tests from the model reproduce the Mantel-Haenszel and trend statistics exactly (Day and Byar), and the score statistic's null distribution is the best-behaved of the three test families in small samples.
- Interaction coding: center components before multiplying. The worked Ille-et-Vilaine term ALC × AGEGRP inflated the ALC standard error from 0.0026 to 0.0097 through pure collinearity; subtracting the modal age group before multiplying restored it. Polynomial terms likewise: with LOG(TOB+1) and its square in one model the linear coefficient doubled and its standardized value fell from 9.33 to 3.05 while the fitted curve barely moved; interpret the plotted fit, not individual polynomial coefficients.
- Saturated against reduced models: in a saturated two-factor model the "main effect" is the effect at the other factor's baseline only; testing a main effect in the presence of its own interaction is a hypothesis of no interest (Nelder).
- Dose transforms: fit log(x + x0) with x0 fixed a priori (x0 = 1 by convention); jointly estimating x0 and the slope is nearly unidentified.
- Grouped-data goodness of fit: deviance and Pearson chi-square on cells minus parameters df, valid when fitted cell counts are mostly at least 5; with the Ille-et-Vilaine binary-alcohol fit, deviance 11.04 (printed P = 0.05) against Pearson 9.32 (printed P = 0.15; on 5 df the tail of 9.32 is nearer 0.10, the value the chapter 4 discussion of the same statistic gives), and the residual table located the strain in the two oldest age strata.
- Worked interaction study (Oxford Childhood Cancer Survey, obstetric X-rays, 120 age-by-year strata): constant model gives relative risk 1.67; adding a linear year-of-birth interaction improves the deviance by 7.3 (P = 0.007), a real decline in the radiation effect over calendar time; age terms add nothing, which is evidence against the hypothesis that radiogenic cancers have a peaked age distribution. Fifth-degree polynomial adjustment for the stratification variables reproduced the fully stratified estimates, an early demonstration that smooth confounder modeling can replace saturated stratification.

**What it kills in review.** Interpreting a main-effect coefficient and standard error inside a model that carries its interaction, uncentered; reading intercepts of a case-control logistic as baseline risks; and "we used discriminant analysis" for binary covariates.

## 13. Sparse-data bias of the unconditional model, and the conditional cure

**Claim.** Fitting unconditional logistic regression to matched or finely stratified data biases the odds ratio away from the null, and the matched-pair case is exact: the unconditional MLE converges to the square of the true odds ratio.⁴⁰³

**Mechanics.** With one nuisance intercept per matched pair, the fitted probabilities in discordant pairs are forced to 1/2-type solutions and the estimate becomes (n10/n01)², so a true relative risk of 2 is reported as 4. Beyond pairs (Pike, Hill and Smith): sets of 2 cases and 2 controls estimate a true 2 as about 2.51-2.53; even 10 cases and 10 controls per set leave about 4% inflation at ψ = 2 and about 15% at ψ = 10. Decision rule: individual matching in design demands the conditional likelihood in analysis; unconditional fitting demands strata large in both cases and controls. The conditional likelihood for 1:M sets is the relative-risk ratio form whose denominator sums over set members; for pairs it reduces to unconditional logistic on within-pair covariate differences with no intercept, a still-useful computational identity. For series of 2 × 2 tables the conditional likelihood is the product of noncentral hypergeometrics and is feasible when the exact full-permutation analysis is not; on the Oxford data it reproduced the polynomial-adjusted estimates (beta 0.5165 ± 0.0564) and revealed that the fully saturated unconditional fit had inflated them, exactly as the theory predicts.

**Ignoring the matching instead.** Pooling matched data biases toward the null (never away): the pooled estimate converges to a shrunk value unless exposure prevalence is constant across sets, and matched-pair analysis of randomly paired data loses little efficiency unless the odds ratio is extreme. Worked contrast: Singapore esophageal-cancer study, matched and unmatched coefficient sets nearly identical (poolability conditions nearly met); Iran Caspian-littoral study with strong geographic structure, social-class coefficient −1.125 ± 0.254 matched against −0.682 ± 0.179 unmatched, a 40% attenuation. Rule: account for the matching whenever the design used it; the variance cost of an unnecessary matched analysis is small, the bias of an unmatched analysis of matched data can be large, and it is always conservative in direction.

**What it kills in review.** Any conditional-logistic-free analysis of individually matched data (the ψ² result is the one-line rebuttal); and the opposite claim that ignoring matching invalidates a study, when the direction of that bias is provably conservative and the poolability conditions may hold.

## Cross-examination lines this module supplies

- **"The odds ratio overstates the relative risk."** With incident cases and density or short-interval sampling it estimates the rate ratio directly; the rare-disease objection applies to prevalent-case designs and to risks over long intervals, and the worked error at a true ratio of 2 over three years is 2.03 against 2.⁴⁰³
- **"Some confounder explains it."** The confounding risk ratio table plus Cornfield's condition: name the factor, produce both associations, and note that spurious ratios above 2 need confounder associations far stronger than are usually on offer.⁴⁰³
- **"They failed to adjust for X."** If X is on the causal pathway or a co-measure of the exposure construct, adjustment is overmatching and biases toward the null; if X was a matching factor, its main effect is unestimable by design but was controlled.⁴⁰³
- **"The subgroup odds ratios differ, so the study is internally inconsistent."** Pairwise classical summaries are algebraically inconsistent by construction; only a model forces consistency, and the homogeneity tests that would license the point have low power and known invalid variants.⁴⁰³
- **"Matched and unmatched analyses disagree, so the data are unreliable."** The direction of disagreement is predictable: unmatched analysis of matched data is conservative; unconditional analysis of matched data inflates, up to squaring for pairs. Which analysis was run decides which number to trust.⁴⁰³
- **"Misclassification could have created the association."** Under nondifferential error on a binary exposure it attenuates; 10% error turns 3.9 into 2.4. The objection needs a differential mechanism, which must be named and parameterized (then answered with `quantitative-bias-analysis.md`).⁴⁰³
