# Bayes factors and evidence

What the Bayes factor is, what it is not, how to grade it, when it may be monitored, and how to report it so a reviewer cannot dismantle it.

**Provenance.** Every full entry below was written from the complete text of its source, not from the abstract. Compact entries at the end were written from the abstract and first pages and are labeled `[abstract-level]`. Reference numbers run in the 200-series and are listed in `citations-ama.md` under "Bayesian corpus." The 200-series exists because references 1-59 and the 100-series in `adaptive-bayesian-trials.md` Part 5 are already taken; superscripts across the whole skill are therefore not a single ascending sequence, and the module a numeral belongs to must be read from the context.

Read the first entry before the rest. The reporting standard in entry 200 is the format every other entry assumes.

---

## Why this framework, in plain terms

**What a P value gives you.** The probability of data at least this extreme if a stated null were true. It cannot be turned around. Modeling H₀ and not H₁ permits only a two-way distinction, so a large P value cannot separate good evidence for H₀ from not much evidence at all; a large P value can arise simply from a large standard error.²⁰³

**What a Bayes factor gives you.** The ratio of how well two fully specified models predicted the data that actually arrived. BF₁₀ = 5 means the observed data are five times more likely under H₁ than under H₀.²⁰⁰ The quantity is symmetric: BF₁₀ = 1/BF₀₁. This buys the three-way distinction: strong evidence for the alternative, strong evidence for the null, and data too insensitive to discriminate.²⁰⁴

**Where the advantage is real.**

- It separates absence of evidence from evidence of absence, which post hoc power cannot do. Observed power is a transformation of the P value and carries no information about the type II error rate beyond it.²⁰⁴
- It may be monitored continuously. Strictly, there is no Bayesian need to pre-specify sample size; one may stop when BF₁₀ ≥ 10 or BF₀₁ ≥ 10, optionally capped by a maximum N.²⁰⁰
- Evidence updates coherently. Analyzing data in two stages and analyzing them all at once give the same answer, and the two stage-wise Bayes factors multiply to the combined one.²⁰⁸
- It puts accepting and rejecting the null on equal footing, which is what an invariance, equivalence, or safety claim needs.²⁰²

**Where it costs you.**

- The value depends on the prior on the test-relevant parameter under H₁. Mitigation: report a robustness curve across prior widths as a standard element and pre-register the width.²⁰⁰
- A Bayes factor favoring H₁ does not mean H₁ predicts the data well. In Anscombe's quartet, H₁ gives a dreadful account of three of the four data sets and is still supported relative to H₀.²⁰⁰ Mitigation: check the model before reading the ratio.
- Noninformative priors on the test-relevant parameter break the test. As the prior widens, unlikely values dominate, the expected likelihood approaches zero, and the Bayes factor favors the null irrespective of the data.²⁰²˒²⁰⁷ Mitigation: put the prior on standardized effect size, which has a natural scale, and keep it proper.
- Verbal grades are a convention of Jeffreys, not a fact about evidence.²⁰⁰ Mitigation: report the number.

---

## The reporting standard

**Citation stub:** ²⁰⁰ van Doorn J, van den Bergh D, Böhm U, et al | Psychon Bull Rev | 2021;28(3):813-826 | doi:10.3758/s13423-020-01798-5 | PMID 33037582

**One-line claim:** A Bayesian analysis is reportable only if the prior, the Bayes factor with its subscripts, the posterior median and credible interval, the robustness across prior widths, and the numerical error percentage are all on the page.

**Core mechanics**

- Four stages with distinct requirements: planning, executing, interpreting, reporting. Preregistration and the sampling plan belong to stage 1.
- BF₁₀ = 5 means the data are 5 times more likely under H₁. Bayes factors range from 0 to ∞; BF = 1 means both hypotheses predicted the data equally well.
- Grading used in the paper, following Jeffreys: **1 to 3 weak, 3 to 10 moderate, above 10 strong.** The paper's own figure axis labels the 1-to-3 band "anecdotal" while the text calls it "weak"; the two terms are used for the same band. The paper does **not** endorse the five-level scheme (very strong, extreme) sometimes attributed to it.
- Default prior on effect size for the t test is Cauchy with spread r = 1/√2, truncated at zero for a one-sided test. Wide is r = 1, ultrawide is r = √2.
- A one-sided hypothesis yields a more diagnostic test than a two-sided one, because it makes a riskier prediction. For estimation, always use the two-sided model: a positive one-sided model keeps all posterior mass positive even when the observed effect is negative, falsely suggesting a small positive effect.
- Worked stereogram example. Original N = 103, 25 excluded on a stereo-acuity test, 78 analyzed (43 NV, 35 VV). Raw fuse-time standard deviations 8.085 and 4.802, so equal variance is untenable; after log transformation they are 0.814 and 0.818.
- Results: one-sided BF₊₀ = 4.567 (moderate). Bayesian Mann-Whitney U as a robustness check gives BF₊₀ = 5.191. The two-sided versions give BF₁₀ = 2.323 (t) and 2.557 (Mann-Whitney).
- Robustness plot: maximum BF₊₀ = 5.142 at r = 0.3801; user prior (r = 1/√2) 4.567; wide (r = 1) 3.855; ultrawide (r = √2) 3.054. The paper's own verdict on this pattern is that the evidence "is not particularly strong and will not convince a skeptic."
- Estimation: posterior median δ = 0.47, 95% central credible interval 0.046 to 0.904.
- Error percentage from the numerical algorithm should be reported; below 20% is generally acceptable. A Bayes factor of 10 with a 50% error percentage could fluctuate between 5 and 15 on recomputation, which matters; the same 50% error on a Bayes factor of 1000 does not.
- Unconditional (model-averaged) posterior: a mixture of a spike at the null and the H₁ posterior, weighted by posterior model probabilities. In the example p(H₁ | D) = 0.7, so about 70% of the unconditional posterior mass sits under H₁.

