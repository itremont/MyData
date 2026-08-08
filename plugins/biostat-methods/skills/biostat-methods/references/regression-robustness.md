# Regression when the assumptions fail

Three columns on what a fitted line actually estimates once its assumptions break. The first two handle contamination and non-constant spread in the response; the third handles noise in the predictor, the one failure ordinary least squares cannot absorb without bias. Each column runs a simulation with known truth, so the size of the error is quoted rather than asserted.

---

## Analyzing outliers: robust methods to the rescue

**Citation stub:** Greco L, Luta G, Krzywinski M, Altman N | Nat Methods | 2019;16(4):275-276 | doi:10.1038/s41592-019-0369-z | PMID 30923374

**One-line claim:** Robust regression by MM-estimation downweights outliers inside the fit rather than screening for them first, holding the slope within [0.62, 0.80] across contamination that drove the OLS slope from 0.71 to −0.03.

**Core mechanics**

- OLS minimizes SSE = Σ(yi − ŷi)², with ŷi = b0 + b1xi. This is mathematically equivalent to solving the two normal equations Σ(yi − ŷi) = 0 and Σ(yi − ŷi)xi = 0. Robust methods modify these equations and impose an explicit limit on the effect a single outlier can have on the fitted line.
- The modification inserts data-dependent weights wi = w(ri), where ri = (yi − ŷi)/σ are the scaled residuals and σ is the standard deviation of the error terms. The normal equations become Σwi(yi − ŷi) = 0 and Σwi(yi − ŷi)xi = 0. These define the M-estimates of the regression coefficients. They have no explicit solution and are solved iteratively.
- The weight function returns values in [0, 1] and quantifies outlyingness: near 1 for regular observations, near 0 for outliers. Huber, w(r) = min(1, c/|r|). Tukey (bisquare), w(r) = (1 − (r/c)²)² for |r| ≤ c and 0 otherwise. Tukey weights are exactly zero for |r| > c; Huber weights never are. Both reduce to OLS when c is set to infinity.
- The tuning constant c trades efficiency (large c, less downweighting) against robustness (small c, more downweighting). "Efficiency" here means the relative decrease in the precision of the estimators of b0 and b1 when the robust method replaces OLS in the absence of outliers. Typical choices for c give the robust estimators 85%, 90% or 95% of OLS precision. Monitor how results change as c varies.
- The weights depend on the unknown scale σ, which must itself be estimated robustly. Options: the median absolute deviation evaluated over the quantities yi − ŷi, as a robust counterpart to the classical standard deviation; or a very robust M-estimate of scale (an S-estimate) combined with Tukey weights.
- MM-estimation is the two-step version. First, very robust but possibly less precise estimates of the regression coefficients and of scale. Then the coefficient estimates are updated using new weights based on the current scale estimate. This raises precision while retaining the robustness of the initial S-estimate.
- Worked example. Predictor height H (cm), response weight W (kg), data-generating mechanism W = −45 + 2H/3 + ε with ε ~ N(0, 1), n = 11. MM-estimation uses the Tukey weight function with c = 1.547 in the first step (very robust scale) and c = 4.685 in the second (95% efficiency).
- Clean data: OLS slope 0.70, robust slope 0.71. The weights sit close to 1 and the two fits support the same conclusions and comparable predictions.
- One outlier. Reducing the 11th response, W11 = 68.3, by 3 kg to W′11 = 65.3 drops the OLS slope to 0.57, an 18% decrease, and moves the robust slope to 0.73, a 4% increase. Deleting W11 entirely gives an OLS slope of 0.726, practically indistinguishable from the robust slope of 0.735 obtained with the outlier still in the data.
- Varying the outlier's distance. With W11 perturbed by only ±2 the two fits are indistinguishable. As W11 moves further, the OLS slope estimate is strongly influenced and its precision degrades in proportion to the change. The robust fit responds only slightly to small changes and very little to large ones; once W11 departs sufficiently from the bulk, its weight is zero and the fit equals the fit with that point removed.
- Two outliers, three scenarios. (a) W′6 = W6 − 3 and W′11 = W11 − 3: slopes (OLS, robust) = (0.57, 0.62). (b) W′10 = W10 − 8 and W′11 = W11 − 8: (0.05, 0.80). (c) W′1 = W1 + 8 and W′11 = W11 − 8: (−0.03, 0.68). Unperturbed truth 0.71. The robust fit stays within [0.62, 0.80]; the OLS fit in (c) carries the wrong sign. Delete the outliers and the OLS slopes (0.73, 0.79, 0.68) come back to the robust slopes computed with the outliers present (0.62, 0.80, 0.68).
- Diagnostics on the two-outlier data of scenario (c), using standardized residuals ri and Cook's distance Di. In the OLS fit the outliers W10 and W11 are masked: their residuals are not large and they masquerade as normal data. In the robust fit their standardized residuals are very large and they are clearly identifiable. Four points in the OLS fit have moderately large Cook's distance, so using that metric to flag outliers or influential points would swamp two uncontaminated points, W1 and W9; the robust Cook's distances do not. Conventional cutoffs shown: ±2 for standardized residuals, 4/n for influential points (here 0.36).
- Breakdown point: the largest proportion of outliers an estimator can withstand before returning an arbitrarily biased result. It cannot exceed half the sample — beyond that the outliers are the majority and are not anomalous. OLS has a breakdown point of 1/n, so one outlier suffices to invalidate it. A suitable tuning constant lets MM-estimation reach the 50% upper bound (c = 1.547).

