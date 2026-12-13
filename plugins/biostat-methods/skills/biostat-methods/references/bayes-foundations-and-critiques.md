# Bayes foundations and critiques

The paradox that separates the two frameworks, the interval estimate that does not mean what it is taught to mean, the limits of model checking, the decision-theoretic substrate, and the case against Bayesianism made by its critics. Closes with the library index for material held but not read into entries.

**Provenance.** Full entries were written from the complete text of their sources. Compact entries were written from the abstract and first pages and are labeled `[abstract-level]`. The library index at the end is bibliographic only, and nothing in it may be cited as read. Reference numbers run in the 200-series.

---

## The Jeffreys-Lindley paradox

**Citation stub:** ²⁴⁹ Wagenmakers EJ, Ly A | arXiv:2111.10191 [stat.ME] | 2021 | published as: History and nature of the Jeffreys-Lindley paradox. *Arch Hist Exact Sci*. 2022. doi:10.1007/s00407-022-00298-3 | **the supplied PDF is the preprint; page numbers must be taken from the published version**

**One-line claim:** As sample size grows with the P value held constant, the P value says reject the null while the Bayes factor says the null decisively outpredicts the alternative; Jeffreys derived this in the 1930s, showed the critical multiple of the standard error must grow with √n, and treated it as a feature rather than an embarrassment.

**Core mechanics**

- Statement of the paradox: as n increases indefinitely with the P value fixed at any non-zero value, a conflict between P values and Bayes factors is inevitable. It arises **regardless of the α level chosen and regardless of the continuous prior placed on the test-relevant parameter**, under regularity conditions. A third party can therefore construct data sets that the frequentist rejects and the Bayesian accepts, at will.
- Attribution correction: usually credited to Lindley 1957 and sometimes Bartlett 1957, the result was derived, demonstrated, explained, and emphasized by Jeffreys from the mid-1930s.
- **The generalization that matters most.** The paradox does not depend on a sharp null with a point mass at zero. It manifests for any Bayes factor in which the prior for effect size under the skeptic's H₀ is more heavily concentrated around zero than the prior under the proponent's H₁, "a condition so mild as to be almost tautological." Moving to an interval null does not escape it.
- Jeffreys's 1936 criterion for a least-squares coefficient to be supported by the observations: b²/σ_b² > log_e(2n/π), where b is the point estimate, σ_b its standard error, and n the number of observations. Support therefore requires the multiple of the standard error to grow with sample size.
- Jeffreys's table of the critical ratio b/σ_b giving a Bayes factor of 1, which is the concrete refutation of the fixed two-standard-error convention:

| n | 5 | 10 | 20 | 50 | 100 | 200 | 500 | 1,000 | 2,000 | 5,000 | 10,000 | 20,000 | 50,000 | 100,000 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| b/σ_b | 1.07 | 1.36 | 1.59 | 1.86 | 2.04 | 2.20 | 2.40 | 2.54 | 2.67 | 2.84 | 2.96 | 3.07 | 3.22 | 3.33 |

  Worked: at n = 10, b/σ_b = √(log_e(20/π)) ≈ 1.36; at n = 100, √(log_e(200/π)) ≈ 2.04. Against this, Fisher's convention fixes the threshold at 1.96 for every n. The two agree near n = 100 and diverge in both directions from there.
- The rise is slow because it is logarithmic under a square root. At n = 100,000 the critical ratio has still only reached 3.33.
- Jeffreys's 1935 table for the two-sample binomial shows the same structure: as x + y runs 40, 100, 200, 400, 1,000, 10,000, 100,000, the maximum posterior odds ratio runs 3.57, 5.65, 7.97, 11.3, 17.8, 56.4, 178, and the critical difference x′ − y′ runs 14.3, 26.4, 40.8, 61.5, 107.3, 401, 1,440. The ratio of the critical difference to √(x + y) moves only from 2.26 to 4.57 while the sample size changes by a factor of 2,500.
- **The concrete demonstration, from Good, elaborated by Ly and Wagenmakers.** Take a rival hypothesis θ = 0.57 with ε = 0.07, and seek the sample size at which a two-sided tail area of 0.01 is reached at a sample proportion of 0.51. The answer is **n = 16,700, comprising 8,517 heads**. A proportion of 0.51 is far closer to the null θ = 0.50 than to the rival θ = 0.57, so the data that "reject" the null at P ≈ 0.01 in fact support it against the stated alternative. Good's general form: for any specified simple non-null hypothesis, N can be made large enough that a specified tail-area probability supports the null more than the rival, and as N grows the set of non-null hypotheses that a given P value can support converges on the null itself.
- Why the prior does the work: it implicitly corrects for selection, which makes small parameter values relatively surprising under H₁.
- The paradox is veridical, not a contradiction. Jeffreys said so; the paper's second aim is to revive his position against the modern reading of it as "certainly embarrassing to the Bayesian."
- Consequences documented in the literature: the paradox has driven statisticians to question Bayesian statistics wholesale, to abandon Bayes factors in favor of estimation, and to develop alternative Bayesian tests.