**Decision rule**

- Report the prior distribution type and its parameter values in the methods, before any result, and justify informed priors specifically.
- Report the Bayes factor with its subscripts, the robustness range, and the error percentage.
- Report the posterior median and a 95% credible interval whenever an effect size matters, which in clinical work is always.
- Where the sample accumulates over time, add the sequential Bayes factor plot.
- Publish the analysis file so a reviewer can rerun it.

**Failure modes**

The paper lists five recurring misinterpretations, and each is worth checking in a manuscript:

- Treating the Bayes factor as the posterior odds. Posterior odds = Bayes factor × prior odds.
- Confusing prior model probabilities with parameter prior distributions.
- Conducting a test by inspecting a credible interval. Berger, quoted in the paper: "Bayesians cannot test precise hypotheses using confidence intervals... This is simply wrong if done in a Bayesian formulation."
- Overstating the evidence. A Bayes factor of 3 is some support, not grounds for all-or-none acceptance.
- Forgetting that the answer depends on the question asked. One-sided and two-sided analyses change both the Bayes factor and the posterior.

**Mitigations**

- Preregister prior width and stopping rule; report both, labeled, even when the study was not preregistered.
- Publish the robustness curve. In the worked example the Bayes factor ranges from about 3 to 5 across plausible widths, which is what a reader needs to see.
- Report testing and estimation together. They answer different questions.
- Where assumptions fail, run the non-parametric counterpart as a planned robustness check rather than a rescue.
- Consider a multiverse analysis over the arbitrary preprocessing decisions, specified at study onset.

**What it kills in review**

- A Bayesian result reported as "strong evidence" with no number, no prior, and no robustness check.
- A hypothesis test conducted by checking whether zero falls in a credible interval.
- A prior width that differs from the software default with no stated justification.
- A claimed null where BF₀₁ sits between 1 and 3.

---

## Ten advantages, and the objections answered

**Citation stub:** ²⁰¹ Wagenmakers EJ, Marsman M, Jamil T, et al | Psychon Bull Rev | 2018;25(1):35-57 | doi:10.3758/s13423-017-1343-3 | PMID 28779455

**One-line claim:** Bayesian testing quantifies evidence on a continuous scale, permits evidence for the null, and is unaffected by the sampling intention, and the standard objections to it have answers.

**Core mechanics**

- BF₁₀ = 0.2 means the data are 5 times more likely under H₀. Direction of evidence is a matter of which way the ratio is written, not a different analysis.
- Evidence for absence is gradable: BF₀₁ = 15 is a substantive finding, BF₀₁ = 1.5 barely discriminates.
- The presidents example gives BF₁₀ = 6.33 from a two-sided t test where P = 0.007, a deliberate demonstration that the two scales do not map onto each other.
- Anscombe's quartet is reused: r = 0.816 arises from four qualitatively different data patterns.
- The high-powered non-diagnostic case: Study 6 featured n = 553 with r = 0.08 and yielded BF₀₊ = 1.61. A large sample does not guarantee a diagnostic result.
- Bem's combined Bayes factor of 13,669 for precognition was obtained by multiplying Bayes factors across experiments. Knowing where the number came from is the point.
- The t test alternative is H₁: δ ∼ Cauchy(0, r). The paper concedes that both the zero centering and the Cauchy form are open to challenge.

**Decision rule**

- Use Bayes factors when the question is a hypothesis test rather than an estimation problem.
- Use them specifically when the interesting outcome is that an effect is absent: non-inferiority, safety, invariance, failed replication.
- Do not use a Bayes factor to rescue a study whose likelihood model is wrong; the likelihood is shared with the frequentist analysis.

**Failure modes**

- Multiplying Bayes factors across experiments that share design or analysis choices, as though the products were independent evidence.
- Assuming a well-powered study must produce a diagnostic Bayes factor.
- Accepting the zero-centered Cauchy without asking whether the alternative it encodes is the one the clinician has in mind.

**Mitigations**

