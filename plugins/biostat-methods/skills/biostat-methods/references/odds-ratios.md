# Odds ratios: association, diagnosis, and their traps

Three different quantities share the name "odds ratio," and arguments in litigation and peer review regularly trade on the confusion: the epidemiologic odds ratio of association between exposure and outcome, the diagnostic odds ratio of a test, and the posterior odds of Bayesian hypothesis testing. This module holds all three, the conversions between odds ratios and other effect measures, and the sensitivity-analysis bounds that decide when a confounder could explain an association away.

**Provenance.** All six entries were written from the complete text of the supplied PDFs on 8 August 2026, and every citation was verified against PubMed or Crossref the same day. Reference numbers run in the 300-series; full citations in `references/citations-ama.md`. Where the supplied PDF was not the version of record, the entry says so.

---

## Relative risks versus odds ratios

**Citation stub:** ³⁰¹ Sedgwick P | BMJ | 2014;348:g1407 | doi:10.1136/bmj.g1407 | Not indexed in PubMed; Crossref-verified.

**One-line claim:** The odds ratio estimates the relative risk only when the outcome is rare (prevalence under about 10%), and outside that regime it exaggerates the effect in both directions — in the worked trial, an odds ratio of 0.25 read as a relative risk would claim a 75% risk reduction where the true reduction was 64%.

**Core mechanics**

- Worked example: randomized double-blind placebo-controlled trial of a Lactobacillus probiotic drink against antibiotic-associated diarrhoea, 135 hospital patients over age 50 (69 intervention, 66 placebo). Diarrhoea in 7 (12%) against 19 (34%); relative risk 0.36 (95% CI 0.17 to 0.79); logistic-adjusted odds ratio 0.25 (95% CI 0.07 to 0.85).
- Only the odds ratio can be adjusted for confounding by logistic regression; there is no adjusted relative risk from that machinery. And only the odds ratio is available in designs that cannot estimate the population at risk, case-control designs above all.
- The direction of the exaggeration: the odds ratio exceeds the relative risk when the relative risk is above one and falls below it otherwise — always farther from the null.
- The rarity criterion is stated as prevalence below about 10%. The placebo-group risk here was 34%, so the odds ratio was not a valid relative-risk estimate.

**Decision rule**

- Report the odds ratio as an odds ratio. Translate to a risk statement only after checking outcome prevalence, and say which measure the percentage reduction refers to.

**Failure modes**

- Reading an adjusted odds ratio from a cohort or trial as if it were the adjusted relative risk when the outcome is common. In the example this inflates the claimed benefit from 64% to 75%.

**Mitigations**

- When prevalence is high and a risk ratio is wanted, use a method that targets it directly (log-binomial or modified Poisson regression³⁰²) rather than converting.

**What it kills in review**

- Any discussion section that narrates a common-outcome odds ratio as "X% lower risk."

---

## The diagnostic odds ratio

**Citation stub:** ³⁰⁰ Glas AS, Lijmer JG, Prins MH, Bonsel GJ, Bossuyt PM | J Clin Epidemiol | 2003;56(11):1129-1135 | doi:10.1016/S0895-4356(03)00177-X | PMID 14615004

**One-line claim:** The diagnostic odds ratio DOR = (sens/(1−sens))/((1−spec)/spec) = LR+/LR− collapses test performance into one prevalence-independent number — useful for ranking tests and for meta-analysis, and constitutionally unable to distinguish a false positive from a false negative.

**Core mechanics**

- Three equivalent forms: sensitivity-specificity form; predictive-value form [PPV/(1−PPV)]/[(1−NPV)/NPV]; likelihood-ratio form LR+/LR−. Range 0 to infinity; 1 means no discrimination; below 1 means the test is being interpreted backwards.
- SE(log DOR) = √(1/TP + 1/FP + 1/FN + 1/TN); 95% CI from log DOR ± 1.96 SE; add 0.5 to every cell when a zero appears.
- Worked example, staging of ovarian cancer in 280 suspected patients against surgical-histopathologic reference: for peritoneal metastases, ultrasound sens 69%/spec 93% gives DOR 31 (15-67); CT 92%/81% gives 51 (17-151); MRI 95%/80% gives 77 (18-340). The paired indicators cannot be ranked; the DOR ranks them. For liver metastases the ranking reverses: ultrasound 54, CT 17, MRI 15.
- Link to the ROC world: with logistic-distributed test results of equal spread the DOR is constant across cutoffs and the ROC is symmetric; AUC 0.85 corresponds to DOR 13, AUC 0.90 to DOR 24 — a 5-point AUC gain nearly doubles the DOR.
- In logistic regression the DOR is exp(β), so multivariable models yield conditional DORs adjusted for the other variables; in meta-analysis the Littenberg-Moses regression of log DOR on threshold gives the summary ROC, and covariates give relative DORs (worked example: 3D gadolinium MR angiography against 2D time-of-flight, adjusted rDOR 7.5, CI 2.8-22).

