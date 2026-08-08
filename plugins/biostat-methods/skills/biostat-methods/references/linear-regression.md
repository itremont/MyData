# Linear regression — fitting, interpretation, and diagnostics

These three columns run from November 2015 to April 2016 and build the ordinary least squares core: what a fitted line estimates, what happens to a coefficient when a second predictor enters the model, and which observations the fit actually rests on. Everything here assumes additive, zero-mean errors and a predictor measured without error. `regression-robustness.md` covers what to do when those assumptions fail — contamination by outliers, non-constant variance, and noise in the predictor.

## Simple linear regression

**Citation stub:** Altman N, Krzywinski M | Nat Methods | 2015;12(11):999-1000 | doi:10.1038/nmeth.3627 | PMID 26824102

**One-line claim:** Least-squares regression estimates the conditional mean E(Y|X) as a line, and the uncertainty attached to that line splits into two distinct intervals — one for the mean response, one for a new observation — that answer different questions and fail under different conditions.

**Core mechanics**

- Y has a regression on X when the conditional mean E(Y|X) = m(X) varies with X. Association without regression is possible: E(Y|X) can be constant while the variance of Y increases with X. Regression may be linear, E(Y|X) = β₀ + β₁X, or nonlinear, E(Y|X) = exp(β₀ + β₁X). The model is Y = m(X) + ε with ε = Y − m(X); m(X) specifies the location of the distribution and ε captures its shape. The term "error" does not denote a mistake — Y has a distribution at every fixed X.
- Correlation and regression quantify the same trend from different sampling designs. In correlation both variables are sampled randomly (height and weight); in regression the independent variable is fixed and the response observed (dose). A randomly selected predictor is still treated as fixed when making predictions.
- Worked data-generating model: weight Y (kg) on height X (cm), with mean weight m(X) = 2X/3 − 45 for X > 100 and weight normally distributed at each height with σ = 3. Three weight measurements are taken at each height. Figure 3a repeats the exercise at σ = 2 and σ = 4 to show how scatter widens the bands.
- Least-squares estimation minimizes SSE = Σ(yᵢ − ŷᵢ)², where ŷᵢ = m(xᵢ) = b₀ + b₁xᵢ are the fitted, predicted or "hat" values. The column prints the closed forms b₀ = Ȳ − b₁X̄ and b₁ = r·s_X/s_Y, where s_X and s_Y are the sample s.d. values and r = r(X,Y). The second ratio is inverted relative to the estimator the rest of the column's algebra requires: b₁ = r·s_Y/s_X is what makes SSR/SST = r² come out, since SSR = b₁²·s_XX and SST = (n − 1)s²_Y.
- The LSEs of intercept, slope and fitted values are unbiased for the population values regardless of the error distribution, provided the errors have zero mean. Unbiased means not systematically too high or too low across repeated samples, not close in any one sample. The LSE is nevertheless very sensitive to extreme values of X (high-leverage points) and of Y (outliers), so diagnostic outlier analysis precedes any use of the estimates.
- "Linear" refers to linearity in the parameters, not in X. β₀ + β₁X² and β₀ + β₁sin(X) are linear regressions; exp(β₀ + β₁X) is not, because it is not a linear function of β₀ and β₁.
- ANOVA decomposition: total sum of squares SST = (n − 1)s²_Y, regression sum of squares SSR = Σ(ŷᵢ − Ȳ)², residual sum of squares SSE = Σ(yᵢ − ŷᵢ)², related by SST = SSR + SSE. SSR/SST = r² is the proportion of the variance of Y explained by the linear regression on X. MSE = SSE/(n − 2) is an unbiased estimator of the error variance σ² — the same role MSE plays in ANOVA for within-group variance. Residual d.f. = n − 2; the whole-line band uses 2 regression d.f. against those n − 2.
- Parameter uncertainty under constant error variance σ²: b₀ and b₁ have means β₀ and β₁ and variances σ²(1/n + X̄²/s_XX) and σ²/s_XX, where s_XX = (n − 1)s²_X. Collecting X over a wider range increases s_XX and therefore shrinks the variance of the slope. The predicted value ŷ(x) has mean β₀ + β₁x and variance σ²(1/n + (x − X̄)²/s_XX), giving SE(ŷ(x)) = √(MSE(1/n + (x − X̄)²/s_XX)).
- Slope test: t* = (b₁ − β₁)/SE(b₁), which under normal errors and a true null has a t-distribution with d.f. = n − 2. The column's worked test is against β₁ = 2/3, the known generating slope — not against zero. Even with non-normal errors, zero mean plus constant variance plus a large sample gives approximate normality of the estimates by the central limit theorem.
- Confidence interval for a coefficient: bᵢ ± t₀.₉₇₅·SE(bᵢ) with d.f. = n − 2. Confidence interval for the mean response at a fixed x: b₀ + b₁x ± t₀.₉₇₅·SE(ŷ(x)). This is a point-wise interval — the 95% coverage applies at a single fixed value of X. To cover the entire line 95% of the time, replace t₀.₉₇₅ with W₀.₉₇₅ = √(2F₀.₉₇₅), where F₀.₉₇₅ is the critical value of the F₂,ₙ₋₂ distribution. The line-wide band is wider because it must cover every point on the line at once.
- Prediction interval for a new observation at fixed x: b₀ + b₁x ± t₀.₉₇₅√(MSE(1 + 1/n + (x − X̄)²/s_XX)). It is wider than the confidence interval because it carries three sources of uncertainty — the population variance σ², the variance in estimating the mean, and the variability from estimating σ² by MSE. Confidence intervals are accurate when the estimator's sampling distribution is close to normal, which large samples usually deliver; the prediction interval is accurate only when the errors themselves are close to normal, and sample size does not fix that.
- Extensions built from the same machinery: E(Y|X₁,…,X_p) = β₀ + ΣβᵢXᵢ. Setting Xᵢ = X^i gives a polynomial of degree p. With p + 1 groups, setting Xᵢ = 1 when the sample comes from group i and 0 otherwise makes the fitted values the group means, the intercept the mean of the last group, and the slopes the differences in means. ANOVA is the special case: t treatments labeled by indicator variables X₁…X_t, E(Y|X₁…X_t) = μᵢ the ith treatment mean, and LSE predicted values equal to the sample means.
- Regression to the mean and the regression fallacy: predicting from a larger-than-average height H = 175 cm gives weight W = 71.6 kg; regressing H on W at W = 71.6 kg then gives H′ = 172.7 cm, closer to the mean than the height you started with. Start below the mean and H′ > H. The figure legend states the mean height as 64.6 cm, which is inconsistent — that is a weight-scale value, and the corresponding regression is drawn against a mean height near 165 cm. The fallacy is ascribing a causal mechanism to this shrinkage instead of recognizing it as a property of the estimation method.