**Decision rule**

- In any large trial, do not treat a fixed multiple of the standard error, or a fixed α, as a sample-size-invariant evidence threshold. Jeffreys's table is the argument, and it is a table of numbers rather than an opinion.
- When a very large study reports a small P value, ask what alternative the data were compared against and whether the observed effect is closer to the null than to that alternative. The n = 16,700 example is the template.
- Do not expect an interval null to dissolve the paradox. The near-tautological condition tells you it will not.
- Where a Bayes factor and a P value disagree in a large sample, that is the expected behavior, not a computational error.

**Failure modes**

- Reading the paradox as a defect in Bayesian inference. It is a statement about the relationship between the two frameworks, and both parties are behaving as designed.
- Assuming the paradox requires a point-mass prior at zero.
- Using the paradox to argue that large studies are untrustworthy. The claim is narrower: the evidential meaning of a fixed P value changes with n.

**Mitigations**

- Report the Bayes factor alongside the P value in any large study, and if they diverge, say which alternative each is implicitly using.
- Where a threshold must be fixed in advance, scale it with √n following Jeffreys rather than holding it at 1.96.
- State the alternative hypothesis in effect-size units and check that the observed estimate is nearer to it than to the null before claiming the data support it.

**Expert-witness note.** The n = 16,700 case is the cleanest available demonstration that statistical significance in a large study is not evidence for the specific causal magnitude a party is asserting. A plaintiff or defense expert claiming that a significant result in a large database supports a particular effect size can be asked whether the observed estimate is closer to the null than to the asserted value. Where it is, the arithmetic does the rest.

---

## The fallacy of placing confidence in confidence intervals

**Citation stub:** ²⁵⁰ Morey RD, Hoekstra R, Rouder JN, Lee MD, Wagenmakers EJ | Psychon Bull Rev | 2016;23(1):103-123 | doi:10.3758/s13423-015-0947-8 | PMID 26450628

**One-line claim:** A confidence interval's width does not index precision, the values inside it are not more plausible than those outside, and the confidence coefficient is not the probability that this interval contains the parameter; all three are separately named errors and each is demonstrated by counterexample.

**Core mechanics**

- Neyman's 1937 definition: an X% confidence interval for θ is an interval (L, U) generated by an algorithm that in repeated sampling has an X% probability of containing the true value. The guarantee attaches to the algorithm, not to any realized interval.
- The demonstration set-up, chosen for transparency: 200 random 50% confidence intervals from draws of size N = 2 from a Normal(100, 15²) population. **Of the 200, 107 (53.5%) contain θ = 100**, converging to 50% with more sampling. With two observations t* = 1 and s = |x₁ − x₂|/√2, so the 50% Student's t interval is simply the interval between the two observations. Every argument in the paper is built on this case and extends to 95% intervals with N > 2 at the cost of transparency.
- **Myth 1, the precision error.** "The width of a confidence interval indicates the precision of our knowledge about the parameter." Refuted by the lost-submarine example: two rescue bubbles surface from a submarine hatch; their locations form a 50% confidence interval because there is a 50% chance the two bubbles fall on opposite sides of the hatch. When the two bubbles are close together the interval is narrow, and the statistician reports precise knowledge, but a narrow interval in this procedure is the case in which the data are least informative about the hatch location.
- **Myth 2, the likelihood error.** "Values inside the confidence interval are more likely than those outside." A confidence interval may contain impossible values, or exclude values as plausible as those inside. This is the error committed whenever an interval is used to test a theory or to argue for a null.
- **Myth 3, the fundamental confidence fallacy.** "If the probability that a random interval contains the true value is X%, then the probability that this particular observed interval contains it is also X%." Named fundamental because it appears to follow directly from the definition, and because the term "confidence" invites it in ordinary usage.
- Skepticism about confidence intervals is not new. Bowley, in the 1934 discussion of Neyman: does the confidence interval "really lead us towards what we need... the chance that in the universe which we are sampling the proportion is within these certain limits? To balance these things we must make an estimate and form a judgment as to the likelihood of the proportion in the universe [that is, a prior probability] the very thing that is supposed to be eliminated."
- The class of interval estimates is broader than the confidence interval: Bayesian credible intervals, highest posterior density intervals, fiducial intervals, and likelihood intervals differ in foundation and computation while all producing a range instead of a point.
- The authors' recommendation is explicit and stronger than a caution: do not use confidence interval theory to justify interval estimates; use another theory.

