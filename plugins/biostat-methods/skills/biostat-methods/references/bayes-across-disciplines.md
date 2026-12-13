# Bayesian methods outside psychological methods

**What this module is for.** The 200-series corpus came overwhelmingly from one research group working in psychological methods. This module is the deliberate counterweight: Bayesian and anti-Bayesian primary sources from the objective-Bayes school, the frequentist error-statistical reply, sociology, political science, economics, ecology and wildlife biology, epidemiology, and law and forensic science. Use it whenever someone asserts, or you are tempted to assert, that the Bayes factor is *the* instrument for hypothesis testing, or that the only serious Bayesian literature is the Amsterdam one.

**Numbering.** This module owns the **300-series**, references 300-340 in `references/citations-ama.md`. It is the fourth numbering namespace in this skill. See operating rule 9.

**Provenance, stated once for the whole module.** Every entry here was written from the published abstract plus, where the index served one, excerpts of the open-access full text. **None was written from a full reading.** Every entry therefore carries `[abstract-level]` and under operating rule 2 is compact by design. Author list, title, journal, year and DOI were confirmed against an academic index (Consensus, which draws on Semantic Scholar, OpenAlex and PubMed) or against PubMed directly. Volume, issue and page ranges were **not** independently confirmed except where an entry says so, because the Crossref API is not reachable from this environment; the DOI is the authoritative identifier for every item in this module. Do not quote a page number from these entries. Nothing here may be used as a source for a number; use these entries to locate and then read the paper.

---

## Part 1. The objective-Bayes school

The 200-series presents the prior as something elicited or chosen by default convention. This school holds that priors can be *derived* from the model and the question, by formal rule, and that this is what makes Bayesian analysis a public rather than a private procedure. The distinction matters directly in expert-witness work, where "I chose a prior" and "the prior follows from the model" are not the same answer on cross-examination.

**Citation stub:** ³⁰⁰ Berger JO. The case for objective Bayesian analysis. *Bayesian Analysis*. 2006. doi:10.1214/06-ba115 `[abstract-level]`

The programmatic statement. Objective Bayesian analysis is defended as the version of Bayesianism fit for scientific communication, precisely because its priors are not the analyst's personal degrees of belief.

**Citation stub:** ³⁰¹ Berger JO, Bernardo JM, Sun D. The formal definition of reference priors. *Annals of Statistics*. 2009. doi:10.1214/07-aos587 `[abstract-level]`

The technical core: reference priors given a general formal definition rather than case-by-case construction. This is the paper to cite when asked what a non-informative prior *is*, as opposed to what people call one.

**Citation stub:** ³⁰² Bernardo JM. Reference analysis. In: *Handbook of Statistics*, vol 25. 2005. doi:10.1016/s0169-7161(05)25002-2 `[abstract-level]`

The handbook treatment of reference analysis. Useful as the textbook-level entry point before the 2009 paper.

**Citation stub:** ³⁰³ Consonni G, Fouskakis D, Liseo B, Ntzoufras I. Prior distributions for objective Bayesian analysis. *Bayesian Analysis*. 2018. doi:10.1214/18-ba1103 `[abstract-level]`

A review of the whole objective-prior literature. The natural survey to read before arguing about any particular default prior.

**Citation stub:** ³⁰⁴ Kass RE, Wasserman L. The selection of prior distributions by formal rules. *J Am Stat Assoc*. 1996. doi:10.1080/01621459.1996.10477003 `[abstract-level]`

The critical survey of formal prior-selection rules, by the author of the Bayes factor review already cited in this skill. Read it as the honest accounting of what formal rules do and do not deliver.

**Citation stub:** ³⁰⁵ Gelman A, Simpson D, Betancourt M. The prior can often only be understood in the context of the likelihood. *Entropy*. 2017. doi:10.3390/e19100555 `[abstract-level]`