**Decision rule**

- Fit robustly by default alongside OLS. Robust estimates carry the same interpretation as OLS, generate their own regression diagnostics, need no prior screening for anomalies, and cost little precision when no outliers exist.
- When the OLS and robust fits disagree, use the robust fit for inference and prediction. Do not fall back on the OLS result.
- Do not identify outliers first and then refit OLS on the remainder. Regression diagnostics from both simple and general regression models are a poor indicator of whether a point is an outlier, and the failure worsens in multiple regression.
- Set c by the efficiency you are willing to pay for: 4.685 for 95% efficiency in the refinement step, 1.547 when the 50% breakdown point matters more.

**Failure modes**

- Masking: outliers misclassified as regular observations. In the two-outlier example, standard OLS residuals hid both contaminated points.
- Swamping: regular observations mistaken as outliers. Cook's distance on the OLS fit would have flagged the clean points W1 and W9.
- Both misclassifications are exacerbated for multiple linear regression models.
- Removing an outlier can rescue an OLS fit, but that strategy is unusable in practice because the outliers are difficult to identify in the first place.
- More outliers than the breakdown point permits, and the estimate is arbitrarily biased regardless of method.

**Mitigations**

- Read residuals from the robust fit, not the OLS fit; the large standardized residuals of masked points appear there.
- Compute Cook's distance from the robust fit, which does not swamp uncontaminated observations.
- Use robust estimation rather than diagnostic-then-delete in multiple regression, where the diagnostics degrade fastest.
- Let the weight function do the deletion: once a point departs far enough its Tukey weight is exactly zero, giving the deletion result without requiring the point to be identified in advance.
- Report the proportion of downweighted observations and check it against the 50% ceiling; c = 1.547 in the first MM step buys the maximum attainable breakdown point.

**What it kills in review**

- The analysis that screens with ±2 standardized residuals or a 4/n Cook's distance cutoff, deletes the flagged points, and refits OLS. On the two-outlier data the OLS diagnostics masked the two genuine outliers and would have deleted two clean ones.
- The conclusion that rests on the sign or size of an OLS slope in a small contaminated sample. Two perturbed points moved the OLS slope from 0.71 to −0.03 while the robust slope held at 0.68.
- The objection that robust regression is exotic or sacrifices precision. On clean data the two slopes were 0.70 and 0.71, and c = 4.685 is chosen precisely to retain 95% of OLS precision.

---

## Quantile regression

**Citation stub:** Das K, Krzywinski M, Altman N | Nat Methods | 2019;16(6):451-452 | doi:10.1038/s41592-019-0406-y | PMID 31147637

**One-line claim:** Quantile regression estimates the conditional quantiles of the response directly, so it recovers the low and high tails of a heteroscedastic distribution that a mean fit with prediction intervals misstates by 20%.

