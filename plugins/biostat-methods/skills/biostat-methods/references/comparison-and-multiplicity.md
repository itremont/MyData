# Sample comparison and multiplicity

Three entries: what a two-sample comparison costs relative to a one-sample comparison, what happens when the comparison is run thousands of times, and when rank-based methods help or arithmetically cannot.

---

## Comparing samples — part I

**Citation stub:** Krzywinski M, Altman N | Nat Methods | 2014;11(3):215-216 | doi:10.1038/nmeth.2858 | PMID 24724163

**One-line claim:** Replacing a fixed reference with a second sample adds that sample's variance to the uncertainty of the difference, costing sensitivity and power; when observations are matched, the paired test recovers it.

**Core mechanics**

- Variance addition drives everything. For uncorrelated variables, Var(X − Y) = Var(X) + Var(Y). For sample means, Var(X̄) = Var(X)/n. In the worked figure, the one-sample variance of the mean, 0.14, becomes 0.28 in the two-sample case — the variance exactly doubles, so the standard error rises by √2.
- Pooled variance is the average of the two sample variances for equal n, and a weighted average with weights n − 1 and m − 1 otherwise.
- Worked numbers. One-sample, n = 5, mean 11.1, standard deviation 0.84, reference 10: t = 2.93, P = 0.04. Two-sample against a sample with mean 10 and standard deviation 0.85, m = 5: t = 2.06, P = 0.073, with 8 degrees of freedom. The same 1.1-unit difference loses significance purely to the added variance and the changed reference distribution.
- Power cost. The one-sample example has 52% power for a shift of 1.0; the two-sample test with 5 per group has 38%. Recovering 52% power requires 7 per group.
- Normality is the least burdensome assumption. Across a wide range of practical distributions, the actual type I error stays between 0.03 and 0.06 at a nominal 0.05 for n ≥ 5.
- Equal variance is also robust when sample sizes are equal: at nominal 0.05 the actual rate stays below 0.06 for n ≥ 15 regardless of how different the population variances are. With unequal sample sizes the departure is substantial, and Welch's variant — which replaces the pooled estimate and derives degrees of freedom from the two estimated variances — is required.
- Independence matters most. The operative criterion is a Pearson correlation near zero. Positive correlation makes the test conservative; negative correlation inflates the true type I error. At a nominal 0.05, the actual rate falls below 0.03 for correlation above 0.1 and rises above 0.08 for correlation below −0.1. A correlation of only 0.1 already breaks the nominal rate.
- Paired test. Build the sample of differences and run a one-sample test against zero. The same data give mean difference 1.1, standard deviation 0.65, t = 3.77, P = 0.02, against P = 0.073 unpaired.

**Decision rule**

- Independent groups, roughly equal n, comparable variances: pooled two-sample test with n + m − 2 degrees of freedom.
- Unequal sample sizes with suspected unequal variances: Welch's correction. It is the only version whose type I rate survives that combination.
- Matched measurements: paired test. It converts two uncertain quantities into one.

**Failure modes**

- Treating a second sample as a fixed reference, which halves the apparent variance and manufactures significance.
- Applying the pooled test to correlated data. A correlation of −0.1 pushes the true type I error above 0.08 while the analyst believes it is 0.05.
- Pooling variances when sample sizes are unequal and variances differ.
- Reading a non-significant two-sample result as evidence of no effect when the design had 38% power.
- Pairing data that are not genuinely matched.

**Mitigations**

- Report the design as paired or unpaired and justify it from how the data were collected.
- Check and report the correlation between the two series before choosing the test.
- Default to Welch when sample sizes are unequal; the cost is negligible and the protection is real.
- Report the power the design had for the effect size of interest alongside any null result.

**What it kills in review**

- A before-and-after comparison on the same subjects analyzed unpaired and reported as no change. The paired analysis on identical data moves P from 0.073 to 0.02.
- A pooled test at n = 5 per group with unequal variances defended by an appeal to robustness. Robustness holds at n ≥ 15 with equal n, not here.
- An appeal to t-test robustness against non-normality used to excuse correlated or repeated measures. That robustness covers distributional shape, not correlation.

---

## Comparing samples — part II

**Citation stub:** Krzywinski M, Altman N | Nat Methods | 2014;11(4):355-356 | doi:10.1038/nmeth.2900 | DOI verified against publisher record; not indexed in PubMed

**One-line claim:** With many simultaneous tests the unadjusted P value is uninterpretable, and false-discovery-rate adjustment preserves usable power where family-wise error control destroys it.

**Core mechanics**

