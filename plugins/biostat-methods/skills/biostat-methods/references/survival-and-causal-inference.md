# Time-to-event data and causal inference from observational data

Three columns that supply the arithmetic for the two questions clinical evidence turns on: when does the event happen, and would it have happened anyway. The first two build survival analysis from the censoring problem up to Cox regression, each with a fully specified simulation whose true parameters are known. The third takes the observational case, where treatment assignment is not random, and prices what propensity score matching recovers and what it cannot.

---

## Survival analysis — time-to-event data and censoring

**Citation stub:** Dey T, Lipsitz SR, Cooper Z, Trinh QD, Krzywinski M, Altman N | Nat Methods | 2022;19(8):906-908 | doi:10.1038/s41592-022-01563-7 | PMID 35927476

**One-line claim:** Time-to-event data are skewed and incompletely observed, so survival must be estimated non-parametrically by Kaplan-Meier with censored times carried as censored — mishandling them as observed events collapsed a true 90-day treatment difference to 5 days and turned P = 0.043 into P = 0.11.

**Core mechanics**

- The survival function is S(t) = P(T > t), where T is the time of death — the probability that the event happens after time t. It is displayed as a step function that drops at each event time. Survival analysis resembles logistic regression in modeling the effect of risk factors, but its temporal component adds two complications: time-to-event data are highly skewed (a few subjects survive far past the median), which precludes normality-based approaches, and the data are censored.
- The exponential distribution, f(t;λ) = λexp(–λt) with rate λ > 0 and t ≥ 0, is the simplest skewed choice and is memoryless: given survival to T, the probability of the event in the next interval of fixed length Δ is P(T < t < T + Δ | t > T) = 1 – exp(–λΔ), which does not depend on T. Useful for radioactive decay; wrong for biology. If human lifetimes were exponential, the probability of dying in the next Δ = 6 months would be identical for a 25-year-old and a 75-year-old.
- The Weibull distribution, f(t;k,λ) = (λk)(λt)^(k–1)exp(–(λt)^k), adds shape k > 0 to scale λ > 0. When k < 1 the probability of an event decreases as the starting time T increases; when k > 1 it increases. At k = 1 the scale becomes a rate and the Weibull reduces to the memoryless exponential.
- Right censoring: in a 3-year study tracking time from start of a blood pressure drug to heart attack, a subject who withdraws or dies at 2 years is censored at 2 years, and a subject event-free at study end is censored at 3 years. We do not know whether or when the event occurs, only that if it does, it is after a specific time point. Left censoring: in a study of time from HIV infection to AIDS onset, the infection date is unknown — only that it preceded the positive test. Interval censoring: if the earliest plausible infection date is known (when the subject began using shared needles), infection falls inside a bracketed window; likewise a cancer recurrence found at a checkup occurred between consecutive clinic visits.
- Kaplan-Meier worked by hand, 12-month study, 10 subjects, times t = 4, 5.2, 6.5+, 8, 9+, 9.5, 9.8, 10.5+, 11+, 12+ ('+' = right censored). S(0) = 1. The death at t = 4 gives S(4) = 9/10. The death at t = 5.2 gives S(5.2) = 8/10, readable as the conditional probability 8/9 of surviving past 5.2 given survival past 4, times the 9/10 probability of surviving past 4.
- The drop-out at t = 6.5 is not an event but reduces the number at risk to 7, and that reduction is paid at the next death: S(8) = (9/10)(8/9)(6/7) = 0.686, lower than the S(8) = 7/10 that would follow if nothing had happened at 6.5. A censored event increases the drop in S at the next observed event. Median survival for this dataset is 9.8 months; the median is preferred to the mean because of skew.
- Confidence intervals on the KM curve run horizontally (median or another percentile of time) or vertically (percentage survival at a fixed time). They are built by modeling survival variance at each time point with the binomial distribution, which applies because the KM curve is a product of conditional probabilities that are binomial proportions — the ratio of events to subjects at risk. Larger n shrinks the steps and moves both the curve and the estimated median toward the truth.
- Censoring is a missing-data problem. Treating drop-outs as observed events underestimates the true mean, since a censoring time is by definition less than the event time. Discarding censored subjects is also biased, because the observed datum for a subject — the minimum of censoring and survival time — depends on the survival time.
- Bias simulation. A 1-year study, 100 control and 100 treatment subjects, exponential survival with true median 180 days (control) and 270 days (treatment). Each subject draws a drop-out time uniformly from 3-12 months and is right censored there if it precedes their survival time. Drop-out is generated independently of prognosis, which is the condition under which KM is unbiased.
- Despite 42 censored controls and 52 censored treatment subjects, KM recovers the truth: median 179 days (95% CI 123-230) for control and 266 days (95% CI 165-323) for treatment. With no censoring at all, the median is just the middle event time.
- Percentage survival at a chosen t is the second quantity the KM curve yields — for some cancers t = 5 years is the conventional cutoff for "cured." Here the estimated 200-day survival is 54% (95% CI 46-68%) for treatment and 44% (95% CI 33-55%) for control. This metric still works when the curve never reaches 50% and median survival cannot be estimated. Extrapolating past the data by assuming a parametric distribution risks biased estimates if the assumption is wrong; KM is unbiased regardless of the true distribution but carries larger standard errors than a correct parametric fit.
- Mishandling the same data — censored times entered as observed events — gives median 134 days (95% CI 115-162) for control and 139 days (95% CI 132-166) for treatment, understating the true 90-day between-group difference as 5 days. The distortion is worst when subjects are censored before the median survival time; censoring entirely after the median barely moves the median but can badly move other percentiles such as the 75th. The generalized Gehan-Wilcoxon rank-sum test (a Mann-Whitney modification that compares a pair when neither time is censored, or when the one censored time is later than the other, uncensored one) finds P = 0.043 on the correctly censored data and P = 0.11 on the mishandled data. The log-rank test is the other standard comparison; Wilcoxon is more sensitive to early differences between curves, log-rank to later ones.

