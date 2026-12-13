# Bayesian methods outside psychological methods

**What this module is for.** The 200-series corpus came overwhelmingly from one research group working in psychological methods. This module is the deliberate counterweight: Bayesian and anti-Bayesian primary sources from the objective-Bayes school, the frequentist error-statistical reply, sociology, political science, economics, ecology and wildlife biology, epidemiology, and law and forensic science. Use it whenever someone asserts, or you are tempted to assert, that the Bayes factor is *the* instrument for hypothesis testing, or that the only serious Bayesian literature is the Amsterdam one.

**Numbering.** This module owns the **1300-series**, references 1300-1343 in `references/citations-ama.md`. It was numbered 300-343 in the separately developed 2.x edition and was renumbered on 13 December 2026, keeping the last two digits (2.x reference 341 is 1341 here), because this skill already uses 300-343 for the odds-ratio and Bayesian-survival modules. See operating rules 9 and 12.

**Provenance, stated once for the whole module, in two tiers.**

- **Tier 1, read in full (ten entries).** References 1329, 1330, 1331, 1333, 1335, 1336, 1337, 1341, 1342 and 1343, all in Parts 8 and 9, were read in full from the published text on 13 December 2026 and are written as complete entries with Failure modes and Mitigations, at the `###` heading level so the Part structure survives. Each carries a bracketed note naming the source the full text came from. **Numbers from these ten may be quoted**, with the construction that produced them.
- **Tier 2, abstract-level (thirty-four entries).** Every other entry was written from the published abstract plus, where the index served one, excerpts of the open-access full text. Each carries `[abstract-level]` and under operating rule 2 is compact by design. **No number may be quoted from a Tier 2 entry.** Use it to locate the paper, then read the paper.

Author list, title, journal, year and DOI were confirmed for every entry in both tiers against an academic index (Consensus, which draws on Semantic Scholar, OpenAlex and PubMed) or against PubMed directly. Volume, issue and page ranges were **not** independently confirmed for Tier 2 except where an entry says so, because the Crossref API is not reachable from this environment; the DOI is the authoritative identifier for those items. For the ten Tier 1 entries, pagination was taken from the article itself or from a named secondary attestation, and is recorded in `citations-ama.md`.

---

## Part 1. The objective-Bayes school

The 200-series presents the prior as something elicited or chosen by default convention. This school holds that priors can be *derived* from the model and the question, by formal rule, and that this is what makes Bayesian analysis a public rather than a private procedure. The distinction matters directly in expert-witness work, where "I chose a prior" and "the prior follows from the model" are not the same answer on cross-examination.

**Citation stub:** ¹³⁰⁰ Berger JO. The case for objective Bayesian analysis. *Bayesian Analysis*. 2006. doi:10.1214/06-ba115 `[abstract-level]`

The programmatic statement. Objective Bayesian analysis is defended as the version of Bayesianism fit for scientific communication, precisely because its priors are not the analyst's personal degrees of belief.

**Citation stub:** ¹³⁰¹ Berger JO, Bernardo JM, Sun D. The formal definition of reference priors. *Annals of Statistics*. 2009. doi:10.1214/07-aos587 `[abstract-level]`

The technical core: reference priors given a general formal definition rather than case-by-case construction. This is the paper to cite when asked what a non-informative prior *is*, as opposed to what people call one.

**Citation stub:** ¹³⁰² Bernardo JM. Reference analysis. In: *Handbook of Statistics*, vol 25. 2005. doi:10.1016/s0169-7161(05)25002-2 `[abstract-level]`

The handbook treatment of reference analysis. Useful as the textbook-level entry point before the 2009 paper.

**Citation stub:** ¹³⁰³ Consonni G, Fouskakis D, Liseo B, Ntzoufras I. Prior distributions for objective Bayesian analysis. *Bayesian Analysis*. 2018. doi:10.1214/18-ba1103 `[abstract-level]`

A review of the whole objective-prior literature. The natural survey to read before arguing about any particular default prior.

**Citation stub:** ¹³⁰⁴ Kass RE, Wasserman L. The selection of prior distributions by formal rules. *J Am Stat Assoc*. 1996. doi:10.1080/01621459.1996.10477003 `[abstract-level]`

The critical survey of formal prior-selection rules, by the author of the Bayes factor review already cited in this skill. Read it as the honest accounting of what formal rules do and do not deliver.

**Citation stub:** ¹³⁰⁵ Gelman A, Simpson D, Betancourt M. The prior can often only be understood in the context of the likelihood. *Entropy*. 2017. doi:10.3390/e19100555 `[abstract-level]`

The position that undercuts both the subjective and the objective framing: a prior has no meaning in isolation from the model it sits in, so "weakly informative" is a property of a prior-likelihood pair, not of a prior. The single most useful entry in Part 1 for answering "where did your prior come from?"

**What Part 1 kills in review.** The claim that a Bayesian analysis is unavoidably subjective, and the converse claim that a "non-informative" prior is assumption-free. Also the habit of reporting a prior without reporting the likelihood it was chosen against.

---

## Part 2. The frequentist and error-statistical reply

The 200-series treats the frequentist position largely through its failures. These are the replies, from people who do not accept that the Bayes factor settles the matter.

**Citation stub:** ¹³⁰⁶ Mayo DG. Error statistics, Bayes-factor tests and the fallacy of non-exhaustive alternatives. OSF Preprints. 2024. doi:10.31219/osf.io/tmgqd **Preprint, not peer reviewed.** `[abstract-level]`

The severe-testing case against Bayes-factor tests, aimed directly at reference 1307. Two charges: a Bayes factor is insensitive to biasing selection effects, so it does not escape the consequences of an inflated error rate merely by not conditioning on one; and H and its stated competitor need not exhaust the space, so data can be far more probable under H than under a chosen non-exhaustive H′ while H remains poorly warranted. The recommendation is to *supplement*, not replace: report how severely H passed, in the error-statistical sense, alongside the Bayes factor. **This is the primary source for the frequentist reply that the 200-series lacked.** It is a preprint; check for a peer-reviewed version before citing in a report.

**Citation stub:** ¹³⁰⁷ van Dongen NNN, Sprenger J, Wagenmakers EJ. A Bayesian perspective on severity: risky predictions and specific hypotheses. *Psychon Bull Rev*. 2022. doi:10.3758/s13423-022-02069-1 `[abstract-level]`

The paper reference 1306 answers, and the other half of a live exchange. It concedes that severity matters, denies that severity is more naturally frequentist, and argues that severity enters Bayesian inference through the expected evidential value of specific, risky predictions. Read 1306 and 1307 together or neither; a one-sided citation of either misrepresents the state of the argument.

**Citation stub:** ¹³⁰⁸ Murtaugh PA. In defense of P values. *Ecology*. 2014. doi:10.1890/13-0590.1 `[abstract-level]`

A defense of the P value from inside ecology, arguing that most standing criticisms stem from misinterpretation rather than from a defect in the statistic, and that P values, confidence intervals and ΔAIC rest on the same information. The choice among them is held to be stylistic. The most-cited single counterweight to the reform literature in this skill.

**Citation stub:** ¹³⁰⁹ Schnuerch M, Heck DW, Erdfelder E. Waldian t tests: sequential Bayesian t tests with controlled error probabilities. *Psychological Methods*. 2024. doi:10.1037/met0000492 `[abstract-level]`

The constructive synthesis. A sequential probability ratio test built on Wald's 1947 criteria that keeps the Bayesian t test's assumed effect-size distribution while bounding expected frequentist type I and type II error rates. Cite when asked to justify optional stopping to a regulator or a frequentist statistician.

**Citation stub:** ¹³¹⁰ De Santis F, Gubbiotti S, Mariani F. Operating characteristics of Bayes factors. *J R Stat Soc Ser A*. 2026. doi:10.1093/jrsssa/qnag044 `[abstract-level]`

Formal relations between Bayes factor tests and optimal frequentist tests for a normal mean, one-sided and two-sided, with explicit formulas converting the frequentist test's type I error and power into the Bayes factor test's. The technical bridge between the two reporting languages.

**Citation stub:** ¹³¹¹ Stern HS. A test by any other name: P values, Bayes factors, and statistical inference. *Multivariate Behavioral Research*. 2016. doi:10.1080/00273171.2015.1099032 `[abstract-level]`

The ecumenical position: the real fault is the binary decision, not the choice of statistic.

**What Part 2 kills in review.** "Bayes factors are immune to optional stopping, therefore the stopping rule does not matter": reference 1306 is the counter, and 1309 and 1310 are the constructive answer. Also the assertion that no serious statistician defends the P value, which reference 1308 refutes by existing.

---

## Part 3. Sociology

**Citation stub:** ¹³¹² Raftery AE. Bayesian model selection in social research. *Sociological Methodology*. 1995. doi:10.2307/271063 `[abstract-level]`

The single most-cited item in this module by a wide margin. The argument is independent of psychology and reaches the same destination: P values and the tests built on them give unsatisfactory results, **especially in large samples**; standard variable-selection procedures in regression mislead badly when candidate predictors are many; and selecting one model ignores model uncertainty and so understates uncertainty about the quantity of interest. The Bayesian remedy is implemented through the BIC approximation, computable from standard software output, and it permits comparison of non-nested models and **quantification of the evidence for a null hypothesis of interest**. Cite this, not a psychology paper, when the audience is sceptical that the critique is discipline-specific.

**Citation stub:** ¹³¹³ Gelman A, Rubin DB. Avoiding model selection in Bayesian social research. *Sociological Methodology*. 1995. doi:10.2307/271064 `[abstract-level]`

The commentary that disagrees. It grants that frequentist methods fail here and that BIC points in a better direction, then objects that Raftery promises the impossible: selection of a model adequate for unspecified purposes, and that using the same tool for averaging as for selection forgoes the range of Bayesian procedures available.

**Citation stub:** ¹³¹⁴ Raftery AE. Rejoinder: model selection is unavoidable in social research. *Sociological Methodology*. 1995. doi:10.2307/271066 `[abstract-level]`

The reply. Records the points of agreement (classical methods fail; model averaging beats a single model) and the live disagreements: whether model selection is essential or "relatively unimportant" to building a realistic model, what it means for a model not to fit, and the correction that BIC is **not** based on a uniform improper prior.

**Citation stub:** ¹³¹⁵ Lynch SM, Bartlett BJ. Bayesian statistics in sociology: past, present, and future. *Annual Review of Sociology*. 2019. doi:10.1146/annurev-soc-073018-022457 `[abstract-level]`

The field review. Notes that direct Bayesian work is still rare in top sociology journals while many sociologists use Bayesian logic unknowingly, through the computation inside popular software.

