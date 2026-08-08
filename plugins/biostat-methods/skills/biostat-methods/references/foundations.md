# Foundations — uncertainty, error bars, P values, power

These four columns run consecutively from September to December 2013 and build one argument: a measurement is an estimate, its uncertainty shrinks only as 1/√n, the graphical conventions for showing that uncertainty are routinely misread, and the P value that summarizes it is meaningless without a stated power. Every other entry in this reference assumes these four. Read them as a single chain — the t statistic in the November column is the s.e.m. from the September column in the denominator, and the December column's rejection cutoff is that same t statistic given a decision threshold.

## Importance of being uncertain

**Citation stub:** Krzywinski M, Altman N | Nat Methods | 2013;10(9):809-810 | doi:10.1038/nmeth.2613 | PMID 24143821

**One-line claim:** Statistics does not tell us whether we are right; it tells us the chances of being wrong — and the machinery for that is sampling, the sampling distribution of the mean, and the central limit theorem.

**Core mechanics**

- Population = the set of entities about which inferences are made. Its frequency histogram is the population distribution, characterized by mean μ (location) and s.d. σ (spread). Greek letters for population, Roman for sample: X̄ and s versus μ and σ.
- The mean is the arithmetic average and is unduly influenced by extreme values. The median is more robust and more suitable for skewed or irregularly shaped distributions. The s.d. is built from the square of each value's distance from the mean and often appears as the variance σ², whose properties are mathematically easier to formulate.
- Normal-distribution rules of thumb printed in the column: 39%, 68%, 95% and 99.7% of values fall within ±0.5σ, ±1σ, ±2σ and ±3σ. These cutoffs do not apply to non-normal populations, whose spread is easier to interpret with the interquartile range.
- μ and σ cannot be measured directly. They are estimated by sampling — a sample being n data points drawn from the population, denoted X and indexed (X₁, X₂, …). Larger samples approximate the population better.
- The worked sampling example draws three samples of n = 5 from a population bounded roughly 0–30: X₁ = [1, 9, 17, 20, 26], X̄₁ = 14.6; X₂ = [8, 11, 16, 24, 25], X̄₂ = 16.8; X₃ = [16, 17, 18, 20, 24], X̄₃ = 19.0. Three samples from the same population, three different means.
- Validity requires a representative sample; the simple random sample — every population value has an equal chance of selection at each stage — is one route. Representative does not mean miniature replica: a sample will not resemble the population unless n is very large.
- The sample mean has its own distribution, the sampling distribution, constructed over all possible samples of a given size, with parameters subscripted by the sample variable (μ_X̄, σ_X̄). It is not directly measurable, because we never have all possible samples.
- **Central limit theorem.** The distribution of sample means approaches normal as n increases, *regardless of the shape of the population distribution*, as long as the frequency of extreme values drops off quickly. The CLT also fixes the parameter relations: **μ_X̄ = μ** and **σ_X̄ = σ/√n**.
- The CLT demonstration uses 10,000 samples at n = 3, 5, 10 and 20 drawn from four population shapes — normal, skewed, uniform and irregular. Normality of the sample-mean distribution is already visible at small n, but small n does not protect the individual estimate: in ten iterations of drawing 10,000 samples of size n = 3 from the irregular distribution, the fraction of sample means falling outside μ ± σ ranged from 7.6% to 8.6%.
- **s.d. versus s.e.m.** σ_X̄ is the spread of sample means; σ is the spread of the underlying population. As n increases σ_X̄ decreases (sample means grow more alike) but σ does not change (sampling has no effect on the population). The measured spread of sample means is the standard error of the mean, s.e.m. = s/√n, and it estimates σ_X̄.
- The convergence figure tracks X̄, s and s.e.m. for three samples as n goes from 1 to 100: X̄ and s approach μ and σ, and s.e.m. collapses as σ/√n.
- **The cost of precision.** Because of the 1/√n factor, the precision gain from a sample lags far behind the rate of data collection: *to double your precision, you must collect four times more data.*
- Framing quotes the column keeps in view: Huxley's "the great tragedy of Science — the slaying of a beautiful hypothesis by an ugly fact," Glantz's finding that "approximately half the articles published in medical journals that use statistical methods use them incorrectly," and Abelson's warning not to endow measurements with "an aura of exactitude and finality."