**Decision rule**

- Estimate the survival distribution and compare groups with Kaplan-Meier; use it as the default because it is unbiased whatever the true distribution.
- Report median survival, not mean, and pair it with survival at a clinically defined landmark time so the analysis survives a curve that never crosses 50%.
- Choose the comparison test by where the difference is expected: Gehan-Wilcoxon for early separation, log-rank for late separation.
- Fit a parametric distribution only when the extrapolation is worth the assumption, and state which distribution and shape parameter carry it.

**Failure modes**

- Censored times entered as observed events, or censored subjects deleted. Both bias the estimate; the first also destroys power, here losing a real difference (P = 0.043 to P = 0.11).
- Censoring concentrated before the median survival time — the regime in which mishandling does the most damage to the median.
- Parametric extrapolation beyond observed follow-up, which is biased whenever the assumed distribution is wrong.
- Small samples, where the KM curve steps coarsely and the estimated median sits far from the truth.
- Assuming exponential survival for a biological process, which forces the false claim that event risk is independent of elapsed time.

**Mitigations**

- Carry censored times as censored in the KM product; a censoring event lowers the number at risk and deepens the drop at the next observed event, which is exactly what preserves the estimate.
- Report the number and timing of censored observations by arm (here 42 and 52), so a reader can see whether censoring precedes the median.
- Prefer the non-parametric KM estimate and accept its larger standard errors; if extrapolating, name the distribution, report k and λ, and show the fit against the KM curve.
- Increase n: the steps shrink, the curve smooths, and the estimated medians converge on the truth.
- Use the Weibull with k estimated rather than fixed at 1 whenever hazard plausibly varies with time.

**What it kills in review**