**Why Part 3 earns its place.** References 1312-1314 are a complete, named, three-way methodological exchange in a non-psychology field, with the pro-Bayes-factor position (1312), a Bayesian objection to it (1313), and a reply (1314). The 200-series contains nothing of comparable structure. When a report needs to show that a statistical dispute is a real dispute among competent people rather than a settled matter, cite this exchange.

---

## Part 4. Political science

**Citation stub:** ¹³¹⁶ Gill J. The insignificance of null hypothesis significance testing. *Political Research Quarterly*. 1999. doi:10.1177/106591299905200309 `[abstract-level]`

The political-science analogue of reference 1312, and the paper most political methodologists cite for the critique. Reviews the history of the NHST paradigm in the social sciences, separates the logical inconsistencies from the interpretive problems, and illustrates alternatives on published empirical political science.

**Citation stub:** ¹³¹⁷ Gill J. Bayesian methods in political science: introduction to the virtual issue. *Political Analysis*. 2012. doi:10.1017/s1047198700014273 `[abstract-level]`

The curated entry point to Bayesian work in the discipline's methods journal.

**Citation stub:** ¹³¹⁸ Shikano S. Hypothesis testing in the Bayesian framework. *Swiss Political Science Review*. 2019. doi:10.1111/spsr.12375 `[abstract-level]`

A short treatment of Bayesian hypothesis testing written for political scientists, from the symposium on P values in that journal.

---

## Part 5. Economics and econometrics

Economics is the field where Bayesian model uncertainty is least controversial and most routine, and where the Bayes factor is largely *not* the instrument of choice. Model averaging and predictive assessment are. This is the clearest demonstration in the module that "Bayesian" does not entail "Bayes factor".

**Citation stub:** ¹³¹⁹ Steel MFJ. Model averaging and its use in economics. *Journal of Economic Literature*. 2020. doi:10.1257/jel.20191385 `[abstract-level]`

The survey. Bayesian model averaging as the formal response to model uncertainty, with the role of prior assumptions made explicit, frequentist model averaging treated alongside, and applications across growth economics, production modeling, finance and macroeconomic forecasting. Cite when the question is what to do about model uncertainty rather than how to test a point null.

**Citation stub:** ¹³²⁰ Martin GM, Frazier DT, et al. Bayesian forecasting in economics and finance: a modern review. *International Journal of Forecasting*. 2023. doi:10.1016/j.ijforecast.2023.05.002 `[abstract-level]`

Predictive, not test-theoretic, Bayesianism: uncertainty about model, parameters and latent states folded into a forecast distribution by integration. The orientation to borrow when a trial question is really a prediction question.

**Citation stub:** ¹³²¹ An S, Schorfheide F. Bayesian analysis of DSGE models. *Econometric Reviews*. 2007. doi:10.1080/07474930701220071 `[abstract-level]`

The standard reference for Bayesian estimation and evaluation of structural macroeconomic models, including posterior odds comparisons and Bayesian model checking under deliberate misspecification. Of interest here mainly for its treatment of model evaluation when every candidate model is known to be wrong.

---

## Part 6. Ecology and wildlife biology

**Citation stub:** ¹³²² Hooten MB, Hobbs NT. A guide to Bayesian model selection for ecologists. *Ecological Monographs*. 2015. doi:10.1890/14-0661.1 `[abstract-level]`

Written explicitly as a corrective to advocacy. The authors' stated complaint about the existing literature is that it is "preferential in its treatment of options for analysis, frequently advocating one particular method above others," and their stated aim is to present the options "as neutrally as possible," with minimal philosophy and explicit practical advantages and disadvantages. That is the opposite editorial stance to the 200-series, which is why it belongs here. *(Pagination 85:3-28 appears in the reference list of a citing article indexed alongside it; not confirmed against the publisher's record.)*

**Citation stub:** ¹³²³ Johnson DH. The insignificance of statistical significance testing. *J Wildl Manage*. 1999;63(3):763-772. doi:10.2307/3802789 `[abstract-level, pagination confirmed from the article's own running head in the indexed full text]`

The wildlife-biology statement of the critique, and a useful one because its targets are concrete: the arbitrariness of P values, concluding that a null is true, power analysis, and the gap between statistical and biological significance. Draws the distinction this skill needs most often: a *statistical* hypothesis test, whose null is known a priori to be false, against a *scientific* hypothesis test of a credible null about nature. Alternatives named: estimation with confidence intervals, decision theory, and Bayesian approaches.

**Citation stub:** ¹³²⁴ Aho K, Derryberry DR, Peterson TS. Model selection for ecologists: the worldviews of AIC and BIC. *Ecology*. 2014. doi:10.1890/13-1452.1 `[abstract-level]`

The cleanest available statement of why AIC and BIC answer different questions rather than approximating each other, framed as two worldviews: a true model in the candidate set against no true model and predictive accuracy as the target. Essential before using BIC as a Bayes factor approximation, which reference 1312 does.

---

## Part 7. Epidemiology

Sander Greenland's series is the one body of work in this module written for exactly the audience this skill serves: people analysing imprecise observational health data who must defend the analysis afterwards. **These four are the most reliably documented entries in the module.** All four were verified against PubMed with PMID, DOI, volume, issue and pages.

**Citation stub:** ¹³²⁵ Greenland S. Bayesian perspectives for epidemiological research: I. Foundations and basic methods. *Int J Epidemiol*. 2006;35(3):765-775. doi:10.1093/ije/dyi312. PMID 16446352 `[abstract-level]`

Attacks two misconceptions directly. First, that priors introduce assumptions more questionable than frequentist ones: the assumptions in a prior can be *more* reasonable than those implicit in a standard frequentist model. Second, that Bayesian analysis needs special software: adequate analyses run in ordinary frequentist packages, and under a wide range of priors the approximation is as accurate as the software's frequentist accuracy, "more than adequate for the inaccurate observational studies found in health and social sciences." Two methods given: inverse-variance (information) weighted averaging of prior with frequentist estimate, and expressing the prior as **prior data, or "data equivalents"**, entered as a new data stratum. The criterion proposed for scientific acceptability of a prior is that it be expressible as prior data, so the strength of the prior assumption can be gauged by how much data it represents. **This is the single most useful answer in the whole skill to "how strong is your prior?": it converts the question into a count of observations.**

**Citation stub:** ¹³²⁶ Greenland S. Bayesian perspectives for epidemiological research. II. Regression analysis. *Int J Epidemiol*. 2007;36(1):195-202. doi:10.1093/ije/dyl289. PMID 17329317 `[abstract-level]`

The data-prior method extended to regression and hierarchical models, presented as the alternative to parsimony-driven frequentist regression: **arbitrary variable-selection criteria are replaced by prior distributions**. Addresses sparse data, multiple comparisons, subgroup analyses and study bias, and notes the frequentist reading of the same solutions as shrinkage or penalized estimators. The bridge between this skill's regression modules and its Bayesian ones.

**Citation stub:** ¹³²⁷ Greenland S. Bayesian perspectives for epidemiologic research: III. Bias analysis via missing-data methods. *Int J Epidemiol*. 2009;38(6):1662-1673. doi:10.1093/ije/dyp278. PMID 19744933 *(Correction: Int J Epidemiol. 2010;39(4):1116.)* `[abstract-level]`

Bias analysis as Bayesian analysis. Misclassification illustrated on sudden infant death syndrome data, with actual-data records converted to incomplete records and priors converted to complete-data records, then handled by missing-data technique; validation or second-stage data, confounding and selection bias fold in. The framing argument is the one to carry into an expert report: **a conventional analysis depends on implicit certainty that the bias parameters are exactly null**, and that implausible assumption can be replaced by a plausible prior on each bias parameter. **Check the 2010 correction before citing any number from this paper.**

**Citation stub:** ¹³²⁸ Greenland S. Bayesian interpretation and analysis of research results. *Semin Hematol*. 2008;45(3):141-149. doi:10.1053/j.seminhematol.2008.04.004. PMID 18582620 `[abstract-level]`

The short clinical-audience version: Bayesian methods as a computational extension of familiar confidence intervals and significance tests, with the distinctions left in the conceptual realm. The recommendation is to include Bayesian perspectives even where frequentist results remain the presentation norm, to complement them and prevent their misinterpretation. The piece to hand a clinician.

---

## Part 8. Law and forensic science

Directly relevant to expert-witness practice, and the part of the literature where the Bayes factor is both standard and under sustained attack **in court**, which is not true anywhere else in this module.

**Provenance exception for this Part.** Four of the five items here were **read in full on 13 December 2026** and are written as complete entries at the `###` heading level, so that the Part structure survives. Only reference 1332 is still abstract-level, and its entry says why. A fifth full reading, reference 1342, stands in for part of what 1332 would have supplied.

### Bayes and the law

**Citation stub:** ¹³²⁹ Fenton N, Neil M, Berger D. Bayes and the law. *Annu Rev Stat Appl*. 2016;3:51-77. doi:10.1146/annurev-statistics-041715-033428. PMID 27398389, PMC4934658 `[read in full from PubMed Central]`

**One-line claim:** Bayes has had almost no effect on legal practice, and the authors' diagnosis is that the single-number likelihood ratio is itself a large part of the cause, because it is asked to stand for a model it cannot represent.

**Core mechanics**
- **The island problem, worked.** Population 10,000, random match probability 1 in 1,000, prior 1 in 10,000. Bayes' theorem returns a posterior of **about 9 percent** that the defendant is the source of the trace. The prosecutor's fallacy reports the same evidence as a 1-in-1,000 chance of innocence. The gap between 9 percent and 99.9 percent is the whole subject.
- **The LR hides a decomposition.** Example 1 in the paper: evidence E is "tiny matching DNA trace found," random match probability 1/100. The routine assignment Pr(E | H_p) = 1 and Pr(E | H_d) = 1/100 gives **LR = 100**, strong support for the prosecution. But E is two pieces of evidence, E1 "tiny trace found" and E2 "trace matches defendant," and if the defendant were the offender a substantial trace would be expected, not a tiny one. Running the decomposed Bayesian network with E2 observed and prior odds 50:50 gives **LR = 0.2**: the same evidence now supports the **defence**. A factor-of-500 reversal produced by splitting one item of evidence in two.
- **Non-exhaustive hypotheses void the LR.** The Cluedo example: six people at the scene, three men and three women, H_p is "Mrs Peacock guilty," E is "the crime was committed by a woman." Pr(E | H_p) = 1 and Pr(E | not H_p) = 2/5, so **LR = 2.5**, probative for the prosecution. Let the defence substitute H_d = "Miss Scarlett guilty" and Pr(E | H_d) = 1, so **LR = 1**, no probative value. The proof that an LR above 1 means the posterior exceeds the prior requires H_p and H_d to be mutually exclusive **and exhaustive**. The authors note with alarm that UK guidelines require only mutual exclusivity.
- **The case record.** *R v Clark*: the prosecution expert's "only a 1 in 73 million chance of both children being SIDS victims," built on an independence assumption the paper calls unrealistic. *R v Adams*: a random match probability of **1 in 200 million** emphasized to the jury, with the appeal effectively banning Bayes for combining non-statistical evidence. *R v T*: after the ruling, expert reports containing explicit probabilities were **formally withdrawn**, and the authors report having seen this happen.
- **Point 37 of *Nulty & Ors v Milton Keynes Borough Council* (2013)**, quoted verbatim: "I would reject that approach. It is not only over-formulaic but it is intrinsically unsound. The chances of something happening in the future may be expressed in terms of percentage. Epidemiological evidence may enable doctors to say that on average smokers increase their risk of lung cancer by X%. But you cannot properly say that there is a 25 per cent chance that something has happened … Either it has or it has not." A UK appeal court denying that probability applies to an event that has already occurred.
- **The measure of neglect.** The 350-page 2009 National Research Council report *Strengthening Forensic Science in the United States* contains **not a single mention of Bayes** and **one footnote** referencing likelihood ratios.
- **The remedy.** Bayesian networks, which perform the inference without requiring the court to follow the arithmetic. The authors reproduce the conditional probability tables (their Tables 1 to 3) for the worked models and argue that manual Bayes in court yields either a model too simple to be faithful or a derivation that bemuses the jury, which is what happened in *R v Adams*.