- Unadjusted arithmetic. N tests at α produce αN expected false positives. At 10,000 tests and α = 0.05, 500 are wrongly called. With a 10% effect prevalence and 80% power, 1,250 are declared and 450 of them are wrong — roughly one in three discoveries false. At 1% prevalence, 495 of 575 discoveries are false.
- Simulation design. Per gene, control and treatment samples of 5 each, normal, effect genes shifted by 2 standard deviations (80% power at α = 0.05); two-sample t-test; N of 10, 100, 1,000, 10,000; effect prevalence 10% and 50%; 100 replicates per combination.
- The unadjusted false discovery rate rises with N at 10% prevalence: 21% at N = 10, 33% at 100, 36% at 1,000, 36% at 10,000.
- Bonferroni multiplies each P value by N and caps at 1, guaranteeing family-wise error below α. At N = 10,000 an observed P of 0.00001 becomes 0.1. Power collapses from 80% to about 33% at N = 10, 8% at 100, under 2% at 1,000, and 0.2% at 10,000. At 10,000 tests with 10% prevalence, of the 1,000 genes with a real effect you expect to find 2.
- Benjamini-Hochberg scales P values in inverse proportion to rank. At N = 1,000, Bonferroni power is under 2% while Benjamini-Hochberg holds 12% at 10% prevalence (false discovery rate 4.4%) and 56% at 50% prevalence (rate 2.2%). At N = 10,000 with 10% prevalence it finds 88 genes and is wrong 4 times, against Bonferroni's 2 findings.
- Holm's and Hochberg's methods apply less stringent family-wise adjustments; the benefit is realized only for small numbers of comparisons, roughly under 20, with high effect prevalence.
- Storey's method estimates the fraction of true nulls from the shape of the P-value histogram, since null P values are uniform while non-null P values pile up near zero. Two common estimators are twice the average of all P values, and twice the proportion of P values above 0.5. With R discoveries observed, roughly αN times the null fraction are expected false. Storey beat Benjamini-Hochberg on power in every simulated scenario at a false discovery rate held near 5%, but was unstable at N = 10 because the null fraction needs many tests to estimate.
- Adjusted P values from these methods are q values. A test's q value is the minimum false discovery rate at which it would be declared significant — a collective property of all tests at or below that rate, not the probability that this particular test is a false positive. That latter quantity is the local false discovery rate.

**Decision rule**

- Few comparisons and a false positive far costlier than a false negative: family-wise control.
- Screening with many comparisons: false-discovery-rate control, reporting q values.
- Storey's method when N is large enough to estimate the null fraction; Benjamini-Hochberg when it is not.
- Plot the distribution of unadjusted P values first. If the test's assumptions fail, the null P values are not uniform and every one of these methods loses its footing.

**Failure modes**

- Reporting unadjusted P ≤ 0.05 across thousands of tests. At 10% prevalence the realized false discovery rate is about 36%.
- Bonferroni at genome scale. Power of 0.2% makes the experiment inefficient, not rigorous.
- Reading a q value as the probability that a given hit is false.
- Estimating the null fraction from too few tests.
- Correcting P values produced by a test whose assumptions were violated.

**Mitigations**

- State N — the number of tests actually performed, including those not reported — and the adjustment method.
- Report q values with the count of discoveries and the expected number of false ones.
- Show the P-value histogram as a diagnostic.
- Use Benjamini-Hochberg as the default when the number of tests is modest.

**What it kills in review**

- A list of differentially expressed features at nominal P < 0.05 with no adjustment and no q values. A third of that list is expected to be false at 10% prevalence.
- A Bonferroni analysis across 10,000 tests that finds almost nothing and concludes there is no effect, when Benjamini-Hochberg on the same data recovers 88 hits with 4 errors.
- A q value of 0.01 described as a 1% chance that this feature is a false positive. That conflates the false discovery rate with the local false discovery rate.

---

## Nonparametric tests

**Citation stub:** Krzywinski M, Altman N | Nat Methods | 2014;11(5):467-468 | doi:10.1038/nmeth.2937 | PMID 24820360 | corrected after print 23 May 2014

**One-line claim:** Rank-based tests trade distributional assumptions for sensitivity, and at small samples their discrete P values impose a floor that can make significance arithmetically unreachable — but under skew or discrete sampling they outperform the t-test.

**Core mechanics**