**Decision rule**

- Report the sample statistic as an estimate with an attached uncertainty, never as a point value. State n alongside it, because the uncertainty of the mean is not interpretable without n.
- Use s.d. when describing the spread of the data; use s.e.m. only when describing how well the sample mean pins down μ. They answer different questions and diverge by a factor of √n.
- Before adding replicates, compute what the added n buys: going from n = 4 to n = 16 halves the s.e.m.; going from n = 16 to n = 20 barely moves it. Spend the effort where the 1/√n curve is still steep.
- Do not assume a small sample resembles its population. If n is small, show the individual values.

**Failure modes**

- Confusing σ_X̄ with σ — treating the spread of sample means as the spread of the population, or vice versa. The column names this confusion explicitly.
- Interpreting a mean from a small sample as if it were μ. At n = 3 from an irregular population, 7.6–8.6% of sample means landed outside μ ± σ.
- Applying the ±1σ / ±2σ / ±3σ percentages (68% / 95% / 99.7%) to a population that is not approximately normal.
- Assuming a sample is unbiased because it was convenient. Surveys sample only those who agreed to participate and capture nothing about those who refused; the two groups may be meaningfully different.
- Expecting precision to scale with effort — planning as though doubling n doubles the resolution.

**Mitigations**

- Write the units into every figure legend and Methods sentence: "mean ± s.d." or "mean ± s.e.m., n = X." The confusion survives only in the ambiguity.
- For small n, plot every data point rather than a summary bar, and state the sample size in the same breath as the mean.
- For non-normal data, report the median and interquartile range instead of the mean and s.d.
- Document the sampling frame and the non-response: who could have entered the sample, who did, and who declined. Where non-response is measurable, compare responders to non-responders on available covariates.
- Do the 1/√n arithmetic during design: fix the target s.e.m. first, solve n = (s/target)², and price that n before committing.

**What it kills in review**

- A manuscript reporting "mean ± error" without naming the error type or n — the reader cannot distinguish a claim about data spread from a claim about estimate precision, and the two differ by √n.
- A protocol that justifies a sample size by feasibility ("we can process 12 samples per week") rather than by a target precision, then treats the resulting mean as if it were the population value.
- An expert report that quotes a mean from a handful of measurements as an established value, with no acknowledgment that repeated sampling would have produced a different number.

## Error bars

**Citation stub:** Krzywinski M, Altman N | Nat Methods | 2013;10(10):921-922 | doi:10.1038/nmeth.2659 | PMID 24161969

**One-line claim:** The three common error bars — s.d., s.e.m. and 95% CI — represent different quantities, have different lengths for identical data, and none of them permits the intuitive "overlap means not significant" reading.

**Core mechanics**