**Decision rule**

- Use the DOR to compare competing tests and to pool diagnostic studies; never use it to set clinical policy at a given prevalence, where the split between error types is exactly what matters.

**Failure modes**

- Two tests with identical DOR and opposite sensitivity-specificity trade-offs have very different clinical consequences.
- The DOR is not a test constant: it shifts with disease spectrum and with preselection by prior testing.

**Mitigations**

- Report sensitivity and specificity beside any DOR; for rule-in or rule-out claims, argue from the conditional indicators, not the global one.

**What it kills in review**

- A meta-analysis pooling sensitivity and specificity separately across thresholds; a claim that the test with the higher DOR is clinically better with no statement of error trade-off.

---

## Odds ratios from count data without dichotomizing

**Citation stub:** ³⁰² Sroka CJ, Nagaraja HN | BMC Med Res Methodol | 2018;18(1):112 | doi:10.1186/s12874-018-0568-9 | PMID 30342488 | PMC6195979

**One-line claim:** Dichotomizing count data and running logistic regression throws away Fisher information; fitting the counts with a log-odds link yields the identical odds-ratio interpretation with confidence intervals 56-79% as wide, and the information loss grows with the probability of a positive count and with overdispersion.

**Core mechanics**

- The dichotomized indicator is not a sufficient statistic for the counts. Exact information ratios: geometric FI(Y;θ)/FI(Z;θ) = 1+θ; Poisson (e^μ−1)/μ; negative binomial 1+(δ+1)(1+t₀)^(δ−1) t/2 with t = μ/δ.
- Simulations (log θ = −0.1+0.6x₁−0.55x₂+0.4x₃+0.25x₄; n = 50 to 1,000; 5,000 replicates): CI widths relative to dichotomized logistic regression 56-65% (geometric), 75-79% (Poisson), 61-69% (negative binomial); MSE of the log OR 29-44% (geometric) and at most half (negative binomial); coverage near nominal, never below 92.7%.
- Real-data reversal worth quoting: in the German Socio-Economic Panel physician-visit data (n = 2,227), the geometric model found significantly higher odds of at least one visit for women aged 50-60 (OR 1.21, p = 0.009) where the dichotomized logistic model found nothing (OR 0.99, p = 0.942); interval widths 36-64% of logistic. In the General Social Survey homicide-victim data, negative binomial gave OR 3.73 (2.62-5.30) against 4.55 (2.98-6.96) dichotomized — an interval 83% as wide and a smaller point estimate.
- The critical caveat, from their own misspecification simulation: fitting the Poisson log-odds model to overdispersed negative binomial data (δ < 5) produced severely biased estimates, sometimes with the wrong sign, while dichotomized logistic regression stayed nearly unbiased regardless of dispersion.

**Decision rule**

- When the outcome arrives as counts and the odds of any event is the target, model the counts with the log-odds link, choosing the count distribution by fit; dichotomize only when the count model itself cannot be trusted.

**Failure modes**

- Model misspecification under overdispersion — the one place the dichotomized analysis is the robust one.
- Logistic regression of dichotomized counts also tended to larger positive bias, so its extra "significant" findings can be artifacts of estimation bias, not information.

**Mitigations**

- Fit the negative binomial when dispersion is unknown (it nests geometric at δ = 1 and approaches Poisson as δ → ∞); check dispersion before trusting a Poisson fit; use the logistic fit as a robustness comparator.

**What it kills in review**

- A power calculation or analysis that dichotomizes visit counts, seizure counts, or lesion counts with no justification; a claimed null from dichotomized data when the count model finds the effect.

