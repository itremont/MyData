# Association, correlation, and causation

One entry, and the one most often abused in litigation and in observational-study abstracts. Read with `survival-and-causal-inference.md` for the propensity-score machinery that partially closes the gap, and `bayesian-inference.md` for the graphical account of how association arises with and without a causal link.

---

## Association, correlation and causation

**Citation stub:** Altman N, Krzywinski M | Nat Methods | 2015;12(10):899-900 | doi:10.1038/nmeth.3587 | PMID 26688882

**One-line claim:** Association is the general relation, correlation is the narrower monotone-trend subset, and causation implies association but neither implies nor is implied by correlation — so a correlation coefficient, however significant, licenses no causal claim and often no claim at all.

**Core mechanics**

- The headline asymmetry, in the paper's own words: correlation implies association but not causation; conversely, causation implies association but not correlation.
- Association is synonymous with dependence — one variable carries information about another. Independence means P(X | Y) = P(X). Correlation is more specific: an increasing or decreasing trend. Because not all associations are correlations, and causality connects only to association, correlation cannot be equated with causality in either direction.
- Confounding, worked. People drinking more than four cups of coffee daily show decreased skin cancer. The alternative explanation is that heavy coffee drinkers work indoors with little sun exposure. Hours spent outdoors is a common cause of both observations. The association suggests a hypothesis; it offers no proof.
- Pearson correlation is the covariance divided by the product of standard deviations. Both variables must be on an interval or ratio scale — the coefficient cannot be interpreted if either variable is ordinal. Its magnitude reaches 1 for a noiseless linear trend and decreases with noise, but a perfectly associated nonlinear trend can produce a magnitude below 1.
- Invariance and its limits. The coefficient is unchanged by shifting and scaling, but it is sensitive to nonlinear monotone transformation — the correlation of X with Y differs from the correlation of X with the logarithm of Y — and it is sensitive to the sampled range, decreasing as values are drawn from a narrower interval.
- Spearman correlation converts data to ranks and then applies the same formula. It suits monotone but nonlinear relations, works when a variable is ordinal, is more robust to outliers, and is invariant to monotone increasing transformation. Paired values from the worked figure make the divergence concrete: (1, 1), (0.91, 1), (0.82, 0.82), and (0, 0.04) — including a case with a Pearson coefficient of zero and a real relation.
- Anscombe's quartet is invoked directly: data sets with very different associations can share the same correlation, so a scatter plot is required to interpret the coefficient.
- Inference. The test statistic is √(degrees of freedom × r²/(1 − r²)), t-distributed with n − 2 degrees of freedom when the pair is bivariate normal and the population correlation is zero. The Spearman P value does not require normality. A 95% confidence interval, often bootstrapped, is more informative than the P value.
- Spurious correlation, simulated. Ten thousand samples of size 10 from two independent normal variables. Coefficients below 0.63 in magnitude are not significant, yet very large significant coefficients occur despite a true correlation of zero — the extremes were 0.91, 0.91, 0.89 and −0.94, −0.93, −0.91. These should be expected whenever many correlations are computed: a study with only 140 genes yields 9,730 correlations.
- Noise, simulated. Twenty samples of X against X plus normal noise, with X uniform on the unit interval. As the noise standard deviation moves 0.1, 0.3, 0.6, the coefficient falls 0.95, 0.69, 0.42. At 0.6 the coefficient of 0.42 has P = 0.063 and is not significant, although the underlying relationship is perfectly deterministic in X. Intervals exclude zero only below a noise level of 0.58.
- Sample size, simulated. At low noise the coefficient converges to 0.96 once the subsample exceeds 12; at higher noise both the coefficient is lower and larger subsamples are needed to estimate it robustly.
- Effect size against significance. The P value depends on both the coefficient and the sample size, so it must never be used as a measure of the strength of the association. Report r² — the proportion of variance in one variable explained by the other. A coefficient of 0.05 explains 0.25% of the variance; a coefficient of 0.9 explains 81%. For clustered units the intraclass correlation, between-cluster variance divided by total variance, is the percent of variance explained by clusters.

**Decision rule**

- Use Pearson only for interval or ratio data with a suspected linear trend. Switch to Spearman for monotone nonlinear relations, ordinal variables, or outlier-prone data.
- Always report the coefficient with a P value and a 95% confidence interval, and always plot the scatter.
- Report r² for magnitude. It converts a coefficient into variance explained and separates statistical from substantive significance.
- Treat any association, correlated or not, as a hypothesis about a common cause.

**Failure modes**

- Multiplicity. With 140 variables there are 9,730 correlations, and coefficients up to 0.94 in magnitude arise from pure noise at n = 10.
- A noise floor. A perfectly deterministic relation yields a non-significant coefficient of 0.42 at n = 20 with moderate noise. Absence of correlation is not absence of relationship.
- A coefficient of zero does not mean unassociated, as the paired Pearson-zero and Spearman-0.04 case and heteroscedastic association both show.
- Transformation and range artifacts. Log-transforming a variable changes the Pearson coefficient but not the Spearman; restricting the sampled range shrinks it.
- Large samples make trivial correlations significant. The P value is not an effect size.

**Mitigations**

- Apply a multiplicity correction and report the number of correlations computed, not only those shown.
- Report the confidence interval so a wide interval reveals an underpowered estimate.
- Plot the data; use Spearman when a monotone nonlinear relation is plausible.
- Pre-specify the transformation and the sampling range, and report both.
- Lead with r², and state what proportion of variance the finding actually explains.

**What it kills in review**

- An observational finding reported as a causal or protective effect, with no confounder identified and no acknowledgment that a common cause explains the data equally well.
- A high-dimensional screen reporting top correlations without multiplicity control, when the counter-simulation produces coefficients of 0.94 from independent variables at n = 10.
- A P value, or a significant small coefficient in a large sample, offered as evidence that an association is strong or biologically meaningful, in place of r², a confidence interval, and the scatter plot.

**Expert-witness note.** Opposing counsel will offer a correlation as causation, or offer the absence of a significant correlation as evidence of no relationship. Both are answerable from this entry alone: the first by naming a candidate common cause and demanding it be measured, the second by showing a deterministic relation that this design would have failed to detect.