The position that undercuts both the subjective and the objective framing: a prior has no meaning in isolation from the model it sits in, so "weakly informative" is a property of a prior-likelihood pair, not of a prior. The single most useful entry in Part 1 for answering "where did your prior come from?"

**What Part 1 kills in review.** The claim that a Bayesian analysis is unavoidably subjective, and the converse claim that a "non-informative" prior is assumption-free. Also the habit of reporting a prior without reporting the likelihood it was chosen against.

---

## Part 2. The frequentist and error-statistical reply

The 200-series treats the frequentist position largely through its failures. These are the replies, from people who do not accept that the Bayes factor settles the matter.

**Citation stub:** ³⁰⁶ Mayo DG. Error statistics, Bayes-factor tests and the fallacy of non-exhaustive alternatives. OSF Preprints. 2024. doi:10.31219/osf.io/tmgqd **Preprint, not peer reviewed.** `[abstract-level]`

The severe-testing case against Bayes-factor tests, aimed directly at reference 307. Two charges: a Bayes factor is insensitive to biasing selection effects, so it does not escape the consequences of an inflated error rate merely by not conditioning on one; and H and its stated competitor need not exhaust the space, so data can be far more probable under H than under a chosen non-exhaustive H′ while H remains poorly warranted. The recommendation is to *supplement*, not replace: report how severely H passed, in the error-statistical sense, alongside the Bayes factor. **This is the primary source for the frequentist reply that the 200-series lacked.** It is a preprint; check for a peer-reviewed version before citing in a report.

**Citation stub:** ³⁰⁷ van Dongen NNN, Sprenger J, Wagenmakers EJ. A Bayesian perspective on severity: risky predictions and specific hypotheses. *Psychon Bull Rev*. 2022. doi:10.3758/s13423-022-02069-1 `[abstract-level]`

The paper reference 306 answers, and the other half of a live exchange. It concedes that severity matters, denies that severity is more naturally frequentist, and argues that severity enters Bayesian inference through the expected evidential value of specific, risky predictions. Read 306 and 307 together or neither; a one-sided citation of either misrepresents the state of the argument.

**Citation stub:** ³⁰⁸ Murtaugh PA. In defense of P values. *Ecology*. 2014. doi:10.1890/13-0590.1 `[abstract-level]`

A defense of the P value from inside ecology, arguing that most standing criticisms stem from misinterpretation rather than from a defect in the statistic, and that P values, confidence intervals and ΔAIC rest on the same information. The choice among them is held to be stylistic. The most-cited single counterweight to the reform literature in this skill.

**Citation stub:** ³⁰⁹ Schnuerch M, Heck DW, Erdfelder E. Waldian t tests: sequential Bayesian t tests with controlled error probabilities. *Psychological Methods*. 2024. doi:10.1037/met0000492 `[abstract-level]`

The constructive synthesis. A sequential probability ratio test built on Wald's 1947 criteria that keeps the Bayesian t test's assumed effect-size distribution while bounding expected frequentist type I and type II error rates. Cite when asked to justify optional stopping to a regulator or a frequentist statistician.

**Citation stub:** ³¹⁰ De Santis F, Gubbiotti S, Mariani F. Operating characteristics of Bayes factors. *J R Stat Soc Ser A*. 2026. doi:10.1093/jrsssa/qnag044 `[abstract-level]`

Formal relations between Bayes factor tests and optimal frequentist tests for a normal mean, one-sided and two-sided, with explicit formulas converting the frequentist test's type I error and power into the Bayes factor test's. The technical bridge between the two reporting languages.

**Citation stub:** ³¹¹ Stern HS. A test by any other name: P values, Bayes factors, and statistical inference. *Multivariate Behavioral Research*. 2016. doi:10.1080/00273171.2015.1099032 `[abstract-level]`

The ecumenical position: the real fault is the binary decision, not the choice of statistic.

**What Part 2 kills in review.** "Bayes factors are immune to optional stopping, therefore the stopping rule does not matter": reference 306 is the counter, and 309 and 310 are the constructive answer. Also the assertion that no serious statistician defends the P value, which reference 308 refutes by existing.