---

## Sensitivity analysis on odds ratios: Cornfield bounds without conversion

**Citation stub:** ³⁰³ Leppälä K | Am J Epidemiol | 2023;192(11):1882-1886 | doi:10.1093/aje/kwad137 | PMID 37312597 | PMC10631298. *The supplied PDF is the accepted manuscript, not the version of record; page-proof numbers below were checked against the abstract but quote the manuscript.*

**One-line claim:** The classical Cornfield inequalities — a confounder that fully explains an observed association must be at least as strongly associated with both exposure and outcome — now exist for the odds ratio directly: OR_XY ≤ OR_XZ and OR_XY ≤ OR_ZY, proved with the mediant inequality of Pappus of Alexandria, plus sharp two-ratio bounds completing Ding and VanderWeele.

**Core mechanics**

- Setup: X ⊥ Y | Z with Z non-negatively associated with both. Classical results: RR_XY ≤ min(RR_XZ, RR_ZY) (Cornfield; Schlesselman), sharpened to RR_XY ≤ RR_XZ·RR_ZY/(RR_XZ+RR_ZY−1) (Ding-VanderWeele), with the E-value as the max-side counterpart.
- New odds-ratio bounds: OR_XY ≤ OR_XZ and OR_XY ≤ OR_ZY; OR_XY ≤ (√(OR_XZ·OR_ZY)+1)²/(√OR_XZ+√OR_ZY)²; and OR_XY ≤ [1+(RR_XZ−1)OR_ZY]/RR_XZ. Some risk-odds combinations admit no bound at all; bounding by RR_ZX (arrow into the exposure) is impossible in principle.
- Why it matters: converting an odds ratio to a risk ratio to use the old bounds needs the outcome prevalence among the unexposed — extra uncertainty, worst in underdiagnosed disease. These bounds skip the conversion.
- Worked example, breastfeeding and child type 2 diabetes (Owen meta-analysis, OR 0.61, 95% CI 0.44-0.85, inverted to 1.63): full confounding by maternal diabetes (OR_ZY = 3.4) would need RR_XZ ≥ 1.35 — and the observed never-versus-ever lactation association is RR ≈ 1.36, so single-ratio reasoning cannot rule confounding out. But bounding the lactation prevalence at 30% caps OR_XZ at about 1.63, while the sharp two-ratio bound demands OR_XZ ≥ 5.7. Full confounding is arithmetically excluded. The three covariate-adjusted studies concur (adjusted OR 1.81).
- **Source erratum, marked:** the manuscript states the inverted odds ratio as 1/0.61 = 1.63, then applies the theorems with OR_XY = 1.61 in two places. Recompute before quoting either number.

**Decision rule**

- When an opposing expert claims an unmeasured confounder explains an odds-ratio association, demand the two confounder associations and run them through these bounds; when defending, do the computation first.

**Failure modes**

- The bounds assume a single binary confounder fully responsible for the association; they say nothing about partial confounding or confounder sets.
- The sharp bounds are attained only at extreme confounder prevalences; plausibility constraints on prevalence (as in the worked example) do the real work.

**Mitigations**

- Pair with the E-value literature for the risk-ratio side; state the prevalence assumptions explicitly.

**What it kills in review**

- "A confounder could explain this" asserted without arithmetic; an odds ratio force-converted to a risk ratio through an assumed prevalence nobody defends.

---

## Transforming odds ratios into correlations for meta-analysis

**Citation stub:** ³⁰⁴ Bonett DG | Am Psychol | 2007;62(3):254-255 | doi:10.1037/0003-066X.62.3.254 | PMID 17469909. A comment; the supplied PDF also carries the Bushman-Anderson reply it accompanies.

**One-line claim:** Against the claim that "no data transformation converts an odds ratio into a correlation," this comment assembles the actual toolbox: tetrachoric approximations, Yule's Y, point-biserial and Cohen's d conversions, and exact cell-proportion imputation when the margins are known.

**Core mechanics**