**Decision rule**

- Never write that a 95% confidence interval has a 95% probability of containing the parameter. That reading requires a prior and produces a credible interval.
- Never argue for a null, or for practical equivalence, from the position of a confidence interval.
- Where the substantive claim is about plausible parameter values, report a credible interval and state the prior.
- Where a confidence interval is reported because a journal requires it, report the credible interval alongside and note that the two answer different questions.

**Failure modes**

- Treating interval width as precision. The submarine case is the counterexample to hand.
- Testing a hypothesis by checking whether a value falls inside an interval. This is separately condemned in entry 200, quoting Berger.
- Assuming the criticism is a technicality that does not affect applied work. The methodological reform movements that promote confidence intervals as the remedy for P values are the paper's explicit target.

**Mitigations**

- Report the posterior median and a credible interval, with the prior stated, and let the confidence interval accompany it if required.
- Where an interval must carry an inferential claim, say which theory of intervals licenses that claim.

**Expert-witness note.** The fundamental confidence fallacy is the interval-estimate counterpart of the prosecutor's fallacy, and it is at least as common in reports. An expert who testifies that a 95% confidence interval means 95% certainty that the true value lies within it has misstated the statistic, and the correction is Neyman's own definition. Where the point matters to the causation opinion, the remedy is to compute the credible interval and state the prior it rests on.

---

## Model checking within the Bayesian framework

**Citation stub:** ²⁵¹ Morey RD, Romeijn JW, Rouder JN | Br J Math Stat Psychol | 2013;66(1):68-75 | doi:10.1111/j.2044-8317.2012.02067.x | PMID 23017054 | `[abstract-level]`

**One-line claim:** Gelman and Shalizi's criticism of the "usual story" in Bayesian statistics is accepted, and their hypothetico-deductive remedy is rejected: model checking belongs inside Bayesian confirmation theory rather than as an alternative to it.

**Core mechanics**

- The "usual story" under attack: that the distribution over hypotheses or models is the sole means of statistical inference, excluding model checking and revision, and that Bayesian inference is inductivist rather than deductivist.
- The authors agree the usual story is wrong and disagree that Bayesian confirmation theory should be abandoned.
- Their alternative is the "humble Bayesian": Bayesian confirmation theory remains the central inferential method, and the humble Bayesian additionally checks her models and assesses critically whether the Bayesian inferences can reasonably be called upon to support real-world inferences.
- Savage's observation, quoted at sixty years' distance, that there are scarcely any accepted facts about the foundations of statistics, frames the disagreement as internal to a field without settled foundations.

**Decision rule**

- Treat posterior predictive checking as part of a Bayesian analysis, not as a frequentist import that compromises it.
- Distinguish the statistical inference from the real-world inference it is asked to support, and state where the second exceeds the first.

**Failure modes**

- Presenting a Bayes factor as though model adequacy had been established by computing it. Anscombe's quartet in entry 200 is the standing counterexample.
- Treating the debate as settled in either direction.

**Mitigations**

- Report the model checks alongside the Bayes factor.
- Where a model is known to be misspecified, say what the misspecification does to the direction of the conclusion.