---

## Part 3. Sociology

**Citation stub:** ³¹² Raftery AE. Bayesian model selection in social research. *Sociological Methodology*. 1995. doi:10.2307/271063 `[abstract-level]`

The single most-cited item in this module by a wide margin. The argument is independent of psychology and reaches the same destination: P values and the tests built on them give unsatisfactory results, **especially in large samples**; standard variable-selection procedures in regression mislead badly when candidate predictors are many; and selecting one model ignores model uncertainty and so understates uncertainty about the quantity of interest. The Bayesian remedy is implemented through the BIC approximation, computable from standard software output, and it permits comparison of non-nested models and **quantification of the evidence for a null hypothesis of interest**. Cite this, not a psychology paper, when the audience is sceptical that the critique is discipline-specific.

**Citation stub:** ³¹³ Gelman A, Rubin DB. Avoiding model selection in Bayesian social research. *Sociological Methodology*. 1995. doi:10.2307/271064 `[abstract-level]`

The commentary that disagrees. It grants that frequentist methods fail here and that BIC points in a better direction, then objects that Raftery promises the impossible: selection of a model adequate for unspecified purposes, and that using the same tool for averaging as for selection forgoes the range of Bayesian procedures available.

**Citation stub:** ³¹⁴ Raftery AE. Rejoinder: model selection is unavoidable in social research. *Sociological Methodology*. 1995. doi:10.2307/271066 `[abstract-level]`

The reply. Records the points of agreement (classical methods fail; model averaging beats a single model) and the live disagreements: whether model selection is essential or "relatively unimportant" to building a realistic model, what it means for a model not to fit, and the correction that BIC is **not** based on a uniform improper prior.

**Citation stub:** ³¹⁵ Lynch SM, Bartlett BJ. Bayesian statistics in sociology: past, present, and future. *Annual Review of Sociology*. 2019. doi:10.1146/annurev-soc-073018-022457 `[abstract-level]`

The field review. Notes that direct Bayesian work is still rare in top sociology journals while many sociologists use Bayesian logic unknowingly, through the computation inside popular software.

**Why Part 3 earns its place.** References 312-314 are a complete, named, three-way methodological exchange in a non-psychology field, with the pro-Bayes-factor position (312), a Bayesian objection to it (313), and a reply (314). The 200-series contains nothing of comparable structure. When a report needs to show that a statistical dispute is a real dispute among competent people rather than a settled matter, cite this exchange.

---

## Part 4. Political science

**Citation stub:** ³¹⁶ Gill J. The insignificance of null hypothesis significance testing. *Political Research Quarterly*. 1999. doi:10.1177/106591299905200309 `[abstract-level]`

The political-science analogue of reference 312, and the paper most political methodologists cite for the critique. Reviews the history of the NHST paradigm in the social sciences, separates the logical inconsistencies from the interpretive problems, and illustrates alternatives on published empirical political science.

**Citation stub:** ³¹⁷ Gill J. Bayesian methods in political science: introduction to the virtual issue. *Political Analysis*. 2012. doi:10.1017/s1047198700014273 `[abstract-level]`

The curated entry point to Bayesian work in the discipline's methods journal.

**Citation stub:** ³¹⁸ Shikano S. Hypothesis testing in the Bayesian framework. *Swiss Political Science Review*. 2019. doi:10.1111/spsr.12375 `[abstract-level]`

A short treatment of Bayesian hypothesis testing written for political scientists, from the symposium on P values in that journal.

---

## Part 5. Economics and econometrics

Economics is the field where Bayesian model uncertainty is least controversial and most routine, and where the Bayes factor is largely *not* the instrument of choice. Model averaging and predictive assessment are. This is the clearest demonstration in the module that "Bayesian" does not entail "Bayes factor".

**Citation stub:** ³¹⁹ Steel MFJ. Model averaging and its use in economics. *Journal of Economic Literature*. 2020. doi:10.1257/jel.20191385 `[abstract-level]`

