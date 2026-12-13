# Epidemiological definitions: the authority, the verbatim wordings, and the contested entries

A definitional-authority module, not a methods module. It exists for the moment when an argument turns on what a word means: whether a study's problem is confounding or selection, whether "collapsibility" and "confounding" are the same thing, whether "bias" imputes prejudice, whether "criteria" for causation are criteria at all. The wordings below are the International Epidemiological Association's, which makes them hard to characterize as one side's definitions.

**Provenance.** Read from the supplied PDF of the sixth edition on 9 August 2026.⁴⁰² Held in full; read selectively by headword, not cover to cover. Every wording quoted or paraphrased below was read from the entry itself. Reference number 402; full citation in `references/citations-ama.md`.

**How to use it and how not to.** A dictionary settles usage, not fact. Cite it for what a term means and for the existence of a recognized distinction. Never cite it as authority for a methods claim, an effect estimate, or a procedure; for those, go to `references/quantitative-bias-analysis.md`, `references/pearl-causal-apparatus.md`, or the primary literature. The sixth edition is dated 2014, so it predates the last decade of work on transportability, negative-control calibration, and quantitative bias analysis as a standard reporting element.

**Why the editorial board matters in an adversarial setting.** Editor Miquel Porta; associate editors Sander Greenland, Miguel Hernán, Isabel dos Santos Silva, and John M. Last; published for the International Epidemiological Association by Oxford University Press. Greenland and Hernán are the two authors an opposing expert is most likely to be citing for causal-inference method. A definition they signed is not easily dismissed as partisan.

---

## Bias: five mechanisms, and no imputation of prejudice

**Citation stub:** ⁴⁰² Porta M, ed | *A Dictionary of Epidemiology*, 6th ed | Oxford University Press | 2014 | entry: bias

**One-line claim:** Bias is "systematic deviation of results or inferences from truth," arising at any point from conception through publication and review, and the term carries no imputation of prejudice, which is the ordinary-language sense and the wrong one.

**Verbatim structure of the entry**

Five listed mechanisms: (1) systematic variation of measurements or estimates from true values; (2) variation of statistical estimates from their true values through statistical artefacts or flaws in design, conduct, or analysis; (3) deviation of inferences from truth through conceptual or methodological flaws; (4) a tendency of procedures to yield results departing from truth; (5) prejudice leading to conscious or unconscious selection of hypotheses or procedures that depart from truth in a particular direction, or one-sidedness in interpretation. The entry then states that bias "does not necessarily carry an imputation of prejudice or any other subjective factor, such as the experimenter's desire for a particular outcome."

**Use in testimony**

- When a report is described as biased, the fifth mechanism is the one a lay listener hears. Say which of the five is meant. Naming mechanism 1, 2, or 3 removes the accusation of bad faith and keeps the technical objection intact.
- Conversely, when an opponent's report is described as biased and mechanism 5 is what is meant, say so explicitly rather than letting the technical sense do rhetorical work.

**Related entries worth quoting**

- **bias of an estimator**: the difference between the expected value of an estimator and the true parameter value. This is the only sense in which "bias" is a purely numerical property.
- **bias parameters**: parameters such that a biased estimate together with correct specification of the parameters yields an unbiased effect estimate. This is the definitional hook for everything in `references/quantitative-bias-analysis.md`.
- **bias formula**: an analytic formula relating the biased estimator (from confounding, selection error, or measurement error) to the true effect in terms of those parameters.
- **bias in assumptions** (synonym conceptual bias): errors from faulty logic, faulty premises, or mistaken beliefs on the part of the investigators.
- **bias in handling outliers**: biased discarding of unusual values, or exclusion of unusual values that should have been included.
- **interpretive bias**, **rescue bias**, **confirmation bias**, **investigator bias**, **mechanistic bias** all have their own entries, which is useful when the dispute is about how a paper was read rather than how it was run.

**The taxonomy as a review checklist**

The cross-reference run under "bias," in the dictionary's own order: ascertainment, Berkson's, collider, confirmation, confounding, consent, detection, diagnostic suspicion, disconfirmation, disease progression, digit preference, instrument error, withdrawals, information, handling outliers, publication, interpretive, lead-time, length, measurement, mechanistic, of an estimator, investigator, of interpretation, performance, recall, rescue, response, reverse causation, selection, spectrum, verification. Run it against a manuscript and the omissions become visible.