- All examples use independent (unrelated) samples of the same size drawn from normal populations with the same spread; significance of the difference in sample means is computed with the two-sample t-test and reported as P. Reporting the exact P value is preferred, though significance is conventionally assessed at a P = 0.05 threshold.
- The scale of the problem: when researchers were asked to estimate the separation required between two points with error bars for a difference at P = 0.05, **only 22% of respondents were within a factor of 2**.
- Usage audit of Nature Methods in 2012: error bars appeared in about two-thirds of the figure panels where they could be expected (scatter and bar plots). Type split nearly evenly between s.d. and s.e.m. — **45% versus 49%**. In **5%** of cases the error bar type was not specified in the legend. **Only one figure** used bars based on the 95% CI, despite CIs being a more intuitive measure of uncertainty and popular in the medical literature.
- **s.d. bars** describe the spread of the population and therefore predict the range of new samples; they also flag very large or very small population spreads. They only indirectly support visual assessment of differences in values.
- **s.e.m. bars** reflect the uncertainty in the mean and its dependency on sample size: **s.e.m. = s.d./√n**. They shrink as more measurements are made.
- **95% CI bars** are an interval estimate indicating the reliability of a measurement. Scaled to a confidence level CI%, the bar captures the population mean CI% of the time — about 19 in 20 for a 95% CI. In the demonstration, 20 samples of n = 10 from a normal population produce 20 intervals, of which two fail to capture the mean.
- **The exact worked case (sample means 0 and 1, n = 10).** With all three bar types drawn to the same length so they exactly abut, the underlying scenarios carry wildly different P values: s.d. bars abutting → **P = 0.0003**; s.e.m. bars abutting → **P = 0.17**; 95% CI bars abutting → **P = 0.005**. Visually identical, statistically incomparable.
- **Held at P = 0.05, the same data give three different bars.** To reach P = 0.05, s.e.m. bars for these data need to be about **0.86 arm lengths apart**; stated the other way in the same column, P = 0.05 is not reached until s.e.m. bars are separated by **about 1 s.e.m.** (the two figures are the same quantity reported at different precision). 95% CI bars are more generous: they **can overlap by as much as 50% and still indicate a significant difference**. If 95% CI bars just touch, the result is **highly significant, P = 0.005**.
- **The governing rule:** "a gap between bars does not ensure significance, nor does overlap rule it out — it depends on the type of bar." The specific counterexample the column supplies: the commonly held view that non-overlapping s.e.m. bars mean statistical significance is incorrect — at n = 10, s.e.m. bars that just touch correspond to P = 0.17.
- s.e.m. and 95% CI are related by the t statistic. In large samples an s.e.m. bar can be interpreted as a CI with a **confidence level of 67%**. Two useful approximations for CI size, which depends on n: **95% CI ≈ 4 × s.e.m. at n = 3**, and **95% CI ≈ 2 × s.e.m. for n > 15**.
- The column supplies a reference chart of s.e.m. and 95% CI bar spacing at P = 0.1, 0.05, 0.01, 0.005 and 0.001 for sample means of 0 and 1 at n = 10.
- A CI% bar does **not** capture the mean of a second sample from the same population with CI% probability. Because CI position and size vary with each sample, that chance is lower.
- Descriptive versus inferential: s.d. bars describe the data; s.e.m. and CI bars support inference about the mean. If you use s.d. bars, expect to explain to the reader that they reflect the variation of the data, not the error in the measurement. The correct reading of very large, heavily overlapping s.d. bars at P = 0.05 is that the means differ and the difference is detectable with sufficient n, *and* there is considerable overlap in the data from the two populations.
- The bars are not robust at small n — the CI bar length drops sharply in that regime. At n = 3, show individual data values instead. Related (paired, e.g. before/after) samples require different error bars entirely.

**Decision rule**

- Name the bar type and n in every legend. Without both, the bar carries no interpretable content.
- Never infer significance from bar geometry. Run the test and report the P value; the bars are illustration, not evidence.
- If bar geometry must carry the inference, choose the confidence level that makes it honest: **83% CI bars touch at P = 0.05**.
- Below about n = 5 — and certainly at n = 3 — drop the error bar and plot the individual points.

**Failure modes**

- Reading non-overlapping s.e.m. bars as significant. At n = 10 the touching case is P = 0.17, roughly three-and-a-half times the conventional threshold.
- Reading overlapping 95% CI bars as non-significant. They can overlap by up to 50% and still be significant.
- Publishing bars with no stated type — 5% of the 2012 Nature Methods sample did exactly this.
- Comparing bars across panels or papers that use different bar types, treating length as a common currency when the three types differ by factors of √n and t.
- Drawing error bars at n = 3, where they are not robust, and treating the resulting interval as a stable estimate.
- Expecting a 95% CI from one experiment to contain the mean of the next replicate 95% of the time.

**Mitigations**

- Report exact P values from the appropriate test in the text and legend; let the bars illustrate the estimate, not adjudicate the comparison.
- When the visual comparison matters, state the overlap rule that applies to your bar type — 95% CI overlap up to 50% is compatible with significance, touching 95% CI bars are P = 0.005.
- Make bar type and n mandatory legend elements in the internal review checklist; treat an unlabeled bar as a missing method.
- Never compare bar lengths across studies without converting to a common quantity; use s.e.m. = s.d./√n and 95% CI ≈ 2 × s.e.m. (n > 15) or ≈ 4 × s.e.m. (n = 3) to normalize.
- At n = 3, replace the summary bar with a dot plot of all values; the reader then sees the data rather than an unstable interval.
- State the CI as a statement about the population mean under repeated sampling, and do not present it as a prediction interval for the next experiment's mean.