The survey. Bayesian model averaging as the formal response to model uncertainty, with the role of prior assumptions made explicit, frequentist model averaging treated alongside, and applications across growth economics, production modeling, finance and macroeconomic forecasting. Cite when the question is what to do about model uncertainty rather than how to test a point null.

**Citation stub:** ³²⁰ Martin GM, Frazier DT, et al. Bayesian forecasting in economics and finance: a modern review. *International Journal of Forecasting*. 2023. doi:10.1016/j.ijforecast.2023.05.002 `[abstract-level]`

Predictive, not test-theoretic, Bayesianism: uncertainty about model, parameters and latent states folded into a forecast distribution by integration. The orientation to borrow when a trial question is really a prediction question.

**Citation stub:** ³²¹ An S, Schorfheide F. Bayesian analysis of DSGE models. *Econometric Reviews*. 2007. doi:10.1080/07474930701220071 `[abstract-level]`

The standard reference for Bayesian estimation and evaluation of structural macroeconomic models, including posterior odds comparisons and Bayesian model checking under deliberate misspecification. Of interest here mainly for its treatment of model evaluation when every candidate model is known to be wrong.

---

## Part 6. Ecology and wildlife biology

**Citation stub:** ³²² Hooten MB, Hobbs NT. A guide to Bayesian model selection for ecologists. *Ecological Monographs*. 2015. doi:10.1890/14-0661.1 `[abstract-level]`

Written explicitly as a corrective to advocacy. The authors' stated complaint about the existing literature is that it is "preferential in its treatment of options for analysis, frequently advocating one particular method above others," and their stated aim is to present the options "as neutrally as possible," with minimal philosophy and explicit practical advantages and disadvantages. That is the opposite editorial stance to the 200-series, which is why it belongs here. *(Pagination 85:3-28 appears in the reference list of a citing article indexed alongside it; not confirmed against the publisher's record.)*

**Citation stub:** ³²³ Johnson DH. The insignificance of statistical significance testing. *J Wildl Manage*. 1999;63(3):763-772. doi:10.2307/3802789 `[abstract-level, pagination confirmed from the article's own running head in the indexed full text]`

The wildlife-biology statement of the critique, and a useful one because its targets are concrete: the arbitrariness of P values, concluding that a null is true, power analysis, and the gap between statistical and biological significance. Draws the distinction this skill needs most often: a *statistical* hypothesis test, whose null is known a priori to be false, against a *scientific* hypothesis test of a credible null about nature. Alternatives named: estimation with confidence intervals, decision theory, and Bayesian approaches.

**Citation stub:** ³²⁴ Aho K, Derryberry DR, Peterson TS. Model selection for ecologists: the worldviews of AIC and BIC. *Ecology*. 2014. doi:10.1890/13-1452.1 `[abstract-level]`

The cleanest available statement of why AIC and BIC answer different questions rather than approximating each other, framed as two worldviews: a true model in the candidate set against no true model and predictive accuracy as the target. Essential before using BIC as a Bayes factor approximation, which reference 312 does.

---

## Part 7. Epidemiology

Sander Greenland's series is the one body of work in this module written for exactly the audience this skill serves: people analysing imprecise observational health data who must defend the analysis afterwards. **These four are the most reliably documented entries in the module.** All four were verified against PubMed with PMID, DOI, volume, issue and pages.

**Citation stub:** ³²⁵ Greenland S. Bayesian perspectives for epidemiological research: I. Foundations and basic methods. *Int J Epidemiol*. 2006;35(3):765-775. doi:10.1093/ije/dyi312. PMID 16446352 `[abstract-level]`