- The manuscript or expert report whose median survival was computed after drop-outs and study-end observations were coded as deaths. In the simulation that error moved control median from 179 to 134 days and treatment from 266 to 139 days — an apparent 5-day treatment difference where the truth was 90 days.
- The "no significant difference between arms" conclusion drawn from a censoring-mishandled or complete-case analysis. The same data that yielded P = 0.043 handled correctly yielded P = 0.11 handled wrongly.
- The survival claim projected years beyond the last observed event on a fitted parametric tail, offered without the shape parameter, the distributional assumption, or a comparison to the unbiased KM curve.

---

## Regression modeling of time-to-event data with censoring

**Citation stub:** Dey T, Lipsitz SR, Cooper Z, Trinh QD, Krzywinski M, Altman N | Nat Methods | 2022;19(12):1513-1515 | doi:10.1038/s41592-022-01689-8 | PMID 36385649

**One-line claim:** Accelerated failure time regression and the Cox proportional hazards model separate the effects of treatment and a continuous covariate on censored survival data — recovering, in a simulation with known truth, a time ratio of 2.04 (95% CI 1.55-2.69) against a true 2 and a hazard ratio of 0.60 (95% CI 0.49-0.73) against a true 0.586.

**Core mechanics**

- The setup: n = 500 subjects, treatment doubles median survival (279 versus 139 days), and BMI independently shortens it — moving BMI from 25 to 50 kg/m² cuts median survival by 48% in the treatment group and 43% in the control group — the medians and both percentages reproduced as printed in the column's Fig. 1, although its own generating model T = T0exp(α1x1 + α2x2) with α2 = –0.02 implies an identical cut of 1 – exp(–0.5) = 39% in each arm and a control median further below the base median of 195 days than the printed 139. The question is how to separate the two effects and size each.
- Accelerated failure time regression (AFTR) models log(T) to reduce skew and improve linearity: log(T) = α0 + α1x1 + α2x2 + log(T0), with x1 the dichotomous treatment (0 = control, 1 = treatment) and x2 continuous BMI. It extends to interaction terms (α3x1x2) and further risk factors, though multicollinearity makes those coefficients harder to interpret.
- T0 is the base survival time, analogous to the error term in ordinary regression: a positive, right-skewed random variable with mean μ and median M, independent of the covariates and identically distributed across subjects. Candidate distributions are exponential, Weibull, gamma, log-normal, and log-logistic. Because coefficients are usually estimated by distribution-free methods, the exact form of T0 is not critical.
- Exponentiating gives E(T | x1, x2) = exp(α0 + log(μ) + α1x1 + α2x2); substituting log(M) for log(μ) gives the median, and the α's are unchanged. The time ratio between subjects i and j is E(Ti | x1i, x2i)/E(Tj | x1j, x2j) = exp[α1(x1i – x1j) + α2(x2i – x2j)] — identical for mean and median because the intercept cancels.
- Coefficient interpretation. With α2 = 0, the treatment-to-control time ratio is exp(α1): α1 = log(2) gives a time ratio of 2, doubling survival (protective); α1 = –log(2) gives 0.5, halving survival (accelerated failure). exp(α2) is the time ratio per one-unit rise in BMI with other covariates fixed — at α2 = –0.02, a five-unit BMI increase gives exp(–0.02 × 5) = 0.90, i.e. 10% lower survival.
- Simulation with known truth: a 3.5-year study, n = 500, balanced by randomization between control and treatment, BMI drawn uniformly on [25, 50]. Survival times generated as T = T0exp(α1x1 + α2x2) with α1 = log(2) = 0.69 and α2 = log(0.98) = –0.02. T0 is Weibull with median M = 195 days and mean μ = 364 days, identical for every subject; since α0 = 0 the regression intercept is log(M) = 5.3. Censoring yields 380 events (76%) and 120 censored times (24%).
- AFTR fitted semi-parametrically with a version of ordinary least squares modified for censoring, which gives unbiased estimates: exp(α̂1) = 2.04 (95% CI 1.55-2.69, P = 0.0001) and exp(α̂2) = 0.978 (95% CI 0.960-0.997, P = 0.024). The interval on the treatment effect covers the true exp(α1) = 2.
- Do not read a per-unit coefficient as clinical size. exp(α̂2) = 0.978 means only a 2.2% loss of survival time per BMI unit, but BMI spans a wide range: 30% of simulated subjects were at least 5.0 above the BMI mean, and that typical difference gives a time ratio of exp(5α̂2) = 0.896 (95% CI 0.814-0.986) — a non-negligible 10.4% shorter survival.
- AFTR does not answer two clinical questions directly: the probability of the event at a given time for a patient who has survived to that point, and how that probability changes with time. The hazard rate does: h(t) = (S(t) – S(t + dt))/S(t) with S(t) = P(T > t). The numerator is the probability of failing in [t, t + dt], the denominator the probability of surviving past t, so h(t) is a conditional probability. Unlike mean or median survival, which are fixed quantities, the hazard rate varies over time — for some cancers it is high at 6 months after diagnosis and near zero at 5 years.
- Hazard rates in the simulation, with days as the time unit: a control subject with BMI = 50 has h = 0.55% at 50 days, read as a 0.55% chance of dying that day, falling to 0.36% at 300 days. Ratios of hazard rates are the hazard ratio (rate ratio): a treated subject with BMI = 25 versus a control with BMI = 50 gives 0.22/0.55 = 0.40 at 50 days, and at 100 days a 60% lower conditional probability of dying (0.19% versus 0.47%).
- The Cox proportional hazards model is h(t | x1, x2) = h0(t)exp(β1x1 + β2x2), where h0(t) is the hazard when all covariates are zero. Any parametric form can be used for h0(t), but it is usually left unspecified because the β's are estimable by distribution-free methods without it. For subjects i and j, hi(t)/hj(t) = exp[β1(x1i – x1j) + β2(x2i – x2j)], which does not depend on time because h0(t) cancels — that cancellation is the proportional hazards property. In Fig. 2b the rate ratios are constant: 0.59 between treated and control at BMI = 25, and 0.68 between control at BMI = 25 and control at BMI = 50. Any study that reports a constant hazard ratio implies the PH assumption. Here PH is justified because the data also follow an AFTR model and the time-dependent component h0(t) does not depend on the covariates; when the assumption is in question it can be tested (Grambsch and Therneau, Biometrika 1994;81:515-526).
- Cox estimates on the same simulated data: exp(β̂1) = 0.60 (95% CI 0.49-0.73, P = 0.0001) and exp(β̂2) = 1.02 (95% CI 1.01-1.20, P = 0.03) — the interval reproduced as printed in the column, where it is grossly asymmetric about 1.02, the upper limit sitting eighteen times further from the estimate than the lower. Treatment lowers the hazard rate by about 40%, the same finding as the 100% increase in median survival from the AFTR fit; each BMI unit raises the hazard by 2%, compatible with the estimated 3% relative decrease in median survival — the 3% reproduced as printed in the column, which conflicts with its own AFTR estimate exp(α̂2) = 0.978, a 2.2% loss of survival time per BMI unit. The 0.60 estimate sits close to the true 0.586. Hazard ratios and time ratios are approximately inversely related — a hazard ratio above 1 goes with a mean-survival ratio below 1 — but even for the Weibull the exact relationship has no simple closed form; in practice software computes time ratios and median or mean survival directly from the fitted Cox model. Cox is far more popular than AFTR because it tracks survival probabilities over time, and extensions exist that let the hazard ratio change over time.