**Decision rule**

- Match the interval to the claim. Confidence band for a statement about the mean response at a given X; prediction band for a statement about where a future individual measurement will land. Point-wise t₀.₉₇₅ for a single X; W₀.₉₇₅ = √(2F₀.₉₇₅) when the claim is about the line as a whole.
- Test the slope against the value the science implies, not reflexively against zero — the column's own example tests β₁ = 2/3 using t* = (b₁ − β₁)/SE(b₁) on n − 2 d.f.
- Spread X across the widest defensible range before adding replicates. Var(b₁) = σ²/s_XX with s_XX = (n − 1)s²_X, so range buys slope precision directly.
- Run leverage and outlier diagnostics before quoting any coefficient; LSE unbiasedness says nothing about its sensitivity to extreme X and Y.

**Failure modes**

- Reading ε as measurement error rather than as the spread of Y at fixed X, which turns a model of a conditional distribution into a claim about instrument precision.
- LSE is very sensitive to extreme values of the predictor (high leverage) and of the response (outliers), even though the estimates are unbiased.
- Prediction intervals are accurate only when the errors are close to normal, and that accuracy does not improve with sample size — the usual "large n fixes it" reasoning does not apply.
- The regression fallacy: treating regression to the mean as a causal effect. Predict Y from X, then X from Y, and the return value is always pulled toward the mean of X.
- Treating correlation and regression sampling designs as interchangeable, when one samples both variables at random and the other fixes the predictor.

**Mitigations**