Attacks two misconceptions directly. First, that priors introduce assumptions more questionable than frequentist ones: the assumptions in a prior can be *more* reasonable than those implicit in a standard frequentist model. Second, that Bayesian analysis needs special software: adequate analyses run in ordinary frequentist packages, and under a wide range of priors the approximation is as accurate as the software's frequentist accuracy, "more than adequate for the inaccurate observational studies found in health and social sciences." Two methods given: inverse-variance (information) weighted averaging of prior with frequentist estimate, and expressing the prior as **prior data, or "data equivalents"**, entered as a new data stratum. The criterion proposed for scientific acceptability of a prior is that it be expressible as prior data, so the strength of the prior assumption can be gauged by how much data it represents. **This is the single most useful answer in the whole skill to "how strong is your prior?": it converts the question into a count of observations.**

**Citation stub:** ³²⁶ Greenland S. Bayesian perspectives for epidemiological research. II. Regression analysis. *Int J Epidemiol*. 2007;36(1):195-202. doi:10.1093/ije/dyl289. PMID 17329317 `[abstract-level]`

The data-prior method extended to regression and hierarchical models, presented as the alternative to parsimony-driven frequentist regression: **arbitrary variable-selection criteria are replaced by prior distributions**. Addresses sparse data, multiple comparisons, subgroup analyses and study bias, and notes the frequentist reading of the same solutions as shrinkage or penalized estimators. The bridge between this skill's regression modules and its Bayesian ones.

**Citation stub:** ³²⁷ Greenland S. Bayesian perspectives for epidemiologic research: III. Bias analysis via missing-data methods. *Int J Epidemiol*. 2009;38(6):1662-1673. doi:10.1093/ije/dyp278. PMID 19744933 *(Correction: Int J Epidemiol. 2010;39(4):1116.)* `[abstract-level]`

Bias analysis as Bayesian analysis. Misclassification illustrated on sudden infant death syndrome data, with actual-data records converted to incomplete records and priors converted to complete-data records, then handled by missing-data technique; validation or second-stage data, confounding and selection bias fold in. The framing argument is the one to carry into an expert report: **a conventional analysis depends on implicit certainty that the bias parameters are exactly null**, and that implausible assumption can be replaced by a plausible prior on each bias parameter. **Check the 2010 correction before citing any number from this paper.**

**Citation stub:** ³²⁸ Greenland S. Bayesian interpretation and analysis of research results. *Semin Hematol*. 2008;45(3):141-149. doi:10.1053/j.seminhematol.2008.04.004. PMID 18582620 `[abstract-level]`

The short clinical-audience version: Bayesian methods as a computational extension of familiar confidence intervals and significance tests, with the distinctions left in the conceptual realm. The recommendation is to include Bayesian perspectives even where frequentist results remain the presentation norm, to complement them and prevent their misinterpretation. The piece to hand a clinician.

---

## Part 8. Law and forensic science

Directly relevant to expert-witness practice, and the part of the literature where the Bayes factor is both standard and under sustained attack **in court**, which is not true anywhere else in this module.

**Citation stub:** ³²⁹ Fenton N, Neil M, Berger D. Bayes and the law. *Annu Rev Stat Appl*. 2016;3:51-77. doi:10.1146/annurev-statistics-041715-033428. PMID 27398389, PMC4934658 `[abstract-level, bibliography verified against PubMed]`

The survey of why Bayes has had little effect on legal practice despite forty years of growth in courtroom statistics. Three reasons given: misconceptions about Bayes' theorem in the legal community, **over-reliance on the likelihood ratio**, and non-adoption of modern computational methods. The proposed remedy is Bayesian networks, which perform the calculation without requiring the court to follow it. Start here for any Bayesian argument intended for a legal audience.

**Citation stub:** ³³⁰ Aitken CGG, Taroni F, Bozza S. The role of the Bayes factor in the evaluation of evidence. *Annu Rev Stat Appl*. 2024. doi:10.1146/annurev-statistics-040522-101020 `[abstract-level]`

The forensic-statistics school's own review, defending the Bayes factor as the measure of probative value and recording that its role in criminal justice "has come under increasing challenge in recent years" over two issues: whether a probabilistic framework is adequate for the uncertainty at hand, and how strength of evidence should be reported to a court. **A second research group, in a different field, reaching the 200-series' conclusion by a different route, and saying out loud that it is contested.**