**Decision rule**

- Use AFTR when the deliverable is survival time — time ratios, median or mean survival — because its coefficients exponentiate directly into "how much longer," on the scale a patient or a trier of fact understands.
- Use Cox when the deliverable is conditional risk at a point in time, or when you decline to specify the baseline distribution; the h0(t) term need never be estimated.
- Before reporting a single hazard ratio for the whole follow-up, confirm proportional hazards; a constant hazard ratio is an assertion of PH whether or not the assumption is named.
- Report a continuous covariate's effect at a clinically meaningful contrast, not per unit: 5 BMI units gave a time ratio of 0.896 (95% CI 0.814-0.986) where 1 unit gave a dismissible-looking 0.978.

**Failure modes**

- Proportional hazards violated, in which case a single hazard ratio describes no interval of the study correctly.
- Reading a hazard ratio as a survival-time ratio. The two are only approximately inversely related and have no simple closed form even under the Weibull.
- Judging a continuous risk factor by its per-unit coefficient, which makes a real effect look negligible (0.978 per BMI unit hiding a 10.4% survival loss at a typical 5-unit difference).
- A Cox fit with h0(t) unspecified yields ratios only — no absolute survival time and no absolute risk.
- Interaction and multicollinearity among added risk factors, which make the extra coefficients difficult to interpret.