- Write the model as Y = m(X) + ε in the Methods and state what the scatter at fixed X represents biologically; report σ or its estimate alongside the coefficients.
- Report leverage and influence diagnostics with every fit, or fit robustly in parallel (see `regression-robustness.md`).
- Check residual normality before publishing a prediction interval; if the errors are not close to normal, report the confidence band for the mean and say explicitly that individual-level prediction is not supported.
- For any group selected on an extreme baseline value, include an unselected comparison group; without one, the follow-up shift toward the mean is uninterpretable as an effect.
- State the sampling design explicitly — whether X was fixed by the experimenter or observed — and confine the "predictor" language to the design that supports it.

**What it kills in review**

- A figure whose 95% band around a fitted line is described in the legend as the range containing 95% of the data, when it is the point-wise confidence interval for the mean; the two differ by the √(1 + 1/n + …) factor and by whether error normality matters.
- An expert report claiming a treatment effect from the improvement of a group selected for extreme baseline values, with no control group — the regression fallacy, named in the column.
- A manuscript quoting r² as evidence of the model's correctness or of causation, when SSR/SST is only the share of the variance of Y that the fitted line accounts for.

## Multiple linear regression

**Citation stub:** Krzywinski M, Altman N | Nat Methods | 2015;12(12):1103-1104 | doi:10.1038/nmeth.3665 | PMID 26962577

**One-line claim:** A regression coefficient is a property of the model, not of the predictor: with correlated predictors, fitting one variable at a time drives the estimate from 0.7 to 0.44 and flips the sign of a second coefficient from −0.08 to +0.097.

**Core mechanics**

- Model: E(Y|X₁,…,X_p) = β₀ + Σβ_jX_j. The LSE minimizes SSE = Σ(yᵢ − ŷᵢ)² with ŷᵢ = b₀ + Σ_j b_j x_ij. With SSR = Σ(ŷᵢ − Ȳ)², the ratio R² = SSR/(SSR + SSE) is the amount of variation explained by the model, called the coefficient of determination in the multiple-predictor case.
- The slope b_j is the change in Y when predictor j changes by one unit and the others are held constant. Under normality and independence, any single slope can be tested with a t-test and all of them jointly with the regression F-test. The interpretation of b_j looks identical to the simple-regression case; the phrase "and others are held constant" is where the difficulty lives.
- Simulation: predict weight W (kg) of adult males from height H (cm) and maximum jump height J (cm). E(W|H,J) = β_H·H + β_J·J + β₀ + ε with β_H = 0.7, β_J = −0.08, β₀ = −46.5, and normally distributed noise of zero mean and σ = 1. Sample size n = 40, with H normal (mean 165 cm, σ = 3) and J normal (mean 50 cm, σ = 12.5). β_J is negative by construction because among men of the same height, lighter men tend to jump higher.
- Uncorrelated predictors, r(H,J) = 0. H alone: Ŵ = 0.71H − 51.7, R² = 0.66. J alone: Ŵ = −0.088J + 69.3, R² = 0.19. Both fitted: Ŵ = 0.71H − 0.088J − 47.3, R² = 0.85 — a plane in (H, J, W). The F-test for zero slopes is highly significant in all three cases, P ≤ 0.005.
- At exactly zero sample correlation the one-predictor-at-a-time slopes equal the multiple-regression slopes (0.71 and −0.088 in both settings) and the simple-regression R² values add to the multiple-regression R²: 0.66 + 0.19 = 0.85. This additivity is a property of orthogonality and disappears as soon as the predictors correlate.
- Correlated predictors, r(H,J) = 0.9. H alone: b_H = 0.44 (true β_H = 0.7), b₀ = −8.1, not significant, R² = 0.64. J alone: b_J = +0.097 — the wrong sign relative to β_J = −0.08 — with b₀ = 60.2, R² = 0.42. Both fitted: b_H = 0.63, b_J = −0.056, b₀ = −36.2, R² = 0.67. The two-predictor estimates land close to the truth; the one-at-a-time estimates do not, and one of them reverses direction.
- Across the full correlation sweep — 250 simulations at each value of −1 < r(H,J) < 1 — fitting H alone drives b_H steadily down from about 1 to 0.35 as r(H,J) increases. Mechanism: at a given height, larger J indicates fitness and is associated with lower weight. Under negative r(H,J), rising J comes with falling H and both push W down, so H's apparent effect is inflated; under positive r(H,J) the opposite holds and b_H is deflated. b_J behaves symmetrically, growing more negative when J and H are negatively correlated.
- With both predictors fitted, the estimates (b_H, b_J, b₀) are centered on the actual coefficients with the correct sign and magnitude at every level of predictor correlation. What degrades is precision: the standard error of the estimates increases steadily as |r(H,J)| increases. The simulation figure marks correlation intervals in red where more than 20% of estimated P values exceed 0.01.
- The intercept moves whenever a predictor with a nonzero mean is added — b₀ goes from −51.7 (H alone) to −47.3 (both) in the uncorrelated case, and from −8.1 to −36.2 in the correlated case — because the least-squares fit must pass through the sample means whenever the model includes an intercept.
- Zero predictor correlation is a design property, not a data property. A balanced factorial with fixed predictor levels gives sample correlation zero: fix three heights and three jump heights, select two men representative of each combination, and weigh 18 subjects. Select subjects first and then measure the predictors, and they are unlikely to have zero correlation.
- Lurking variables are unconsidered variables with strong effects on the estimated coefficients. Muscle mass is the column's example — plausibly causal for both body weight and jump height. Adding other predictors changes both the results and their interpretation.
- Three reasons not to add every available predictor: any correlation among predictors increases the standard errors of the estimated coefficients; more slope parameters reduce interpretability and create multiple-testing problems; and as the number of predictors approaches the sample size the model fits the noise, producing an excellent apparent fit and poor predictions. The column reports plain R² throughout and does not introduce an adjusted R²; the overfitting argument is where the complexity penalty sits. Interaction terms are likewise not developed here — the categorical construction comes from the companion simple-regression column, where p + 1 indicator variables (Xᵢ = 1 for group i, 0 otherwise) make the fitted values the group means, the intercept the mean of the last group, and the slopes the differences in means.