**Why it matters here**
This is the single best entry point for any Bayesian argument addressed to a legal audience, and it is the paper that says out loud what the rest of Part 8 circles: the likelihood ratio is not a neutral summary. The Example 1 reversal from 100 to 0.2 is the most useful number in the whole module for cross-examining an opponent's bare LR, because it is a demonstration rather than an assertion that the simplification changes the direction of the evidence.

**Failure modes**
- The 9 percent in the island problem is driven by the prior of 1 in 10,000, which was supplied by the population size. Quote the posterior without the prior and you have committed the mirror image of the prosecutor's fallacy.
- The 0.2 in Example 1 depends on the conditional probability tables the authors chose for E1 and E2, which they call "reasonable" rather than empirical. It demonstrates that the direction can reverse; it does not establish that it does reverse in any particular case.
- The paper is a review by advocates of Bayesian networks, and the remedy it proposes is the authors' own research program. It does not evaluate whether juries reason better when handed a network.
- The case law is English, with one US report. Nothing here is authority in a US court.

**Mitigations**
- Pair the island problem with an explicit statement of the prior and of where it came from. The paper's own framing, moving "from a prior of 1 in a 10,000 to a posterior of 9%," is the sentence to reuse.
- Cite Example 1 for the proposition that decomposing a single item of evidence can reverse the LR, and say in the same breath that the tables are illustrative. If the opposing LR matters, demand the decomposition and the tables rather than asserting a number.
- Use the Cluedo example, not rhetoric, when hypotheses are non-exhaustive. It takes two lines and the arithmetic is checkable.
- For the uncertainty attached to any LR you yourself report, go to reference 1331, which supplies the framework this paper does not.
- For US practice, cite the NRC-report count (zero mentions of Bayes, one footnote on likelihood ratios) as the factual statement it is, and do not extend the English rulings.

### The role of the Bayes factor in the evaluation of evidence

**Citation stub:** ¹³³⁰ Aitken CGG, Taroni F, Bozza S. The role of the Bayes factor in the evaluation of evidence. *Annu Rev Stat Appl*. 2024;11:203-226. doi:10.1146/annurev-statistics-040522-101020 `[read in full, open access; pagination confirmed from the article's own running head]`

**One-line claim:** The forensic-statistics school's own defense of the Bayes factor, resting on a formal logicality argument that the two rival measures fail, and ending at Summary Point 7 with the flat recommendation that evidence be reported as a single number and not an interval.

**Core mechanics**
- **The logicality test (Fitelson 2006).** A measure of evidential value should take maximal and minimal values that do not depend on E, H_p or H_d, otherwise values cannot be compared across cases. Three measures are tested. The **Bayes factor** reaches 1 when E implies H_p and 0 when E implies H_d, both independent of the evidence and the propositions: it **passes**. The difference measure **D** reaches 1 − Pr(H_p) and −Pr(H_p): both bounds depend on H_p, so it **fails**. The ratio measure **R** has a minimum of 0 independent of H_p but a maximum of 1/Pr(H_p): it **fails on the maximum**. The Bayes factor also satisfies adequacy and symmetry, and when the propositions are simple it reduces to a likelihood ratio, nonnegative with no upper bound.
- **The conjunction problem, and its resolution.** Two elements A and B of a plaintiff's case, independent given E, with Pr(A | E) = Pr(B | E) = 0.6. Each clears the balance of probabilities, but Pr(A, B | E) = **0.36**, which does not, so the case appears to fail. Cohen (1977, p. 59) is quoted verbatim on the same point: "if each of these two issues is determined with a probability of 0.71, their joint outcome can be determined with a sufficiently high probability, since 0.71² is greater than 0.501." The authors' answer is to compare the four joint possibilities rather than one absolute threshold: {A,B} = 0.36, {Ā,B} = 0.24, {A,B̄} = 0.24, {Ā,B̄} = 0.16. The plaintiff's conjunction is the **most probable single account**, and whether the law requires more than that is "a legal argument, not a failure of probability."
- **Linda, recast.** Using Sides et al. (2002, p. 191), E favors (A, B) more than A if and only if Linda's described profile is more probable given "feminist bank teller" than given "bank teller." The conjunction fallacy is explained rather than excused.
- **Calibration, and the refusal to recalibrate.** The identity that "the likelihood ratio of the likelihood ratio is the likelihood ratio" (van Leeuwen and Brümmer 2013) is taken as the definition of calibration. Critics who apply a post hoc calibrating step are told that the recalibrated statistic is no longer a likelihood ratio at all. The analogy given: a weather forecaster whose 90 percent predictions are right 70 percent of the time should **not** have 90 rescaled to 70; the correct response is a better forecasting model.
- **Locard (1940, pp. 286-87)** is quoted on the division of labor: "the expert knows and argues that he knows the truth, but only within the limits of the risks of error inherent to the technique. This numbering of adverse probabilities should be explicitly indicated by the expert. The expert is not the judge."
- **ENFSI (2015, p. 6)** is quoted recommending the likelihood ratio as the framework for all forensic disciplines. The authors then note that forensic science calls the Bayes factor "the likelihood ratio," and keep the distinction.
- **Eight numbered Summary Points.** Point 2: the Bayes factor is a coherent and logical measure of the value of evidence. Point 6: the conjunction problem resolves through relative rather than absolute probabilities. **Point 7: "Evidence is best evaluated and interpreted with a single number rather than an interval of numbers."** Point 8: calibration assesses the performance of a procedure, not the evidence.

**Why it matters here**
A second research group, in a different field, reaching the 200-series' conclusion by a different route, and saying out loud that the conclusion is contested. It is also the cleanest statement anywhere in this skill of the formal case for the Bayes factor: not "it is Bayesian," but "it is the only one of the three candidate measures whose bounds do not move." And its Summary Point 7 is in **direct, head-on conflict** with reference 1331, which is the point of reading the two together.

**Failure modes**
- Summary Point 7 is a recommendation, not a result. The paper's own Section 5 concedes that if a single Bayes factor is an incomplete expression of value then "all possible sources of uncertainty should be considered" and "a multidimensional representation would need to be chosen," which is much closer to reference 1331 than Point 7 admits.
- The logicality argument is conditional on Fitelson's criterion. It shows the Bayes factor satisfies that criterion; it does not show the criterion is the right one, and the paper does not test the Kemeny-Oppenheim or other confirmation measures against it.
- The conjunction resolution relies on conditional independence of A and B given E, stated as an assumption and not defended.
- The argument that there is "no true value that can be estimated" for a Bayes factor is used both to justify refusing an interval and to deflect accuracy criticisms. The same premise cuts the other way for a court that wants to know how much the number would move under a different model.
- The disclosure statement declares no affiliations or funding that might affect objectivity, while the acknowledgments thank the Swiss National Science Foundation for grant 100011_204554/1 (The Anatomy of Forensic Inference and Decision). Read the two together.

**Mitigations**
- Cite the logicality result for what it is: the Bayes factor passes a stated formal test that D and R fail. Give the bounds, 1 and 0 against 1 − Pr(H_p) and 1/Pr(H_p), so the reader can see why.
- Never cite Summary Point 7 without Section 5's concession, and never without reference 1331. Reporting a single Bayes factor over a stated interval is a defensible position that must be defended, not a settled standard.
- When the conjunction problem is raised against you, give the four joint probabilities (0.36, 0.24, 0.24, 0.16) and the conclusion that the plaintiff's account is the most probable single account, then concede that whether the law demands more is a legal question.
- When told your model is poorly calibrated, use the weather-forecaster answer: fit a better model, do not rescale the output. When you are the critic, note that this defense assumes the original model was fit to adequate training data.
- Quote Locard, not the authors, for the limits of the expert's role. A 1940 forensic authority saying "the expert is not the judge" lands better than a 2024 statistician saying it.

### Likelihood ratio as weight of forensic evidence: a closer look

**Citation stub:** ¹³³¹ Lund SP, Iyer HK. Likelihood ratio as weight of forensic evidence: a closer look. *J Res Natl Inst Stand Technol*. 2017;122:27. doi:10.6028/jres.122.027 `[read in full, open access; volume and article number attested in the reference list of reference 1342, which gives 122(27):1-32]`

**One-line claim:** The NIST critique: Bayesian decision theory governs one person's own decisions, not the handoff of a number from an expert to a juror, so the claim that the likelihood-ratio paradigm is normative has no basis, and any reported LR needs an uncertainty characterization that the field does not supply.