---

## Confounding, confounding bias, and the collapsibility error

**Citation stub:** ⁴⁰² Porta M, ed, 2014 | entries: confounding; confounding bias; collapsibility; confounding by indication

**One-line claim:** Confounding has a loose distributional definition and a strict counterfactual one, and the dictionary states outright that defining it as lack of collapsibility is a mistake, because collapsibility is numerical and confounding is causal.

**Verbatim content**

- **confounding, sense 1**: the distortion of a measure of the effect of an exposure on an outcome due to the association of the exposure with other factors that influence the occurrence of the outcome; it occurs when all or part of the apparent association is in fact accounted for by other variables that affect the outcome and are not themselves affected by exposure.
- **confounding, sense 2**: an association between the potential outcomes under alternative exposure possibilities and the actual exposures received. Equivalent to a violation of ignorability.
- **confounding bias, sense 1**: bias of the estimated effect due to the presence of common causes of exposure and outcome. Worked example given: aspirin and stroke, where aspirin is preferentially prescribed to those with heart disease, and heart disease is both an indication and a risk factor.
- **confounding bias, sense 2**: additionally includes bias from selection occurring prior to the exposure of interest, such as M-bias. The entry records the disagreement: some authors classify M-bias as selection bias and restrict confounding to sense 1.
- **The correction**: "Confounding bias has also been mistakenly defined as lack of collapsibility, but the latter concept is purely numerical, not causal."
- **collapsibility**: equality of stratum-specific measures with the crude measure. Lack of collapsibility may signal inappropriate stratification (as in Berkson's bias and some selection biases) or the use of an outcome-frequency measure such as an odds or a rate whose denominators are affected by the stratifying factor. This is the definitional basis for the non-collapsibility of the odds ratio, which is not confounding.
- **M-bias**: bias in collider-specific or collider-adjusted exposure-disease associations arising from an M pattern in the causal structure, where part of the collider-exposure association comes from shared causes A, and part of the collider-disease association from shared causes B. The dictionary's key observation: the adjusted variable "numerically behaves like a classical confounder" while adjustment for it creates bias.
- **confounding by indication**: a symptom or sign of disease is judged an indication or contraindication for therapy, so it is associated both with the treatment and with the outcome. The reason to initiate treatment may come from a professional, from the patient (self-medication), or from a relative.

**Use in review and testimony**

- When an opposing expert argues that an odds ratio changed on adjustment and therefore the covariate was a confounder, the collapsibility entry is the answer: for odds ratios, change on adjustment is expected even with no confounding at all.
- When an opposing expert argues that a covariate behaved like a confounder in the data and therefore adjusting for it was correct, M-bias is the answer: behaving numerically like a confounder is exactly what an M-pattern collider does.

---

## Selection bias, and what it is not

**Citation stub:** ⁴⁰² Porta M, ed, 2014 | entries: selection bias; collider; Berkson's bias; immortal time bias; length bias; lead-time bias

**One-line claim:** Selection bias is bias arising from the procedures used to select individuals into the study or the analysis, and it can arise under the causal null; the loose usage meaning "the study population differs from other populations" is sampling bias, and the dictionary separates them.

**Verbatim content**

- **selection bias**: bias in the estimated association or effect that arises from the procedures used to select individuals into the study or the analysis. Where selection conditions on a factor affected by the exposure (or a cause of the exposure) and also affected by the outcome (or a cause of the outcome), selection bias can arise "even in the absence of a causal effect of exposure on outcome, i.e., under the causal null hypothesis." Examples given: Berkson's bias; volunteer participation where volunteering depends on smoking and on family history of heart disease; differential loss to follow-up depending on prognostic factors (attrition bias). The entry then notes the common looser usage for systematic differences between the study population and other populations, which is sampling bias and a transportability problem, not the same thing.
- **collider**: a variable directly affected by two or more other variables in the causal diagram. In the "inverted fork" X → C ← Y, C is a collider on the X-C-Y path. Conditioning on a collider by stratification, restriction, or adjustment "will tend to induce a noncausal association (often referred to as collider bias) between the parent variables."
- **immortal time bias**: persons are credited with time at risk during which the event cannot occur, so their event rate is artificially low. Inclusion of the immortal time depends on not having the outcome during that time. Where exposure requires reaching a certain length of follow-up and the same criterion is not applied to the unexposed, immortal time accrues only to the exposed, "resulting in a downward (negative) bias in the association between exposure and outcome." Note the direction: this bias manufactures apparent benefit.
- **length bias**: systematic error from selecting disproportionate numbers of long-duration cases, the patients who survive longest, in one group and not another. Occurs when prevalent rather than incident cases enter a case-control study.
- **lead-time bias** (synonym zero time shift): overestimation of survival time from the backward shift in the starting point for measuring survival when disease is detected early, as by screening. More generally, systematic error arising when follow-up of groups does not begin at comparable stages of natural history. The dictionary's example: interventions for screen-detected breast cancer cannot be validly compared with interventions for clinically detected disease.
- **reverse causation**: the true relation runs opposite to the apparent one, Y → F rather than F → Y, and bidirectional effects may occur. Worked example given: religious service attendance and depression, where attendance may protect against depression and depression may reduce attendance.
- **type III error**: wrongly assessing the causes of interindividual variation within a population when the question requires the causes of differences between populations or periods. Where the object is a risk difference between groups or periods, the study must examine multiple groups or periods. This entry is the formal name for a mistake made constantly in single-cohort papers that generalize to population trends.

**Use in testimony**

- Against a claim of benefit from an observational drug or screening study, the three screening and design biases are the first questions: were cases incident or prevalent (length bias), did follow-up begin at comparable points in natural history (lead-time bias), and did exposure classification require surviving a run-in period (immortal time bias). All three manufacture apparent benefit, and all three have dictionary definitions the other side cannot dispute.

---

## The ecological fallacy and its neighbors

**Citation stub:** ⁴⁰² Porta M, ed, 2014 | entry: ecological fallacy

**One-line claim:** Two definitions are given, and the second is the stronger one for argument: an association at one level of organization may disappear at another "or even be reversed."

**Verbatim content**

- **Sense 1** (synonyms aggregation bias, ecological bias): an erroneous inference that may occur because an association observed between variables at an aggregate level does not necessarily represent the association at the individual level; a causal relationship existing at group level or among groups may not exist among the individuals in those groups.
- **Sense 2**: an error in inference from failure to distinguish between levels of organization. The example given is the ecological correlation between drinking water quality and heart disease mortality, from which it would be a fallacy to infer that water hardness influences an individual's chance of dying from heart disease.
- Cross-referenced neighbors in the dictionary: aggregative fallacy, atomistic fallacy, individual thinking, population thinking, multiple causation.

**Use**

- Pair this entry with the constructed arithmetic in `references/descriptive-epidemiology.md`, where a true relative risk of 2 comes back as 4.43 with a negative baseline risk. The dictionary supplies the name and the concession; the IARC volume supplies the number.

---

## Causal criteria, causal diagrams, and causal inference

**Citation stub:** ⁴⁰² Porta M, ed, 2014 | entries: causal criteria or causal considerations; causal diagram; causal inference

**One-line claim:** The dictionary's own headword is "causal criteria or causal considerations," and it says these are "often informally or misleadingly called 'criteria'," which removes the checklist reading of Hill from the table.

**Verbatim content**

- **causal criteria or causal considerations**: considerations that help guide judgments about causality and to make causal inferences. Examples listed: John Stuart Mill's Canons, Hume's rules, Evans's postulates, the Henle-Koch postulates, and "Hill's considerations for causation." Note the word Hill himself used, which the dictionary restores.
- **causal diagram** (synonyms causal graph, path diagram): a graphical display of causal relations in which each variable is a node and each direct causal effect is an arrow from cause to effect. Direct noncausal associations are usually drawn as lines without arrowheads. Graphs with only directed arrows are directed; graphs in which no variable can affect itself are acyclic. Methods exist to determine from the diagram which sets of variables suffice to control confounding and when control of variables leads to bias.
- **causal inference**: the quantification of the causal effect of an exposure or treatment on an outcome; also the thought processes and methods that assess whether a relation of cause to effect exists or estimate its size.

**Use in testimony**

- When an opposing expert presents Hill as a nine-item checklist and scores a case on it, this entry is the standing rebuttal: the discipline's own dictionary calls the checklist reading misleading, and Hill's word was considerations. The substantive apparatus for what to do instead is in the `causal-bias-audit` skill.

---

## Measurement, inference, and the terms that get misread in court

**Citation stub:** ⁴⁰² Porta M, ed, 2014 | entries: p value; incidence rate; validity (external); healthy worker effect; screening; detection bias

**One-line claim:** Several terms in routine use have dictionary definitions that contradict the way they are ordinarily deployed, and the contradiction is quotable.

**Verbatim content**

- **p value** (synonyms probability value, observed significance level): "The probability that a test statistic would be as extreme as observed or more extreme if the test hypothesis were true." It is "a continuous measure of the compatibility between the data and the test hypothesis, given the statistical model used to compute the test," with P = 1 maximum compatibility and P = 0 complete incompatibility. The entry records that the use of cutoffs "has been criticized extensively for degrading the information contained in the precise value of P." It defines a P value as calibrated or valid if it is uniform on (0, 1) when the test hypothesis is correct, and powerful to the extent that its distribution shifts toward 0 when the test hypothesis is false. Note two things for cross-examination: the definition is about the test hypothesis, not specifically the null; and compatibility, not probability of the hypothesis, is the operative word. The Bayesian counterpart lives in `references/bayes-foundations-and-critiques.md`.
- **incidence rate**: the entry gives the practical public-health formula, new events in a period divided by the average number of persons at risk, then says of it: "Strictly speaking, this ratio is neither a rate nor a proportion but is instead the rate multiplied by the length of the specified period." Where the ratio is small, as for many chronic diseases, it also approximates the cumulative incidence over the period. The strict object is the person-time rate.
- **external validity** (synonyms generalizability, transportability): the degree to which results may be generalized or transported to populations that did not participate. A study is externally valid if it allows unbiased inferences regarding some other specific target population. The entry adds that methodological knowledge weighs slightly more in judging internal validity and substantive knowledge slightly more in judging external validity, and that the epidemiological senses do not correspond exactly to some social-science usages.
- **healthy worker effect**: workers often exhibit lower overall death rates than the general population because the severely ill and chronically disabled are excluded from employment or leave it early, so general-population death rates may be an inappropriate comparison. Similar effects are recorded for military personnel and migrants.
- **screening**: presumptive identification of unrecognized disease or defect by tests applied rapidly; sorts apparently well persons who probably have a disease from those who probably do not; "A screening test is not intended to be diagnostic." The initiative comes from an agency rather than from a patient with a complaint.
- **detection bias**: bias due to systematic differences between study groups in ascertainment, assessment, diagnosis, or verification of outcomes. Example given: verification by laboratory tests in hospital cases but not in cases outside hospital.
- **collinearity**: a strong linear relationship among regressors, a concern as the correlation approaches −1 or 1, producing inflated variances and, in nonlinear models, bias in the estimated coefficients. The entry warns that the common fix, dropping one of the collinear variables, "can lead to confounding bias if the removed variable is actually a confounder."

---

## What this module is for

- **Settling a definitional dispute in peer review or deposition.** Quote the entry, name the edition, name the editorial board.
- **Naming a bias precisely.** The taxonomy list above is the fastest route from "something is wrong with this study" to a named mechanism with a literature.
- **Blocking three specific moves**: Hill as a scored checklist; change-on-adjustment of an odds ratio as proof of confounding; low participation rate as proof of selection bias. All three have dictionary text against them.

## What it is not for

- Establishing that a method is valid, that an effect exists, or that a number is right. A dictionary entry is not evidence of a scientific claim, and offering one as such invites the reply it deserves.
- Current practice. The edition is 2014. Where the question is what the field now does, go to the primary literature and to `references/quantitative-bias-analysis.md`.