**Decision rule**

- Report every coefficient with the predictor set it came from. Changing the model changes the estimand, so coefficients from different models are not comparable quantities.
- Inspect the predictor correlation matrix before interpreting any coefficient. Where |r| is high, treat the model as predictive and withhold the "effect of X with the others held constant" reading of individual slopes.
- When two predictors both belong in the mechanism, fit both even when they are strongly correlated. The joint estimates stay centered on the truth and only the standard errors inflate; the one-at-a-time fits are what produce the 0.44 and the sign reversal.
- Use the F-test to ask whether the model predicts and the t-tests to ask about individual slopes, and expect collinearity to break the t-tests (b₀ = −8.1, ns) while the F-test remains significant.

**Failure modes**

- Omitted-variable bias from lurking variables: dropping J estimates β_H = 0.7 as 0.44, and dropping H estimates β_J = −0.08 as +0.097, wrong in sign as well as magnitude.
- Collinearity inflates standard errors monotonically in |r(H,J)|, so slopes become unstable and individually non-significant even when the model as a whole predicts well.
- Overfitting as the number of predictors approaches n — good apparent fit, poor prediction.
- Multiple testing across many slope parameters, plus loss of interpretability as the parameter count rises.
- Treating accurate prediction as evidence that the slopes reflect the true relationship between predictors and response — the column's explicit closing caution.

**Mitigations**

- Name the candidate lurking variables in the Methods, state which were measured, and show how the coefficients of interest move when each is entered and removed.
- Report the predictor correlations and the standard errors alongside the coefficients; when collinearity is high, present the model as a prediction rule and confine causal language to the design that supports it.
- Keep p well below n and validate on held-out data; an in-sample R² near 1 with p approaching n is a fit to noise.
- Pre-specify which slopes carry hypotheses and apply a multiplicity correction to the rest (see `comparison-and-multiplicity.md`).
- Separate the two claims in the text: state predictive performance with R² and the F-test, and state effect interpretation only where the correlation structure permits it.

**What it kills in review**

- An expert report that quotes an adjusted coefficient as "the effect of X controlling for Y" when X and Y are strongly collinear, with no standard errors and no correlation reported — the coefficient the report relies on is the one the column shows can reverse sign.
- A manuscript that compares coefficients across nested or non-nested models as though each estimates the same underlying quantity, when adding a predictor with a nonzero mean necessarily moves the intercept and shifts the correlated slopes.
- A paper that adds predictors until R² is satisfactory, without reporting p relative to n, the predictor correlations, or any out-of-sample check.