**What it kills in review**

- A figure whose author argues significance from non-overlapping s.e.m. bars without running a test — the touching case is already P = 0.17, so the claim has no support at all.
- A figure legend that says "error bars represent error" or omits the type entirely, making the entire comparison unauditable.
- An expert report or manuscript that treats a published 95% CI as the range within which a replication's mean will fall 95% of the time.

## Significance, P values and t-tests

**Citation stub:** Krzywinski M, Altman N | Nat Methods | 2013;10(11):1041-1042 | doi:10.1038/nmeth.2698 | PMID 24344377

**One-line claim:** The P value is the probability, computed *assuming the null hypothesis is true*, of sampling an observation at least as far from the reference as the one obtained — a probabilistic significance, not a biological one.

**Core mechanics**

- **Setup.** Protein expression measured by western blot; observed value x = 12 against a reference level μ = 10 believed from past measurements.
- **Null distribution and H₀.** Random fluctuation is modeled by a distribution — the null distribution — embodying the null hypothesis that the observation is a sample from the pool of all possible instances of measuring the reference. Its mean is the reference expression μ; its spread is set by the experiment's reproducibility factors. Constructing it conceptually means making a large number of independent measurements of a protein whose mean expression is known to equal the reference. The test's purpose is to locate the observation on this distribution and identify the extent to which it is an outlier.
- **Definition of P.** The probability of sampling another observation from the null distribution that is as far or farther away from μ — measuring an expression value further from the reference than x. It is the area under the null curve in the shaded tails.
- **One- versus two-tailed.** The two-tailed P sums both shaded regions. When only one direction matters — x too big, or x too small — compute the area of only the corresponding single shaded region.
- **Estimating the null's spread.** Repeat the measurement. Four additional independent measurements give a sample with **n = 5**, sample mean **x̄ = 10.85**, sample s.d. **sₓ = 0.96**. The key assumption: sₓ is a suitable estimate of the s.d. of the null distribution — regardless of whether the sample mean is representative of the null distribution, its spread is assumed to be. This is the assumption of equal variances. Normality of the null distribution is assumed, not demonstrated.
- **Test statistic.** Transform the sample mean to **D = x̄ − μ** divided by the s.e.m. (sₓ/√n). Here D = 10.85 − 10 = 0.85, s.e.m. = 0.96/√5, and the resulting **t = 1.98**.
- **Why t, not z.** For most samples the sample variance sₓ² underestimates the variance of the null distribution; the distribution of sample variances is skewed, and the asymmetry is more pronounced at small n, where a variance smaller than the population's is more likely. Student's t distribution — William Gosset, publishing under a pseudonym to avoid difficulties with his employer, Guinness, during work on optimizing barley yields — has higher tails to absorb this underestimation. It is characterized by **d.f. = n − 1**. As n grows the t distribution approaches the normal.
- **The exact worked P values.** For the n = 5 sample with t = 1.98, the **t distribution gives P = 0.119**. Without the correction — using the normal distribution, which is too narrow — one would **underestimate P as 0.048** and thereby overestimate the significance of the finding. The correction shrinks with n: **the same t = 1.98 at n = 50 gives P = 0.054**, much closer to the normal-distribution value.
- **What n would have made this significant.** Holding D = 0.85 and sₓ = 0.96, a sample of at least **n = 8** makes the difference significant at P < 0.05: **t = 2.50, P = 0.041**.
- **Critical value and the CI identity.** The 95% confidence interval is a rearranged form of the one-sample t-test equation: **μ = x̄ ± t\* × s.e.m.**, where t\* is the critical value of the t statistic for a given n and P. In this example **n = 5, P = 0.05, t\* = 2.78**, giving the range of standard expression values compatible with the sample: **9.66 to 12.04**. Equivalently, population means of **μ < 9.66 and μ > 12.04** would yield P < 0.05; a null distribution with a mean inside 9.66–12.04 could not be rejected at P = 0.05 on the basis of this sample.
- **What the P value is NOT.** It is not the probability that H₀ is true. The column names this misinterpretation the **prosecutor's fallacy**, so called because of its frequent use in courtroom arguments. In calculating P we *assumed* H₀ was true and that x was drawn from H₀; a small P value merely tells us that an improbable event has occurred **in the context of that assumption**. The degree of improbability is evidence against H₀ and supports the alternative hypothesis that the sample comes from a population whose mean differs from μ.
- **The explicit limit statement:** "Statistical significance suggests but does not imply biological significance." The heading itself: "The P value reported by tests is a probabilistic significance, not a biological one."
- **Scope of the one-sample t-test.** It determines whether samples could come from a distribution with a given mean — comparing a sample mean to a putative fixed value μ — and constructs confidence intervals for the mean. Applications named: protein expression, quantity of drug delivered by a medication, weight of cereal in a cereal box.
- The column defers the formal treatment of α, the critical value x\*, type I error and power to the following column, which it names as the next step ("a more general type of calculation can identify conditions for which a test can reliably detect whether a sample comes from a distribution with a different mean — this speaks to the test's power").

