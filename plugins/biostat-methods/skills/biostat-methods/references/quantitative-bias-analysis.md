# Quantitative bias analysis in observational epidemiology

Confounding, information bias, and selection bias, each with the arithmetic that converts a complaint into a number. The organizing question throughout is the one an IARC Monographs Working Group is asked and the one opposing counsel will ask you: can bias reasonably be ruled out as the explanation for all of an observed exposure-outcome association? A qualitative limitations paragraph does not answer it. A bias factor does.

**Provenance.** Written from the supplied PDF of IARC Scientific Publication No. 171 on 9 August 2026.⁴⁰⁰ Read in full: Preface routing, Chapter 2 sections 2.1 to 2.2, Chapter 3 in full, Chapter 4 sections 4.2 and 4.3, Chapter 5 sections 5.1 to 5.4, Chapter 6 sections 6.3 to 6.4, Annex 3 sections A3.1 to A3.2, the Index of tools, all seventeen Key message boxes, and the disclosures of interests. Read at skim depth: Chapter 1, Chapter 2 sections 2.3 to 2.8, Chapter 4 section 4.4, Chapter 5 section 5.5, Chapter 7, Annex 1. The volume is open access under CC BY-NC-ND 3.0 IGO, so quotation is unproblematic. Reference numbers run in the 400-series; full citation in `references/citations-ama.md`.

**Deliberate non-duplication.** The formal graph apparatus (d-separation stated exactly, do-calculus, the adjustment formula, probabilities of causation) lives in `references/pearl-causal-apparatus.md`. The audit workflow, the bias and noise apparatus, and the translation of but-for causation into probability of necessity live in the `causal-bias-audit` skill. Cox regression, censoring, and propensity scores live in `references/survival-and-causal-inference.md`. Classical measurement-error attenuation in regression lives in `references/regression-robustness.md`. This module holds only what those do not: the bias-analysis arithmetic and the study-review protocol built on it.

---

## The three-bias frame and what separates systematic from random error

**Citation stub:** ⁴⁰⁰ Berrington de González A, Richardson DB, Schubauer-Berigan MK, eds | IARC Sci Publ No. 171 | 2024 | Chapters 1 to 2

**One-line claim:** Systematic error is defined by the property that it does not shrink as the sample grows, which is why a large study is not a clean study and why "the confidence interval was narrow" is not a reply to a bias argument.

**Core mechanics**

- The operating definition: "unlike random error, as the sample size in which the putative causal effect of interest is being studied increases, the systematic error is not expected to decrease."
- Three sources, and the book's own division of labor: confounding arises in the population, selection bias and information bias arise because of the study. A complete DAG carries all three.
- Directed and acyclic are separate requirements. Directed forbids bidirectional arrows, so a genuine feedback relation must be drawn as time-indexed copies of the variables. Acyclic follows from temporality: if there is a directed path from C1 to C3 there can be none from C3 to C1.
- The strong assumption in a DAG is the missing arrow, not the drawn one. An absent arrow encodes the sharp causal null Y^{X=1} = Y^{X=0} = Y for every individual, not merely a null on average. Arrows carry no information about effect size or functional form.
- A diagram is a causal DAG only if every shared cause of any two variables in it is also drawn. A graph that omits a common cause is not a causal DAG and cannot be used to certify that an adjustment set is sufficient.
- Three path structures and their consequences: chains X → M → Y are open and causal; forks X ← C → Y are open and non-causal, so they must be blocked; colliders X → S ← Y are blocked until you condition on S or any descendant of S, at which point they open and manufacture association.

**Decision rule**

- Ask which of the three the objection is. Confounding is answered by an adjustment set, information bias by validation data, selection bias by selection probabilities. Mixing them produces the wrong correction and, in multiple-bias work, the wrong ordering.

**Failure modes**

- Treating "adjusted for many covariates" as a virtue. Adjusting for a mediator removes real effect; adjusting for a collider creates fake effect. Both look like diligence in a methods section.
- Treating representativeness as validity. The book is blunt: selection bias and representativeness "are very different concepts," and smoking and lung cancer were established in a cohort of British doctors.

**Mitigations**

- Draw the competing DAGs. The volume's stated experience is that analytic disagreements usually reduce to team members holding different causal structures silently; drawing them ends the argument or names it precisely.

**What it kills in review**

- The claim that a null result is reassuring when the analysis adjusted for a variable on the causal pathway. If red meat acts on colorectal cancer partly through body mass index, a body-mass-index-adjusted null is an artefact of the adjustment, not evidence of no effect.

---

## Bounding a confounder: what the two relative risks must exceed