- Combine across studies with a model-averaged meta-analysis, so heterogeneity is a parameter rather than an assumption.
- At the planning stage, run a Bayes factor design analysis showing the predicted outcomes under both hypotheses. This is the Bayesian analogue of a power calculation.
- Justify the prior as a claim about the effect in this clinical system, then show the robustness curve.

---

## The default Bayes factor t test

**Citation stub:** ²⁰² Rouder JN, Speckman PL, Sun D, Morey RD, Iverson G | Psychon Bull Rev | 2009;16(2):225-237 | doi:10.3758/PBR.16.2.225 | PMID 19293088

**One-line claim:** Placing a Cauchy prior on standardized effect size and the Jeffreys prior on variance produces a t test Bayes factor that can express preference for the null, is invariant to measurement units, and depends on the data only through t and N.

**Core mechanics**

- Two critiques of significance testing open the paper: it cannot state evidence for the null, and, the authors argue more importantly, it overstates the evidence against the null.
- Posterior odds = Bayes factor × prior odds, with the prior odds often set to 1. B₀₁ = M₀/M₁, the ratio of marginal likelihoods. All the evidence from the data sits in that ratio.
- Placing a normal prior on effect size requires committing to its variance σ²_δ. Setting σ²_δ → ∞ to be noninformative gives unbounded support for the null: this is the Jeffreys-Lindley paradox in its simplest applied form.
- Setting σ²_δ unrealistically high makes the Bayes factor favor the null too heavily. The authors' calibration: priors placing substantial mass on effect sizes above 6 are unrealistic, because such an effect would make the experiment unnecessary.
- σ²_δ = 1 gives the standard normal on effect size, the unit-information prior, which underlies the Bayesian information criterion.
- Zellner and Siow instead place a prior on the variance itself: σ²_δ ∼ inverse chi-square(1). Integrating it out yields δ ∼ Cauchy. **The Cauchy is not assumed directly; it is a consequence.** Jeffreys was the first to consider the Cauchy specification for Bayes factors.
- The Cauchy places more mass on large effect sizes than the unit-information normal, which is why it favors the null slightly more when the observed effect is small.
- Combined with the Jeffreys prior on σ², this is the JZS prior. The scale generalizes to δ ∼ r × Cauchy.
- Placing the alternative farther from the observed data drives the Bayes factor toward the null, monotonically.

**Decision rule**

- Use for the one-sample or two-group comparison where the question is whether an effect exists.
- Report r explicitly. The default r = 1/√2 in JASP and the BayesFactor package differs from Jeffreys's r = 1.
- Where the null is the scientifically interesting hypothesis, this is the test that can support it.

**Failure modes**

- Quoting a Bayes factor without the scale r, which makes it unreproducible.
- Reaching for a "noninformative" prior on effect size, which guarantees the null.
- Using the point-null test where the substantive question is an interval null.

**Mitigations**

- State the prior as pseudo-observations for a clinical audience: a Cauchy with r = 0.707 puts half the prior mass on |δ| below 0.707.
- Run r = 0.5, 0.707, 1.0, and 1.414 and report the range.
- Where a minimum clinically important difference exists, move to the interval null.

**What it kills in review**

- A "no difference between groups" conclusion from a non-significant t test with neither a Bayes factor nor a power calculation.
- A Bayes factor computed with a deliberately diffuse prior on effect size, offered as objective.

---

## Non-significance decomposed

**Citation stubs:** ²⁰³ Dienes Z, Mclatchie N | Psychon Bull Rev | 2018;25(1):207-218 | doi:10.3758/s13423-017-1266-z | PMID 28353065 · ²⁰⁴ Dienes Z | Front Psychol | 2014;5:781 | doi:10.3389/fpsyg.2014.00781 | PMID 25120503

**One-line claim:** A non-significant result is ambiguous between evidence for the null and data insensitivity; power and intervals cannot resolve the ambiguity for a result already in hand, and a Bayes factor can, provided the theory's predicted effect is specified.

**Core mechanics**

- Three candidate solutions are compared: power, interval estimates, and Bayes factors. Power fails because a priori power describes the design, not the data obtained, and post hoc or observed power is determined by the P value and adds nothing about the type II error rate.
- Notation worth adopting: B_H(0, S) is the Bayes factor when a half-normal with mode 0 and standard deviation S models H₁; B_U[L, M] when a uniform from L to M does. The subscript makes the theory's prediction part of the reported statistic.
- Specifying H₁ is the act of making a theory's predictions explicit. The half-normal with standard deviation set to the roughly expected effect is the workhorse; a scale with an upper limit supplies a natural uniform (on a 0 to 7 liking scale the difference cannot exceed 7).
- Grading: Jeffreys proposed B > 3 or B < 1/3 as substantial and 1/3 to 3 as weak or anecdotal, with B > 10 or B < 1/10 as strong. Lee and Wagenmakers relabel the 3 and 10 bands "moderate" and "strong."
- Calibration of the 3: when the observed raw mean difference matches the value used to model H₁, a just-significant result gives B ≈ 3. Jeffreys made the same observation. The convention is therefore anchored, not arbitrary.
- Clinical anchor available in the depression literature: a change of three units on the Hamilton scale is conventionally the minimum meaningful amount.
- Simulation with true mean difference of 10 units and power 0.5 produces the "dance of the P values" against the "tai chi of the Bayes factors": non-significant results split into the B < 1/3 and the insensitive bands rather than forming one undifferentiated category.
- At fixed P = 0.05, B indicates increasing support for the null as N grows, because the sample mean shrinks. This is Lindley's result in applied dress.
- Bayes factors can reach magnitudes such as 10²⁴ and do not scale to intuitions trained on t values.