**Decision rule**

- Report the exact P value with the test, n, and degrees of freedom (n − 1). At n = 5, P = 0.119 and P = 0.048 arise from the same t = 1.98 depending only on which distribution you used.
- Use the t distribution, not the normal, whenever σ is estimated from the sample. The penalty for skipping the correction is largest exactly where samples are smallest.
- Decide one-tailed versus two-tailed from the scientific question before seeing the data, and state which was used.
- Report the confidence interval alongside P. It carries the same information as the test — μ = x̄ ± t\* × s.e.m. is the rearranged test equation — but names the range of values the data cannot exclude.

**Failure modes**

- Reading P as the probability that H₀ is true — the prosecutor's fallacy. P is computed *under* H₀; it cannot be a probability *about* H₀.
- Reading statistical significance as biological significance. The column states the separation outright.
- Using the normal distribution when σ was estimated from the sample: at n = 5 this reports P = 0.048 where the correct answer is P = 0.119, converting a null result into a "significant" one.
- Assuming the null distribution's normality and the equality of variances without testing or acknowledging either — both are assumptions the column makes explicitly and flags as such.
- Treating a non-significant result as evidence of no difference. In this example the entire interval 9.66–12.04 remains compatible with the data.

**Mitigations**

- State P as "the probability of data this extreme or more, if H₀ were true," in the Methods sentence itself. The sentence blocks the fallacy at the point of writing.
- Pair every P value with an effect size in natural units — here D = 0.85 expression units on a reference of 10 — and let the biological argument rest on the magnitude.
- Use the t distribution with d.f. = n − 1 whenever σ is estimated; report the d.f. so a reviewer can confirm which distribution was used.
- Name the normality and equal-variance assumptions in the Methods, and show the data distribution (dot plot, Q-Q) so the reader can judge them.
- Report the confidence interval for every non-significant comparison so the reader sees which effect sizes remain compatible, rather than inferring absence of effect.

**What it kills in review**

- A results section that reports "P = 0.048, therefore there is a 95% chance the effect is real" — the prosecutor's fallacy stated in numbers, and additionally wrong here because at n = 5 the t-corrected value is 0.119.
- A manuscript that computes significance from a z-test or normal approximation on a handful of replicates without the t correction, and thereby manufactures significance out of a small-n variance underestimate.
- An expert report that treats P > 0.05 as proof that no difference exists, when the compatible range — the confidence interval — is wide enough to contain effects of clear clinical importance.

## Power and sample size

**Citation stub:** Krzywinski M, Altman N | Nat Methods | 2013;10(12):1139-1140 | doi:10.1038/nmeth.2738 | not indexed in PubMed; verified against publisher DOI metadata

**One-line claim:** Power is the probability of detecting a real effect — 1 − β — and it is fixed jointly by effect size, α and n, so a study that does not set it in advance cannot interpret a negative result.

**Core mechanics**