**Citation stub:** ⁴⁰⁰ IARC Sci Publ No. 171 | 2024 | Section 3.3.4(a), Examples 3.14 and 3.16; original bounds Cornfield et al 1959, Flanders and Khoury 1990

**One-line claim:** If either the confounder-outcome relative risk RR(U-D) or the confounder-exposure relative risk RR(U-E) is smaller than the observed RR, confounding by that factor cannot explain the whole association, and the arithmetic takes one line.

**Core mechanics**

- Cornfield condition: for confounding by U to explain an observed positive association entirely, both RR(U-E) and RR(U-D) must equal or exceed RR(obs). Not one of them. Both.
- Given only RR(U-D), the bounds on the adjusted association are RR(obs) × (1/RR(U-D)) for the lower limit and RR(obs) × 1 for the upper limit (equations 3.1 and 3.2).
- Worked example: opium use and laryngeal cancer, RR(obs) = 2.0 unadjusted for tobacco. Prior literature caps the smoking-laryngeal cancer association at RR(U-D) = 5.5. Bounds on the smoking-adjusted association are [0.36, 2.00]. Smoking could therefore explain the finding, and a reviewer should say so.
- Corollary worth memorizing: if RR(U-D) is close to 1, the uncontrolled bias from that confounder is small no matter how imbalanced the confounder is.

**Decision rule**

- Before naming a confounder in a report, look up its association with the outcome in the study population. If that number is below the observed effect estimate, the objection is dead on arrival and you should not raise it.

**Failure modes**

- Asserting residual confounding without naming the factor. The volume states the limit plainly: vague appeals to entirely unknown confounders "are less amenable to evaluation" by any of these methods, and the remedy is to define the exposure sharply (benzene, not green space).

**Mitigations**

- Where the factor cannot be named, move to the E-value, and read the next entry before quoting it.

**What it kills in review**

- The reflex sentence "residual confounding cannot be excluded," offered with no candidate, no direction, and no magnitude.

---

## Simple bias adjustment for a measured-in-principle confounder

**Citation stub:** ⁴⁰⁰ IARC Sci Publ No. 171 | 2024 | equation 3.3 and Example 3.15; original Bross 1966, Axelson 1978, Schlesselman 1978

**One-line claim:** With three numbers, the confounder-outcome relative risk and the confounder prevalence in the unexposed and the exposed, an observed relative risk can be bias-adjusted in a single expression: RR(adj) = RR(obs) × [RR(U-D)·p0 + (1 − p0)] / [RR(U-D)·p1 + (1 − p1)].

**Core mechanics**

- p0 = Pr(U = 1 | E = 0), p1 = Pr(U = 1 | E = 1). The numerator is the outcome risk in the unexposed attributable to U alone, the denominator the same quantity in the exposed; their ratio is the confounding factor.
- Worked example: opium use and lung cancer. Smoking prevalence 20% in the unexposed and 30% in the exposed, so RR(U-E) = 1.5; hypothesized RR(U-D) = 10; observed RR = 2.0. The confounding factor is [10(0.2) + 0.8]/[10(0.3) + 0.7] = 2.8/3.7, and RR(adj) = (2.8/3.7) × 2.0 = 1.5.
- The inverted use is the more informative one in review: hold RR(U-D) at its literature value, then solve for the prevalence contrast that would be needed to drive the estimate to the null, and ask whether that contrast is credible in the source population.
- The volume points to spreadsheet implementations (Fox, MacLehose and Lash) and to R code supplied online with the volume as Annex 2.

**Decision rule**

- Report the bias-adjusted estimate together with the three bias parameters and their provenance. An adjusted number without its parameters is not reproducible and is worthless under cross-examination.

**Failure modes**

- Applying the formula to a confounding-adjusted estimate. These expressions take the crude estimate; feeding them an already-adjusted number double-counts.

**Mitigations**

- Where only the adjusted estimate is published, use the ratio trick in the multiple-bias entry below rather than pretending the adjusted estimate is crude.

**What it kills in review**

- A discussion section that lists an unmeasured confounder and stops. The parameters needed are three, and two of them are usually in the literature.

---

## The E-value and its two false comforts

**Citation stub:** ⁴⁰⁰ IARC Sci Publ No. 171 | 2024 | Section 3.3.4(c) and Example 3.16; original VanderWeele and Ding 2017

**One-line claim:** E-value = RR(obs) + sqrt[RR(obs) × (RR(obs) − 1)], derived from the observed estimate alone, and it is systematically too small because it assumes confounder prevalence of 100% among the exposed and that RR(U-E) equals RR(U-D).

