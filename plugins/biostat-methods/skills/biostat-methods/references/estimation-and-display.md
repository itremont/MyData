# Estimation, resampling, and display

Two entries: how to obtain uncertainty for an estimator with no analytic sampling distribution, and how to display a sample so the reader can see what the summary statistics hide.

---

## Sampling distributions and the bootstrap

**Citation stub:** Kulesa A, Krzywinski M, Blainey P, Altman N | Nat Methods | 2015;12(6):477-478 | doi:10.1038/nmeth.3414 | PMID 26221652 | PMC4737599

**One-line claim:** When an estimator's sampling distribution cannot be derived analytically, resampling the observed data or a fitted model reconstructs that distribution empirically, yielding standard errors and bias estimates without collecting more data.

**Core mechanics**

- Definitions. An estimator is a function computing a quantity from a sample; its sampling distribution is the distribution of estimates across repeated samples of the same size; the standard deviation of that distribution is the standard error. For the sample mean of a normal population the sampling distribution is normal with standard deviation σ/√n.
- The standard error measures precision only. It is not a confidence interval and says nothing about closeness to the truth. Accuracy requires bias, the expected difference between estimate and true value.
- Nonparametric bootstrap. Draw new samples of the same size by sampling the observed data with replacement, recompute the estimator on each, and treat the resulting distribution as an approximation to the sampling distribution. No model assumption. The only requirement for either bootstrap is that data are independently sampled from a single source distribution.
- Parametric bootstrap. Estimate the parameters of an assumed model from the sample, then simulate from that model. It can generate values absent from the sample, including values outside the observed range — the source sample's maximum was 29 while one simulated sample contained 30 — producing a smoother distribution.
- Worked example. A source sample of 25 cell counts with mean 5.48, variance 55.3, variance-to-mean ratio 10.1, drawn from a negative binomial with mean 5 and variance 50; a matched bimodal source, a mixture of two Poissons with the same mean and variance and the same sample ratio of 10.1. Ten thousand bootstrap samples of size 25 per method.
- Quantitative results for the standard deviation of the variance-to-mean-ratio sampling distribution. True values are 4.58 for the negative binomial source and 1.59 for the bimodal source. The parametric bootstrap assuming a negative binomial reproduces 4.58 exactly when the model is correct, but returns 4.35 for the bimodal source — wrong shape and a large overestimate of 1.59. The nonparametric bootstrap returns 2.61 and 1.33, which are 43% and 16% below truth.
- Bias estimation. Treat the estimate from the original sample as the reference; if bootstrap estimates are systematically larger or smaller, the original estimate is predicted to be biased. In these simulations no significant bias appeared.
- Motivating biology. The Luria-Delbrück experiment distinguishes induced mutation, where counts are Poisson and the variance-to-mean ratio is 1, from spontaneous mutation propagating across generations, where the ratio is much greater than 1. The column's own small simulation — 10,000 cultures over few generations, rates tuned to equal means — reports 3.92 ± 2.07 spontaneous against 3.92 ± 1.42 induced. Reproduced as printed. At only four generations the separation is modest and neither standard deviation matches the asymptotic Poisson value of 1.98, which is the column's point: the ratio separates the mechanisms only once enough generations have elapsed.

**Decision rule**

- Reach for the bootstrap when the estimator is a complex function of the data — a ratio, an index, a normalized count, a machine-learning output, phylogenetic tree support — so that no theoretical sampling distribution is derivable, and when collecting more samples is impractical.
- Prefer the nonparametric bootstrap when the source distribution is uncertain. It reconstructed the sampling distribution reasonably for both sources, while the parametric version worked only when its model matched.
- Use the parametric bootstrap only when system knowledge justifies the model. Its payoff is smoother distributions and values beyond the observed range.
- It answers what a standard error alone cannot: the shape of the estimator's distribution, comparison of competing estimators of the same quantity, and a direct bias check.

**Failure modes**

- A wrong parametric model. With a bimodal source and a negative binomial assumption, the parametric bootstrap returned 4.35 against a true 1.59.
- Small-sample nonparametric bootstrap underestimates the standard error, because it can only reuse observed values. Here by 43% and 16%.
- Violating independence, or pooling data from more than one source distribution.
- Reporting a standard error as though it were a confidence interval.
- Concluding no bias without performing the comparison that defines the check.

**Mitigations**

- Run both bootstraps and report the discrepancy; a large gap indicates the parametric model is wrong.
- At small n, report the bootstrap standard error as a lower bound and state the direction of the bias.
- State the sampling scheme and confirm a single source distribution before resampling.
- Report the bootstrap distribution, not only its standard deviation.