**Worked cases from the 2018 companion paper**

- Agreement case. Original: 11% difference, t(29) = 2.02, P = 0.053. Replication with 83 per group: 12% difference, t(81) = 2.40, P = 0.02, giving substantial evidence for H₁.
- Large-N non-significant favoring the null. Williams and Bargh study 2 used 53 people; the replication used total N = 861, a factor of ten larger. Result: OR = 0.77, ln OR = −0.26, standard error 0.14, z = 1.86, P = 0.062, non-significant. B_H(0, 1.26) = 0.04, substantial evidence for the null against the hypothesis defined by the original effect.
- High-powered non-significant result that is **not** sensitive. Banerjee, Chatterjee and Sinha study 2 found rooms estimated darker by 13.30 W, t(72) = 2.70, P = 0.01; the close replication used N = 121.
- Effect-size calibration used throughout: the modal effect size across psychology reviews is about d = 0.5, and d above about 1 is unlikely for effects that are not trivially true.

**Decision rule**

- Never accept a null from non-significance alone.
- Specify the theory's predicted effect before computing, from the minimum clinically important difference where one exists.
- Report B between 1/3 and 3 as "data insensitive," not as a null result.
- Report the H₁ specification in the subscript so the reader can see what the null was tested against.

**Failure modes**

- Offering post hoc power as an answer to a non-significant result.
- Choosing the predicted range after seeing the data.
- Reporting "no evidence of an effect" as "evidence of no effect."
- Assuming a large replication sample settles the question. The 2018 paper's third case is a high-powered non-significant result that remains insensitive.

**Mitigations**

- Preregister the predicted magnitude, or derive it from a published minimum clinically important difference and cite it.
- Run both a uniform and a half-normal specification and report both. Divergence is the finding.
- Reanalysis of a published study needs only the reported mean difference and its standard error.

**What it kills in review**

- "The intervention showed no effect (P = 0.31)."
- A safety claim resting on a non-significant test in a small trial.
- Post hoc power offered as evidence of adequate sensitivity.

**Expert-witness note.** An opposing expert who offers a non-significant study as proof that an exposure does no harm is answered by computing B from the reported mean and standard error and showing where it sits. The Williams and Bargh case is the template: the reanalysis needs the odds ratio, its confidence interval, and nothing else.

---

## How strong is published null evidence in medicine

**Citation stub:** ²⁰⁵ Hoekstra R, Monden R, van Ravenzwaaij D, Wagenmakers EJ | PLoS One | 2018;13(4):e0195474 | doi:10.1371/journal.pone.0195474 | PMID 29694370

**One-line claim:** Of 207 original articles in the 2015 New England Journal of Medicine volume, 45 (21.7%) reported a null result on a primary outcome; Bayesian reanalysis of 43 of them shows all favor the null, but the strength varies from 2.42 to 560.9 and the P value predicts almost none of that variation.

**Core mechanics**

- Sampling frame: all 207 Original Articles, 2015 volume. 45 articles (21.7%) contained at least one abstract claim about the absence or non-significance of an effect on a primary outcome. 43 null effects were reanalyzed with the default Bayes factor for a comparison of proportions, in JASP.
- All 43 Bayes factors exceeded 1. Smallest 2.42, largest 560.9. Only three were weak.
- **The P value explains 8.39% of the variance in the log Bayes factors (r = 0.29).** A P value near 0.9 is almost equally likely to correspond to anecdotal, moderate, strong, or very strong evidence for the null.
- The paired counterexample is the argument's core, and it inverts the intuition. Jolly et al: PCI-plus-thrombectomy mortality 347/5033 (6.89%) against PCI-only 351/5030 (6.98%), chi-square P = 0.90, giving **BF = 77.7**, compelling support for the null. The other study: miss rate 5/19 (26.32%) against 4/14 (28.57%), chi-square P = 1, giving **BF = 2.7**, barely worth mentioning. The larger P value carried the weaker null evidence.
- Sample size predicts better but not sufficiently. Even at a total sample size of 10,000 a non-significant result may yield a Bayes factor slightly above 10 or above 100.
- The authors note the reanalysis applies to simple designs; more complicated designs need different models.

**Decision rule**

- When citing a published null result as evidence of no effect, compute the Bayes factor from the reported summary statistics. For a two-proportion outcome this needs only the four cell counts.
- Do not rank null results by P value. The ordering will be close to random with respect to evidential strength.
- Where the reanalysis lands between 1 and 3, cite the study as uninformative on that outcome.