- **Definitions.** The alternative hypothesis H_A expresses the distribution of observations when the null is false; the difference between H₀ and H_A captures the experimental effect. Power (sensitivity) is the chance of appropriately rejecting H₀ when the data are drawn from H_A, calculated as the area of H_A in the H₀ rejection region. **Power = 1 − β**, where β is the type II error rate, the chance of a false negative — not rejecting H₀ when the data are drawn from H_A. **Type I error = α**, the chance of falsely rejecting H₀, a false positive: inferring an effect when there is none. **Specificity = 1 − α**, the chance of a true negative.
- **Effect size.** The difference between the distributions is expressed as the difference in means in units of s.d.: **d = (μ_A − μ₀)/σ**. Combined with sample size it becomes the noncentrality parameter, **d√n**. (An erratum published 26 November 2013 corrected the symbol μ₀ in this equation; a second erratum, 3 August 2015, corrected three instances in which "sensitivity" and "specificity" were switched.)
- **α and β trade off.** They are inversely related: decreasing α increases β and reduces power. Typically α < β because the consequences of a false positive — in the extreme, a retracted paper — are more serious than a false negative, a missed opportunity to publish. But the balance depends on objectives: if false positives get another round of testing while false negatives are discarded, β should be kept low.
- **The PPV table — why low power poisons the literature.** With 50% of hypotheses corresponding to a real effect and testing at the 5% level: power 0.2 → **PPV = 0.80** (80% of true positives missed, 20% of positive results wrong); power 0.5 → **PPV = 0.91**; power 0.8 → **PPV = 0.94**. With only 10% of hypotheses carrying a real effect — routine in multiple-outcome work such as gene expression studies: power 0.2 → **PPV = 0.31**, so over two-thirds of positive results are wrong; power 0.5 → **PPV = 0.53**; even at the conventionally acceptable minimum power of 0.8 → **PPV = 0.64**, more than one-third of positive results wrong, because although 8 out of 10 true effects are detected, a larger absolute number of false positives is declared — **4.5 out of 90 nulls**.
- **Empirical prevalence.** A power of 0.2 is identified as the **median in a recent review of the neuroscience literature**. An analysis of the medical research literature found **only 36% of the examined experiments with negative results could detect a 50% relative difference at least 80% of the time**. More recent reviews also report that most studies are underpowered; reduced power and increased false negatives are particularly common in omics studies, which test at very small significance levels to reduce the large number of false positives.
- **The stakes.** Studies with inadequate power are a waste of research resources and arguably unethical when subjects are exposed to potentially harmful or inferior experimental conditions. The Nature Publishing Group checklist for statistics and methods opens with: "How was the sample size chosen to ensure adequate power to detect a pre-specified effect size?"
- **The worked example (H₀ and H_A normal, σ = 1, μ₀ = 10; rejection region one-sided, H₀ rejected for values larger than x\*).** At **α = 0.05**, reject when **x > 11.64**. For **μ_A = 12** the fraction of H_A beyond that cutoff — the power — is **0.64**, with **β = 0.36**.
- **Buying power with specificity.** Raising **α to 0.12** lowers the cutoff to **x > 11.17** and raises power to **0.80** (β = 0.20). This 25% increase in power costs more than a doubling of the false positive rate (α = 0.12 vs 0.05). The column's verdict on this route: for μ_A = 12 **the highest power achievable at α ≤ 0.05 is 0.64**. The power curve as a function of x\* is S-shaped, reflecting the rate of change of the area under H_A beyond x\*.
- **Buying power with n — the required sample size.** Replacing single values with the sample mean x̄, which has spread σ/√n, shrinks the distributions and reduces their overlap; as n increases, the H₀ rejection cutoff decreases in proportion to the s.e.m. For **d = 1 and α = 0.05**, the printed power values are **n = 1 → 0.26, n = 3 → 0.53, n = 7 → 0.84**. So **n = 7 is the worked answer for clearing 80% power**: averaging seven measurements detects a 10% increase in expression (μ_A = 11, d = 1) **84% of the time at α = 0.05**. Tightening α costs more n: for d = 1, **n = 22 achieves power 0.99 at α = 0.01**.
- **Buying power with effect size.** A more extreme experimental treatment can induce a larger d, and power rises with d because the distributions overlap less. At **α = 0.05 and n = 3**, detecting μ_A = 11, 11.5 and 12 (10%, 15% and 20% relative increase; **d = 1, 1.5 and 2**) gives power **0.53, 0.83 and 0.97** respectively.
- **The design sequence, stated a priori.** Set α and power to be statistically adequate — traditionally **0.05 and 0.80**. Then determine n on the basis of the smallest effect worth measuring. If the required n is too large, reassess the objectives or more tightly control the experimental conditions to reduce the variance. σ itself is hard to change, though measurement error can be reduced.
- **The column contains no endorsement of post-hoc power.** Its only retrospective statement is interpretive, not computational: "When the power is low, only large effects can be detected, and negative results cannot be reliably interpreted." Power is prescribed as a design input, set before n is chosen — never as a statistic computed from the observed effect after the fact.
- **These calculations are idealized** because the exact shapes of H₀ and H_A were assumed known. In practice, because population σ is estimated from the samples, power is decreased and a slightly larger sample size is needed to achieve the desired power.