**Core mechanics**
- **The swap.** Equation (1) is the odds form of Bayes' rule with the decision maker's own likelihood ratio, LR_DM. Equation (2) replaces it with the expert's, LR_Expert. The paper's central move is to name this substitution and call it, in its own word, **"indefensible, rather than normative, under the subjective Bayesian paradigm."** Kadane and Lindley are cited as having said all along that the LR in Bayes' formula is the decision maker's personal LR.
- **Why LR_Expert differs from LR_DM.** Three numbered concerns. *Whose scenarios*: any scenario the decision maker gives nonzero prior weight can move the LR, and the expert does not know that set; w_j = 1/N is "a special case, not a mandate." *Whose likelihoods*: Pr[y | x, H_j] is rarely known, is reached through subjective choices of the three functions f, g and h, and Bayesian model averaging does not remove the problem because the priors over the model space are themselves personal. *Approximation*: tractable substitutions for genuine beliefs produce "an approximation of unknown accuracy."
- **Stating assumptions is not enough.** Transparency is the analog of a hypothesis test; what is needed is the analog of a confidence interval, namely the range of results attainable under alternative analyses a decision maker would also deem reasonable. Hence an explicit **plausibility criterion**, then an **assumptions lattice** (nested assumption sets drawn as a lattice diagram) and an **uncertainty pyramid** (the range of LR values attainable within each node).
- **Illustration 1, glass refractive index.** Following Aitken and Taroni chapter 10: within-window RI assumed normal with σ = **0.00004**; Lambert and Evett's Table 10.5 supplies average RIs from **2,269** float-glass samples; Gaussian kernel density estimates with varying bandwidths estimate the between-window density. Applied to Evett's illustrative case data and accounting for interval censoring to ±0.00001, the LRs come out as **196, 184 and 72**. The authors then widen the model space: a 95 percent Kolmogorov-Smirnov confidence band around the empirical CDF of the 2,269 values defines plausibility; kernel bandwidths from **0 to 2.155 × 10⁻⁴** all stay inside it; a deliberately awkward CDF called **Jump** is included to show that a plausibility criterion must be applied to the whole space it admits, not to a convenient corner of it. Within-window shape is tested against Bennett's **49** RI measurements from 49 locations on one pane (interval-censored at about 1.5 × 10⁻⁶), using normal, t with 1 and 0.5 degrees of freedom, χ² with 2 and 3 degrees of freedom, and simulated nonparametric CDFs, each at 15 evenly spaced scale values. The conclusion: normal distributions are "a tiny fraction" of the CDFs meeting the KS criterion, and the resulting pyramid still **under-represents** the influence of the modeling choices.
- **Illustration 2, score-based LR on simulated fingerprints.** Anguli generated exemplar pairs for **10,000** simulated fingers; one of each pair was blurred, occluded, distorted and overlaid on a background to serve as the questioned impression; MINDTCT marked minutiae, retaining those with quality at least **20**; BOZORTH3 scored pairs. **10⁴ mated** and **10⁵ nonmated** scores resulted. Mated scores ranged **0 to 227**, nonmated **0 to 36**; scores of 1 and 2 never occurred. SLR ranges were examined at scores **6, 13 and 20**, chosen because the relative-frequency ratios were near 0.1, 1 and 10, and at **36, 37 and 38**, at and just past the most extreme nonmated score. At **37 and 38 the upper limit of the SLR range and the relative-frequency ratio are both positive infinity.**
- **The fallback.** Where an LR comes out of an algorithm it may be transferable as a **discriminant score** rather than as a ratio of two probabilities: no direct probabilistic reading, meaning only from its position relative to scores for controlled reference scenarios, performance assessed by ROC. Appendix A gives the two classical justifications, the urn example (99 red and 1 green against 99 green and 1 red, red drawn, **LR = 99**) and the Neyman-Pearson lemma, and is explicit that the lemma applies "primarily in such ideal situations" where f₁ and f₂ are completely known.
- The closing line of the concerns section: "It does not mean that, just because one is unable to calculate the required value, one should accept the value that can be calculated."

**Why it matters here**
The sharpest methodological objection in this module, and the one most directly usable in cross-examination, because its complaint is structural rather than numerical: the expert's LR is not the juror's LR, and no amount of expertise makes it so. The glass figures (196, 184, 72 from one modeling choice, a far wider pyramid from the plausible set) and the fingerprint result (an SLR whose upper bound is infinite two points past the extreme control score) are the concrete exhibits. Read against reference 1330's Summary Point 7, this is a live disagreement between two national traditions, not a settled method.

**Failure modes**
- The authors state plainly that the numerical results "are not of primary interest" and are not meant to represent any particular forensic practice. Quoting 196, 184 and 72 as though they were a finding about glass evidence misreads the paper.
- The plausibility criterion is itself a choice. KS at 95 percent is used "for illustrative purposes," and a different criterion gives a different pyramid. The framework relocates subjectivity rather than removing it.
- The uncertainty pyramid is explicitly incomplete: only a subset of admissible CDFs was searched, and the location-family assumption was conceded rather than tested.
- The paper offers no threshold. It declines to say when an uncertainty characterization makes an LR fit for purpose, which leaves the practical question open.
- Positive infinity as an SLR upper bound at scores 37 and 38 is an artifact of a finite nonmated sample with zero counts past 36, not a property of fingerprints.

**Mitigations**
- Use the structural argument, not the numbers, as the load-bearing claim: decision theory covers personal decision making, not transfer between parties. That survives any disagreement about glass.
- When you must report an LR, report the plausibility criterion, the class of models searched, and the range obtained. State explicitly that the range under-represents the full space, as the authors do.
- Where the evidence is algorithmic, consider the discriminant-score framing and the four questions the paper lists (how scores are produced, what the score was, what alternative sources scored, how this case compares to the reference collection). That is reportable without claiming a probability.
- Treat an infinite upper bound as a signal that the control sample has no information at that score, and say so, rather than reporting the bound.
- For the counter-position, read reference 1330 Sections 5 and 5.2, which argue that an interval cannot be multiplied into the odds form and so cannot be used by a trier of fact. That objection is not answered in this paper.

**Citation stub:** ¹³³² Ommen DM, Saunders CP. A problem in forensic science highlighting the differences between the Bayes factor and likelihood ratio. *Statistical Science*. 2021. doi:10.1214/20-sts805 `[abstract-level]`

Corrects a conflation that is routine in forensic reporting: in forensics **both** the likelihood ratio and the Bayes factor are called "the likelihood ratio approach" and "the value of evidence," despite resting on different definitions of probability. For the two standard problem frameworks, common-source and specific-source, the two are shown **not** to be equivalent. Read this before using the terms interchangeably in a report.

**Why this one is still abstract-level.** The version of record sits behind Project Euclid, which serves an automated bot challenge rather than the article to any programmatic fetch, and no open-access copy is held by the indexes this skill can reach. Volume, issue and pagination are therefore also unconfirmed. **Reference 1342 below was read in full in its place**: it is by the same two authors, on the same pair of frameworks, and marked "Submitted to Statistical Science," but it carries a different title and no journal reference links it to this article, so it is a companion and not a preprint of it. Use 1342 for the mechanics and cite 1332 only by DOI, for the proposition stated above, which comes from its abstract.

### Reconciling the Bayes factor and likelihood ratio for two non-nested model selection problems

**Citation stub:** ¹³⁴² Ommen DM, Saunders CP. Reconciling the Bayes factor and likelihood ratio for two non-nested model selection problems. arXiv:1901.09798 [math.ST]. 28 January 2019. doi:10.48550/arXiv.1901.09798 `[read in full; preprint, marked "Submitted to Statistical Science", no journal reference recorded]`

**One-line claim:** The Bayes factor for a forensic source problem **is** the posterior expectation of the likelihood ratio function, taken under the second model, which gives an exact bridge between the two paradigms and shows that the Bayes factor converges to the true likelihood ratio only as a portion of the data grows without bound.

**Core mechanics**
- **Two frameworks.** *Common source*: a background dataset X_a from N_a subjects with N_w samples each, plus two unknown-source sets x_b and x_c; M₁ says both came from one unspecified subject in the population, M₂ says from two different unspecified subjects. *Specific source*: a background dataset X_a, a set x_b from one particular subject of interest drawn from a second independent population, and an unknown-source set x_c; M₁ says x_c came from the subject of interest, M₂ says from a randomly selected member of the larger population. The paper is explicit that the sampling models encode **exchangeability assumptions** and nothing more, so the parametric models must be specified separately.
- **The naming problem.** "Bayes Factors and likelihood ratios are both commonly called 'likelihood ratio' when used in forensic science applications, regardless of the statistical paradigm used in the analysis." That makes performance comparisons between two reported "likelihood ratios" meaningless, since the two may not be computed in anything like the same way.
- **The bridge, Equations 13 and 14.** β_cs(X_N) = ∫ λ_cs(θ_a | x_b, x_c) dΠ(θ_a | X_N, M₂), and the specific-source analog. In words: the Bayes factor is the expected value of the likelihood ratio **function** with respect to the posterior for the parameters given the entire dataset, with the unknown-source observations generated under the **second** model. Equations 15 and 16 give the mirror form under M₁, with two inversions. The derivation is three lines (17a to 17d) and turns on multiplying and dividing by f(x_b, x_c | θ_a, M₂). Note what this means: one of the two forms is always computed under a misspecified model for the data, depending on which model actually generated the evidence.
- **Consistency, Theorems 1 and 2.** Given fixed x_b and x_c, a likelihood ratio function bounded in a neighborhood of θ_a0, a consistent estimator under M₂, and the Bernstein-von Mises conditions, the Bayes factor converges in probability to the **true likelihood ratio** as n_a → ∞. The authors immediately say this "is not a very useful result in practice," because gathering more sources is usually infeasible and real samples are nowhere near large enough.
- **Theorem 3, a credible interval for the LR.** I_n = β(X_n) ± Φ⁻¹(1 − α/2)σ_n, with σ_n the posterior standard error, has posterior coverage tending to 1 − α. The interval is deliberately built to contain the posterior mean, because in the authors' experience the posterior can be so skewed that the Bayes factor does not fall inside an equal-tailed or highest-posterior-density interval, which "would have serious implications in applications like forensic science."
- **Worked example, trace elemental analysis of glass.** The Buscaglia dataset of 62 window panes with 5 fragments each, analyzed by Aitken and Lucy (2004); 16 panes from the first group used as the data, 14 as X_a, and the second or third group used to set prior hyperparameters, standing for **two different experts**. Common-source Bayes factors with window 10 as x_c: Expert 1 gets **779.30** (posterior SD 249.73, interval 289.83 to 1268.77) for x_b = 10, **5.10 × 10⁻⁶** for x_b = 6 and **3.04 × 10⁻¹⁰** for x_b = 48. Expert 2, differing only in prior, gets **186.46** (interval 87.66 to 279.25), **7.11 × 10⁻⁷** and **4.54 × 10⁻⁹**. The intervals are truncated at zero because the untruncated lower endpoints come out negative at these sample sizes. Two experts' intervals can be **non-overlapping**, and here they are; the authors' consolation is that neither interval contains the neutral value 1, so neither would mislead a fact finder about direction.
- **The limitation stated as a limitation.** The interval "must not be interpreted as a range of probable values for the true likelihood ratio," only as a range for the estimated likelihood ratio given the limited data and the chosen prior. And if the prior was chosen badly, the interval may not contain the true LR at all.