**Failure modes**

- Treating P = 0.42 and P = 0.93 as different grades of null support.
- Assuming a top-journal null result carries strong evidence for absence.
- Reading a large sample as a guarantee of diagnosticity.

**Mitigations**

- Reanalyze before citing, and report the Bayes factor next to the original P value.
- In a systematic review, tabulate Bayes factors rather than counting null trials.

**What it kills in review**

- A review that counts null trials as evidence of absence without grading any of them.
- A guideline recommendation resting on the number of null trials rather than their evidential weight.
- An expert opinion that ranks negative studies by P value.

---

## Jeffreys's methodology as the workable alternative

**Citation stub:** ²⁰⁶ Ly A, Stefan A, van Doorn J, et al | Comput Brain Behav | 2020;3(2):153-161 | doi:10.1007/s42113-019-00070-x | not indexed in PubMed; verified against publisher DOI metadata

**One-line claim:** An alternative to the P value is adopted only if it is relevant, available, and easy to use, and Jeffreys's Bayes factor as implemented in JASP is the only candidate meeting all three; its priors are derived from stated desiderata rather than chosen for convenience.

**Core mechanics**

- Three desiderata, worth carrying into any protocol argument: relevance (it tests hypotheses, which is what practitioners ask), availability (it exists for the t test, regression, and ANOVA), ease of use (methods requiring a switch to programming tools face an uphill struggle).
- Jeffreys's founding postulate: "no probability, direct, prior, or posterior, is simply a frequency."
- BF₁₀ = 7 means the data are 7 times more likely under M₁; BF₁₀ = 0.2 means 5 times more likely under M₀. The Bayes factor depends only on observed data, unlike the P value, which also depends on more extreme outcomes that did not occur.
- **The falsification example.** For an all-or-none law, Y ∼ Bin(n, ϑ) with H₀: ϑ = 1 and H₁: ϑ ∈ (0, 1), direct computation gives BF₀₁ = (n + 1) when every case confirms, and BF₀₁ = 0 the moment one case disconfirms. On the authors' data BF₀₁ = 11. A single disconfirming case sets P(M₀ | d) = 0: the law is, in Polya's phrase, irrevocably exploded.
- **Why estimation cannot substitute for testing.** Treating the same problem by Laplace-style estimation with a uniform prior assigns H₀: ϑ = 1 prior probability zero. With y = n = 1000 the posterior median is ϑ̃ = 0.999 with 95% credible interval [0.996, 1.000]; introducing the single failure that destroys the law moves the median only to 0.998 with interval [0.994, 1.000]. The estimation framework cannot register falsification.
- **Why model averaging beats model selection.** With d₁: y₁ = n₁ = 10, the estimation approach predicts a further consistent sample d₂ of size n₂ with probability 11/(11 + n₂), which is 50% at n₂ = 11 and tends to 0. Selecting M₀ and ignoring the selection uncertainty P(M₁ | d₁) = 0.083 predicts the same outcome with 100% certainty. The Bayesian model-averaged prediction gives 95.7%, which is the defensible number.
- **Where the Cauchy comes from.** For two-sample means, the invariance principle gives the right Haar prior π₀(θ₀) ∝ σ⁻¹ on common parameters. Two desiderata then constrain the prior on effect size: predictive matching requires BF₁₀ = 1 when n is too small to discriminate, which forces symmetry about zero; information consistency requires BF₁₀ = ∞ for overwhelmingly informative data, which forces a prior without moments. The zero-centered Cauchy satisfies both. Default width κ = 1/√2.
- Evidence accumulation rates: BF_j0 = O_P(n^(−1/2)) under M₀, and exponential in n under M_j when j ≠ 0. A real effect is detected relatively quickly; accumulating evidence for the null is slow by comparison.
- Sequential and replication forms: BF₁₀(d₂ | d₁) = BF₁₀(d₁, d₂) / BF₁₀(d₁) whenever d₁ and d₂ are exchangeable.

**Decision rule**

- When arguing for a Bayesian analysis in a protocol or review, argue the three desiderata rather than the philosophy.
- Where a point null is genuinely at issue, use a Bayes factor, not a credible interval. The all-or-none example shows exactly what estimation cannot see.
- Where model uncertainty is real, report the model-averaged prediction rather than selecting a model and proceeding as if it were true.
- Defend the Cauchy on the desiderata, not on tradition. "Without moments, therefore information-consistent" is an argument; "it is the default" is not.

**Failure modes**

- Selecting a model on a Bayes factor and then reporting predictions conditional on it, discarding the selection uncertainty. The 100% against 95.7% contrast quantifies the damage.
- Advocating a method with no implementation for the analyses the field actually runs.
- Expecting evidence for the null to accumulate at the same rate as evidence for an effect. It does not; the n^(−1/2) rate is the reason null studies must be large.

**Mitigations**

- Report both the Bayes factor and the model-averaged posterior.
- Where the design is powered to support a null, size it against the n^(−1/2) accumulation rate rather than against a conventional power target.
- Supply the analysis file.