**Provenance note.** Written from the abstract and first page. This entry is `[abstract-level, verify against full text before citing]`.

---

## Statistical decision theory

**Citation stub:** ²⁵² Berger JO. *Statistical Decision Theory and Bayesian Analysis*. 2nd ed. New York: Springer-Verlag | scanned excerpt, chapter 1 and contents only

**One-line claim:** Decision theory combines the sample information with the consequences of each possible decision through a loss function, which is what separates a decision from an inference, and it is the substrate every utility-based trial design sits on.

**Core mechanics**

- The distinction the chapter opens with: classical statistics directs the sample information toward inferences about θ, made largely without regard to the use to which they will be put. Decision theory combines the sample information with the other relevant information in order to make the best decision.
- Two further kinds of information beyond the sample: knowledge of the consequences of each decision, quantified as the loss incurred for each decision and each possible value of θ; and prior information about θ.
- The loss-function convention is a matter of orientation rather than substance. Statisticians work in losses, economists in gains or utility, and a gain is a negative loss.
- Motivating example: a drug company deciding whether to market a new analgesic, where the unknowns are the proportion of people for whom the drug is effective and the proportion of the market it will capture. The ultimate purpose is a decision (market or not, how much, at what price), not an estimate.

**Decision rule**

- Where a design's output is a decision rather than an inference, specify the loss or utility function explicitly. The basket trial in `bayesian-tests-and-models.md` entry 230 is the applied instance, and its tuning constants are the loss function's parameters.
- Where a threshold is being set (a stopping boundary, a treatment threshold, a diagnostic cut-point), name the losses that justify it rather than importing a conventional number.

**Failure modes**

- Adopting a decision threshold without an explicit loss function, which means the losses are implicit and unexaminable.
- Treating "probability of superiority above 0.95" as a neutral rule. Entry 226 shows it corresponds to a specific simplistic utility.

**Provenance warning.** Only chapter 1 and the table of contents of this book were available, as a scanned image recovered by optical character recognition. Nothing beyond the framing above should be attributed to this source, and page numbers, edition details, and any formula must be checked against a physical or licensed electronic copy before citation. Optical character recognition introduces errors in mathematical notation, and several parameter subscripts in the recovered text are visibly corrupted.

## The pragmatists' verdict: prediction over testing

**Citation stub:** ⁷⁰⁰ Martin OA, Kumar R, Lao J | *Bayesian Modeling and Computation in Python* | Chapman & Hall/CRC; 2021 | ISBN 978-0-367-89436-8 | full entries and provenance in `references/bmcp-modeling-computation.md` (700-series).

**One-line claim:** A third school, beside the Bayes-factor program and its frequentist critics, holds that model evaluation should run through out-of-sample prediction (cross-validation, WAIC) rather than marginal likelihoods, because the marginal likelihood is prior-averaged and acutely sensitive to prior choices the posterior itself forgets.

**Core mechanics**

- The structural statement: the marginal likelihood is the prior-averaged likelihood, WAIC and leave-one-out cross-validation are posterior-averaged, and "Bayes factors are focused on identifying the best model (and the prior is part of the model) while WAIC and LOO are focused on which (fitted) model and parameter will give the best predictions."⁷⁰⁰
- The worked sensitivity number: a conjugate Normal-Normal model with one observation has log marginal likelihood −1.2655; prior scale 1 to 2.5 shrinks the marginal likelihood about 2-fold and scale 10 about 7-fold, while the posterior barely moves.⁷⁰⁰
- The computational charge: the harmonic mean estimator of the marginal likelihood can have infinite variance and fails on a one-dimensional conjugate model, so the cheap route to a Bayes factor is unreliable by construction.⁷⁰⁰
- The verdict and the scale skepticism, verbatim: "we think WAIC, and especially LOO, has more practical value," and, on Jeffreys-type verbal grades, "We do not like these rules of thumb."⁷⁰⁰
- Position map across this skill's primary sources: Kass and Raftery³²⁰ ground the Bayes factor program; the 200-series advocates it with reporting standards²⁰⁰; BDA3 chapter 7 argues against Bayes factors for continuous parameters³¹³; Robert defends the decision-theoretic apparatus while criticizing default-prior testing³¹⁷; McElreath counsels retaining all models and distrusting selection³¹⁸; Martin, Kumar and Lao take the predictive side with the computation-level arguments above.⁷⁰⁰