- Sign test. The statistic is the count of values exceeding a proposed median. A sample of 6 against a median of 0.4 gives 5, and under the null the count is binomial with 6 trials at probability 0.5, so the two-tailed P is 0.22. The one-sample t-test on the same data gives t = 2.84 with 5 degrees of freedom and P = 0.04. The gap is the price of counting how many rather than how much.
- The sign test's floor at n = 6: reaching P below 0.05 requires all six values to exceed the median, which gives a two-tailed P of 0.03. This makes it a useful diagnostic. A reported P above 0.05 for a treatment that lowered blood pressure in 6 of 6 subjects is implausible, since the sign test alone yields 0.03.
- Wilcoxon rank-sum, also called Mann-Whitney. Pool both samples, rank, sum the ranks of the smaller sample, then subtract the smallest possible sum: W = R − n(n + 1)/2. In the worked comparison, ranks 1, 3, 4, 5 give R = 13 and W = 3; ranks 1, 2, 3, 6 give R = 12 and W = 2. W ranges from 0 to the product of the two sample sizes, here 24.
- Exact P values by enumeration for samples of 6 and 4: 210 distinct rank combinations giving 25 distinct values of W. Fourteen of 210 outcomes are as or more extreme than W = 3, giving P = 0.067; eight of 210 give P = 0.038.
- Discreteness and the minimum P. For samples of 6 and 4, the smallest one-tailed P is 1/210 = 0.005, two-tailed 0.01. Only two other two-tailed values fall below 0.05 — 0.02 and 0.038 — and the next is 0.07. No outcome has P = 0.05, so testing at a nominal 0.05 actually operates at 3.8%. For samples of 4 and 3 there are only 35 arrangements and the smallest two-tailed P is 0.057, making significance at 0.05 impossible.
- Multiplicity interacts fatally. Correction scales the smallest P by N, so 6 comparisons on samples of 6 and 4 can never yield an adjusted P below 0.05. Two-tailed significance across 10, 100, or 1,000 tests requires at least 400, 4,000, or 40,000 rank combinations, reached by sample pairs of (5, 6), (7, 8), and (9, 9).
- Large samples. When both exceed 10, W is approximately normal and the P value comes from a z-test on (W − m_W)/s_W. The column prints m_W = n₁(n₁ + n₂ + 1)/2 and s_W = √(m_W n₂/6). Note that m_W as printed is the mean of the rank sum, not of W as the column defines it two paragraphs earlier — for samples of 6 and 4, W ranges 0 to 24 with mean 12, while the printed formula gives 22. Use the standard forms n₁n₂/2 and √(n₁n₂(n₁ + n₂ + 1)/12), and treat this as a known slip in the source.
- Disagreement with the t-test is structural, not paradoxical. In the worked example Wilcoxon gives 0.07 and 0.04 while the t-test gives 0.04 and 0.06. Wilcoxon addresses medians, the t-test means, and for asymmetric distributions these diverge. Raising the largest value of one sample by 0.3 lifts its standard deviation from 0.28 to 0.35 and pushes the t-test P above 0.05, while the Wilcoxon P does not move because ranks do not move.
- Head-to-head simulation with normal, exponential, and uniform sources, 100,000 sample pairs per combination, at n = 5 and 25. At n = 5 the Wilcoxon false positive rate is 0.032, below the nominal 0.05 — an artifact of the discrete grid, not superiority. Under discrete sampling at n = 5, Wilcoxon power is 0.43 against the t-test's 0.46 but with lower false discovery; equalizing the operating rate at 0.032 gives 0.43 against 0.39. Differences shrink at n = 25 except under skew, where Wilcoxon power is much higher.
- Rank-based pairwise preference is intransitive. With three treatments the probabilities can cycle — 67%, 67%, 56% — so pairwise preference cannot order distributions.

**Decision rule**

- Skewed sources, ordinal data, or data where numerical differences are not interpretable: Wilcoxon rank-sum. Under exponential-type skew it beats the t-test outright.
- Discrete or rounded measurements at small n: Wilcoxon gives comparable power with lower false discovery.
- Unknown distribution and a quick assumption-free check: sign test, as a conservative diagnostic rather than a primary analysis.
- Before choosing a rank test, count the rank combinations. That count fixes the minimum P and therefore whether the planned significance level — and any multiplicity correction — is reachable at all.

**Failure modes**

- A hard P floor at small n. Samples of 4 and 3 can never reach 0.05.
- The nominal significance level is not the operating level. Samples of 6 and 4 tested at a nominal 0.05 operate at 3.8%.
- Multiplicity correction can make significance impossible even with maximally separated data.
- Wilcoxon reads as a test of equal medians only when the two distributions have the same shape. It does not simply make normality unnecessary.
- Rank insensitivity discards outliers and genuine effect magnitude alike, so power is generally lower.

**Mitigations**

- Compute the minimum attainable P at the planned sample sizes during design, before committing.
- Report the operating significance level, not only the nominal one.
- State the shape assumption when interpreting the result as a statement about medians.
- Where magnitude matters, report an effect estimate with a confidence interval alongside the rank test.

**What it kills in review**

- A reported Mann-Whitney P below 0.05 from groups of 4 and 3, where the smallest attainable two-tailed P is 0.057.
- Dozens of small-sample rank tests with multiplicity correction and reported adjusted hits, when the minimum P makes any adjusted value below 0.05 unattainable.
- A switch to a nonparametric test because the data are not normal, followed by an interpretation about means; or a Wilcoxon and t-test disagreement presented as a contradiction rather than a mean-versus-median distinction driven by one large value.
