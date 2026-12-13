# Breslow & Day Volume II: the design and analysis of cohort studies

**Source.** Breslow NE, Day NE. *Statistical Methods in Cancer Research. Volume II: The Design and Analysis of Cohort Studies*. IARC Scientific Publications No. 82. Lyon: International Agency for Research on Cancer; 1987.⁴⁰⁴ PMID 3329634, verified against PubMed 9 August 2026. The reference volume for person-years methods, SMR inference, Poisson regression, nested case-control sampling, and dose-time-response modeling in occupational and radiation epidemiology.

**Provenance and OCR warning.** Read 9 August 2026 from a scanned PDF with a corrupt mathematical text layer in many displayed equations; every number quoted below was legible in running prose or in an intact table row, and formulas are reproduced only where legible or standard and independently checkable. Verify any formula against the page image before filing. Read in full: chapter 1 sections 1.5-1.6, chapter 2 sections 2.2-2.4, chapter 3 entire, chapter 4 sections 4.1-4.4 and 4.9-4.10, chapter 5 sections 5.1-5.4, chapter 6 entire, chapter 7 entire. Skimmed or skipped: chapter 1 sections 1.1-1.4 (role and implementation narrative), section 2.1 (person-years bookkeeping tables), the Montana worked-example sections 4.5-4.8 and 5.5-5.6, and all appendices (study descriptions, national rate tables, data listings).

**Era caveats, read before citing.** The volume is 1987. Its Mantel-Haenszel rate-ratio variance (Breslow 1984) and the flagged case-control counterpart (Robins et al. 1986) are stated correctly, but nothing here covers g-methods for the healthy worker survivor problem (see `quantitative-bias-analysis.md`), modern overdispersion machinery beyond the Pocock and Breslow suggestions, or Pohar Perme-type net survival. GLIM code is obsolete; the models are not. The multistage material predates the two-stage clonal expansion literature's maturity and should be quoted as the Armitage-Doll framework, not as settled biology.

## 1. Person-years allocation: the dose-response fallacy and its correction

**Claim.** Each increment of follow-up time belongs to the exposure category to which a death at that moment would be assigned; classifying person-years by exposure attained at end of follow-up fabricates or destroys dose-response trends.⁴⁰⁴

**Mechanics.** Fixed (wrong) allocation puts early, lightly exposed person-years into the final heavy-exposure category: heavy-category rates are diluted, light-category rates inflated. Worked reversal (vinyl chloride, Duck et al.): all-causes SMR 110 for under 15 years' employment against 61 for 15+, quoted as reassuring, became 94 against 104 after dynamic reallocation, and a digestive-cancer trend (SMR 77 to 202) emerged. The same error hid an asbestos respiratory trend (Mancuso and El-Attar; Enterline). Clayton's algorithm gives exact cell time: for each cell take the latest of the entry boundaries and the earliest of the exit boundaries and count the difference if positive, repeated per subject per cell; an annual-midpoint approximation suffices for grouped work.

**Lagging.** Employment-status changes are health-driven, so mortality spikes after job change or retirement; lag cumulative-exposure classification by about two years so that deaths just after a category change are counted in the pre-change category. This is a crude patch for healthy worker survivor bias; the g-method treatment is cross-linked in `quantitative-bias-analysis.md`.

**What it kills in review.** Any occupational table whose person-years were classified by final cumulative exposure; the Duck reversal is the standing counterexample, and the question "were person-years allocated dynamically, and was exposure lagged?" belongs in every review of an employment cohort.

## 2. The healthy worker effect and its relatives

**Claim.** Cohorts assembled from the employed, the responding, or the attending are selected for health, and the deficit is structured: smaller for cancer than for other causes, smaller for incidence than mortality, waning with time since entry, and therefore confounded with time since first exposure.⁴⁰⁴

**Mechanics.** UK census work shows the unemployed carry high mortality (Fox and Goldblatt). Non-response analogue: in the New York breast-screening trial, attenders had half the overall mortality of non-attenders despite higher breast-cancer risk; in the British doctors study early mortality of responders ran well below all doctors. Consequences: external SMRs are deflated overall, so a null external comparison is weak evidence of safety; internal comparisons between exposure groups largely escape the entry-selection component but not the survivor component (people leave work because they are sick), which needs lagging or g-methods.