**Decision rule**

- When a dispute turns on model choice, report both a prediction-based comparison (LOO with its diagnostics) and, where a genuine point hypothesis is at issue, a Bayes factor with its prior robustness curve, and say when they disagree and why.
- When an opposing analysis leans entirely on one school, cite the other from primary sources; neither position is eccentric, and the disagreement itself is the honest finding.

**Failure modes**

- Treating LOO-based and Bayes-factor-based conclusions as interchangeable; they answer different questions and can rank models differently by design.
- Dismissing a Bayes factor solely because prediction-based tools exist, or vice versa; the choice must be argued from the question (testing a hypothesis against predicting new data), not from habit.

---

---

## Compact entries: the critics

These were written from the abstract and first pages. Every claim is `[abstract-level, verify against full text before citing]`. They are collected because the skill's operating posture requires the strongest case against a method to be available alongside the case for it.

**Bayesian statistics, encyclopedia entry.**²⁵³ Vogelgesang J, Scharkow M. doi:10.1002/9781118901731.iecrm0013. Compact overview covering Bayes's theorem, prior and posterior, the Kolmogorov axioms, and the historical framing of current practice as a hybrid of Neyman-Pearson and Fisherian methodology after Gigerenzer. Notes the recommendation of weakly informative default priors such as the Cauchy. Suitable as a first citation for a non-statistical readership.

**The problem with Bayes.**²⁵⁴ Killeen PR. Commentary, *Psychological Science*. The position: Bayesian analysis is ideal for aggregating information, and likelihood analysis for comparing models making theoretically motivated predictions, but for all other cases the author's p_rep statistic permits evaluation of results without bias from arbitrary priors and ad hoc alternatives. The phrase "arbitrary priors and ad hoc alternatives" is the objection in its sharpest form, and any protocol proposing a default prior should be able to answer it.

**The limitation of Bayesianism.**²⁵⁵ Wang P, Temple University. Argues that the discussion of Bayesianism's capacity for reasoning under uncertainty suffers from a conceptual and notational confusion between the explicit and the implicit condition of a probability evaluation, and that the limitation is consequently underestimated. The specific claim: to represent the uncertainty of a belief system in which revision is needed, assigning a probability value to each belief is not enough. Relevant wherever a model must accommodate the arrival of genuinely new hypotheses rather than reweighting a fixed set.

**The false dilemma: Bayesian against frequentist.**²⁵⁶ Vallverdú J. arXiv:0804.0486 [math.ST], 2008. Argues that the controversy over the primacy of either school is misconceived. **Note: the two supplied PDF files with this title are byte-different but textually identical; they are one document, not two.**

**Dr Truthlove, or how I learned to stop worrying and love Bayesian probabilities.**²⁵⁷ Easwaran K, 2013. Philosophy paper opening from the preface paradox: an author believes each claim in her book and also believes, from the history of the field, that at least one is false. Relevant to the coherence requirements that Bayesian belief is normally taken to impose.

**Bayesianism explained through Asterix and Tintin.**²⁵⁸ Piaser G, IPAG Business School, 2024. Compares Bayesianism and frequentism using worked examples from the comics: Bayesians treat probabilities as subjective beliefs updated by data, frequentists as objective frequencies used to test hypotheses. Useful as a teaching device for a lay or legal audience where the technical exposition will not land.

**Review of Jaynes, *Probability Theory: The Logic of Science*.**²⁵⁹ Faris WG. Book review, *Notices of the AMS*. Review of the Bretthorst-edited posthumous edition (Cambridge University Press, 2004, xxix + 727 pp, ISBN 0-521-59271-2). Frames Bayes's theorem as elementary probability whose application to the world "involves a conceptual struggle of the first magnitude." **A review, not the book; do not cite as Jaynes.**

**Review of Howson and Urbach, *Scientific Reasoning: The Bayesian Approach*, 3rd ed.**²⁶⁰ Shafer G, Rutgers University and Royal Holloway, 27 July 2006. Two pages. Notes the book remains the best presentation of the Bayesian viewpoint on statistical inference for philosophers, and that its readership has been mostly philosophers. **A review, not the book.**