**Why it matters here**
This is the entry that makes the Bayes-factor-versus-likelihood-ratio distinction operational rather than terminological. It also sits exactly between references 1330 and 1331: it supplies an interval, which 1330's Summary Point 7 rejects, while demonstrating the interval's dependence on the prior, which is 1331's whole complaint. The two-expert table is the most compact exhibit in this skill for the proposition that two competent analysts, differing only in prior hyperparameters, can report non-overlapping ranges for the same evidence.

**Failure modes**
- It is a preprint. No peer-reviewed version of record is linked to it, and it must not be cited as the *Statistical Science* article at reference 1332.
- The example is explicitly research data, "not intended to represent the type of evidence forensic scientists would see in casework," and only the common-source case is worked.
- Negative lower endpoints truncated at zero signal that the normal-quantile interval is being pushed past its range of validity at these sample sizes.
- Theorem 3's interval is a posterior statement about the estimated LR under one prior, and the authors say it is easily misread as a statement about the true LR.
- The consistency theorems require Bernstein-von Mises conditions, which exclude exactly the singular and hierarchical models common in forensic practice, and growth in only part of the data.
- Where the Bayes factor is estimated by Monte Carlo, the paper says it is "unclear how, or even if" the computational error should enter the interval.

**Mitigations**
- Cite it as an arXiv preprint with its identifier, and cite reference 1332 separately and only from its abstract, for the terminological claim.
- Use Equations 13 and 14 as the definitional bridge, which is a derivation and not an empirical finding, and therefore safe to quote.
- Use the two-expert table for the prior-sensitivity point, stating that it is research data and common-source only.
- Where an interval is reported, state the prior that produced it and say in terms that it is a range for the estimated likelihood ratio under that prior, not for the true likelihood ratio. The paper's own sentence is the model.
- For Monte Carlo error, go to Ommen, Saunders and Neumann (2017) in *J Stat Comput Simul*, which both this paper and reference 1330 cite for exactly that gap.
- For the counter-argument that an interval cannot be used at all by a trier of fact, read reference 1330 Section 5.2.

### The Bayes' factor: the coherent measure for hypothesis confirmation

**Citation stub:** ¹³³³ Taroni F, Garbolino P, Bozza S, Aitken CGG. The Bayes' factor: the coherent measure for hypothesis confirmation. *Law Probab Risk*. 2021;20(1):15-36. doi:10.1093/lpr/mgab007. Accepted 25 November 2021; advance access 28 December 2021 `[read in full from the published OUP typesetting, University IUAV of Venice repository copy; author list and pagination corrected against the article's own first page]`

**Correction to earlier versions of this skill.** The author list previously read "Taroni F, Garbolino P, Biedermann A, Aitken CGG, Bozza S." The published byline is **Taroni, Garbolino, Bozza, Aitken**, four authors, with no Biedermann. Fixed here and in `citations-ama.md`.

**One-line claim:** Four operators are tested against the requirement that a measure of evidential value be invariant to the scale of the probabilities fed into it, and only division survives, so any coherent measure of the value of evidence must be a function of Pr(E | H) / Pr(E | H̄).

**Core mechanics**
- **The uniqueness proof.** If the value of evidence V is to depend on Pr(E | H) and Pr(E | H̄) only through their relative size, then the combining function must satisfy f(hx, hy) = f(x, y) for any positive h. Addition, subtraction and multiplication all fail; division is the only one of the four that holds. Hence V must be a function of the ratio, which is the Bayes factor.
- **Why the odds scale is the right scale.** Schum (1994, pp. 216 and 220) is quoted, and his demonstration reproduced: on the probability scale, evidence that moves belief from 0.1 to 0.526 looks like a change of 0.426, while evidence that moves 0.9 to 0.989 looks like a change of only 0.089. On the odds scale both correspond to the **same Bayes factor**. A measure built on probability differences rates the same strength of evidence differently depending on where the prior sat.
- **The prosecutor's fallacy with arithmetic (Darroch 1987).** A town of 10,000 men of whom 200 are mineworkers. Pr(E | innocent) = 199/9,999 ≈ 0.02, which sounds damning, while Pr(innocent | E) = 199/200 = **0.995**. Two numbers from the same table, pointing opposite ways.
- **Additivity and weight of evidence.** Good (1950) defined weight of evidence as log of the Bayes factor; logarithms make the combination of items additive, and the paper notes the additivity holds **whether or not** the items are conditionally independent, which is the property that makes the log scale more than cosmetic. Edwards (1986, p. 626) is quoted: the log-likelihood ratio "is the only measure available in all of probability theory, so far as I know, that has that attractive property."
- **The logicality table.** The Bayes factor reaches +∞ and 0 at the two error-free-laboratory DNA extremes, both bounds independent of the hypotheses. Table 1 shows the rival measures: **c_r satisfies only the minimum** and **c_g only the maximum**. The Kemeny-Oppenheim measure c_l = (BF − 1)/(BF + 1) is given as the rescaling that preserves the ordering.
- **Three symmetries**, evidence symmetry (ES), commutativity symmetry (CS) and hypothesis symmetry (HS), worked in the Appendix on a seven-of-spades card example with Pr(H) = 1/2 and Pr(E) = 1/52: **c_bf violates ES and CS but satisfies HS; c_r violates ES and HS but satisfies CS.** Crupi and colleagues' (2007) adequacy constraint is used as the filter.
- **The legal hook.** Federal Rule of Evidence 401 on relevance, quoted via Mueller and Kirkpatrick (1988, p. 33), with Lempert (1977, p. 1026) and Kaye (1986, p. 765) on why a likelihood-ratio reading of relevance is the natural one. Buckleton and colleagues' (2020) five characteristics (a) to (e) of a likelihood ratio are taken up and answered.

**Why it matters here**
This is the counterpart to reference 1331 and the formal backbone under reference 1330. Where 1330 argues the Bayes factor passes a logicality test, this paper argues something stronger: that no other combining operation is even available. It is also the one place in the module where the legal standard of relevance is connected to the statistical measure by citation to the rule and the law-review literature, which is the connection an expert report actually needs.

**Failure modes**
- The uniqueness proof constrains the **form** of V given the premise that only relative size matters. It does not establish the premise, and a critic who denies that premise is untouched by the proof.
- The symmetry results cut against the authors as much as for them: c_bf fails two of the three symmetries on their own worked example, and the paper's defense is that those two are not adequacy constraints. That is an argument, not a theorem.
- The Darroch mineworker numbers are a constructed illustration with a uniform prior over the town, not data.
- Every result here is about the measure, not about the inputs. It says nothing about whether the two conditional probabilities can be assigned, which is reference 1331's entire objection.
- Law, Probability and Risk is a specialist journal and the argument is philosophical. A court may treat it as advocacy from the same school as reference 1330; three of the four authors overlap with 1330's author list.

**Mitigations**
- Lead with the Schum demonstration (0.1 to 0.526 against 0.9 to 0.989) rather than the proof. It takes two numbers and makes the case for the odds scale to a non-statistician in one sentence.
- Use the Darroch figures (0.02 against 0.995) as the standard teaching exhibit for the prosecutor's fallacy, labeled as a constructed example.
- State the uniqueness result with its premise attached: given that only the relative size of the two conditional probabilities may matter, division is the only operator that works.
- Report the symmetry results honestly, including the two that c_bf fails, and attach the adequacy-constraint argument. Hiding them is the fastest way to lose the point on cross.
- For the input problem the paper does not address, cite reference 1331 and reference 1342's two-expert table.
- Cite FRE 401 through the paper's own sources (Mueller and Kirkpatrick, Lempert, Kaye) rather than through the paper, so the legal authority stands on its own.

**What Part 8 kills in review.** The equation of likelihood ratio with Bayes factor (1332, and 1342 for the mechanics); the presentation of a likelihood ratio as a point value with no stated uncertainty (1331, with 1342's non-overlapping two-expert intervals as the demonstration); the claim that Bayesian evidence evaluation is settled practice in forensic science (1330, which concedes it is not, and 1331, which contests it); the use of a bare LR from a single simplified model (1329's Example 1, where decomposition turns 100 into 0.2); and the use of a likelihood ratio with non-exhaustive hypotheses (1329's Cluedo example, 2.5 against 1).

---

## Part 9. Cross-field statistics

**Provenance exception for this Part.** References 1335, 1336, 1337 and the two additions 1341 and 1343 were **read in full on 13 December 2026** and are written as complete entries at the `###` heading level. Reference 1334 is still abstract-level, and its entry says why.

**Citation stub:** ¹³³⁴ Spiegelhalter DJ, Best NG, Carlin BP, van der Linde A. Bayesian measures of model complexity and fit. *J R Stat Soc Series B*. 2002;64(4):583-639. doi:10.1111/1467-9868.00353 `[abstract-level; pagination from the publisher's bibliographic record, the paper itself running to 616 and the read discussion to 639]`

DIC. The effective number of parameters p_D defined as the difference between the posterior mean deviance and the deviance at the posterior means, with the posterior mean deviance proposed as the Bayesian measure of fit; adding p_D gives the deviance information criterion. The stated selling point is that every quantity needed is trivial to compute from MCMC output. The most-cited item in this module after 1312, and the model-comparison tool actually used across the applied Bayesian literature, as against the Bayes factor, which the 200-series treats as the default.

**Why this one is still abstract-level.** The article is paywalled, no index this skill can reach holds an open-access copy, and the only full texts located were scans posted on university course pages, whose redistribution status is unclear and which were not fetched. **Reference 1343 below was read in full in its place**: it states p_DIC and its variant in full, derives them, works them on three examples, and is by authors who are primary sources on the question in their own right. Cite 1334 by DOI for the definition and the priority, and take the mechanics and the failure modes from 1343.

### Understanding predictive information criteria for Bayesian models

**Citation stub:** ¹³⁴³ Gelman A, Hwang J, Vehtari A. Understanding predictive information criteria for Bayesian models. *Stat Comput*. 2014;24:997-1016. doi:10.1007/s11222-013-9416-2 `[read in full from the author preprint arXiv:1307.5928, whose own footnote reads "To appear in Statistics and Computing"; journal volume and pagination from the publisher's bibliographic record]`

**One-line claim:** AIC, DIC and WAIC are all bias corrections to the same within-sample log predictive density, they differ only in what they condition on, and all three fail in nameable ways, DIC specifically when the posterior is not well summarized by its mean.