**Citation stub:** ³³¹ Lund SP, Iyer HK. Likelihood ratio as weight of forensic evidence: a closer look. *J Res Natl Inst Stand Technol*. 2017. doi:10.6028/jres.122.027 `[abstract-level]`

The NIST critique, and the sharpest methodological objection in this module. The claim that Bayesian decision theory makes the likelihood-ratio paradigm normative is rejected on the ground that **decision theory governs personal decision making, not the transfer of information from an expert to a separate decision maker**, which is precisely what expert testimony is. A reported likelihood ratio is therefore not exempt from uncertainty characterization, and the authors propose a "lattice of assumptions" yielding an uncertainty pyramid for assessing it. Cite this when opposing counsel offers a bare likelihood ratio with no uncertainty attached, and read it before offering one yourself.

**Citation stub:** ³³² Ommen DM, Saunders CP. A problem in forensic science highlighting the differences between the Bayes factor and likelihood ratio. *Statistical Science*. 2021. doi:10.1214/20-sts805 `[abstract-level]`

Corrects a conflation that is routine in forensic reporting: in forensics **both** the likelihood ratio and the Bayes factor are called "the likelihood ratio approach" and "the value of evidence," despite resting on different definitions of probability. For the two standard problem frameworks, common-source and specific-source, the two are shown **not** to be equivalent. Read this before using the terms interchangeably in a report.

**Citation stub:** ³³³ Taroni F, Garbolino P, Biedermann A, Aitken CGG, Bozza S. The Bayes' factor: the coherent measure for hypothesis confirmation. *Law Probab Risk*. 2021. doi:10.1093/lpr/mgab007 `[abstract-level]`

The coherence argument for the Bayes factor in the legal-evidence setting. The counterpart to reference 331.

**What Part 8 kills in review.** The equation of likelihood ratio with Bayes factor (332); the presentation of a likelihood ratio as a point value with no stated uncertainty (331); and the claim that Bayesian evidence evaluation is settled practice in forensic science (330, which concedes it is not).

---

## Part 9. Cross-field statistics

**Citation stub:** ³³⁴ Spiegelhalter DJ, Best NG, Carlin BP, van der Linde A. Bayesian measures of model complexity and fit. *J R Stat Soc Series B*. 2002. doi:10.1111/1467-9868.00353 `[abstract-level]`

DIC. The effective number of parameters p_D defined as the difference between the posterior mean deviance and the deviance at the posterior means, with the posterior mean deviance proposed as the Bayesian measure of fit; adding p_D gives the deviance information criterion. The stated selling point is that every quantity needed is trivial to compute from MCMC output. The most-cited item in this module after 312, and the model-comparison tool actually used across the applied Bayesian literature, as against the Bayes factor, which the 200-series treats as the default.

**Citation stub:** ³³⁵ McShane BB, Gal D, Gelman A, Robert C, Tackett JL. Abandon statistical significance. *The American Statistician*. 2019. doi:10.1080/00031305.2018.1527253 `[abstract-level]`

Important here for what it declines to endorse. It argues the NHST paradigm's problems are **not resolved** by modified P value thresholds, by confidence intervals, **or by Bayes factors**, and that it "seldom makes sense to calibrate evidence as a function of p-values or other purely statistical measures", Bayes factors included. The proposal is to demote the P value from its threshold screening role and weigh it continuously alongside prior evidence, mechanism plausibility, design and data quality, and real-world costs. Note the author list: Robert, of the objective-Bayes school, and Gelman. **The closest thing in this skill to a Bayesian argument against the Bayes factor as default instrument.**

**Citation stub:** ³³⁶ Wasserstein RL, Lazar NA. The ASA statement on p-values: context, process, and purpose. *The American Statistician*. 2016. doi:10.1080/00031305.2016.1154108 `[abstract-level]`