**Core mechanics**

- The pth quantile (0 ≤ p ≤ 1) is the value dividing the distribution into two parts with proportions p and 1 − p. Quantiles such as the median (p = 50%) are robust to outliers because they depend on the proportion of observations in a range rather than on distance.
- Loss functions. OLS finds β minimizing Σ D(Yi − Xiβ) with D(Z) = Z². Quantile regression finds β minimizing Σ ρτ(Yi − Xiβ) with ρτ(Z) = Z(τ − I(Z < 0)), where τ is the quantile of interest and I is the indicator function. The check loss is asymmetric: residuals above and below the fit are penalized in the ratio τ to 1 − τ, which is what pins the fit to the τ-th quantile instead of the mean. Minimization requires numerical optimization.
- Unlike traditional mean regression, quantile regression requires no assumptions about the distribution of the response. That makes it practical, robust, and usable with skewed response distributions.
- Simulation. Birth weight W (kg) against gestational age T (weeks). W is normal with mean increasing linearly from W = 1 kg at T = 24 weeks to W = 3.5 kg at T = 46 weeks, and s.d. equal to 10% of the mean. At term (T = 40) the mean is 2.8 kg with s.d. 0.28 kg. Because the s.d. increases linearly with age, the quantile profiles are not parallel. For each age a sample of n = 20 weights was drawn and quantile regression run at 1%, 10%, 50%, 90% and 99%. The low-birth-weight cutoff is 2.5 kg.
- Accuracy at term. The fitted 10% quantile at T = 40 is 2.459 kg against an actual value of 2.457 kg computed directly from the distribution. The 1% quantile is estimated at 2.27 kg against an actual 2.16 kg, a 5% error. Quantile regression delivers 1% and 99% levels that cannot be calculated from a single sample of that size at a given T.
- Precision and sample size. At T = 40 with n = 20 the 95% CIs are [2.18, 2.35] for the 1% quantile and [2.41, 2.51] for the 10% quantile. The intervals shrink as n rises and are narrower in the middle of the range of T. At n = 5 the 1%, 10% and 99% quantiles are off by substantially more than at n = 20. Sample sizes n = 5–25 were examined at gestational ages 24, 34 and 40 weeks, averaged over 100 simulations.
- Diagnostic 1 — compare the mean-regression prediction interval against the matching quantiles. An 80% PI should coincide with the 10% and 90% quantile profiles. In this heteroscedastic model it does so only over the narrow region T = 36–38. At T = 40 the lower bound of the mean-regression 80% PI is 2.52 kg, 3% larger than the exact 2.45 kg. At T = 24 the lower bound is 0.70 against an actual 10% quantile of 0.87, off by 20%; the quantile regression error there is 0.2%.
- Diagnostic 2 — fit a range of quantiles and inspect the coefficients. If they vary, quantile regression is indicated. Because the s.d. of weight widens with age, the slopes for the 5–95% quantiles vary from about 0.10 to 0.13 kg/week. Hold the s.d. fixed at 0.28 kg (10% of the mean weight at T = 40) and the quantile profiles become parallel with a constant slope across profiles.
- Reading a quantile slope. A slope of 0.13 kg/week at the 90% quantile means the 90th percentile of birth weight rises 0.13 kg per additional week of gestation. It is a statement about that percentile of the conditional distribution, not about any individual and not about the mean; a mean slope and a 90% quantile slope answer different questions and need not agree.
- Quantile crossing. At some predictor value the predicted quantile at a higher level (say p = 90%) falls below the predicted value at a lower level (p = 50%), which contradicts the definition of quantiles. Constructed case: s.d. = kµ with k = 0.025 + 0.175 × (|T − 24|/22)^1.75, giving a nonlinear increase in s.d. from 2.5% to 20% of the mean and nonlinear true quantile profiles. Fit linear quantile regression to that and the result is uninterpretable at low T, where the 90% quantile line crosses the 10% and 50% fits.
- No universally accepted fix exists. Conditional quantile regression estimates each quantile in a separate procedure, so nothing restrains the fits from crossing; crossing is an indication of model mis-specification. Joint quantile regression estimates multiple quantiles simultaneously and its formulation naturally prohibits crossing — typically a ladder of about ten quantiles, linearly interpolated to estimate the response distribution.
- Indications. Most regression methods predict the center of the response distribution at fixed predictor values. Estimate the median or other quantiles instead when the response distribution is asymmetric, when the extremes are the object of interest, or when the response variance varies with the predictors.