**What it kills in review.** An all-causes SMR below 100 offered as evidence of a safe workplace; and a between-worker null defended without lagging when exposure accumulates with employment.

## 3. CMF against SMR: bias, variance, and when neither should be used

**Claim.** The comparative mortality figure (directly standardized) is unbiased for a common rate ratio but unstable; the SMR is minimum-variance under proportionality but SMRs for two cohorts are not mutually comparable unless both cohorts' rates are proportional to the standard.⁴⁰⁴

**Core numbers.**
- Instability of the CMF: in the Mosteller-Tukey toy table one death in the 85+ stratum (1 person-year) moves the CMF from 1.24 to 0.78 while the SMR moves only 0.91 to 0.87. British occupational data: a single death would have moved the trainee-craftsmen CMF from 1 to 35.
- Non-comparability of SMRs: the Kilpatrick table gives two cohorts with age-specific SMR ratios of 75% and 67% whose pooled SMR ratio is 118%, a sign reversal produced purely by opposite age distributions weighting the expected deaths. The arithmetic is exactly that of confounding after indirect standardization.
- Silcock's three conditions for CMF and SMR to disagree materially: non-negligible age-distribution differences, age-varying rate ratios, and correlation between the two. Absent all three, the measures nearly coincide, which is the usual case.
- SE(log SMR) = 1/sqrt(D), the reason the SMR wins in small samples.
- When age-specific ratios genuinely vary, no summary is licensed; model the variation instead (sections 7-9).

**Cross-link.** The SIR non-comparability entry and the standard-population manipulation entries in `descriptive-epidemiology.md` cover the registry-facing versions of the same defects; this module adds the variance side and the exact inference below.

**What it kills in review.** A ratio of two externally standardized SMRs quoted between subgroups with different age structures and age-varying ratios (the 75/67-to-118 reversal is the rebuttal); and a CMF from a small subcohort with heavy weights on nearly empty strata.

## 4. Exact Poisson inference for the SMR

**Claim.** Treat the observed deaths D as Poisson with mean equal to the expected count; test and interval by exact Poisson tails or Byar's approximation, and do not trust the plain chi-square or SE(log SMR) limits when D is modest.⁴⁰⁴

**Mechanics.** Byar's deviate (a cube-root construction on D or D+1 against the expectation) is nearly exact even for small D; the square-root transform (sqrt(D) normal with SD 1/2) is adequate once D exceeds about 10; the continuity-corrected chi-square misstates small-sample tails. Worked example, Montana bladder cancer, D = 15 against E = 8.33: SMR 1.80; exact 95% interval 1.01-2.97 (tabled Poisson multipliers 0.560 and 1.649); Byar nearly identical; square-root 1.00-2.98; chi-square-based 1.11-2.97 with a seriously wrong lower limit, and SE(log SMR) limits 1.09-2.99 equally wrong. The exact test gives P = 0.048 where the uncorrected chi-square claims P = 0.021.

**Negative-study arithmetic.** A cohort with 50 expected events and an observed SMR of exactly 1.0 cannot exclude a 30% excess; the checklist for a defensible negative study adds: compare studied doses to the exposure of interest, confirm follow-up long enough for latency (examine the 10+ year window separately), ask whether the cohort is a specially low-risk group, and check consistency with other studies (Wald and Doll).⁴⁰⁴

**What it kills in review.** "Not significant" verdicts and confidence limits computed from SE(log SMR) at small D; and a negative occupational report that never states what excess it had power to see.

## 5. Comparing SMRs across exposure levels: conditional binomial, heterogeneity, trend, and the metameter

**Claim.** Under proportionality, the ratio of two exposure groups' observed deaths, conditional on their total, is binomial with odds ψE₂*/E₁*; exact and approximate inference for the SMR ratio, the K-group heterogeneity statistic, and the Poisson trend statistic all follow, and they are formally identical to the case-control 2 × K machinery of Volume I.⁴⁰⁴