**Core mechanics**

- Worked example: RR(obs) = 2.0 gives E-value = 2 + sqrt[2 × 1] = 3.4.
- Correct reading: if both RR(U-E) and RR(U-D) are positive, equal, and below 3.4, unmeasured confounding cannot explain the association away.
- First false comfort, stated explicitly in the volume: it is incorrect to say both associations must be at least as large as the E-value. RR(U-D) can be below 3.4 while RR(U-E) is well above it, and confounding still explains everything.
- Second false comfort: both can be far above 3.4 and still not explain the association, because the confounder prevalence among the exposed may be far below 100%.
- The E-value's unrealistic prevalence assumption is equivalent to assuming the prevalence of exposure among those without the confounder is 0%.

**Decision rule**

- Use the E-value only as an opening bound when no confounder can be named. When one can be named, the three-parameter adjustment above dominates it and should replace it.

**Failure modes**

- Quoting a large E-value as evidence of robustness. It is a statement about a worst case under two assumptions the author has not defended.

**Mitigations**

- Report the E-value alongside the bias-factor calculation at realistic prevalences, and show both.

**What it kills in review**

- "The E-value of 3.4 indicates the finding is robust to unmeasured confounding." Ask for the assumed prevalence in the exposed. If the answer is not 100%, the E-value understates what is needed and the sentence is wrong in the author's favor.

---

## Negative controls, proxies, and the indirectly adjusted SMR

**Citation stub:** ⁴⁰⁰ IARC Sci Publ No. 171 | 2024 | Sections 3.3.2 and 3.3.3, Examples 3.8 to 3.13, Side Boxes 3.3 and 3.4

**One-line claim:** A negative control outcome is caused by the suspected confounder and not by the exposure, so any exposure-control association is pure confounding, and the ratio of the two standardized mortality ratios is an adjusted estimate.

**Core mechanics**

- Structure required (all three approaches share it): E → D is the association of interest, U is the unmeasured confounder, N is the control. Negative control outcome: U → N, no arrow E → N. Negative control exposure: U → N, no arrow N → D. Proxy: N is associated with U conditional on exposure and associated with D only through U.
- Worked example, bladder cancer in aluminium smelter workers. Unadjusted SMR for bladder cancer 2.27; SMR for a negative control group of diseases chosen to be unaffected by smelting exposure but affected by healthy worker selection, 0.65; adjusted SMR = 2.27/0.65 = 3.47. Healthy worker effects were biasing the bladder cancer SMR downward, not upward.
- Proxy restriction worked example: opium use and oesophageal cancer in Iran, with tobacco unmeasured. Sex is a valid proxy because tobacco use is very rare among women; the association restricted to women was positive and of similar magnitude to that among men, so residual confounding by smoking was unlikely to explain it.
- Triangulation across designs: covariate-adjusted regression and Mendelian randomization have different identifying conditions, so agreement between them is informative. Worked case: morning chronotype inversely associated with breast cancer in UK Biobank regression, and a Mendelian randomization study using chronotype variants found the same protective direction.
- The requirement stated in the side boxes: to use a negative control outcome, the paper must report the exposure-to-control-outcome association. Most do not, which is why Chapter 7 exists.

**Decision rule**

- The negative control need not have been nominated by the original authors. A reviewer can nominate it, provided the paper reports the association.

**Failure modes**

- Choosing a negative control that the exposure does in fact cause. Then absence of association is uninformative and presence is misread as confounding.
- Residual bias after proxy adjustment is proportional to how much confounding was there to begin with; a weak proxy for a strong confounder leaves a lot.

**Mitigations**

- State the two structural assumptions for the chosen control in the text, so a reader can attack the right thing.

**What it kills in review**

- An occupational SMR reported without any negative control outcome, followed by a claim that healthy worker effects were "considered." The data to quantify them were usually in the same table.

---

## Three error models, and why Berkson error behaves differently

**Citation stub:** ⁴⁰⁰ IARC Sci Publ No. 171 | 2024 | Side Box 4.1, Examples 4.1 to 4.3

**One-line claim:** Classical error, linear (systematic-plus-random) error, and Berkson error are different structures with different consequences, and the job-exposure matrix that assigns a group mean to every worker in a job produces Berkson error, not classical error.

**Core mechanics**