**Decision rule**

- Fix α = 0.05 and power = 0.80 first, then solve for n against the smallest effect worth detecting. Reversing the order — computing what effect a feasible n can detect — is legitimate only if that detectable effect is then defended as scientifically meaningful.
- Inflate the analytical n. The printed numbers assume σ is known; estimating σ from the sample lowers realized power, so a slightly larger sample size is required.
- Prefer buying power with n or with a larger induced effect, not with α. Moving α from 0.05 to 0.12 bought 0.64 → 0.80 power at the cost of more than doubling the false positive rate.
- Where the prior probability of an effect is low — screens, omics, any multiple-outcome design — treat 0.80 as a floor, not a target: at a 10% effect prior, power 0.80 still leaves PPV = 0.64.

**Failure modes**

- Interpreting a negative result from an underpowered study as evidence of no effect. At power 0.2, 80% of true effects are missed.
- Ignoring the prior plausibility of the hypotheses tested. The same power 0.2 gives PPV 0.80 at a 50% effect prior and PPV 0.31 at a 10% prior — over two-thirds of positives wrong.
- Loosening α to reach a power target without stating that the false positive rate rose with it.
- Sizing a study to the effect one hopes for rather than the smallest effect that matters, which inflates d and shrinks the required n. At n = 3 and α = 0.05, power falls from 0.97 at d = 2 to 0.53 at d = 1.
- Treating a textbook or software power calculation as exact when σ was estimated from data — the calculation is idealized and overstates realized power.

**Mitigations**

- State in the Methods the effect size, α, target power and resulting n, and interpret any negative result strictly as "this design could detect d ≥ X with probability 0.80," not as absence of effect.
- Report the assumed prior plausibility or, for multiple-outcome designs, the multiplicity correction and the resulting PPV; a 5% false positive rate applied to 90 nulls yields 4.5 false positives regardless of how good the power is.
- If α is relaxed, print both the new α and the accompanying false positive rate in the same sentence as the power claim, and justify the asymmetry (e.g. false positives face a confirmatory round).
- Anchor the effect size to the smallest clinically or biologically meaningful difference, decided and recorded before data collection, and show the power at that d — not only at the hoped-for d.
- Add margin to the computed n to cover the loss from estimating σ, and state the added margin explicitly rather than quoting the idealized n.

**What it kills in review**

- A manuscript concluding "no significant difference, therefore no effect" with no power statement — the column's own framing is that negative results from low-power studies cannot be reliably interpreted, and the empirical benchmark is that only 36% of published negative-result experiments could detect a 50% relative difference 80% of the time.
- A protocol whose sample size is asserted without an effect size, α and target power, or one that reaches its target power by relaxing α without disclosing the resulting false positive rate.
- A screening or omics analysis that reports positive findings without accounting for the low prior probability of effect — at a 10% prior and power 0.8, more than a third of the positives are false.
- A post-hoc power calculation offered in rebuttal to explain a null result; power is a design parameter set before n is chosen, and the column prescribes it only in that direction.