## Analyzing outliers: influential or nuisance?

**Citation stub:** Altman N, Krzywinski M | Nat Methods | 2016;13(4):281-282 | doi:10.1038/nmeth.3812 | PMID 27482566

**One-line claim:** Outlier, high-leverage point and influential point are three different things, separated by residual, h_ii and Cook's distance, and only the third changes the fit — moving a point at the predictor mean by 3 kg shifts the slope not at all, while moving a point at the edge by the same 3 kg drops the slope from 0.70 to 0.57.

**Core mechanics**

- The model is simple linear regression for the conditional mean E(Y|X) = β₀ + β₁X. When errors are additive, independent and zero-mean, LSE gives b₀ and b₁ by minimizing SSE = Σ(yᵢ − ŷᵢ)² with ŷᵢ = b₀ + b₁xᵢ. The residual rᵢ = yᵢ − ŷᵢ estimates the error. It is commonly also assumed that errors are normally distributed with constant variance independent of the predictor values.
- The regression line always passes through the means of predictor and response, and those means act as a pivot: a response far from the mean in X produces larger swings in the slope. Worked sample: n = 11 simulated from W(H) = −45 + 2H/3 + ε with ε normal, zero mean, Var(ε) = 1. The fit passes through mean height m_H = 165 cm and mean weight m_W = 65.2 kg, with slope 0.70 and SSE = 4.4. (Corrigendum, 14 April 2016: in the original print the MSE equation in the PDF was wrong and the Figure 1a mean height and mean weight were transposed; both are corrected here.)
- Low-leverage perturbation. The sixth observation sits at H = 165, the predictor mean. Changing W(165) from 65 to 62 — subtracting three times the noise, 3·Var(ε) = 3, which here also equals 3 s.d. since Var(ε) = 1 — drops the fitted value at that position from 65.2 to 64.9 and has essentially no effect on the slope. SSE rises to 13.8.
- High-leverage perturbation. The eleventh observation sits at H = 170. The same −3 change, W(170) from 68.3 to 65.3, drops the fitted value from 68.7 to 67.5 and the slope from 0.70 to 0.57. SSE = 12.8 — smaller than the low-leverage case, even though the fit moved far more. SSE also feeds the standard errors of the coefficients and fitted values, so statistical inference can shift substantially even when the influence on the fit is small.
- Influence of an observation (xᵢ, yᵢ) on the fit has two components: the distance between xᵢ and the mean of x, called leverage, which acts as the effect of a unit change in yᵢ on the fitted value ŷᵢ; and the distance between yᵢ and the fitted value at xᵢ when the line is fitted without (xᵢ, yᵢ), captured by Cook's distance.
- Leverage for simple linear regression: h_ii = 1/n + (xᵢ − x̄)²/S_xx, where S_xx = Σᵢ(xᵢ − x̄)². The subscript ii marks it as a diagonal element of the hat matrix. Leverage increases as the square of the distance from the predictor value to its mean. It is bounded, 1/n ≤ h_ii ≤ 1 — minimum at xᵢ = x̄ but never zero, so every observation affects its own fitted value.
- Leverage threshold: an observation is said to have high leverage if h_ii > (2p + 2)/n. For this example, p = 1 and n = 11 give a cutoff of 0.36. Cook's distance uses the separate cutoff 4/n, which for n = 11 is also 0.36 — the two thresholds coincide numerically here only because p = 1 and n = 11, not as a general identity.
- Leverage in multiple regression is harder to compute but still measures the distance between the vector of predictors and their mean, so predictors that are individually typical can be jointly extreme. In a sample of adults, 55 kg is a typical weight and 185 cm a typical height, but a 55-kg individual who is 185 cm tall is unusual, and that combination can have large h_ii.
- Because LSE minimizes Σrᵢ², high-leverage observations can pull the fit toward themselves and end up with small residuals, at the cost of increased residuals for low-leverage observations. Diagnose this with a plot of residuals versus fitted values: high-leverage points with large error pull the fit away from the rest and create a trend in the residuals. In this example the eleventh observation's residual is still large because shrinking it further would enlarge the others — but outliers at even higher leverage can have residuals smaller than typical observations. Outliers in y with small leverage appear as large residuals near the center of the plot.
- Cook's distance: D_i = (rᵢ²/((p + 1) × MSE)) × (h_ii/(1 − h_ii)²), where MSE = Σrᵢ²/(n − p − 1). Values greater than 4/n = 0.36 (n = 11) are considered high influence.
- Equivalent leave-one-out form: D_i = Σ_j(ŷ_j − ŷ_j(i))²/((p + 1) × MSE), where ŷ_j(i) are the fitted values obtained by excluding observation i. In this form Cook's distance is proportional to the distance the whole vector of predicted values would move if the observation were dropped — a leave-one-out measure of how the fitted values, equivalently the slopes, depend on each observation.
- D_i, h_ii and the standardized residual rᵢ/√MSE are usually reported separately but are related, and a large value of any of them means the predicted values and coefficients may be sensitive to a few unusual observations. Plotting standardized residual against leverage with the D_i = 4/n = 0.36 contour drawn separates the cases: the adjusted sixth observation stands out as a low-leverage outlier, while the eleventh observation has high leverage, a large residual and a large Cook's distance. Interpret such combined plots carefully — the fit may be pulled toward high-leverage outliers, leaving them with small residuals.
- Disposition depends on the cause, not on the diagnostic. Outliers attributable to spurious technical error can be removed or the experiment repeated. Outliers arising by chance from biological variability must not be: removing them underestimates the variability in the data and unduly influences inference. Influential high-leverage points may instead indicate that the linear approximation is only valid over a smaller region of the predictor space, since multiple linear regression is often just a local approximation to a nonlinear process. Except when an outlier is clearly a mistake in the experiment, it is never appropriate to simply remove it — enlarge the scope of the model to explain it, or discuss its effect on the fitted model and on the scientific conclusions. Where it is appropriate to model the bulk of the data and not use the outliers for prediction, the removed points must be clearly identified along with the reasons for excluding them.