**Mechanics worth carrying.**
- Two groups, worked: O = 5 against 14, E = 7.3 against 5.5; SMR ratio 3.72, exact 95% interval 1.26-13.2, continuity-corrected test P = 0.01.
- K groups: adjusted expected values scale the E* to sum to observed deaths; heterogeneity chi-square on K−1 df; the single-df Poisson trend statistic (Armitage; Tarone) carries the dose-response question. Montana arsenic, pre-1925 subcohort: SMRs 237, 577, 472 across the first three duration categories with the top category at 3.22 times baseline, heterogeneity 33.7, trend 30.5.
- Exposure-effect against dose-response: the trend statistic can be driven entirely by the exposed-against-unexposed jump. Restricting the Montana trend to the three exposed categories gives chi-square 1.67 (P = 0.19) pre-1925 and 0.60 post-1925: no gradient above one year of exposure, a materially different causal statement. Run both.
- The intercept is estimated, not assumed: do not force the regression of SMR on dose through 1 at zero dose (background differences, healthy worker deficits, measurement error, and wrong dose-response form all displace it; Gilbert; Thomas and McNeill).
- The metameter changes the answer: Portsmouth shipyard hematologic malignancies gave one-sided P = 0.07 on a log-dose scale, 0.14 linear, 0.03 with a threshold at 1 rad, and the threshold that maximizes significance was chosen where it maximizes the exposed-unexposed contrast; the excess vanished with complete death ascertainment. Pre-specify the metameter; treat post-hoc thresholds as the P-hacking they are (cross-link `research-integrity.md`).
- Extra-Poisson variation: when SMRs are computed over many calendar intervals, year-to-year variation can exceed Poisson; run both the Poisson-weighted and unweighted regressions of log SMR on log dose and compare (uranium miners: weighted residual mean square 6.68/6, so no extra-Poisson variation; F = 57.4 for the trend).

**What it kills in review.** A "significant dose-response trend" that is only an exposed-unexposed step; a threshold metameter chosen after inspection; and a claimed trend never checked against extra-Poisson noise.

## 6. Internal standardization: cheap, slightly conservative, and honestly bounded

**Claim.** Expected deaths computed from the pooled cohort's stratum rates give tests and O/E relative risks that are conservative approximations to the full multinomial-variance analysis, and the conservatism grows with confounding between stratum and exposure.⁴⁰⁴

**Mechanics.** Montana: internal O/E relative risks 1.0, 2.46, 1.94, 3.09 against Mantel-Haenszel 1.0, 2.49, 2.00, 3.14; approximate heterogeneity and trend statistics 31.7 and 28.3 against full-variance 31.9 and 28.5, negligible difference because confounding is slight. Constructed strong-confounding counterexample: the O/E relative risk collapses to 1.48 against a true within-stratum ratio of 2.0, and the approximate chi-square falls to non-significance while the full-variance test remains significant. The classic Doll nickel analysis is the model application: with simultaneous internal standardization for year of employment and calendar period, age at first employment showed a trend for nasal sinus cancer (trend chi-square 5.2, P = 0.03: observed/expected rising from 0.37 under age 20 to 1.69 at 35+) while calendar period showed none, isolating which time axis carries the risk.

**Proportional mortality.** A proportional mortality analysis is a case-control study with deaths from other causes as controls: analyze it with the case-control machinery, excluding control causes known to be exposure-related; indirect standardization applied to proportional data is biased unless the disease is a small fraction of deaths (Montana worked contrast: proportional MH 2.62 against cohort 3.14 for the top category). The PMR approximately equals the cause-specific SMR divided by the all-causes SMR, so a healthy worker deficit in all-causes mortality inflates every PMR (foundry workers: all-causes SMR 55, cancer PMRs about 160 against SMRs about 90). Blot's mesothelioma example, where smoking appeared protective, is the standing warning.⁴⁰⁴

**What it kills in review.** A null internal comparison in a strongly confounded table defended with the conservative approximate statistic; and PMR excesses in a cohort with a large all-causes deficit read as absolute excess risk.

## 7. The preferred grouped-data machinery: Poisson likelihood, Mantel-Haenszel rate ratio, and its robust variance