- Berkson model: X = X* + U, where U has mean zero and is independent of the measured value X* but not of the true value X. This is the structure created whenever an individual is assigned a group average, whether from a job-exposure matrix or from distance-to-source zoning.
- Worked Berkson example: children near a lead smelter assigned the mean blood lead of their distance band rather than their own measured level.
- Linear error worked example, protein intake by food frequency questionnaire in the OPEN study: alpha_X = 0.67 for men, alpha_0 = 1.18. At true intake 68.3 g/day (2.5th percentile) the average report is exp[1.18 + 0.67·ln(68.3)] = 55.1 g/day, an underestimate of 19%; at 158.3 g/day (97.5th percentile) the average report is 96.9 g/day, an underestimate of 39%. The error is not a constant offset; it is intake-dependent.
- Rarity governs which operating characteristic matters. Where exposure prevalence is under about 10% (general-population case-control studies), poor specificity generates many false positives and pulls hard toward the null, so a job-exposure matrix should be built to favor specificity. Where prevalence is high (industrial cohorts), poor sensitivity does the pulling, so favor sensitivity.

**Decision rule**

- Identify the error model before predicting the direction of bias. The reflex "non-differential misclassification biases toward the null" is a claim about binary classical-type error, and it does not transfer to Berkson error or to categorized continuous exposures.

**Failure modes**

- Categorizing an error-prone continuous exposure. Where risk is a function of the underlying continuous variable rather than of the categories, categorization can produce differential misclassification even when the underlying error is non-differential (Flegal et al 1986). Worked case: pooled respirable crystalline silica and lung cancer, quintile odds ratios 1.15, 1.33, 1.29, 1.45 across > 0 to 0.39, 0.40 to 1.09, 1.10 to 2.39, and >= 2.40 mg/(m³·year), a flat and non-monotonic pattern, while the continuous analysis of the same data was monotonically increasing on both the raw and log scales.

**Mitigations**

- Analyze the continuous exposure as continuous and show the categorical version as a secondary display, not the reverse.

**What it kills in review**

- A flat middle of an exposure-response curve read as evidence against causation, when the flatness is a categorization artefact and the continuous model rises monotonically.

---

## Simple, multidimensional, and probabilistic bias analysis for misclassification

**Citation stub:** ⁴⁰⁰ IARC Sci Publ No. 171 | 2024 | Sections 4.3.1 to 4.3.5, Tools E-7 to E-10, Examples 4.17 to 4.20, Tables 4.3 to 4.6

**One-line claim:** With sensitivity and specificity from a validation study, the observed 2 × 2 table is inverted cell by cell (A = [a − N1(1 − sp1)]/(se1 + sp1 − 1), and likewise for controls), and the worked case moves an odds ratio from 5.33 to 7.19.

**Core mechanics**

- Worked example, opium use and head and neck squamous cell carcinoma in Iran: 3065 controls (401 exposed, 2664 unexposed) and cases whose count is printed inconsistently in the volume, 633 in the text of Example 4.17 against N1 = 663 in Table 4.3, where the cells 295 exposed and 368 unexposed sum to 663. **Source erratum: use 663, which is the figure the arithmetic requires; the printed 633 does not reconcile with the table.** Author-reported confounding-adjusted OR 3.76 (95% CI 2.96 to 4.79); crude OR 5.33 (95% CI 4.42 to 6.41), which reproduces from the table as (295 × 2664)/(368 × 401) = 5.33. External validation against urine screening gave sensitivity 79% and specificity 83% in hospitalized patients, sensitivity 68% and specificity 93% in healthy participants, which is differential. Misclassification-adjusted cells A = 294.0, B = 369.0, C = 305.7, D = 2759.3, giving a misclassification-adjusted crude OR of 7.19 (95% CI 5.17 to 10.00).
- Reading it correctly: the confounding-adjusted estimate is biased toward the null by exposure misclassification, and the crude estimate is biased by confounding. Both directions are present in the same paper.
- Multidimensional analysis repeats the adjustment across the confidence limits of each bias parameter. In the worked grid of 16 permutations the adjusted odds ratios ranged from 1.87 to 1328.69. At the lower specificity limit among controls (87%) almost every exposed control is assumed misclassified, the adjusted exposed-control count collapses, and the odds ratios become implausibly large. Four of the sixteen permutations moved the estimate closer to the null than the crude value. Differential misclassification can bias in either direction, and the grid shows it rather than asserting it.
- Combining with confounding when only aggregate data exist: take the ratio of the published confounding-adjusted odds ratio to the crude odds ratio, here 3.76/5.33 = 0.705, and apply it to the misclassification-adjusted estimate, 7.19 × 0.705 = 5.07. Approximate, and stated as such by the volume; the technically correct joint adjustment needs individual-level data.
- Categorical sensitivity analysis: shift a stated fraction of each category upward. Worked case, night shift work and breast cancer, crude odds ratios 1.00, 1.27, 1.11, 0.97 across never, under 10 years, 10 to under 20 years, and 20 or more years. Assuming 20% of each category belongs in the next highest, the adjusted series becomes 1.00, 1.10, 1.16, 1.00, which removes the apparent inverse trend without producing a positive one.
- Probabilistic bias analysis replaces each point bias parameter with a distribution, samples repeatedly, and reports the median with a 95% simulation interval from the 2.5th and 97.5th percentiles. It propagates uncertainty in the bias parameters, which the multidimensional grid does not.