**Mitigations**

- Test the PH assumption (Grambsch and Therneau) and, where it fails, use the Cox extensions that allow the hazard ratio to vary with time, or fit AFTR and report time ratios.
- Report both quantities: fit the Cox model and have the software return time ratios and median or mean survival alongside the hazard ratio rather than converting by hand.
- Scale the covariate contrast to the distribution actually observed — here, the 5.0-unit difference exceeded by 30% of subjects — and report the confidence interval for that contrast.
- When absolute survival is needed, pair the Cox hazard ratio with the AFTR fit or the Kaplan-Meier curve, which supply the time scale the Cox model omits.
- Fit interactions explicitly (α3x1x2) and state the multicollinearity present, rather than presenting main effects as if the model were additive.

**What it kills in review**

- The manuscript or trial report that quotes one hazard ratio across a long follow-up with visibly non-parallel or crossing survival curves and never mentions, let alone tests, proportional hazards. Reporting a constant hazard ratio is itself the PH claim.
- The expert report that converts a hazard ratio into lost life expectancy by inversion. Hazard ratios and time ratios are only approximately inversely related, with no simple form even for the Weibull; the time ratio must be computed from the model.
- The dismissal of a continuous risk factor because its per-unit effect is small. exp(α̂2) = 0.978 per BMI unit becomes exp(5α̂2) = 0.896 (95% CI 0.814-0.986) — a 10.4% shortening — at a difference 30% of that cohort already exceeded.

---

## Propensity score matching

**Citation stub:** Kurz CF, Krzywinski M, Altman N | Nat Methods | 2024;21(10):1770-1772 | doi:10.1038/s41592-024-02405-4 | PMID 39284960

**One-line claim:** Matching treated and control subjects on the propensity score — the probability of treatment given covariates — removed most of the confounding in a simulated observational study, moving the estimated effect from –0.64 ± 0.04 to –0.55 ± 0.05 and, after weighting for reused controls, to –0.52 ± 0.05 against a true effect of –0.5, but only under an unconfoundedness assumption that observational data can never verify.

**Core mechanics**