**Claim.** Treat cell deaths as independent Poisson counts with person-years fixed; cohort analysis then maps term for term onto the case-control stratified analysis of Volume I, with two simplifications: no hypergeometric variances, and no sparse-data bias, because conditional and unconditional maximum likelihood coincide under the Poisson model.⁴⁰⁴

**Mechanics worth carrying.**
- The Poisson assumption is justified from censored-exponential likelihood identity, and holds when deaths are a small fraction of each cell's cohort; the log and cube-root parametrizations have the most nearly normal likelihoods, and Wald statistics are untrustworthy for parametrizations (like the additive relative risk) whose likelihoods are skewed. Use likelihood-ratio or score tests there.
- Summary test for exposed against unexposed across strata: standardized deviate on the exposed death count with binomial variances D_j n_j1 n_j2 / N_j², continuity corrected.
- Mantel-Haenszel rate ratio: sum(d_j2 n_j1 / N_j) / sum(d_j1 n_j2 / N_j), with the robust log-scale variance of Breslow (1984); worked Montana 15+-years arsenic contrast: MH 3.138 with log-scale SE 0.2239 against MLE 3.083 with SE 0.2238, near-full efficiency. The case-control analogue variance is Robins, Breslow and Greenland (1986).
- One-step correction from MH toward the MLE when fitted totals disagree by more than about 1%.
- Heterogeneity and trend of the rate ratio across strata by observed-against-fitted chi-squares; British doctors coronary data: MH 1.43, heterogeneity chi-square 11.1 on 4 df, trend 10.0 on 1 df, the relative risk of smoking declining with age while the rate difference rises, the canonical scale-choice example.

**What it kills in review.** Sparse-strata objections imported from case-control practice into Poisson cohort analysis (the Neyman-Scott problem does not arise here); and rate-ratio comparisons run without any variance, or with the test-based variance where the estimate is far from 1.

## 8. Poisson regression: multiplicative models, external rates, and the SMR as a first iteration

**Claim.** The log-linear model for rates, log E(d) = log n + stratum effects + covariate effects, unifies the classical methods: its score tests are the classical tests, its fitted margins reproduce observed margins, and the internally standardized SMR is exactly the first cycle of its fitting algorithm.⁴⁰⁴

**Mechanics worth carrying.**
- Fitting alternates between stratum rates given rate ratios and rate ratios given stratum rates; cycle one yields SMRs computed against pooled internal rates. Iterating matters when age distributions and effects are both nonuniform: in the Iceland breast-cancer cohort analysis the fitted birth-cohort effects differ visibly from first-pass SMRs, and the pooled marginal age curve is distorted (flattened around menopause) by cohort effects that the model separates. Deviance 49.0 on 54 df for the two-factor model: age-by-cohort structure fits without interaction.
- Identifiability: multiplicative age and cohort parameters need a normalization; either fix a baseline category or scale so fitted totals match observed. (The full age-period-cohort non-identifiability apparatus is in `descriptive-epidemiology.md`.)
- Goodness of fit by deviance or Pearson chi-square against cells-minus-parameters df; adjusted residuals use hat-matrix diagonals whose total equals the parameter count; influence approximated by one-cell deletion formulas. Welsh nickel nasal-sinus example: age at first employment, year of first employment, and time since first employment all strongly significant (deviance drops 37.4, 25.3, 12.6 on 3, 3, 4 df), relative risks rising to 30.8 for age at first employment 35+ and 16.7 for 50+ years since first employment, no interactions needed; one aberrant cell (4 observed against 1.30 expected) read as chance.
- External standard rates enter as a multiplicative offset: rate = θ × standard rate × exp(xβ), giving modeled SMRs; θ fitted for the Welsh cohort was 1.087, so national rates described background well there.

**What it kills in review.** Cross-sectional marginal age curves read as the age-incidence relation when birth-cohort effects are strong; SMR-by-covariate tables treated as final estimates where iteration would shift them; and residual and influence work skipped in a fitted rate model.

## 9. Additive against multiplicative rate models, the power family, and the excess mortality ratio

**Claim.** Embed both scales in the power family (rate to the power p linear in predictors; p = 1 additive, p → 0 multiplicative) and let fit decide; when both fit, they still project materially different lifetime risks, so the choice must be argued, not defaulted.⁴⁰⁴