**Expert-witness note.** The falsification asymmetry is directly usable. A general causal claim of the all-or-none form gains evidence linearly in n while every confirming case accumulates, and collapses to zero on a single documented exception. Where opposing counsel's expert asserts an exceptionless rule, one counterexample is dispositive, and the arithmetic above is why.

---

## The interval null

**Citation stub:** ²⁰⁷ Morey RD, Rouder JN | Psychol Methods | 2011;16(4):406-419 | doi:10.1037/a0024377 | PMID 21787084

**One-line claim:** A point null is rejected in the large-sample limit by deviations too small to matter; replacing it with an interval of negligible effect sizes makes the test express the constraint the investigator actually cares about, and the paper supplies three constructions with different convergence properties.

**Core mechanics**

- The premise, from Cohen and others: nil hypotheses never hold to arbitrary precision, so a priori they are false. If that is granted, the JZS point-null Bayes factor will always support the alternative at large enough sample size.
- The frequentist alternative, statistical equivalence testing, is shown to be evidentially weak. With an equivalence region of [−0.2, 0.2] and a sample of 70, if the true mean sits just outside the region nonequivalence is still rejected about 0.56% of the time; the evidence ratio delivered by rejecting nonequivalence is therefore only about 2.2/0.56 ≈ 4.
- Prior structure. H₀: δ = 0; H₁: δ ∼ Cauchy(r) with r the half-interquartile range; p(σ²) ∝ 1/σ², the Jeffreys prior, which imparts the same information under reparameterization. Together these are the JZS prior.
- Why noninformative priors fail here: as the prior widens, unlikely values dominate and the expected likelihood approaches zero, so the Bayes factor always chooses the null. This is Lindley's 1957 result.
- Running example, Grider and Malmberg: t(79) = 2.24, p = 0.014, observed δ̂ = 0.25. The JZS point-null Bayes factor is **1.02**, no preference either way, because an effect of 0.25 is unlikely under both a point null and a Cauchy alternative with reasonable spread.
- **Overlapping-hypotheses (OH) Bayes factor.** Both hypotheses get Cauchy priors with different scales, r₀ = 0.1 against r₁ = 1 in the example; under r₀ = 0.1, half the prior mass lies in (−0.1, 0.1). Computed by transitivity, B₀₁ = B₀₁(r₀)/B₀₁(r₁), giving **B₀₁ = 2.25**. Drawback: because the two priors share support, the OH Bayes factor converges to the ratio of prior densities rather than to 0 or ∞, so it never becomes decisive.
- **Non-overlapping-hypotheses (NOH) Bayes factor.** H₂: δ ∼ t(ν₀) restricted to (−c, c); H₃: δ ∼ t(ν₀) outside it. ν₀ = 1 gives the Cauchy, ν₀ = ∞ the standard normal (unit-information) prior. With the null region set to (−0.2, 0.2), following Cohen's convention that 0.2 is a small effect, the same data give **B₂₃ = 3.63**, a reasonable amount of evidence that the true effect is negligible. It converges correctly for all true effect sizes except one lying exactly on a boundary.
- **Hybrid ("notched") Bayes factor** B₍₀₂₎₃ mixes the point null and the interval null with mixing probability π₀. It reduces to the JZS Bayes factor as c → 0 and to the NOH Bayes factor as π₀ → 0.
- Like the JZS Bayes factor, the NOH Bayes factor depends on the data only through the observed t and N.

**Decision rule**

- Use an interval null whenever a minimum clinically important difference exists, which for a trial protocol usually means it is already written down.
- Prefer the NOH construction when a decisive answer is wanted, because it converges; use OH only when the two hypotheses genuinely overlap in substance.
- Set the interval from clinical judgment before analysis and report the reasoning.
- The same data can give 1.02 (point null), 2.25 (OH), and 3.63 (NOH). Report which construction was used and why.

**Failure modes**

- Choosing the equivalence region after seeing the effect estimate.
- Setting the region so wide the null is trivially supported.
- Using the OH construction and expecting it to become decisive with more data.
- Reporting an interval-null Bayes factor without stating the interval or ν₀.

**Mitigations**

- Derive the interval from published minimum clinically important differences and cite them; where none exists, run a sensitivity analysis across candidate intervals.
- Report the point-null and interval-null Bayes factors side by side. A discrepancy as large as 1.02 against 3.63 tells the reader the conclusion rests on the choice of null.
- State ν₀, since the Cauchy and normal versions differ.

**What it kills in review**

- A large trial declaring a statistically significant difference of no clinical consequence.
- An equivalence claim from a frequentist test that only failed to reject; the 2.2/0.56 ≈ 4 evidence ratio is the number to quote.
- An interval-null analysis with an unstated or post hoc interval.

---

## Replication Bayes factors

**Citation stub:** ²⁰⁸ Ly A, Etz A, Marsman M, Wagenmakers EJ | Behav Res Methods | 2019;51(6):2498-2508 | doi:10.3758/s13428-018-1092-x | PMID 30105445