**The co-event based Bayes theorem.**²⁶¹ Vorobyev OY, Siberian Federal University. arXiv:1810.01310. Proposes a logic of uncertainty distinct from both a logic of experience and a logic of chance, with a co-event-based reformulation of Bayes's theorem. Conference paper. Included for completeness; no clinical application is apparent.

**Bayesian statistics, NCI Thesaurus definition.**²⁶² National Cancer Institute. NCI Thesaurus code C142404, republished as a Qeios definition, doi:10.32388/OWW768. One paragraph. Its only value is as an authoritative one-line definition attributable to a US federal cancer agency, which is occasionally what a regulatory or legal document needs.

**An introduction to Bayesian inference, methods and computation.**²⁶³ Heard N. Only the title page and front matter were supplied; there is no content to summarize. Listed so the holding is recorded.

---

## Library index: held, not read

The following are in the collection but were not read into entries, either because they fall outside the skill's scope or because their size makes selective mining unreliable. **Nothing below may be cited as read.** Bibliographic details are taken from each document's own title page and have not been independently verified.

| # | Source | Why it is here, and why it was not mined |
|---|---|---|
| 264 | Bhattacharya A, Pati D, Pillai NS, Dunson DB. Bayesian shrinkage. 2012. 42 pp. | Continuous shrinkage priors as an alternative to two-component spike-and-slab mixtures in high dimensions. Belongs with `hierarchical-and-genomic.md` if ever needed; no trial-design or expert-witness application. |
| 265 | Lykou A, Ntzoufras I. On Bayesian lasso variable selection and the specification of the shrinkage parameter. 28 pp. | Specifying the lasso shrinkage parameter λ through Bayes factors, tied to Pearson and partial correlation at the threshold of significance. Regression-selection methodology. |
| 266 | Lykou A, Ntzoufras I. On Bayesian variable selection using lasso. Lancaster University and Athens University of Economics and Business, 2010. 23 pp. | Companion to 266. |
| 267 | Baley I, Veldkamp L. Bayesian learning. NBER working paper 29338, October 2021. 39 pp. | Bayesian updating as a model of economic agents' learning. Outside the skill's domain. Working paper, not peer reviewed. |
| 268 | Bauwens L, Korobilis D. Bayesian methods. CORE discussion paper 2011/61, Université catholique de Louvain. 23 pp. | Bayesian econometrics. Outside the domain. Discussion paper, not peer reviewed. |
| 269 | Sargent ME. Risking belief: a Bayesian decision-theoretic epistemology. PhD dissertation, University of Illinois at Urbana-Champaign, 2007. 163 pp. | Philosophy of religion and epistemology using a Bayesian decision-theoretic apparatus. A dissertation; carries no citation stub under this skill's provenance grading. |
| 270 | *Bayesian Analysis*, volume 7, number 4, 2012. 283 pp. | A complete bound journal issue, roughly twenty separate articles by different authors, opening with Kim, Sundaram and Buck Louis on flexible Bayesian human fecundity models with commentaries. Not a single work. Mine individual articles by DOI as needed; the issue DOI 10.1214/12-BA726 refers to one article within it, not the issue. |

**One further holding, filed elsewhere.** Cioffi J.²⁷¹ Action for cognitive biases in clinical decision-making. *Academia Medicine*. 2025;2. doi:10.20935/AcadMed7526. This is a review of cognitive bias in clinical decision-making and debiasing interventions, drawing on Dror's three-source taxonomy of bias origins. It belongs in the `causal-bias-audit` skill's judgment-quality module, not in a Bayesian statistics module, and has been left out of the entries here to avoid duplicating that skill's apparatus. Add it there rather than here.

## Cross-links: Bernardo

The objective-Bayes answer to the Jeffreys-Lindley paradox and to Bayes factors under diffuse priors is Bernardo's intrinsic discrepancy, held in full in `bernardo-intrinsic-testing.md` in this skill. Reference priors themselves are in `bernardo-reference-analysis.md` (owner `redo-bayes`), and the paradigm explained for non-statisticians is in `bernardo-foundations-exposition.md` (owner `bayes-plain-language`); both masters are in `ABOUT ME/references/`.