- Tetrachoric approximations from OR alone: Pearson cos{π/(1+OR^(1/2))}; Digby (OR^(3/4)−1)/(OR^(3/4)+1) — Pearson better with near-equal margins, Digby otherwise.
- Phi approximations: Yule's Y = (OR^(1/2)−1)/(OR^(1/2)+1) with near-equal margins; with an estimate of the smallest marginal proportion p_min, the Bonett-Price forms cos{π/(1+OR^c)} and (OR^g−1)/(OR^g+1) with g = 1/2−(1/2−p_min)² are more accurate.
- Point-biserial (Ulrich-Wirtz): ln(OR)/{ln(OR)²+2.89n²/(n₁n₂)}^(1/2), convertible onward to Cohen's d.
- With OR plus both margins, all four cell proportions can be imputed exactly (closed forms given), and the exact tetrachoric or phi computed — no approximation needed.
- Standing recommendation: report enough to reconstruct the 2×2 table; the approximations exist for the papers that did not.

**Decision rule**

- In meta-analysis mixing correlational and binary studies, convert through these forms and state which; distinguish naturally dichotomous variables (phi, point-biserial) from artificially dichotomized ones (tetrachoric).

**Failure modes**

- Applying a tetrachoric approximation to a naturally dichotomous variable, or Yule's Y under badly unequal margins.
- The approximations inherit whatever bias the reported OR carries.

**Mitigations**

- Prefer imputation of the full table whenever margins are recoverable; check sensitivity across the alternative approximations.

**What it kills in review**

- A meta-analysis discarding binary-outcome studies as "unconvertible"; a critic's claim that such conversion is impossible in principle.

---

## Posterior odds are not odds ratios: Bayesian testing with co-constructed priors

**Citation stub:** ³⁰⁵ Hicks T, Rodríguez-Campos L, Choi JH | Am J Eval | 2018;39(2):278-289 | doi:10.1177/1098214017704302 | Not indexed in PubMed; Crossref-verified.

**One-line claim:** Posterior odds = prior odds × Bayes factor — a different quantity from any odds ratio of association — and eliciting the prior from stakeholders can be the difference between B₁₀ = 18.7 under a default prior and B₁₀ = 110.1 under an informed one, on the same data.

**Core mechanics**

- The terminology point this module needs: the paper's "posterior odds ratio" P(M₀|Y)/P(M₁|Y) is a ratio of model probabilities, not a 2×2 association measure. Never let the two meet in one sentence unlabeled.
- Fortune-teller example, 10 of 12 predictions correct: against a point alternative θ = 0.75, B₁₀ = 14.416; with prior odds 99:1 for the null, the posterior odds remain 6.87:1 for the null — data favor the alternative, the analysis still favors the null. With a Uniform(0.60, 1) alternative, B₁₀ = 4.497 and posterior odds 22:1 for the null. **Source erratum, marked:** the text announces "the alternate will win" beside PO₀₁ = 6.87, which favors the null; the arithmetic, not the sentence, is right.
- Prior elicitation protocol: ask the stakeholder for the smallest and the largest credible effect; midpoint becomes the prior mean, (max−mean)/3 the prior SD. Worked case: bounds d = 0.4 and 0.7 give N(0.55, 0.05).
- School-reform evaluation (MTSS, n = 20 propensity-matched pairs, observed d ≈ 0.6): model-index MCMC in SAS PROC MCMC, 10,010,000 draws, 10,000 burn-in, thinning to 100,000; default prior B₁₀ = 18.7, co-constructed prior B₁₀ = 110.1; frequentist t(19) = 3.56, p = .0021. Kass-Raftery reading: above 3 positive, above 20 strong, above 150 very strong.
- The paper's argument that Bayesian tests remain valid without the "fiction of randomization" that p values presuppose in non-random samples — usable, with care, wherever sampling was not random.

**Decision rule**

- Elicit priors from subject-matter experts who have not seen the data, by bounds, and run the analysis under both default and informed priors; report both Bayes factors.

**Failure modes**

- An informed prior elicited after seeing the data manufactures evidence; the 6-fold jump from 18.7 to 110.1 shows exactly how much is at stake.
- Sensitivity to the prior is largest exactly when n is small, which is when these methods are sold hardest.

**Mitigations**

- Prior-sensitivity analysis across default, skeptical, and elicited priors, as this skill's Bayes modules require independently.²⁰⁰

**What it kills in review**

- A Bayes factor reported without its prior; an elicitation that cannot document the expert was blind to the data; conflation of posterior odds with an odds ratio of association.