**Decision rule**

- Compare the 80% mean-regression PI against the 10% and 90% quantile profiles. When they do not coincide, an assumption of mean regression is invalid and quantile regression replaces it.
- Fit slopes across a ladder of quantiles. Varying coefficients mean the predictor acts differently on different parts of the distribution and a single mean slope misdescribes the data.
- Use quantile regression when the clinically relevant quantity is a threshold rather than an average — here, the 2.5 kg low-birth-weight cutoff sits in the lower tail, which is exactly where the mean fit fails.
- Size the sample to the quantile: extreme quantiles need substantially more data than the median, and n = 5 misestimated the 1%, 10% and 99% quantiles badly where n = 20 did not.

**Failure modes**

- Extreme quantiles from small samples are inaccurate. Both the value and the CI degrade sharply between n = 20 and n = 5.
- Precision is worst at the ends of the predictor range; CIs are narrowest in the middle of the range of T.
- Quantile crossing makes the fit self-contradictory over part of the predictor range, as the 90% line dropping below the 10% and 50% lines at low T.
- Linear quantile regression fitted to nonlinearly changing spread is misspecified, and crossing is the symptom.
- Skewed response distributions bias mean-regression predictions in the same way heteroscedasticity does.

**Mitigations**

- Report the 95% CI for every quantile estimate and enlarge n before quoting a 1% or 99% quantile; at n = 20 the 1% CI at term was [2.18, 2.35] and shrank with n.
- Confine claims to the interior of the predictor range, or add data at the extremes where the intervals widen.
- Fit joint quantile regression, whose formulation prohibits crossing, instead of separate conditional fits.
- Treat crossing as evidence of mis-specification and refit the mean structure or the spread model rather than patching the crossing quantiles.
- Estimate the quantiles themselves rather than deriving them from a fitted mean and an assumed symmetric error, since no distributional assumption on the response is required.

**What it kills in review**

- The report that quotes a mean-regression prediction interval as the range containing the middle 80% of subjects under heteroscedasticity. At T = 24 that lower bound (0.70) missed the actual 10% quantile (0.87) by 20%, where the quantile regression error was 0.2%.
- The claim that one OLS slope captures the predictor's effect on the outcome. Across the 5–95% quantiles the slope ran from about 0.10 to 0.13 kg/week, so the effect at the low tail is not the effect at the mean.
- The quantile regression figure whose fitted lines cross, presented as a result. Crossing is inconsistent with the definition of quantiles and signals a mis-specified model, not a finding.

---

## Errors in predictor variables

**Citation stub:** Altman N, Krzywinski M | Nat Methods | 2024;21(1):4-6 | doi:10.1038/s41592-023-02119-z | PMID 38167655

**One-line claim:** Noise in the predictor attenuates the estimated slope toward zero by the factor 1/(1 + τ²/σ²X) while inflating its variance, so a proxy-based slope systematically understates the true predictor-response relationship — 0.763 against a truth of 1 in the worked simulation.

**Core mechanics**