**Core mechanics**
- **The target.** elppd, the expected log pointwise predictive density for a new dataset, Σᵢ E_f(log p_post(ỹᵢ)). It cannot be computed because f is unknown, so every criterion starts from lppd, the log pointwise predictive density of the observed data, Σᵢ log ∫ p(yᵢ | θ)p_post(θ)dθ, which is a biased overestimate, and subtracts a correction.
- **AIC.** ê_lpd_AIC = log p(y | θ̂_mle) − k; AIC = −2 log p(y | θ̂_mle) + 2k. Correct in the asymptotic-normal limit or for a normal linear model with known variance and uniform prior. Once there is an informative prior or a hierarchical structure, "we cannot simply add k."
- **DIC.** Two changes to AIC: the maximum likelihood estimate becomes the posterior mean θ̂_Bayes = E(θ|y), and k becomes a data-based correction. **p_DIC = 2[log p(y | θ̂_Bayes) − E_post(log p(y | θ))]**, computed from S draws as 2[log p(y | θ̂_Bayes) − (1/S)Σ log p(y | θˢ)]; **DIC = −2 log p(y | θ̂_Bayes) + 2p_DIC**. The alternative **p_DIC-alt = 2 var_post(log p(y | θ))** is always positive but less numerically stable; p_DIC is more stable but **can come out negative** when the posterior mean is far from the mode. For linear models with uniform priors both reduce to k.
- **WAIC.** Averages over the posterior instead of conditioning on a point estimate. p_WAIC1 = 2Σᵢ[log(E_post p(yᵢ|θ)) − E_post(log p(yᵢ|θ))]; **p_WAIC2 = Σᵢ var_post(log p(yᵢ|θ))**, recommended because its series expansion is closer to that of leave-one-out cross-validation. ê_lppd_WAIC = lppd − p_WAIC. WAIC works with singular models, where the Fisher information is not positive definite and the deviance does not converge to a χ², which is where AIC and DIC break.
- **The normal worked example, n observations, N(θ,1), flat prior.** p_DIC comes out to **exactly 1**, so DIC equals AIC here. The correct bias correction, E(lppd) − elppd, is **n/(n+1)**, which is 0.5 at n = 1 and tends to 1. E(p_WAIC2) = 1 − 1/(2n), which is exactly 0.5 at n = 1 and so is right where p_WAIC1's 0.31 is wrong. With an informative prior of precision m, **p_DIC = n/(m+n)**: 1 for a flat prior, tending to 0 as the prior dominates. For m = ∞, p_WAIC = 0, since the data carry no information.
- **The eight-schools example (Rubin 1981), Table 2.** Three models. No pooling: −2 lpd 54.6, p_DIC 8.0, DIC 70.6, p_WAIC2 4.0, WAIC 68.2. Complete pooling: −2 lpd 59.4, p_DIC 1.0, DIC 61.4, p_WAIC2 0.7, WAIC 61.2, LOO-CV 60.8 with p_loo 0.5. Hierarchical: −2 lpd 57.4, **p_DIC 2.8**, DIC 63.0, p_WAIC2 1.3, WAIC 61.8, LOO-CV 62.8 with p_loo 1.8. The no-pooling model fits best raw and loses after correction; complete pooling wins the prediction competition because τ = 0 fits these data; p_WAIC is roughly half p_DIC for two of the three models; and cross-validation is **impossible** for no pooling, because it would require predicting a held-out school from the other seven.
- **Why the authors still prefer the hierarchical model** despite it losing: they do not believe τ is truly zero, and would be uncomfortable saying the posterior probability is 0.5 that school C beat school A when school A's estimate is 28 (SE 15) and school C's is −3 (SE 16).
- **Interpretation of differences.** Asymptotics suggest the sampling variance of any estimate of average prediction error is of order 1, so "differences of less than 1 could typically be attributed to chance," though Plummer (1996) is cited for this not necessarily holding for non-nested models. A calibration example: moving from predicting 0.5 to correctly predicting 0.4 and 0.6 improves expected log predictive probability by 0.02 per respondent, so 20 at n = 1000 and only 2 at n = 10.
- **Selection-induced bias.** All these measures are asymptotically unbiased **for a given model**; used to select among many models the estimate for the selected model is biased, badly so when the model count grows with n or p ≫ ln(n). "This is one reason we view cross-validation and information criteria as an approach for understanding fitted models rather than for choosing among them."
- **BIC is a different animal.** −2 log p(y | θ̂) + k log n, motivated by approximating the marginal density p(y), not predictive fit. A model can have low AIC, DIC and WAIC and high BIC. The authors call the name misleading and do not consider it further.
- **The verdict, section 7.3, quoted:** "AIC does not work in settings with strong prior information, DIC gives nonsensical results when the posterior distribution is not well summarized by its mean, and WAIC relies on a data partition that would cause difficulties with structured models such as for spatial or network data." Preferred choice: cross-validation, with WAIC as the fast alternative.

**Why it matters here**
It supplies what reference 1334 was holding open: the definition of p_DIC, the arithmetic, a worked hierarchical example, and a named set of failure conditions, from a primary source. It is also the entry that makes the 200-series' default visible as a default, because it shows the applied Bayesian literature comparing models by predictive accuracy and never by Bayes factor, and says explicitly that BIC, the criterion closest to a Bayes factor in spirit, "has a different goal than the other measures."

**Failure modes**
- It is a review of other people's criteria, not the source of DIC. Priority and the original derivation belong to reference 1334, which was not read.
- The eight-schools numbers are from one dataset of eight group-level estimates. They illustrate that p_WAIC can be about half p_DIC; they do not establish a general ratio.
- The "differences of less than 1 are chance" rule is given with its own caveat for non-nested models, and is routinely quoted without it.
- Negative p_DIC is reported as possible, but no diagnostic threshold is offered for when a posterior is "not well summarized by its mean."
- The authors state a preference for continuous model expansion over discrete model choice, which is a modeling philosophy. Readers who want a selection rule will not find one here, by design.
- The text read was the author preprint. The published version may differ in wording and in pagination; no page number from it may be quoted.

**Mitigations**
- Quote p_DIC and DIC from the formulas here, cite 1334 for priority, and say which you did. The two citations together are stronger than either alone.
- Where a DIC is reported in a paper under review, ask whether the posterior is unimodal and whether the posterior mean is near the mode, and ask for p_DIC alongside DIC. A negative or implausible p_DIC is the tell.
- For hierarchical, mixture or otherwise singular models, prefer WAIC with p_WAIC2 or leave-one-out cross-validation, and say why: the deviance does not converge to a χ² and plug-in estimates are not representative of the posterior.
- Never compare DIC values across models fitted to different data partitions or with different definitions of a data point. The paper's own section 2.5 shows the definition of a replication is a modeling choice.
- When a difference in information criteria is offered as decisive, apply the order-of-1 caution **with** the Plummer caveat, and ask for the pointwise variability of the difference rather than the difference alone.
- Where several models were screened, note the selection-induced bias and treat the reported criterion for the winner as optimistic.

### Abandon statistical significance

**Citation stub:** ¹³³⁵ McShane BB, Gal D, Gelman A, Robert C, Tackett JL. Abandon statistical significance. *Am Stat*. 2019;73(sup1):235-245. doi:10.1080/00031305.2018.1527253 `[read in full, open access]`

**One-line claim:** The problems with null hypothesis significance testing are resolved neither by moving the threshold, nor by confidence intervals, nor by Bayes factors, and the proposal is to demote the P value to one piece of evidence among several, never thresholded.

**Core mechanics**
- **What it refuses.** The 0.005 proposal of Benjamin and 71 coauthors is engaged on its own terms: 0.005 is said to correspond to Bayes factors "between approximately 14 and 26." The paper's objection is not the number. It is that **thresholding at all** is the error, and that it "seldom makes sense to calibrate evidence as a function of p-values or other purely statistical measures," Bayes factors included. Appendix A gives seven numbered objections to uniformly most powerful Bayesian tests specifically.
- **The null is not just zero effect.** The sharp point null asserts zero effect **and zero systematic error**, and in the biomedical and social sciences the second half is never plausible. Rosnow and Rosenthal (1989) are quoted that the null has "no ontological basis," and Greenland (2017) on what a small or large P value actually signals.
- **The replication-order incoherence argument.** If a threshold decides what counts, then the order in which two studies arrive changes the conclusion drawn from the same pair of results. Gelman and Stern (2006) on the difference between significant and non-significant not itself being significant is the companion point.
- **Evidence that practitioners cannot do it.** Gigerenzer's (2004) survey, reproduced: given t = 2.7, df = 18, p = 0.01 and six false statements about what that means, **none of 45 students**, **4 of 39** non-teaching professors and lecturers, and **6 of 30** statistics-teaching professors and lecturers marked all six false. Group averages of false statements endorsed: **3.5, 4.0 and 4.1**. The teachers did worst.
- **The alternative.** Treat the P value continuously and subordinate it to currently subordinate factors: prior evidence, plausibility of mechanism, study design, data quality, and real-world costs and benefits. The authors state they are willing to publish a result with **p = 0.2** and to publish one with **p = 0.001** without implying support for any favored alternative. Appendix B works the sodium and blood pressure case.
- **The phrase to remember**, Gelman (2016): thresholding is "statistical alchemy," the "uncertainty laundering" by which uncertain evidence becomes a certain claim.

**Why it matters here**
The closest thing in this skill to a Bayesian argument against the Bayes factor as the default instrument, and the author list is why it carries: Robert, of the objective-Bayes school represented at references 1300 to 1305, and Gelman. When someone proposes replacing P < 0.05 with a Bayes factor threshold, this is the paper that says the replacement reproduces the defect.

**Failure modes**
- It is a position paper. The Gigerenzer survey is borrowed evidence, from small samples (45, 39 and 30) at one institution, and nothing here is new data.
- "Willing to publish p = 0.2" is a statement about the authors' editorial judgment, not a rule. Quoted without its context it reads as licensing anything.
- The paper declines to say what should replace the threshold in settings that genuinely require a binary decision, and regulatory review is such a setting.
- The seven objections to UMPBTs are confined to that construction and do not generalize to Bayes factors as such, although the paper's rhetoric invites the reader to generalize them.
- The Bayes factor range "approximately 14 and 26" for p = 0.005 is quoted from the 72-author paper, not derived here.

**Mitigations**
- Cite it for the specific proposition it establishes by argument: thresholding is the defect, so substituting a Bayes factor threshold for a P value threshold does not fix it. Do not cite it as evidence that Bayes factors are wrong.
- When quoting "we are willing to publish p = 0.2," quote the second half too: and to publish p = 0.001 without implying a favored alternative. The pair is the position; either half alone misrepresents it.
- Use the Gigerenzer numbers with their sample sizes attached (0 of 45, 4 of 39, 6 of 30) and note that they are a 2004 survey, not a current audit.
- For a setting that requires a binary decision, pair this with reference 1337's section 5, which lists the four instances in which the special issue's own authors allowed a threshold, and with the FDA entry at section C.1 of `adaptive-bayesian-trials.md`.
- For the sharp-null objection, pair with reference 1341, which gives twenty-five numbered misinterpretations and the general definition of a P value as a test of the entire model, including the assumptions this paper calls systematic error.