**Core numbers.**
- British doctors coronary data: additive deviance 7.4, multiplicative 12.1, best power p = 0.55 with deviance 2.1 on 4 df; the age-by-smoking interaction coefficient is +0.73 on the additive scale and −0.31 on the multiplicative, sign-flipping with scale, and vanishes at p = 0.55.
- Additive relative risk model RR = 1 + xβ: skewed likelihood, range-restricted parameters, unstable estimates; British doctors lung data give t = 13.5 for smoking under the multiplicative model and t = 2.2 under the additive relative risk model for the same evidence, because the Wald construction fails there. Use deviance tests, or reparametrize.
- British doctors lung dose-response: adding a quadratic dose term significantly improves the additive relative risk fit (printed P = 0.02; the printed chi-square components are internally inconsistent in the held scan, verify against the page image), the Doll-Peto reading that smoking affects both an early and a late stage; exponential-in-dose fits badly; the power relative-risk model fits best of the one-parameter forms; and pure additive excess-risk models (excess rate linear in dose) fail outright: smoking acts multiplicatively on age-specific rates.
- Welsh nickel lung cancer, SMR model against excess mortality ratio model (rate = θ × standard + exp(α + xβ), Brown and Chu): both fit, but the SMR falls steeply with time since first employment while the excess rate rises to a plateau near 40 years; projected lifetime lung-cancer probability for a light-smoking worker profile 0.27 multiplicative against 0.58 additive. Model choice is the risk assessment.

**What it kills in review.** A lifetime-risk projection quoted without stating the relative-against-excess model choice and its sensitivity; Wald t statistics inside additive relative risk models; and scale-dependent interaction claims presented as biology.

## 10. Continuous time: time scales, time-dependent exposure coding, and nonparametric rates

**Claim.** In proportional-hazards work the basic time variable absorbs whatever it is given: choose it so the effects of interest stay in the covariates, code exposures as functions of time, and never code a later exposure as present before it began.⁴⁰⁴

**Core numbers and rules.**
- The fixed-covariate fallacy: benign-breast-disease cohort, estrogen and breast cancer. Correct age-dependent exposure coding: relative risk 1.80, logrank P = 0.02; "ever-user" fixed coding: 0.70, echoing the crude 2 × 2 table's 0.72. The same data support opposite conclusions on coding alone, because exposure and incidence both rose with calendar time. Immortal-time bias is this error's cousin (definitional entry in `epidemiology-definitions.md`).
- Cumulative dose conceals timing: 10 cigarettes/day from age 20 and 20/day from age 40 are both 20 pack-years at 60, but under rate proportional to (dose rate) × (duration)^4.5 the first carries 11.3 times the risk. Enter intensity and duration separately before ever collapsing to a cumulative index; explore lagged and weighted cumulative variables as sensitivity analyses, not defaults.
- Choice of t: age is the usual nonparametric axis with calendar period by stratification; but a cumulative exposure highly correlated with the chosen time scale is partly absorbed into the baseline hazard and its coefficient attenuated. State the time scale and why.
- Nonparametric side: Nelson-Aalen cumulative hazard with Greenwood-type variance; kernel-smoothed hazards (Epanechnikov kernel, bandwidth by inspection between noise and oversmoothing); baseline cumulative hazard under the Cox model by the Breslow estimator; the cumulative SMR estimated the same way with the standard rate as an offset, giving a continuous-time picture of how the SMR evolves. Proportionality checks: covariate-by-log-time interaction terms, split-time analyses, and parallelism of stratified log cumulative hazards.
- Grouped Poisson and continuous Cox analyses are the same likelihood at different granularity; grouped analysis nearly forces the goodness-of-fit examination that continuous analysis lets one skip, so with a continuous fit the checking steps must be added deliberately.

**What it kills in review.** Ever/never exposure coding in a cohort where exposure begins during follow-up; pack-years as the only smoking variable in a latency argument; and a hazard ratio from an unexamined time scale carrying a causal-timing conclusion.

## 11. Sampling within a cohort: risk sets, nested case-control efficiency, and absolute rates from samples