**Decision rule**

- Use simple analysis to establish direction, the multidimensional grid to establish range, and probabilistic analysis only when the bias parameter distributions can be defended.

**Failure modes**

- Every one of these methods operates on crude results and therefore ignores confounding. Presenting a misclassification-adjusted estimate as if it were also confounding-adjusted is the standard error.
- Adjusted cell counts that go negative or near-zero signal that the assumed specificity is incompatible with the data. Treat that as a diagnostic, not as a result.

**Mitigations**

- Report the bias parameter grid alongside every adjusted estimate, and mark the permutations that produce implausible cell counts.

**What it kills in review**

- "Non-differential misclassification would have biased our result toward the null, so the true effect is at least as large as reported." When validation data show differential sensitivity or specificity, that sentence is unsupported, and the grid shows the estimate can move either way.

---

## Regression calibration and the attenuation factor

**Citation stub:** ⁴⁰⁰ IARC Sci Publ No. 171 | 2024 | Tool E-11, Examples 4.22a to 4.22e; confidence-limit method from Rosner et al 1989

**One-line claim:** For a continuous error-prone exposure, regress the reference measure on the error-prone measure to get the attenuation factor lambda, then divide the log association by lambda; the attenuation factor usually falls between 0.3 and 0.7, so the correction is large.

**Core mechanics**

- Three steps: estimate the association from the error-prone exposure; estimate lambda from the calibration model X = lambda_0 + lambda·X* + epsilon; divide, beta_adjusted = beta_1/lambda.
- Worked example: Swedish Mammography Cohort, colorectal cancer, rate ratio 1.20 (95% CI 0.99 to 1.45) per 100 g/day of red meat. beta_1 = ln(1.20) = 0.18. No internal reference data; lambda = 0.51 taken from EPIC 24-hour recall data in 36 994 participants. Adjusted log hazard ratio 0.18/0.51 = 0.357, adjusted hazard ratio exp(0.357) = 1.43.
- Confidence limits by the simple method: divide each limit by lambda. Here ln(0.99) to ln(1.45) is −0.01 to 0.37, divided by 0.51 gives −0.02 to 0.73, exponentiated gives 0.98 to 2.07.
- Structural consequence of the simple method: if the unadjusted interval covers the null, the adjusted interval also covers the null. The correction changes the magnitude, never the significance verdict. Say this before an opponent does.
- Rosner's method incorporates the standard error of lambda and widens the interval further; it needs lambda's standard error to be reported, which it rarely is.
- For a categorized exposure the divisor is not lambda but the correlation coefficient between true and observed continuous exposure, sometimes called the validity coefficient (Kipnis and Izmirlian 2002).

**Decision rule**

- When no attenuation factor is available, run the sensitivity analysis across lambda from 0.3 to 0.7 and report the implied range. That is the volume's own recommendation and it is defensible.

**Failure modes**

- Using an external attenuation factor from a study with a different instrument, a different exposure distribution, or a different adjustment set. The volume calls the resulting estimate a ballpark and says it may carry bias.
- Using a self-report instrument as the reference standard. Errors in two self-report instruments correlate, which biases lambda. In nutrition this is often unavoidable except for energy, protein, potassium, and sodium, where recovery biomarkers exist.

**Mitigations**

- Label the de-attenuated estimate as a ballpark in the text, and give the lambda, its source, and the covariate mismatch between calibration and outcome models.

**What it kills in review**

- A null dietary or occupational exposure-response reported without any attenuation assessment. At lambda = 0.5 the reported slope is half the truth.

---

## Selection bias: the easiest bias to adjust and the hardest to inform

**Citation stub:** ⁴⁰⁰ IARC Sci Publ No. 171 | 2024 | Chapter 5, Tools S-1 to S-8, Table 5.1, Side Box 5.6, Examples 5.25 to 5.30

**One-line claim:** Divide each observed cell by its selection probability and the unbiased 2 × 2 table returns, A = a/s11, B = b/s10, C = c/s01, D = d/s00; the arithmetic is trivial and the four probabilities are almost never reported.