- Randomization in an RCT balances confounders on average. When random assignment is difficult, impossible, or unethical, group-assignment bias is expected and produces biased effect estimates. That selection bias cannot be removed by design; its impact can be greatly mitigated during analysis.
- The worked example: an observational study of the effect of smoking on bone mineral density (BMD), recruiting non-smokers (control) and smokers (treatment) and offering a free BMD test, with no prior BMD history. Three covariates — alcohol intake, stress level, caffeine intake — are each associated with smoking and with lower BMD, and alcohol intake is additionally associated with increased stress. A raw group comparison therefore attributes to smoking a decrease that may be partially or entirely covariate-driven.
- Exact matching (identical covariate values) is ideal and trivial to implement but practically impossible with continuous or numerous covariates. Inexact matching requires only similarity under a distance metric. Euclidean distance — the square root of the sum of squared covariate differences — is simple but inadequate when covariates differ in scale or are correlated. Mahalanobis distance is scale-invariant, measures the distance between a point and a distribution, and handles correlated covariates with different variances. Both degrade when covariate distributions depart substantially from normality, and both suffer as dimension grows: the matching space becomes sparse and suitable matches become hard to find.
- The propensity score (PS) is the conditional probability of being in the treatment group rather than control given a subject's covariate values — a measure of how far the covariates push a subject toward treatment. It is usually estimated by logistic regression using all confounders plus variables that predict treatment assignment. Because it is unidimensional, it sidesteps high-dimensional matching entirely. In a balanced RCT, PS = 0.5 for every subject by design.
- Unconfoundedness (ignorability) is the technical requirement: all covariates related to both smoking and BMD are observed and are either controlled in the design or accounted for in the analysis, so group assignment can be ignored when reasoning about the potential outcome. The propensity score theorem (Rosenbaum and Rubin, Biometrika 1983;70:41-55) states that unconfoundedness is maintained when the PS is used to make the assignment, provided every subject has a nonzero probability of being in either group.
- Simulation. 1,000 subjects, each given a baseline BMD as a normally distributed t score (μ = 0, σ = 0.5) representing deviation from a healthy young reference population. Alcohol intake (g/d) is drawn from a gamma distribution; stress (Perceived Stress Scale PSS-10) and caffeine intake (mg/d) from beta distributions. Stress rises by 0.5 per g/d of alcohol. Each covariate lowers baseline BMD by 0.5 × PX/100, where PX is the subject's percentile (0-100) for covariate X. Probability of smoking is 0.1 + 0.8 × (Palcohol + Pstress + Pcaffeine)/300, mapping onto [0.1, 0.9] so no subject is forced into or out of smoking. A subject at the 50th percentile on all three covariates has baseline BMD lowered by –0.75 and even odds of smoking. Smoking lowers BMD by a further –0.5: the true treatment effect. Simulation code at https://osf.io/k62gm/.
- The observed cohort splits 651 non-smokers (control) and 349 smokers (treatment), and the groups differ exactly as the generating model dictates: alcohol 18.5 versus 10.8 g/d, stress 21.5 versus 16.9 on PSS-10, caffeine 231 versus 180 mg/d.
- Matching used PS with caliper δPS = 0.1, expressed in units of PS standard deviation, giving an absolute caliper of 0.1 × 0.13 = 0.013. Matching was done with replacement — a control already matched can be matched again — to raise the chance of finding a match for each treated subject. The result: 344 of 349 treated subjects matched to one of 235 controls, leaving 416 controls and 5 treated subjects unmatched.
- Matching works by pruning the extremes. The alcohol-intake gap between matched treatment and matched control fell to 17.2 versus 15.4 g/d, far below the whole-cohort gap, because low-intake controls and high-intake treated subjects went unmatched. The standardized mean difference (SMD) of the propensity score and of each covariate between groups summarizes balance, and after matching it sits very close to zero. The distribution of PS among matched and unmatched subjects in each group shows how matching was done, with controls matched to multiple treated subjects appearing repeatedly.
- Effect estimates against a known truth of –0.5, uncertainty given as standard error. No matching: Δ = –0.64 ± 0.04 (control –0.34 versus treatment –0.98), substantially larger in magnitude than the truth, because smokers lost bone not only to smoking but to their higher drinking, stress, and caffeine. Matched groups only: Δ = –0.55 ± 0.05 (–0.42 versus –0.97). Matching with replacement additionally permits a weighted average that reduces the influence of repeatedly used controls: Δ = –0.52 ± 0.05 (–0.45 versus –0.97).
- Specification dependence is the central practical warning: different PSM specifications yield different estimates and the right one is often not obvious. Reducing the caliper, or matching without replacement, produces fewer matches and — through smaller samples — may only widen the confidence interval without further reducing bias. The simulation made the entire data-generating process transparent; real data never do.
- PSM requires but does not ensure unconfoundedness; covariates are never completely known, and without that condition PSM may introduce random bias. It still offers a clear analysis of treatment effects by comparing two similar groups, which can be more insightful than regression adjustment for confounders, since regression requires linear covariate effects. Against the "propensity score paradox" objection (King and Nielsen, Polit Anal 2019;27:435-454) — that PSM becomes unstable as matching criteria tighten, favoring Mahalanobis distance matching (MDM) and coarsened exact matching, which match on covariates directly — later work (Ripollone et al., Am J Epidemiol 2018;187:1951-1961) found the paradox not a significant issue in practical epidemiological applications unless very stringent criteria are used, with PSM broadly maintaining good covariate balance while MDM sometimes produced worse balance than no matching at all. In this example MDM gave Δ = –0.57 ± 0.05, less accurate than PSM, with overlapping error intervals. Note that the column does not separate the average treatment effect from the average treatment effect on the treated; the reported design retains 344 of 349 treated subjects while discarding 416 controls.