**Claim.** Sampling a few controls per case from each risk set preserves nearly all information near the null (efficiency M/(M+1)), but the four-controls-suffice rule fails as the relative risk grows, and absolute rates are recoverable from the sample only when the risk-set sizes are known.⁴⁰⁴

**Mechanics.** Risk sets formed by integral age and calendar stratum; the partial likelihood contribution is identical to a matched case-control set, so the entire Volume I conditional machinery applies. Montana: mean risk-set size 322, so full partial likelihood means about 30 000 subject-appearances for 142 cases, the computing case for sampling. Controls may be resampled and may later become cases; the overlapping reduced risk sets still yield a valid partial likelihood (Oakes), and excluding future cases from control eligibility is the biased choice, not the safe one. Efficiency: at relative risk near 1, 1 control gives 50%, 4 give 80%; with rising true relative risk and rare exposure the loss from few controls becomes substantial (Whittemore-McMillan and Breslow curves), so studies expecting large effects need markedly more than four. Absolute and relative rate functions are estimable from the sample by inverse-mean corrections (Taylor or jackknife), workable at about 20 controls per set, unreliable at 5 without pooling neighboring sets. Design extras from chapter 7: confounder adjustment rarely inflates required size more than about 10% unless confounder associations reach an odds ratio near 10 (Smith and Day); matching buys little unless the confounder-disease association exceeds about 5; and a study sized to detect an interaction of given magnitude needs at least four times, usually far more than four times, the size needed for a main effect of the same magnitude.

**What it kills in review.** "Only four controls per case" objections at near-null effects, and the mirror-image design error of four controls per case in a study built to quantify a tenfold risk; also interaction claims from studies sized for main effects.

## 12. Dose, time, and the Armitage-Doll multistage reading of cohort curves

**Claim.** Background epithelial-cancer incidence rising as roughly the fourth-to-fifth power of time licenses a small vocabulary of checkable signatures: early-stage agents track time since first exposure and ignore age at exposure; late-stage (penultimate-transition) agents give relative risks that plateau during exposure, fall after it stops, and excess absolute rates that rise with age at exposure.⁴⁰⁴

**The worked signatures.**
- Mesothelioma and asbestos: rate proportional to (time since first exposure)^3.2, age at first exposure irrelevant, curves for different starting ages superposing; the early-stage pattern, with the coefficient b absorbing intensity and fiber type across five cohorts.
- Lung cancer and smoking: rate proportional to (cigarettes/day + 6)² × (duration)^4.5; excess absolute rate in ex-smokers freezes near the quit-level rather than falling; age at starting has no effect given duration; both an early and a late stage affected. Dose-response upward-curved in the restricted stable-smoking doctors, near-linear in noisier cohorts, the measurement-error flattening at work.
- Lung cancer and asbestos: excess relative risk linear in duration, roughly constant in time since first exposure and age at first exposure, the late-stage pattern; the late fall in SMR after 40 years is confounded by differential attrition of smokers and by fiber-era changes.
- Leukemia and radiation: a wave, peaking about 5 years after brief exposure and subsiding by about 10-15; no excess of chronic lymphocytic leukemia; dose-response linear in the atomic-bomb cohorts but flat at very high therapeutic doses because cell killing competes with transformation, modeled by dose × exp(−β dose²) terms; extrapolating the bomb-survivor line to the cervical-radiotherapy doses overpredicts the observed leukemias by an order of magnitude. Bone tumors after long-half-life radium-226 persist for decades; after 3.6-day radium-224 they form the same wave as leukemia: define time since exposure by tissue dose, not calendar contact.
- Radiation and breast cancer: linear dose-response, no fractionation effect, excess relative risk constant over 40 years of follow-up but strongly higher for younger age at exposure; the American-Japanese comparison contradicts both constant-relative and constant-absolute transport between populations, so neither is a safe extrapolation rule.
- Joint action: same-stage agents add, different-stage agents multiply, mixtures fall between; uranium miners' radon and smoking fit linear-in-each, multiplicative-in-both relative risk on cumulative (10-year-lagged) doses, while the atomic-bomb radiation-smoking joint effect looks additive or less. Metameter choice interacts with the modeling scale: total cigarettes ever smoked linearizes the miners' relative-risk analysis while cigarettes/day suits the doctors' absolute-rate analysis, the arithmetic bridge being background rates rising as the fourth power of duration.
- Benzidine and bladder cancer: 15 of 28 continuously exposed men; a Nelson cumulative-risk plot against duration (50% by 15 years) says everything a rate model would, the minimal-data exemplar.