**Core mechanics**

- Selection bias in this framework is collider bias: analysis is conditioned on being in the study, so if both exposure and outcome influence selection, a non-causal path opens. If the whole source population were observed over the whole risk period there would be none.
- The condition that matters: bias arises when selection is associated with exposure and outcome jointly. Selection related to exposure alone, or to outcome alone, does not by itself bias the effect estimate.
- Response rates reduce the unknowns from four to two. Given the overall case response rate s(case) and a value for s11, then s10 = (b/s(case))/[(a + b)/s(case) − a/s11], with the analogous expression for controls (equations 5.1 and 5.2).
- Worked identification example: nested case-control study of shift work and breast cancer within the Long Island Breast Cancer Study Project reporting an implausible protective odds ratio of 0.55 (95% CI 0.32 to 0.94). Parent-study response rates 82.1% for cases and 62.8% for controls; substudy participation 87% and 83%; multiplying gives approximate overall rates of 71.4% and 52.0%. A 19-point gap between case and control participation is the quantity that licenses the sensitivity analysis.
- Dose-response restricted to the exposed as a repair: in Interphone, the odds ratio in the lowest cumulative call-time category was 0.8, consistent with non-users being less likely to participate as controls. Excluding non-users moved the top-decile glioma odds ratio from 1.40 to 1.82. Changing the reference category shifted the whole series upward by 20% to 50%.
- External prevalence comparison: opium use in the same region gave a standardized prevalence of 0.17 in the source cohort, 0.16 in neighborhood controls, and 0.23 in hospital controls. Neighborhood controls were representative for this exposure; hospital controls were not. The consequence, in two studies by one group with identical case ascertainment, was an adjusted odds ratio of 1.8 (95% CI 1.2 to 2.7) with neighborhood controls against 1.1 (95% CI 0.6 to 1.9) with hospital controls.
- Multiple control groups as designed triangulation: in a New Zealand study of phenoxy herbicides and non-Hodgkin lymphoma, general-population controls risk upward recall bias and cancer controls risk downward selection bias. The two control groups gave similar results, so neither bias was material.
- Direction rule for hospital controls: if the exposure causes the control disease, or its prevalence is higher in controls than in the source population, the odds ratio is biased downward; if the exposure prevents the control disease, or is under-represented in controls, the odds ratio is biased upward.
- Left truncation and the healthy worker survivor effect: leaving work is a time-varying confounder affected by prior exposure, so putting current employment status in an outcome regression does not remove it. Only g-methods do. The volume states the consequence bluntly: without g-methods, occupational exposure-cancer associations affected by healthy worker survivor bias will typically be attenuated. Left truncation matters most when induction or latency is short (childhood cancers, leukaemia) or when follow-up starts decades after first exposure; Vandenbroucke and Pearce show it can be removed or minimized by stratifying on time since first exposure.
- Latency arithmetic worth keeping: a design with a 10-year risk period restricted to incident exposures gives a maximum of 10 years of follow-up after first exposure, which is insufficient for most solid tumours.

**Decision rule**

- If participation rates differ by more than a few points between cases and controls, run the two-parameter sensitivity analysis rather than writing that selection bias "cannot be excluded."

**Failure modes**

- These adjustments assume the selection probabilities are correct and propagate no random error. A point estimate from them is conditional, not final.
- Low response rate alone does not prove bias. UK Biobank recruited at 5.5% and the demonstrated problem was that participation related to specific exposures and outcomes, which is a different and stronger claim.

**Mitigations**

- Report the four selection probabilities, or proxies for them, in the original paper. Side Box 5.6 makes this the concrete reporting demand.

**What it kills in review**

- A protective odds ratio for an exposure with no plausible protective mechanism, defended on the grounds that the study was population-based. Ask for the response rates by case status, then compute.

---

## Multiple-bias analysis: order matters, and it is not the order the biases occurred

**Citation stub:** ⁴⁰⁰ IARC Sci Publ No. 171 | 2024 | Section 6.4 and Annex 3; Fox, MacLehose and Lash 2021; Smith et al 2021; Ross et al 2022

**One-line claim:** Adjust for biases sequentially in the reverse order of their occurrence, usually exposure misclassification, then selection, then confounding last, and adjusting in the wrong order produces residual bias rather than a corrected estimate.

**Core mechanics**