**One-line claim:** A replication is graded by using the original study's posterior as the replication's prior, which is computationally simpler than earlier formulations, generalizes to any design with a Bayes factor, and is coherent: the stage-wise Bayes factors multiply to the all-at-once result.

**Core mechanics**

- Three distinct questions are separated, and confusing them is the usual error. (1) Ignoring the original data, is the effect present in the replication? (2) Taking the original fully into account, is it present? (3) Pooling both, what is the combined evidence?
- The replication Bayes factor answers (2), framed as skeptic against proponent: H₀: δ = 0 against H_r: δ ∼ posterior distribution from the original study.
- Three challenges of the earlier Verhagen and Wagenmakers construction, all addressed here: it was not exact because the original posterior had to be approximated by a convenient function; it was technically demanding; and it did not generalize to designs such as ANOVA.
- Worked example, Krupenye et al on ape false-belief understanding. Experiment 1: 20 of 30 apes looked first at the target (about 67%), two-tailed binomial P = 0.098. With a uniform Beta(1, 1) prior, BF₁₀ = 1.153, non-diagnostic; the 95% credible interval runs from 0.486 to 0.808.
- Experiment 2: 17 of 22 apes (about 77%), P = 0.016. The Experiment 1 posterior, Beta(1 + 20, 1 + 10) = Beta(21, 11), becomes the prior. The replication Bayes factor is **16.448**: the data are about 16 times more likely under the proponent's hypothesis.
- Coherence: 1.153 × 16.448 = 18.965, exactly the Bayes factor obtained by analyzing all the data at once. Updating in two steps and updating in one give the same answer.
- The Savage-Dickey representation is used throughout: the ratio of the heights of prior and posterior density at the null value equals the Bayes factor, which makes direction and strength readable from a single plot.

**Decision rule**

- State which of the three questions you are answering before reporting any replication result.
- Where the original study is the reason the replication was run, question (2) applies and the replication Bayes factor is the right statistic.
- Report the original's prior specification, since the replication Bayes factor inherits it.
- Use the multiplication property as an internal check: the stage-wise factors must reproduce the pooled one.

**Failure modes**

- Reporting a plain Bayes factor from the replication data and calling it a replication result. That answers question (1).
- Declaring a replication successful on a significant P value with no reference to the original effect size. In the worked example the first experiment's P = 0.098 and the second's P = 0.016 conceal Bayes factors of 1.153 and 16.448 respectively.
- Treating a non-diagnostic original study as an established finding to be replicated.

**Mitigations**

- Report all three quantities where the data allow; divergence among them is informative.
- Plot the Savage-Dickey densities so the reader can see the evidence rather than take the number on trust.
- Where the original is non-diagnostic, say so before interpreting the replication.

## Computing the number, and when not to trust the computation

Added 1 October 2026 from Martin, Kumar and Lao⁷⁰⁰ (700-series; full entries in `references/bmcp-modeling-computation.md`). The entries above govern what a Bayes factor means; these four points govern whether the number on the page was computed trustworthily, and they are questions an opposing statistician can be asked in sequence.

- **A Bayes factor is a ratio of marginal likelihoods, and the marginal likelihood is the prior-averaged likelihood,** where WAIC and leave-one-out cross-validation are posterior-averaged.⁷⁰⁰ That is the structural reason the Bayes factor is sensitive to exactly the prior choice the posterior forgets: in a worked conjugate Normal-Normal model, widening the prior scale from 1 to 2.5 made the marginal likelihood about 2 times smaller and widening it to 10 about 7 times smaller, while the posterior barely moved.⁷⁰⁰ This is the computation-side face of the noninformative-prior failure already stated in this module, and of the Jeffreys-Lindley mechanism.²⁴⁹
- **Ask how the marginal likelihood was computed.** The harmonic mean estimator "is not very useful in practice," can have infinite variance, and is "rather insensitive to changes in the prior," the opposite of the quantity it estimates; it fails on a one-dimensional Beta-Binomial model.⁷⁰⁰ A Bayes factor traced to a harmonic mean is impeachable on the authors' own sentences. Bridge sampling²⁴¹ and sequential Monte Carlo (which earns the marginal likelihood through tempered bridging distributions⁷⁰⁰) are the defensible routes, and BARG step 2 requires the method and its approximation error on the page.⁵⁰³
- **A Bayes factor from approximate Bayesian computation carries an extra, usually fatal, caveat:** with non-sufficient summary statistics the ABC marginal likelihood "cannot be generally trusted to discriminate between competing models," and no general sufficiency guide exists; in the book's worked experiment, mean-only summaries nearly mirror-inverted the model ranking.⁷⁰⁰ Demand the sufficiency argument before the number.
- **The pragmatist position exists in primary sources and should be anticipated:** Martin, Kumar and Lao conclude "we think WAIC, and especially LOO, has more practical value" and, of the verbal evidence grades, "We do not like these rules of thumb."⁷⁰⁰ Hold this beside Kass and Raftery³²⁰, BDA3's chapter 7 case³¹³, and Robert's decision-theoretic defense³¹⁷: the choice between testing and prediction-based comparison is a live dispute with respectable authority on every side, and a report that pretends otherwise is vulnerable from both directions.