**Cautions.** These are interpretive templates, not parameter estimates; individual transition-rate fits are unidentifiable in epidemiologic data, retrospective exposure indices can be circular (the Welsh index was built from the same data), and the volume's own conclusion stands: expect observation to violate simple models, and use them to explain major contrasts, not to fit details.⁴⁰⁴

**What it kills in review.** Latency arguments that ignore which time variable the agent tracks (a but-for opinion dating causation from an exposure 3 years before a solid tumor collides with the multistage arithmetic); linear no-threshold extrapolations across dose regimes where cell killing bends the curve; and transport of a relative risk between populations asserted as if constant-RR were a law.

## 13. Power and size for cohort designs

**Claim.** Power against an external standard is exact Poisson arithmetic on the expected count; internal comparison roughly doubles the required expected deaths and quadruples the cohort; and the follow-up window, not the calendar total, is the effective sample.⁴⁰⁴

**Core numbers.** E = 20 expected deaths detects (5% one-sided, 80% power) a relative risk of 1.67; 50% power reaches 1.43; the closed form E = (Zα + Z1−β)²/{4(sqrt(R) − 1)²} reproduces the exact tables. Trend designs beat dichotomized designs: in the worked four-group comparison the trend test is considerably more powerful than pooling into high against low halves, and marginally more powerful than comparing extreme groups only. Restrict power calculations to the window where excess is biologically possible: in the cervical-cancer second-primary cohorts, 70-90% of person-years fell in the first 10 years of follow-up, before radiogenic solid tumors appear, so whole-period calculations flattered the design. For case-control arms, the tabulated sizes by exposure prevalence, relative risk, and control ratio stand, with the arcsine closed form as the quick approximation.

**What it kills in review.** Power claims computed over follow-up that latency makes uninformative; and "adequately powered" statements for interactions using main-effect arithmetic (see section 11).

## Cross-examination lines this module supplies

- **"The SMR shows no trend with duration of employment."** Ask how person-years were allocated; the Duck reversal (110/61 becoming 94/104) is the exhibit that fixed allocation manufactures exactly this null.⁴⁰⁴
- **"The cohort's mortality is below the general population's, so the exposure is safe."** Healthy worker selection produces that deficit by construction; the deficit is smallest for cancer, and the comparison that matters is internal and lagged.⁴⁰⁴
- **"Subgroup A's SMR exceeds subgroup B's, so A's exposure is worse."** SMR ratios are not mutually comparable under different age structures; the 75/67-against-118 reversal is the one-table rebuttal, and the cure is the conditional binomial or the model.⁴⁰⁴
- **"The trend was significant."** On which metameter, chosen when? The Portsmouth example (P = 0.07, 0.14, or 0.03 by metameter, threshold placed at the value that maximizes the contrast) and the exposed-only retest (Montana: trend vanishes above one year) are the two questions that dissolve most trend claims.⁴⁰⁴
- **"The study was negative."** With 50 expected events an SMR of 1.0 cannot exclude a 30% excess; demand the confidence interval, the latency-restricted window, and the dose comparison before accepting absence of evidence as evidence of absence (pair with the Bayes-factor decomposition in `bayes-factors-and-evidence.md`).⁴⁰⁴
- **"Lifetime risk is X."** Under which of the relative-risk or excess-risk models, which fit equally well in the Welsh data yet projected 0.27 against 0.58? A projection without that sensitivity analysis is a choice dressed as a finding.⁴⁰⁴
- **"Exposure to the agent N years ago caused this cancer."** Check the agent's signature: time since first exposure for early-stage agents, plateau-and-fall relative risk for late-stage agents, the leukemia wave for radiation; an attribution inconsistent with the dose-time pattern of every cohort on record needs extraordinary support.⁴⁰⁴