**Decision rule**

- Use PS matching when treatment was not randomized, the confounders are measured, and you can name them — here, three covariates that jointly determine both smoking probability and BMD.
- Prefer the PS over Euclidean or Mahalanobis distance when covariates are numerous, differently scaled, correlated, or non-normal; the PS collapses them to one dimension.
- Match with replacement when the treated group is small relative to the control pool and matches are scarce (344 of 349 treated subjects matched here), then weight to offset the repeated use of controls.
- Report the estimate across caliper choices and with and without replacement, since the specification, not the data, may be driving the number.

**Failure modes**

- Unmeasured confounding. PSM requires unconfoundedness but cannot ensure it; covariates are never completely known, and without the condition PSM may introduce random bias.
- Specification dependence. Caliper width and replacement scheme change the estimate, and tightening either can shrink the sample enough to widen the confidence interval with no further bias reduction.
- Data loss. Every matching procedure discards observations — here 416 controls and 5 treated subjects — which is never good in itself.
- Matching that does not balance. MDM sometimes yields poorer covariate balance than no matching at all, and the propensity score paradox appears under very stringent matching criteria.
- The reused-control artifact. Matching with replacement lets single controls stand in for several treated subjects, biasing the naive matched estimate (–0.55) relative to the weighted one (–0.52).

**Mitigations**

- State the covariate set and the causal diagram behind it, name the confounders you could not measure, and present unconfoundedness as an assumption rather than a result.
- Report the effect under multiple calipers and both replacement schemes; treat divergence between specifications as the finding it is.
- Report how many observations each group lost and study the discarded observations, the remaining imbalance, and the model dependence — judging explicitly whether pruning enhances or undermines the inference.
- Show the standardized mean difference for the propensity score and every covariate before and after matching; matching that does not drive SMD toward zero has not earned the data it discarded.
- Weight the matched sample when matching with replacement: weighting moved the estimate from –0.55 ± 0.05 to –0.52 ± 0.05, against a true effect of –0.5.

**What it kills in review**

- The observational causal claim built on a raw treatment-versus-control comparison with no balance diagnostics. In this simulation that comparison returned –0.64 for a true effect of –0.5 — a 28% overstatement produced entirely by covariates the analyst did not adjust for.
- The report that presents one PSM specification as the effect. Caliper and replacement choice moved the same data across –0.64, –0.55, and –0.52, and Mahalanobis matching on the same cohort gave –0.57; a single unqualified number conceals that spread.
- The claim that propensity score matching makes an observational study equivalent to a randomized trial. The propensity score theorem holds only under unconfoundedness plus a nonzero probability of either assignment for every subject, and observational data cannot demonstrate that all relevant covariates were measured.