---

---

## Compact entries

These were written from the abstract and first pages. Every quantity below is `[abstract-level, verify against full text before citing]`.

**Test martingales, Bayes factors, and P values.**²⁰⁹ Shafer G, Shen A, Vereshchagin N, Vovk V, *Stat Sci* 2011;26(1):84-101, doi:10.1214/10-STS347. A nonnegative martingale with initial value 1 measures evidence against a probabilistic hypothesis; the inverse of its value at a stopping time is a Bayes factor. Taking instead the largest value attained so far exaggerates the evidence, but the exaggeration is bounded and can be systematically removed, and the inverse of the corrected maximum is a P value. The gambling reading is the teaching device: X_t is what a gambler holds after betting at the rates the hypothesis specifies, starting with one dollar and never risking more. Use when defending optional stopping; the martingale property is the formal reason a Bayes factor may be monitored. Limitation: the result concerns a fully specified hypothesis, and composite nulls need more care.

**Retire significance, but still test hypotheses.**²¹⁰ Haaf JM, Ly A, Wagenmakers EJ, *Nature* 2019;567:461, doi:10.1038/d41586-019-00972-7. One-paragraph correspondence answering the campaign to abandon statistical significance: removing the threshold without supplying a replacement for hypothesis testing is a free pass to bias, and the Bayes factor is the replacement. The shortest citable statement of the position for a protocol's statistical section. Bibliographic details verified from the reference list of entry 206.

**What to do with all these Bayes factors.**²¹¹ Mac Giolla E, Ly A, *Leg Criminol Psychol* 2019, doi:10.1111/lcrp.12162. Three reporting recommendations: depart from the verbal cut-off labels and report the value; convert the value into nominal support for the hypotheses where a lay audience needs it; use the posterior distribution of effect size to design the follow-up. The complaint is that labeling everything between 1/3 and 3 "weak" discards information. Directly relevant to expert-witness reporting, where a legal audience needs the odds statement rather than the adjective.

**The philosophy of Bayes factors.**²¹² Morey RD, Romeijn JW, Rouder JN. Evidence is defined as that which should change the credibility of a claim in a reasonable person's mind, and significance testing and confidence intervals are shown to have no interface with credibility at all. The philosophical costs of the Bayes factor are acknowledged rather than hidden. **The supplied PDF is a preprint; the published version is in *J Math Psychol* and page numbers must be checked before citing.**

**The Bayes factor as a supplement to a significant P value.**²¹³ Ramos-Vera CA, Ogundokun RO. Letter to the editor. Reanalyzes two published correlational studies: 37 female discus throwers giving BF₁₀ = 56.602, and 153 ultramarathon runners giving BF₁₀ = 44.42. The point is procedural: a significant correlation in a small sample carries a gradable amount of evidence, and reporting only P leaves the grade unstated. **Letter, not a research article; bibliographic details taken from the PDF and not independently verified.**

**MacAlister's 1881 problem.**²¹⁴ Jamil T, Marsman M, Ly A, Morey RD, Wagenmakers EJ. Of 10 cases treated by Lister's antiseptic method 7 did well; of 14 treated with ordinary dressings 9 did well. Two default Bayesian solutions are given, one for independent rates and one for dependent rates, both one-sided. Useful in teaching because the question, whether a small two-arm comparison supports a treatment claim, is the modern question. **Publication venue not independently verified.**

**The Bayes factor and its implementation in JASP.**²⁷² Hu C, Kong X, Wagenmakers EJ, Ly A, Peng K. 贝叶斯因子及其在 JASP 中的实现. *Advances in Psychological Science* (心理科学进展). 2018;26(6):951-965. doi:10.3724/SP.J.1042.2018.00951. **Published in Chinese.** A tutorial arguing the Bayes factor as an alternative or supplement to null hypothesis significance testing, with four stated advantages: it considers H₀ and H₁ together and can therefore support H₀; it does not lean as heavily toward rejecting H₀; it allows the strength of evidence to be monitored as it changes; and it is unaffected by the sampling plan. Worked through the Bayesian t test in JASP. Its value here is as the citable Chinese-language entry point for a collaborator or reviewer who reads Chinese; the statistical content duplicates entries 200, 202, and 231. **Number 272 sits outside the order-of-first-appearance sequence: this source was missed in the first numbering pass and appended rather than triggering a renumber of all four modules. The exception is recorded in `citations-ama.md`.**

**Bayes factors for research workers.**²¹⁵ Ly A. Doctoral thesis, University of Amsterdam, 2018. Introductory chapter to the thesis underlying much of the Amsterdam Bayes factor program; a single source for the derivations behind entries 202, 206, and 208. **Thesis, not a peer-reviewed article; carries no citation stub under this skill's provenance grading.**