The American Statistical Association's own statement, and the citation to use when a tribunal or a reviewer wants an institutional rather than an individual authority on what a P value means. The process is described candidly: the drafting group found points of agreement easy and points of intense disagreement equally easy.

**Citation stub:** ³³⁷ Wasserstein RL, Schirm AL, Lazar NA. Moving to a world beyond "p < 0.05". *The American Statistician*. 2019. doi:10.1080/00031305.2019.1583913 `[abstract-level]`

The 2019 follow-on editorial introducing the special issue of forty-three papers. Cite alongside 336, never instead of it; an editorial introduction is not an association position statement, and the difference will be put to you.

---

## Part 10. The within-psychology counterweight

Included for completeness: a sustained critical exchange about the Bayes factor conducted **inside** psychological methods but by a different research group (Groningen) from the one that supplied the 200-series.

**Citation stub:** ³³⁸ Tendeiro JN, Kiers HAL. A review of issues about null hypothesis Bayesian testing. *Psychological Methods*. 2019. doi:10.1037/met0000221 `[abstract-level]`

Eleven stated limitations or sources of misinterpretation in null hypothesis Bayesian testing, with reproducible examples. The conclusion is that **posterior model probabilities should be emphasized over Bayes factors**, because only the former answer the question most researchers are actually asking.

**Citation stub:** ³³⁹ van Ravenzwaaij D, Wagenmakers EJ. Advantages masquerading as "issues" in Bayesian hypothesis testing: a commentary on Tendeiro and Kiers (2019). *Psychological Methods*. 2022. doi:10.1037/met0000415 `[abstract-level]`

The reply, holding that several of the eleven issues are better read as advantages, and contesting the recommendation that the full posterior gives "a more complete picture" than a Bayes factor test.

**Citation stub:** ³⁴⁰ Tendeiro JN, Kiers HAL, Hoekstra R, Wong TK, Morey RD. Diagnosing the misuse of the Bayes factor in applied research. *Advances in Methods and Practices in Psychological Science*. 2024. doi:10.1177/25152459231213371 `[abstract-level]`

The empirical follow-up: a literature study of 167 articles finding that Bayes factor use shows misconceptions much as P value use does. Three recorded misuses worth carrying into any review: conflating **evidence** (how data should update belief) with **belief** (how likely a hypothesis is after the data); assuming Bayesian analysis is less dependent on model assumptions, which the authors call "obviously misguided"; and using Bayes factors to test **model fit**, which they do not do, since a Bayes factor quantifies relative predictive ability and a model can out-predict a competitor while fitting the data poorly. One quantified finding: 3.6% of articles treated a Bayes factor near 1 as evidence of absence, rising to 3.3% (14 of 429) when restricted to reported Bayes factors between 1/3 and 3, a conditional rate the authors themselves say does not match their intuition and cannot yet be interpreted. **Note the author list: Morey, of the 200-series group, is a co-author. This is not an outside attack.**

---

## How to use this module against the 200-series

1. **Before presenting a Bayes factor as the natural instrument**, check Part 9. Reference 335 is the Bayesian objection to exactly that; reference 334 is the tool the applied literature actually reaches for.
2. **Before defending a prior**, read reference 325. Expressing the prior as a count of equivalent observations is a better answer under cross-examination than naming a distribution.
3. **Before claiming the critique of P values is confined to psychology**, cite 312 (sociology), 316 (political science) and 323 (wildlife biology): three fields, three independent statements, one conclusion.
4. **Before claiming the critique is settled**, cite 308 (P values defended in ecology), 306 (severity against Bayes factors) and 313 (a Bayesian objecting to the BIC remedy).
5. **In any legal or forensic setting**, read 332 before using "likelihood ratio" and "Bayes factor" as synonyms, and 331 before reporting either without an uncertainty statement.
6. **Nothing in this module may supply a number.** Every entry is abstract-level. Locate the paper, read it, then quote it.