- Baseline. Y = β0 + β1X + ε, with ε the error in Y, independent of X, mean 0 and variance σ²ε. Estimators: b0 = ȳ − b1x̄ and b1 = sXY/sXX, where sXY = Cov(X, Y) = Σ(xi − x̄)(yi − ȳ)/(n − 1) and sXX = Var(X) = Σ(xi − x̄)²/(n − 1).
- The derivation. sXY = Σ(xi − x̄)(β0 + β1xi + εi − [β0 + β1x̄ + ε̄])/(n − 1) = β1 sXX + sXε, which yields b1 = β1 + sXε/sXX. Because X and ε are independent, E(sXε/sXX) = 0, so b1 varies from sample to sample but is unbiased. Note what ε is: the variability of Y around its mean on the regression line at the corresponding value of X. It is not the error in X.
- Classical measurement error model. Instead of X we observe W = X + ω, with noise ω independent of both X and ε, zero mean and variance τ². This is the simplest of many such models and applies when the noisy measurements are centered on their corresponding true values with errors independent of the true value. The same structure covers the case where X is a long-term average and W is an instantaneous reading — blood glucose, caloric intake, blood pressure.
- Regressing Y on W. With X of mean μX and variance σ²X unavailable, the fitted slope is a1 = sWY/sWW = (sXY + sωY)/(sXX + sωω) = β1 sXX/(sXX + sωω + 2sωX) + (sωY + sXε)/(sXX + sωω + 2sωX).
- Attenuation. Since X, ω and ε are independent, E(sωX) = E(sωY) = E(sXε) = 0, giving E(a1) = β1σ²X/σ²W = β1σ²X/(σ²X + τ²) = β1/(1 + τ²/σ²X). When τ² > 0 the estimate keeps the sign of β1 but has smaller magnitude, |E(a1)| < |β1|. The multiplier σ²X/(σ²X + τ²) — the reliability ratio, the share of observed predictor variance that is real signal — is the attenuation factor. At τ²/σ²X = 0.5 it is 1/(1 + 0.5) = 0.67, so E(a1) is only 67% of β1. Bias grows as τ² rises relative to σ²X and falls as σ²X rises relative to τ².
- Worked simulation. Ground truth Y = X, so β1 = 1, over X = (0, 0.1, 0.2, …, 1). W is generated by adding Gaussian noise with zero mean and τ² = 0.04. Regressing Y ~ W gives a1 = 0.675. Because both X and W were simulated, the actual sample variances are known: sωω = 0.053 and sXX = 0.11, and the bias factor computes directly as 1/(1 + 0.053/0.11) = 0.675.
- Sampling distribution. Over 10,000 iterations the estimated slope averages 0.763, substantially below the ground truth of 1, and exceeds it in only 3.9% of samples. All the spread in a1 here comes from the noise in X, since Y carries no noise (b1 = β1). Were Y noisy too, b1 would also have a distribution, but still with Var(a1) > Var(b1).
- Error in Y versus error in X. Error in the response leaves b1 unbiased and only adds variance; error in the predictor biases the slope toward zero and adds variance. The two are not interchangeable, and this asymmetry is the whole content of the errors-in-variables problem.
- Consequences. If the study collects (W, Y) pairs to predict Y from W, attenuation is irrelevant: Ŷ = a0 + a1W is the best linear predictor for a future observation of W. Everything else suffers. Intersample variability in (a0, a1) exceeds that in (b0, b1); because a1 is attenuated and Var(a1) > Var(b1), a test that the slope is zero has reduced power; confidence and prediction intervals around the line are larger. The bias becomes decisive when a1 is used to understand β1. Average blood glucose X cannot be measured quickly and directly and is approximated by a spot blood glucose W subject to large fluctuations even under controlled conditions. Finding that a 10% increase in W produces a 20% increase in Y does not license claiming a 20% increase in Y for a 10% increase in average glucose — the true increase is larger, possibly much larger if τ² is large. Error in X can also distort the estimated effects of other covariates.
- Increasing the range of X. Raising sXX relative to τ² reduces attenuation. Doubling the range from (0, 0.1, …, 1) to (0, 0.2, …, 2) lifts sXX from 0.11 to 0.44 and moves the mean slope from 0.763 to 0.931, with 19.7% of estimates now exceeding β1 versus 3.9% before. This is not always possible, and pushing to more extreme X values can introduce high-leverage points in regions where the linear model may not hold.
- Estimating the pieces. Bias correction needs σ²X and τ², estimable by sXX and sωω, but only sWW = sXX + sωω + 2sXω is observed and sXX generally cannot be untangled from sωω. When X and ω are uncorrelated, sXω is typically small and can be ignored. Three routes to τ²: known instrument error; replicate measurements W1, W2 on some subjects, since E(Cov(W1, W2)) = σ²X and E((W1i − W2i)²) = E(ω1i − ω2i)² = 2τ²; or obtaining the true Xi for a random portion of the sample with a more accurate and more expensive device, estimating σ²X from Xi and τ² from ωi = Wi − Xi.
- Correction with replicates. Treat the W of the first simulation as W1 and simulate W2 with the same τ² = 0.04. The average of each replicate pair, X̂i, is an unbiased estimate of Xi. Regressing Y ~ X̂ gives a1 = 0.827, closer to the truth than the 0.675 from Y ~ W1, and across the slope distribution the attenuation bias falls by about a factor of 2, from 23.7% to 13% (mean 0.870). Method-of-moments refinement uses Cov(W1, W2) as an estimate of σ²X and Var(X̂i) as an estimate of σ²X̂, giving b̂1 = a1 Var(X̂i)/Cov(W1, W2). That cuts the attenuation bias by another factor of two, from 13% to 6.3% (mean 1.063), but substantially increases the variability of the corrected slope. With replicates on only a random subsample, compute a1 from Y ~ W1 and apply b̂1 = a1 Var(W1)/Cov(W1, W2), taking the variance from W1 alone and the covariance only from observations having both W1 and W2.
- Beyond simple linear regression — multiple linear regression, quantile regression, logistic regression — the theoretical computations are harder and depend on the correlation between the noisy predictors and any noise-free predictors. Even in simple linear regression, if the noisy predictor is biased or its errors correlate with the response, correction can increase the slope bias rather than reduce it.