- Default ordering logic: confounding is a feature of reality and happens first in time, so it is corrected last; selection and measurement are study artefacts layered on top.
- The overriding rule when validation data come from elsewhere, quoted in the volume from Fox and colleagues: if classification parameters were measured in a population-based setting with negligible selection bias but are being applied to a data set where selection bias is a concern, bias-adjust for selection first, even if the selection bias came after the misclassification in the data-generating process.
- Worked multiple-bias example, opium consumption and bladder cancer (Aliramaji et al 2015): cases 58 exposed and 27 unexposed, controls 117 exposed and 148 unexposed, case odds 2.15, control odds 0.79, crude odds ratio 2.72. Frequency matching on sex without subsequent adjustment for sex opened the collider path opium ← sex → S ← bladder cancer.
- The same data give a smoking-adjusted odds ratio of 1.25 from unconditional logistic regression, with stratum-specific odds ratios of 4.1 in non-smokers and 0.5 in smokers. That is substantial effect-measure modification, and a single adjusted number conceals it.
- External prevalence input for the bias factor: a national Iranian survey gave lifetime illicit drug use of 24.1% in men and 2.2% in women, which supplies the prevalence parameters for the selection-bias factor.
- Two computational routes: the pseudo-data approach, which builds a bias-adjusted table and analyses it as if it were real data and starts from the crude odds ratio; and the bias-factor bounding approach of Smith and colleagues, which starts from the confounder-adjusted odds ratio and places a lower bound on the multiple-bias-adjusted estimate. R code and spreadsheets ship with the volume as Annex 2.
- When not to bother: if the study result is positive and every key bias is expected to point toward the null, a formal multiple-bias analysis is unnecessary for hazard identification. Say that instead of doing arithmetic for its own sake.

**Decision rule**

- State the assumed order and the reason for it before presenting any multiple-bias result. The order is an assumption, and it is contestable.

**Failure modes**

- Sensitivity and specificity parameters differ depending on whether misclassification happened before or after selection. Using validation parameters from the wrong side of that boundary misadjusts.
- The whole exercise inherits the accuracy of the bias parameters. There are very few published examples, and the volume advises interpreting single-study multiple-bias analyses cautiously.

**Mitigations**

- Bound rather than point-adjust when the parameters are weak. Bounding asks for the largest bias the plausible parameter distribution permits, which is the question hazard identification actually poses.

**What it kills in review**

- A meta-analysis that stratifies by "study quality score" instead of by bias direction. Wang and colleagues found 62 tools for assessing risk of bias in observational exposure studies, roughly half producing a quality score, and none of them yields a quantitative estimate of the direction or magnitude of bias.

---

## Triangulation and bias-direction summary tables for evidence synthesis

**Citation stub:** ⁴⁰⁰ IARC Sci Publ No. 171 | 2024 | Chapter 6, Examples 6.6 to 6.8, Tables 6.4 to 6.6

**One-line claim:** Stratify the evidence by the direction of its biases rather than by design label, and where two strata are biased in opposite directions the truth is bracketed between them.

**Core mechanics**

- Triangulation worked example: red meat and colorectal cancer. Cohort studies with a single limited dietary questionnaire are assumed biased toward the null by non-differential misclassification; case-control studies are assumed biased away from the null by recall bias. Meta-estimates for highest against lowest quantile were 1.27 from cohorts and 1.36 from case-control studies, so the unbiased value is plausibly bracketed by [1.27, 1.36]. A narrow bracket is itself an argument.
- Bias summary table worked example: opium consumption and bladder cancer, 15 studies, odds ratios from 2.47 to 8.23, summary 4.07 (95% CI 3.23 to 5.12). Restricting to studies at low risk of selection bias gave 3.40 (95% CI 2.70 to 4.30); restricting to low risk of information bias gave 3.69 (95% CI 3.01 to 4.41). The association survives both restrictions, and that is the finding.
- Counter-example where triangulation was unavailable: mobile phone use and glioma. Hardell 2011 (1148 gliomas, 2438 controls) reported OR 3.2 (95% CI 2.0 to 5.1) above 2000 hours; Interphone (2708 gliomas, 2792 controls) reported mostly sub-unity odds ratios (0.7 to 1.05) with 1.40 (95% CI 1.03 to 1.89) in the top decile at or above 1640 hours. Participation was 64% of cases and 53% of controls in Interphone against 85% and 84% in Hardell. Restricting Interphone to regular users moved the top-decile estimate from 1.40 to 1.82 (95% CI 1.15 to 2.89); excluding self-reported use above 5 hours per day moved it to 1.27 (95% CI 0.92 to 1.74). Two studies of the same design cannot triangulate, and the Working Group concluded that chance, bias, or confounding could not be ruled out.
- Notation for the summary table: left arrow for bias downward, double-headed arrow for uncertain direction, blank for no substantial bias, one row per study, one column per bias domain, effect estimate in the leftmost data column.