### The ASA's statement on p-values: context, process, and purpose

**Citation stub:** ¹³³⁶ Wasserstein RL, Lazar NA. The ASA's statement on p-values: context, process, and purpose. *Am Stat*. 2016;70(2):129-133. doi:10.1080/00031305.2016.1154108 `[read in full, open access; byline and pagination confirmed, superseding the earlier "Ron Wasserstein" index artifact]`

**One-line claim:** The American Statistical Association's own six principles on P values, with the drafting history attached, and the only institutional rather than individual authority this skill holds on what a P value means.

**Core mechanics**
- **The six principles**, which are the citable core: P values can indicate how incompatible the data are with a specified statistical model; P values do not measure the probability that the studied hypothesis is true, or the probability that the data were produced by random chance alone; scientific conclusions and business or policy decisions should not be based only on whether a P value passes a specific threshold; proper inference requires full reporting and transparency; a P value, or statistical significance, does not measure the size of an effect or the importance of a result; and by itself, a P value does not provide a good measure of evidence regarding a model or hypothesis. Overarching: **"No single index should substitute for scientific reasoning."**
- **The provenance, stated candidly.** George Cobb's February 2014 forum exchange is quoted as the trigger. More than two dozen experts were invited; **20 met at the ASA office in Alexandria in October 2015** for a two-day meeting facilitated by Regina Nuzzo; the Executive Committee approved the statement on **29 January 2016**. The authors record that points of agreement were easy to find and points of intense disagreement equally easy. The ASA had previously issued only **two** policy statements, on value-added models and on risk-limiting post-election audits, which is the measure of how unusual this was.
- **What prompted it.** The Siegfried (2010, 2014) and Phys.org quotes on science's reliance on a misunderstood index, and the P value ban imposed by *Basic and Applied Social Psychology* (Trafimow and Marks 2015).
- **What it deliberately leaves out.** Alternative hypotheses, error types and power, omitted to keep the statement simple. The authors say the statement itself adds nothing new to the existing literature.
- **The 21 online supplements**, listed in the paper, are discussants' own commentaries rather than ASA positions. Among them: **Senn, Stephen, "Are P-Values the Problem?"** The acknowledgment list runs to 31 names.

**Why it matters here**
This is the citation to use when a tribunal, an editor or a reviewer wants an institution rather than a person on what a P value is. Its force comes from the ASA's name and from the fact that the association had issued only two policy statements before it. Its six principles are short enough to quote in full in a report, which nothing else in this module is.

**Failure modes**
- The statement is a consensus document and reads like one. It names what a P value is not, far more than what to do instead, and it deliberately omits power, error types and alternative hypotheses.
- The drafting record says points of intense disagreement were as easy to find as points of agreement. A consensus statement reached that way does not settle the disputed questions, and should not be cited as if it did.
- The 21 online supplements are **not** ASA positions. Citing Senn's or anyone else's supplement as "the ASA says" is a misattribution that will be caught.
- The authors' own claim that the statement adds nothing new to the literature undercuts citing it for any novel proposition.
- It is 2016. Reference 1337 is the 2019 follow-on and goes further, and the two are routinely conflated.

**Mitigations**
- Quote the six principles verbatim and in full, with "no single index should substitute for scientific reasoning" as the frame. They are short, they are the ASA's, and they are what the citation is for.
- Attach the provenance when the weight of the statement is challenged: more than two dozen invited, 20 meeting over two days, Executive Committee approval on 29 January 2016, only the ASA's third policy statement.
- Never cite an online supplement as an ASA position. Cite the supplement's author by name, and for Senn's argument in particular prefer reference 1341, which is peer-reviewed and which he co-authored.
- Cite 1337 alongside this, never instead of it, and keep the distinction: an association position statement against an editorial introducing a special issue.
- Where the omitted material matters, which in trial design it usually does, go to `references/foundations.md` for power and error rates rather than stretching this statement to cover them.

### Moving to a world beyond "p < 0.05"

**Citation stub:** ¹³³⁷ Wasserstein RL, Schirm AL, Lazar NA. Moving to a world beyond "p < 0.05". *Am Stat*. 2019;73(sup1):1-19. doi:10.1080/00031305.2019.1583913 `[read in full, open access; pagination confirmed]`

**One-line claim:** The 2019 editorial introducing a 43-paper special issue, which goes past the 2016 statement to say "don't say 'statistically significant' and don't use it," and which packages the alternative as ATOM: accept uncertainty, be thoughtful, open, and modest.

**Core mechanics**
- **The five "don'ts," and the escalation.** The 2016 statement stopped short of recommending that declarations of statistical significance be abandoned. This one does not. It is explicit that "significantly different," "p < 0.05" and "nonsignificant" should go too.
- **The scale of the 2016 statement's reception**, reported here: viewed **over 294,000 times** and cited **over 1,700 times**, about **11 citations per week**.
- **ATOM.** Accept uncertainty. Be **T**houghtful, **O**pen, **M**odest. Extended in section 4 to ATOMIC, with institutional change the "IC."
- **The tools assembled in the issue.** s-values, **s = −log₂(p)**, read as the number of consecutive heads carrying the same information against fairness: p = 0.03 gives 5 bits, p = 0.25 gives 2 (Greenland). Second-generation P values, built on a composite null specified before seeing the data (Blume and colleagues). AnCred (Matthews). False positive risk, with a prior of 0.5 giving a minimum false positive risk of **20 to 30 percent** at p near 0.05 (Colquhoun). The Bayes factor bound **1/(e p ln p)** (Benjamin and Berger). Goodman's "confidence index," illustrated by RR = 2.4 with p = 0.03 read as "80% chance that this drug raises the risk, and a 60% chance that the risk is at least doubled." Ziliak's ten G-values from the Guinness Archives and W. S. Gosset. "Compatibility intervals" in place of confidence intervals (Greenland 2019; Amrhein, Trafimow and Greenland 2019).
- **Greenland's five do's, reproduced in section 7.2**, which are the most directly actionable list in the issue: replace significance language with the P value as an **equality** not an inequality; present P values for more than one possibility, pairing a null P value with one for a plausible alternative; show confidence intervals but supplement them with P values for the hypotheses in contention; compare groups and studies by testing the **difference** directly, never by comparing two P values or two intervals; and supplement a focal P value with its s-value.
- **The four admitted exceptions.** Asked whether a threshold is ever acceptable, the issue's authors named: automated industrial quality control where the cost of an erroneous decision can be weighed; model fitting and variable selection as automated tools; very low thresholds in physics, genomics and imaging as a filter across massive numbers of tests; and confirmatory settings where design and analysis plan are fixed before data collection and adhered to (Tong). Wellek is quoted that binary decision making "is indispensable in medicine and related fields."
- **Regulators get a longer clock.** FDA's Phase III review procedures compare P values to thresholds; the editorial raises the worry of "how to avoid turning every drug decision into a court battle," suggests the ASA convene a panel internal and external to FDA, and points to Ruberg and colleagues (2019) on Bayesian borrowing from other trials as priors for Phase 3.
- **Why it has been so hard**, Goodman quoted: "The basic explanation is neither philosophical nor scientific, but sociologic; everyone uses them… It doesn't matter if the p-value doesn't mean what people think it means; it becomes valuable because of what it buys." Hubbard's citation-count study of twenty-five critical articles and books found that none of it stemmed NHST usage. Greenland, in personal communication dated 25 January 2019, warns against "pushing alternatives as magic cures, especially alternatives that have been subject to little or no comparative evaluation in either classrooms or practice."
- **The split on tactics.** Matthews and Benjamin and Berger propose transitional tools and say so explicitly, calling their recommendations "initial, temporary steps." Amrhein, Trafimow and Greenland, Hurlbert, Levine and Utts, and McShane and colleagues (reference 1335) want the practice abandoned now. None of them proposes banning P values.

**Why it matters here**
It is the inventory. Anyone arguing about what to do instead of a threshold is choosing from this issue's menu, and this editorial is the menu with the editors' own weighting attached. Greenland's five do's are reusable verbatim as a reporting standard. The four admitted exceptions are the single most useful passage in the module for defending a threshold where a threshold is genuinely required, because they come from the authors who wanted it gone.

**Failure modes**
- An editorial introducing a special issue is not an association position statement. The distinction will be put to you, and conflating it with reference 1336 is the most common error made with this pair.
- The tools it surveys are surveyed, not evaluated. The editorial states no criterion for choosing among s-values, second-generation P values, AnCred, false positive risk and the rest, and Greenland's own warning about alternatives with "little or no comparative evaluation" appears in the same document.
- The numbers attached to individual tools belong to their own papers: the 20 to 30 percent false positive risk is Colquhoun's **at a prior of 0.5**, the 1/(e p ln p) bound is Benjamin and Berger's, Goodman's 80 percent and 60 percent come from his own worked example. None is derived here.
- The editorial is at war with itself on tactics, by design: its own contributors disagree about whether to use transitional tools or abandon the practice outright. There is no single recommendation to cite.
- The FDA passage is a suggestion that a panel be convened. It is not guidance and does not change any review procedure.

**Mitigations**
- Cite alongside 1336, never instead of it, and state in the sentence which is which.
- Use Greenland's five do's as the operational standard, since they are specific and executable, and cite them to Greenland's paper in the issue rather than to the editorial.
- Carry every borrowed number with its owner and its condition attached. "Colquhoun's minimum false positive risk of 20 to 30 percent at p near 0.05, assuming a prior probability of 0.5" is citable; the bare percentage is not.
- When defending a pre-specified threshold in a confirmatory trial, quote the fourth admitted exception and Wellek's sentence, and note that these come from the issue arguing for abandonment. That is the strongest form of the point.
- For the FDA position itself, go to section C.1 of `references/adaptive-bayesian-trials.md`, which holds the January 2026 draft guidance read in full, rather than citing this editorial's suggestion as if it were FDA's view.

### Statistical tests, P values, confidence intervals, and power: a guide to misinterpretations

**Citation stub:** ¹³⁴¹ Greenland S, Senn SJ, Rothman KJ, Carlin JB, Poole C, Goodman SN, Altman DG. Statistical tests, P values, confidence intervals, and power: a guide to misinterpretations. *Eur J Epidemiol*. 2016;31(4):337-350. doi:10.1007/s10654-016-0149-3. PMID 27209009, PMC4877414 `[read in full from PubMed Central]`

**This entry closes a gap this skill carried for two revisions.** Senn was previously present only as a name inside reference 43. He is the second author here, and this is a primary source.

**One-line claim:** Twenty-five numbered misinterpretations of P values, confidence intervals and power, each with an emphatic "No!" and a correction, built on a generalized definition under which the P value tests the **entire model**, not just the hypothesis it is named for.