**Decision rule**

- Ask what the slope is for. Predicting Y from the same noisy measurement W that will be available in future needs no correction; interpreting the slope as the effect of true X requires one.
- Correct only when τ²/σ²X is estimated, not guessed. Without an accurate ratio the correction is an educated guess and can move the estimate the wrong way.
- Build the design to supply that ratio: replicate measurements separated far enough in time that fluctuations are independent, or a validation subsample measured on a more accurate device.
- Widen the predictor range where it is scientifically defensible; doubling it here recovered most of the attenuation (0.763 to 0.931) at no analytic cost.

**Failure modes**

- Attenuation biases the slope toward zero by a factor that is unknown unless τ² and σ²X are known; at τ²/σ²X = 0.5 the estimate retains only 67% of the true slope.
- Var(a1) > Var(b1), so the test that the slope is zero loses power and the confidence and prediction intervals widen. A null result is a predicted consequence of a noisy predictor.
- Extending the range of X to raise sXX can introduce high-leverage points in regions where the linear model may not be valid.
- Method-of-moments correction trades bias for variance: bias fell from 13% to 6.3% while the spread of the corrected slope rose substantially.
- If the noisy predictor is biased, or its errors correlate with the response, correction can increase the slope bias instead of attenuating it — and in multiple regression, quantile regression and logistic regression the corrections depend on the correlation between noisy and noise-free predictors.

**Mitigations**

- Estimate τ² from replicates via E((W1i − W2i)²) = 2τ² and σ²X via E(Cov(W1, W2)) = σ²X, then report the attenuation factor 1/(1 + τ²/σ²X) alongside the raw slope so the reader sees the size of the bias.
- Power the study on the attenuated slope, not the true one, and report the widened intervals rather than treating non-significance as evidence of no effect.
- Check leverage and linearity in the extended region before using range extension, and stop extending where the linear model stops holding.
- Present the corrected slope with its own increased variability — both histograms, bias and spread — rather than the corrected point estimate alone.
- Verify the classical model's assumptions before correcting: measurements centered on true values, errors independent of the true value and of the response. Where they fail, this column defers to more sophisticated corrections in a follow-up article rather than applying the simple ones.

**What it kills in review**

- The expert report that converts a slope fitted on a proxy into a statement about true exposure. A 10% rise in measured blood glucose producing a 20% rise in the response does not mean a 10% rise in average blood glucose produces a 20% rise; the true effect is larger, and by an amount set by τ²/σ²X.
- The conclusion of "no association" from a non-significant slope on a noisy predictor. Attenuation plus Var(a1) > Var(b1) reduces power by construction — in the simulation the true slope of 1 was estimated at 0.763 on average.
- The corrected analysis presented as strictly better than the uncorrected one. Method-of-moments cut bias from 13% to 6.3% while substantially widening the slope distribution, and correction can worsen bias outright when the proxy is biased or its errors track the response.