**Decision rule**

- Build the table before the meta-analysis, not after. The table decides which sensitivity analyses are worth running.

**Failure modes**

- Assuming a bias in one study transfers to another. The volume warns that it would be surprising if the bias in one study applied perfectly to another, even in samples from the same source population.

**Mitigations**

- Where triangulation is impossible because the informative studies share a design, say so explicitly and move to multiple-bias analysis on the single most informative study.

**What it kills in review**

- Heterogeneity attributed to "differences in populations" when the studies differ systematically in control selection and participation rate.

---

## Reporting requirements: what a paper must contain for any of this to be possible

**Citation stub:** ⁴⁰⁰ IARC Sci Publ No. 171 | 2024 | Chapter 7 and Side Boxes 3.3, 3.4, 3.5, 5.6

**One-line claim:** Every method in this module has a short list of parameters it needs, almost none of them appear in a standard paper, and the fix is to report them rather than to write a qualitative limitations paragraph.

**Core mechanics**

- For confounder bounding: the probable magnitude of the confounder-outcome association in the study population, and the confounder-exposure association.
- For confounder bias adjustment: additionally, the prevalence of the confounder among the unexposed (p0) and among the exposed (p1).
- For negative control outcomes: the exposure-to-negative-control-outcome association, alongside the primary association.
- For negative control exposures: the negative-control-exposure-to-disease association adjusted for the main exposure, or within a stratum of it.
- For selection bias: the four selection probabilities s11, s10, s01, s00, or proxies allowing case and exposure distributions to be compared between study and source population.
- For misclassification: sensitivity and specificity by case status, with their confidence limits, from a validation substudy or a named external validation study.
- For measurement error in a continuous exposure: the attenuation factor and its standard error.
- The volume's framing of the underlying problem, from Lash and colleagues: human reasoning under uncertainty is fallible and is biased by previous experience, by conflicts of interest, and by a tendency to prefer exposure effects over systematic error as the explanation for an observed association.

**Decision rule**

- In peer review, ask for these parameters by name. In your own manuscripts, put them in a table and replace the qualitative limitations paragraph with the quantitative one.

**Failure modes**

- Reporting a quality score in place of bias parameters. It cannot be used for anything downstream.

**Mitigations**

- Where the parameters cannot be estimated, state the range you would need and let the reader judge plausibility. That is still quantitative.

**What it kills in review**

- The paragraph beginning "As with all observational studies, residual confounding may remain." It is unfalsifiable, it is in every paper, and it now has a replacement.

---

## Cross-examination material

- **"The study adjusted for many confounders."** Ask which are mediators and which are colliders. Adjusting for a mediator removes real effect; adjusting for a collider creates spurious effect; adjusting for a strong predictor of exposure that is unrelated to the outcome costs precision and can push a log odds ratio away from the null (Greenland, Mansournia and Altman 2016).
- **"An unmeasured confounder explains this."** Name it, then supply RR(U-D) and RR(U-E). If either is below the observed relative risk, Cornfield's condition fails and the objection collapses.
- **"The E-value shows the finding is robust."** The E-value assumes confounder prevalence of 100% among the exposed and equality of the two confounder associations. Both assumptions favor the party quoting it.
- **"Exposure misclassification was non-differential, so the true effect is at least as large."** Ask for the validation data. Where sensitivity and specificity differ by case status, the estimate can move either way, and the multidimensional grid shows it.
- **"The exposure-response curve is flat, so there is no dose effect."** Ask whether a continuous exposure was categorized. In the silica example the categorical series was flat and non-monotonic while the continuous model rose monotonically on both scales.
- **"The occupational cohort shows no excess."** Ask whether healthy worker survivor bias was handled with g-methods. Without them the association is typically attenuated. Ask whether the indirectly adjusted SMR was computed against negative control outcomes; in the aluminium smelter case that moved an SMR from 2.27 to 3.47.
- **"Response rates were adequate."** Ask for them by case status. A 71% against 52% split is enough to move an odds ratio across the null in a two-parameter sensitivity analysis.
- **"There is no association in the largest study."** Ask what the reference category is. Restricting Interphone to regular users moved the whole odds ratio series up by 20% to 50% and the top decile from 1.40 to 1.82.
- **Conflicts on the other side of the table.** This volume discloses its own: three named contributors report consultancy or expert-opinion work for the electric power industry, a plaintiff firm in a per- and polyfluoroalkyl substances matter, and plaintiffs in ethylene oxide and asbestos litigation. Disclosure is the standard, and its absence in an opposing report is a legitimate line of questioning.