**What it kills in review**

- A point estimate of a derived statistic reported with no uncertainty, defended on the grounds that its sampling distribution is intractable. The bootstrap supplies it from data already collected.
- A model-based error estimate presented without justification of the model or any check against a nonparametric alternative, given the 4.35-against-1.59 failure.
- Small-sample bootstrap standard errors quoted as unbiased precision estimates, ignoring a documented downward bias of up to 43%.

---

## Visualizing samples with box plots

**Citation stub:** Krzywinski M, Altman N | Nat Methods | 2014;11(2):119-120 | doi:10.1038/nmeth.2813 | PMID 24645192

**One-line claim:** Box plots built from quartiles convey center, spread, skew, and outliers at samples as small as 5 without distributional assumptions, and should displace bar-plus-error-bar charts as the default for showing sample data.

**Core mechanics**

- The box spans the interquartile range, the central 50% of the data. Box length is that range; box width is arbitrary. An interior line marks the median, which is not necessarily central. In the worked skew-normal example with 20 observations, the median is −0.19 and the interquartile range 1.38 (Figure 1, which also gives Q1 −0.78 and Q3 0.60); the same strong-right-skew distribution is tabulated as −0.19 and 1.37 in Figure 3, and both values are reproduced here as printed.
- Whiskers. Tukey style extends to the most extreme point no more than 1.5 interquartile ranges beyond the box edge; Spear style extends to the minimum and maximum. The 1.5 multiplier corresponds to about ±2.7 standard deviations and 99.3% coverage for a normal distribution. Whiskers need not be symmetric, and points beyond them may be plotted individually.
- The notch is a 95% interval for the median, given by median ± 1.58 × interquartile range/√n. It is a normal-based approximation, accurate in large samples for other distributions. Non-overlapping notches indicate the medians differ; overlapping notches do not rule out a difference.
- Minimum sample size is 5, preferably larger. Below 5, show individual points. Histograms by contrast need at least 30. Box width may be scaled in proportion to √n, the factor by which precision improves with sample size.
- Software dependence is real. There is no universally agreed method to compute quartiles — simple averaging against linear interpolation — and some software uses hinges, the medians of the lower and upper halves, producing boxes that differ slightly from quartile-based ones.
- Quartiles beat mean and standard deviation for skewed data. Four distributions all with mean 0 and standard deviation 1 have distinctly different medians and interquartile ranges: uniform median 0 and range 1.74; normal 0 and 1.35; slight right skew −0.12 and 1.33; strong right skew −0.19 and 1.37.
- Overlays are compatible. A mean with standard-error or 95% interval bars can be drawn inside the box. If data are normal, more than 95% of standard-error bars fall within the interquartile range for n ≥ 14; for 95% interval bars the cutoff is n ≥ 28.

**Decision rule**

- Use box plots when the population is asymmetric, irregularly shaped, or outlier-prone, and whenever three or more samples must be compared.
- Use them at n ≥ 5, where a histogram is unusable and where they give more tail detail than any mean-and-error summary.
- Combine box plot, mean, and 95% interval when both sample description and inference about the mean are needed. This fits in roughly the same space as a plain mean-and-error plot.
- Reserve bar charts with error bars for counts and proportions.

**Failure modes**

- Repurposing boxes or whiskers to display the mean, standard deviation, or standard error. The quartile convention is established and must not be overloaded.
- Drawing box plots below n = 5, or showing notches that extend beyond the box. At n between 5 and 10, samples from one population give very different box plots and notches commonly overrun the box. Even at n = 50 whisker position varies substantially.
- Interpreting the notch analytically when the population is likely non-normal and n is small.
- Reading skew features as real at small n, when they arise by chance.
- Omitting construction details. Fewer than 20% of box plot figures surveyed specified both sample size and whisker type, although width, whisker rule, notch, and outlier display are all tunable.

**Mitigations**

- State n, the quartile method, and the whisker convention in every legend.
- Overlay the individual points when n is under about 20.
- Suppress notches at small n, or replace them with a bootstrap interval for the median.
- Use one convention consistently across a figure set.

**What it kills in review**

- Bar heights with one-arm standard-error bars presented as sample distributions. The bar encodes the mean as height rather than as the position of its top, so baseline shifts, cut axes, axis breaks, and log scaling change apparent relative magnitudes. The survey counted 100 such figures against 20 box plots in a single journal year.
- A box plot legend omitting sample size and whisker convention, which leaves whisker ends uninterpretable and quartile-against-hinge ambiguity unresolved.
- A claim that medians do not differ, drawn from overlapping notches; or notched boxes at n between 5 and 10 where the notch spills past the box.