**Decision rule**

- Compute h_ii, the standardized residual rᵢ/√MSE, and D_i for every fit before quoting a coefficient. Flag h_ii > (2p + 2)/n and D_i > 4/n.
- Classify before acting. A large residual alone is an outlier; extreme predictor values alone are leverage; only a large Cook's distance means the fit depends on the point. Deletion is defensible only for the first when it traces to identifiable technical error.
- Do not use SSE as a stability check. Here the low-leverage perturbation produced the larger SSE (13.8) while the high-leverage one (12.8) drove the slope from 0.70 to 0.57.
- When an influential point is retained, report the fit with and without it, and let the difference stand as the stated sensitivity of the conclusion.

**Failure modes**

- High-leverage points mask themselves: they pull the fit toward them and so produce small residuals, and at sufficiently high leverage their residuals can be smaller than those of typical observations.
- Removing chance outliers underestimates the variability in the data and unduly influences inference.
- Screening each predictor's own distribution misses joint leverage in multiple regression — the 55 kg at 185 cm case, where every marginal value is ordinary.
- A perturbation can leave the fit almost unchanged while moving SSE substantially, altering the standard errors of coefficients and fitted values and thus the statistical inference.
- Combined diagnostic plots are information-dense but easy to misread, precisely because the residual axis is compressed for the points with the most influence.

**Mitigations**

- Judge influence with Cook's distance rather than residual size, and read the standardized-residual-versus-leverage plot with the D_i = 4/n contour drawn on it.
- Retain chance outliers in the analysis and address them by widening the model or by reporting their effect on the conclusions, rather than by deletion.
- In multiple regression compute h_ii from the fitted model, which measures distance in the full predictor space, instead of screening predictors one at a time.
- Report SSE, MSE and the coefficient standard errors alongside the coefficients so a reader can see when inference has moved without the fit moving.
- Report the diagnostics as numbers with their cutoffs, not only as a plot, so the classification of each flagged point is auditable.

**What it kills in review**

- A regression whose headline slope depends on a single observation at the edge of the predictor range, published with no leverage or Cook's distance reported — here that dependence was the difference between 0.70 and 0.57.
- A manuscript or expert report that deletes "outliers" without naming which observations, giving the reason for each, and showing the fit with them retained.
- A multiple-regression analysis that declares the data clean after checking each predictor's marginal distribution, when the influential observation is an unusual combination of individually typical values.