**Core mechanics**
- **The general definition.** The P value is "a statistical summary of the compatibility between the observed data and what we would predict or expect to see if we knew the entire statistical model… were correct." It is the probability the test statistic would have been at least as large as observed **if every model assumption were correct, including the test hypothesis**. Those assumptions include not only sampling and randomization but "assumptions about the conduct of the analysis, for example that intermediate analysis results were not used to determine which analyses would be presented." A small P value does not tell you which assumption failed.
- **Misinterpretations 1 to 14, single P values.** Among them: that P is the probability the test hypothesis is true (**No!** P assumes it is true); that P is the probability chance alone produced the association (**No!** P is computed assuming chance was operating alone, so the claim is "completely backwards"); that a large P favors the test hypothesis (**No!** any P less than 1 means some other hypothesis is more compatible); that P > 0.05 means no effect was observed; that significance indicates importance; that P = 0.05 and P ≤ 0.05 mean the same thing, answered with the height analogy (reported height = 2 m includes few people; height ≤ 2 m includes most children); that reporting inequalities is proper practice (**No!**, justifiable only below about 0.001); and that two-sided P values should always be used.
- **Misinterpretations 15 to 18, comparisons.** Five studies each with **P = 0.10**, none significant at 0.05, combine by the Fisher formula to an overall **P = 0.01**. Two trials identical but for standard errors of 2 and 1, both observing a difference of exactly 3, give **P = 0.13 and P = 0.003** while the test of no difference across studies gives **P = 1**: perfect agreement, opposite verdicts. Conversely a mean difference of 3.00 with SE 1.00 and one of 12.00 with SE 4.00 both give **P = 0.003** while the test of their difference gives **P = 0.03**: identical P values, clearly different associations. And the replication probability: observe P = 0.03 and the chance the next study shows P ≤ 0.03 is **3 percent**, so "the chance the new study will show a P value as small or smaller… is exactly the observed P value."
- **Misinterpretations 19 to 23, confidence intervals.** That a specific 95 percent interval has a 95 percent chance of containing the truth (the frequency is 100 percent or 0 percent). That overlapping intervals mean no significant difference: (1.04, 4.96) and (4.16, 19.84) overlap substantially and the test of their difference gives **P = 0.03**. That a future estimate falls inside the present interval 95 percent of the time: for two independent unbiased normal estimates with equal standard errors the chance is **83 percent**. That an interval excluding the null is the more precise: limits of 5 and 40 exclude the null and are 30 units wide, while −5 to 10 includes it and is half as wide.
- **Misinterpretations 24 and 25, power.** Accepting the null with 90 percent power does not make the error chance 10 percent; it is 100 percent or 0 percent for that study. And the replication arithmetic: two studies each with actual power 0.80 both reach P ≤ 0.05 at best **0.80 × 0.80 = 64 percent** of the time, and the chance that one does and the other does not, and so will be misread as conflicting, is **2 × 0.80 × 0.20 = 32 percent, about one in three**. The authors conclude that "one could anticipate a 'replication crisis' even if there were no publication or reporting bias."
- **The honest concession about P values and evidence.** The claim that P values overstate evidence against the test hypothesis is marked **controversial**, not false: it rests on comparison with likelihood ratios and Bayes factors, "many other statisticians do not accept these quantities as gold standards," and from a frequentist perspective P values do not overstate evidence and may measure one aspect of it, with 1 − P measuring evidence against the model.
- **On Bayesian methods**, in the conclusions: any statement of probability or certainty about a hypothesis "cannot be derived from statistical methods alone," and Bayesian statistics "offers methods that attempt to incorporate the needed information directly into the statistical model; they have not, however, achieved the popularity of P values and confidence intervals, in part because of philosophical objections and in part because no conventions have become established for their use."
- **The founders, quoted.** Neyman and Pearson: "it is doubtful whether the knowledge that [a P value] was really 0.03 (or 0.06), rather than 0.05… would in fact ever modify our judgment," and "The tests themselves give no final verdict, but as tools help the worker who is using them to form his final decision." Fisher: "No scientific worker has a fixed level of significance at which from year to year, and in all circumstances, he rejects hypotheses." Hill in 1965: "far too often we deduce 'no difference' from 'no significant difference.'" And *Matrixx Initiatives, Inc. v. Siracusano*, decided 22 March 2011, in which the US Supreme Court affirmed unanimously that statistical significance is neither necessary nor sufficient for scientific or practical significance.

**Why it matters here**
Three things at once. It is the primary Senn source this skill lacked. It is a numbered checklist that can be run against a manuscript or an opposing report item by item, which nothing else here is. And it is the most quotable authority in the module for an American court, because of *Matrixx*, which a US tribunal will recognize where it will not recognize *R v T*.

**Failure modes**
- Every worked figure is a constructed illustration, not data: the five studies at P = 0.10, the two trials with standard errors 2 and 1, the overlapping intervals. They demonstrate that the inference fails; they are not findings about any real literature.
- The authors mark the "P values overstate the evidence" claim as disputed and decline to resolve it. This paper cannot be cited for the proposition that P values do, or do not, overstate evidence.
- Its view of Bayesian methods is cool: useful, unpopular, and lacking established conventions. Cited selectively it can be made to look pro-Bayesian when it is not.
- The 64 percent and 32 percent replication figures assume both studies have actual power 0.80 and the alternative is correct. Real power is usually lower, as the paper itself says, which moves both numbers.
- The 25 items overlap, and the conclusions themselves cross-reference them in two groups. Quoting a single numbered item without its explanation invites the reply that it was taken out of a sequence.
- *Matrixx* is a securities-fraud materiality decision. It affirms the statistical proposition; it is not authority on admissibility or on causation standards.

**Mitigations**
- Use the numbered list as an audit instrument: name the item number, quote the bolded misinterpretation, quote the correction. The structure is the value, and it is reproducible by anyone checking you.
- Carry each number with the construction that produced it. "Five studies each at P = 0.10 combine by Fisher's formula to P = 0.01" is safe; "studies at P = 0.10 combine to P = 0.01" is not.
- For the evidence question, pair with reference 1335, which argues the thresholding is the defect, and with reference 1337's survey of the Bayes factor bounds. This paper deliberately leaves the question open and should be cited that way.
- For *Matrixx*, cite the case, not the paper, and confine the proposition to what the Court affirmed: statistical significance is neither necessary nor sufficient for determining scientific or practical significance.
- Where the replication arithmetic is used, state the power assumed and give the figure for the realistic power as well.
- For the Bayesian counterpart to the misinterpretation list, read references 1325 to 1328 in Part 7, by the same first author, which do for Bayesian interpretation what this does for frequentist.

**What Part 9 kills in review.** The claim that a Bayes factor threshold cures what a P value threshold caused (1335, and 1337's own split on tactics); the use of DIC on a model whose posterior is not well summarized by its mean, and the comparison of information criteria across different definitions of a data point (1343, with 1334 for priority); the citation of an ASA online supplement as an ASA position (1336); the conflation of the 2016 statement with the 2019 editorial (1336 and 1337 together); the reading of overlapping confidence intervals as agreement and of two P values on opposite sides of 0.05 as conflict (1341, items 16 and 21); and the claim that a replication crisis requires publication bias to explain it (1341's 64 percent and 32 percent).


## Part 10. The within-psychology counterweight

Included for completeness: a sustained critical exchange about the Bayes factor conducted **inside** psychological methods but by a different research group (Groningen) from the one that supplied the 200-series.

**Citation stub:** ¹³³⁸ Tendeiro JN, Kiers HAL. A review of issues about null hypothesis Bayesian testing. *Psychological Methods*. 2019. doi:10.1037/met0000221 `[abstract-level]`

Eleven stated limitations or sources of misinterpretation in null hypothesis Bayesian testing, with reproducible examples. The conclusion is that **posterior model probabilities should be emphasized over Bayes factors**, because only the former answer the question most researchers are actually asking.

**Citation stub:** ¹³³⁹ van Ravenzwaaij D, Wagenmakers EJ. Advantages masquerading as "issues" in Bayesian hypothesis testing: a commentary on Tendeiro and Kiers (2019). *Psychological Methods*. 2022. doi:10.1037/met0000415 `[abstract-level]`

The reply, holding that several of the eleven issues are better read as advantages, and contesting the recommendation that the full posterior gives "a more complete picture" than a Bayes factor test.

**Citation stub:** ¹³⁴⁰ Tendeiro JN, Kiers HAL, Hoekstra R, Wong TK, Morey RD. Diagnosing the misuse of the Bayes factor in applied research. *Advances in Methods and Practices in Psychological Science*. 2024. doi:10.1177/25152459231213371 `[abstract-level]`

The empirical follow-up: a literature study of 167 articles finding that Bayes factor use shows misconceptions much as P value use does. Three recorded misuses worth carrying into any review: conflating **evidence** (how data should update belief) with **belief** (how likely a hypothesis is after the data); assuming Bayesian analysis is less dependent on model assumptions, which the authors call "obviously misguided"; and using Bayes factors to test **model fit**, which they do not do, since a Bayes factor quantifies relative predictive ability and a model can out-predict a competitor while fitting the data poorly. One quantified finding: 3.6% of articles treated a Bayes factor near 1 as evidence of absence, rising to 3.3% (14 of 429) when restricted to reported Bayes factors between 1/3 and 3, a conditional rate the authors themselves say does not match their intuition and cannot yet be interpreted. **Note the author list: Morey, of the 200-series group, is a co-author. This is not an outside attack.**

---

## How to use this module against the 200-series

1. **Before presenting a Bayes factor as the natural instrument**, check Part 9. Reference 1335 is the Bayesian objection to exactly that, read in full; reference 1343 is the full reading of what the applied literature actually reaches for, with 1334 for priority.
2. **Before defending a prior**, read reference 1325. Expressing the prior as a count of equivalent observations is a better answer under cross-examination than naming a distribution.
3. **Before claiming the critique of P values is confined to psychology**, cite 1312 (sociology), 1316 (political science) and 1323 (wildlife biology): three fields, three independent statements, one conclusion.
4. **Before claiming the critique is settled**, cite 1308 (P values defended in ecology), 1306 (severity against Bayes factors) and 1313 (a Bayesian objecting to the BIC remedy).
5. **In any legal or forensic setting**, read 1342 before using "likelihood ratio" and "Bayes factor" as synonyms (1332 is the paywalled companion and stays abstract-level), 1331 before reporting either without an uncertainty statement, and 1329 before offering a single-number likelihood ratio at all.
6. **Know which tier an entry is in before you quote it.** The ten Tier 1 entries listed in the header were read in full and may supply a number. The other thirty-four are abstract-level locators: find the paper, read it, then quote it.
