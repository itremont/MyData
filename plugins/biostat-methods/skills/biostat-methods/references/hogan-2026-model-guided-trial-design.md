# Hogan 2026: decomposing the effect of a model-guided clinical workflow (marker-strategy design)

## Citation stub

Hogan JW. Design is everything. *NEJM AI*. 2026;3(12):AIe2601363. Published online November 6, 2026. doi:10.1056/AIe2601363. PMID 42993021. Editorial (Comment) on Barnado et al, same issue. Indexed in PubMed; verified November 25, 2026. About 1,500 words, 4 references, 1 table.

## Provenance

Read in full on November 25, 2026, from the NEJM AI HTML full text (ai.nejm.org) in Ivo's browser. Table 1 was not rendered as text; its figures are taken only from the editorial's prose. The companion trial (Barnado et al) was read at abstract level only, from PubMed. Do not quote Table 1 cells or the trial's full text from this file.

## What this file holds that no other file holds

The only routed treatment of how to randomize a trial of a prediction model or AI tool so that the effect of the model's selection is separated from the effect of the action the model triggers. It carries the marker-strategy design (MSD) applied to a model-guided workflow, the algebraic decomposition of the intention-to-treat effect into a workflow effect, an action effect, and an incremental model effect, and the point that a randomly invited control subsample also repairs verification bias in the accuracy estimates.

## What it deliberately does not restate

- Sensitivity, specificity, predictive values, prevalence dependence, enrichment: `diagnostics-and-classifiers.md` (biostat-methods).
- Master protocols, basket, umbrella, platform terminology (Renfro and Sargent 2017): `adaptive-bayesian-trials.md` and `platform-trial-operations.md`.
- Intention-to-treat versus per-protocol, estimands, principal stratification for noncompliance: `survival-and-causal-inference.md`.
- Hazard ratio interpretation and non-proportional hazards: `bayesian-survival.md`.
- Decision curves, net benefit, treatment thresholds: `medical-decision-analysis` skill.
- Supersessions: none. No held number changes.

---

## 1. The argument

A prediction model changes outcomes only through the actions it triggers. "Does the model work?" therefore splits into two causal questions: does the model pick the right patients, and does the triggered action (referral, imaging, biopsy) help. A standard two-arm trial (model-guided workflow versus usual care) answers neither separately; it estimates the bundle. Barnado et al state this limit themselves: their trial tests the whole workflow, the model in isolation untested.

Hogan's thesis: name the causal effects first, then choose the randomization that identifies them. Design sets the ceiling on what any analysis can recover.

## 2. The index trial (AURA), figures as reported

| Item | Value | Source |
|---|---|---|
| Randomized | 2385 (1:1, independent of risk score) | trial abstract |
| Analyzed | 954 intervention, 1006 control (425 postrandomization exclusions, 18%) | trial abstract |
| Model | Logistic regression; action threshold predicted risk 20% or higher | editorial |
| Invited, accepted | 270 invited, 203 accepted (75%) | editorial |
| Evaluated by rheumatology at 6 months | 32% vs 17% | editorial |
| Autoimmune diagnoses, end of follow-up | 79 vs 46 (8.3% vs 4.6% of analyzed) | editorial; percentages computed here |
| Time to diagnosis | HR 1.9 (95% CI, 1.3 to 2.7), P < .001 | trial abstract |
| Median time to diagnosis among diagnosed | 43 vs 138 days | trial abstract |
| Diagnosed among those evaluated within 6 months | 23% vs 16%, P = .07 | trial abstract |

## 3. The marker-strategy modification

Keep the intervention arm (group 1) as is. In the control arm (group 0), randomly invite a fraction p for early evaluation (subgroup B) and leave the rest uninvited (subgroup A). Let mu be the proportion diagnosed by 6 months.

- Control mean: mu0 = p mu0B + (1 - p) mu0A.
- Intention-to-treat effect, decomposed (Hogan equation 1):
  Delta(p) = mu1 - mu0 = (mu1 - mu0A) - p (mu0B - mu0A).
- Set p equal to r, the fraction invited in the intervention arm (AURA: r = 270/954 = 0.28), to compare like with like (equation 2):
  Delta(r) = (mu1 - mu0A) - r (mu0B - mu0A).

Three causal effects become estimable:

1. **Workflow effect**, mu1 - mu0A: model-guided invitation versus no invitation (the risk-difference analog of AURA's contrast).
2. **Action effect**, mu0B - mu0A: invitation itself, model absent. A second randomized comparison inside the control arm.
3. **Incremental model effect**, Delta(r): model-selected invitation versus random invitation at the same invitation rate. This is the number that says whether the model earns its place.

**Worked example (hypothetical numbers, for teaching).** mu0A = 4%, mu0B = 10%, mu1 = 9%, r = 0.28. Workflow effect 5 points. Action effect 6 points. Incremental model effect = 5 - 0.28 x 6 = 3.3 points. Of the 5-point gain, 1.7 points would have come from inviting anyone at that rate; 3.3 points come from the model's choice of whom.

**Lineage.** The marker-based strategy design comes from Sargent et al 2005. Zang, Liu, and Yuan 2016 showed that the plain between-strategy comparison has low power and is valid only when the randomization ratio inside the non-marker strategy matches marker prevalence, and derived a Wald test and optimal allocation ratios. Hogan's choice p = r is the same matching condition, stated for invitation rates.

## 4. Second payoff: verification bias

Equal disease prevalence across randomized arms is expected, yet AURA recorded 79 versus 46 diagnoses. The likeliest reading is under-ascertainment in control. Sensitivity, specificity, and predictive values computed in the control arm then rest on incomplete disease verification. A randomly invited control subsample is a probability sample for verification and yields less biased accuracy estimates, provided acceptance is high.

## 5. Attack lines on the editorial and on MSD (ruthless pass)

1. **Linearity assumption.** Delta(r) treats the action effect as one number. The invitation effect varies by baseline risk; a random invitee is mostly low risk. Delta(r) then mixes "the model picks better" with "invitation helps high-risk patients more." Mitigation: stratify the random invitation by risk band and estimate band-specific action effects; report the model effect as a reweighted contrast.
2. **Acceptance differs by selection.** Model-flagged patients and random invitees may accept at different rates (AURA: 75% in the flagged group; unknown for random invitees). Mitigation: prespecify acceptance as an intermediate outcome; treat acceptance with principal stratification or report invitation (intention) effects only.
3. **Contamination.** Patient-level randomization within one health system shares providers across arms; a provider who sees invitations learns the model's logic. Bias runs toward the null. Mitigation: cluster by provider or practice, or measure provider-level spillover.
4. **Postrandomization exclusions.** AURA dropped 18% after randomization; any decomposition inherits that break in the randomization. Mitigation: register exclusion rules before randomization; analyze all randomized patients.
5. **Earlier versus more diagnosis.** A shorter time to diagnosis with more total diagnoses cannot separate faster detection of real disease from added detection (including overdiagnosis). The HR of 1.9 counts both. Mitigation: prespecify adjudicated diagnosis, severity at diagnosis, and a patient-level downstream outcome (organ damage, treatment start).
6. **Cost and capacity.** Random invitations spend specialist slots on low-yield patients. The ethics hold because control patients otherwise get no invitation and remain in usual care, yet clinic capacity must be budgeted. Mitigation: keep p small and use Zang's optimal allocation to buy power cheaply.
7. **Precision.** The action and model effects come from a subsample; their intervals will be wide at AURA's size. Mitigation: size the trial for Delta(r), the target that matters, and say so in the protocol.

## 6. Bayesian and frequentist estimation (parallel, per standing rule)

- **Bayesian.** Fit the three arm-subgroup proportions with beta or logistic models; draw mu1, mu0A, mu0B, and r jointly from the posterior; compute Delta(r) per draw. The posterior for Delta(r) carries the uncertainty in r and allows direct statements such as Pr(Delta(r) > 0). A hierarchical model across risk bands handles attack line 1 by partial pooling.
- **Frequentist.** Plug-in estimate of Delta(r) with a delta-method or bootstrap interval; Zang et al supply the Wald test and allocation optimization.
- **Consensus reading.** With weakly informative priors both should agree closely; disagreement signals sparse subgroups (small p), which is itself a design warning.

## 7. Use sections

- **Protocol writing (protocol-writer, trial design).** Any trial of an AI or model-triggered pathway in Ivo's clinic (an MRI tool flagging pseudoprogression versus progression, a methylation classifier prompting referral, an EHR alert for early palliative care): define the three estimands up front, add a random-action subsample to the control arm, set p = expected r.
- **Peer review.** When a manuscript claims "the model improved outcomes" from a two-arm trial, ask which of the three effects the design identifies; usually only the workflow effect. Ask whether accuracy metrics were computed in an arm with incomplete verification.
- **Expert witness.** An opposing claim that an AI triage tool "works" because a trial showed benefit can be met with: the trial tested the bundled workflow; the model's own contribution is unestimated. Conversely, a defense of a tool must concede the same limit.
- **Teaching (Bayes manual).** The decomposition is a clean example of "the question chooses the design." Analogy: a smoke detector trial that gives detectors to one street and nothing to the other cannot tell whether lives were saved by the detector's judgment or by the fire trucks it summoned; send fire trucks at random to some houses on the control street and you can.

## 8. Discrepancies flagged

- The editorial's reference 1 title omits "an" ("Randomized evaluation of autoimmune disease prediction model"); PubMed lists "Randomized Evaluation of an Autoimmune Disease Prediction Model". Cite PubMed's form.
- The editorial says invitations went to providers; the trial abstract says individuals were invited. Check the trial methods before citing either wording.

## Verified sources (PubMed, November 25, 2026)

1. Hogan JW. Design is everything. *NEJM AI*. 2026;3(12):AIe2601363. doi:10.1056/AIe2601363. PMID 42993021.
2. Barnado A, Moore RP, Domenico HJ, et al. Randomized evaluation of an autoimmune disease prediction model: AURA (AUtoimmune Risk Assessment). *NEJM AI*. 2026;3(12):AIoa2600112. doi:10.1056/AIoa2600112. PMID 42993025.
3. Sargent DJ, Conley BA, Allegra C, Collette L. Clinical trial designs for predictive marker validation in cancer treatment trials. *J Clin Oncol*. 2005;23(9):2020-2027. doi:10.1200/JCO.2005.01.112. PMID 15774793.
4. Zang Y, Liu S, Yuan Y. Optimal marker-strategy clinical trial design to detect predictive markers for targeted therapy. *Biostatistics*. 2016;17(3):549-560. doi:10.1093/biostatistics/kxw006. PMID 26951724.
5. Ouyang D, Hogan J. We need more randomized clinical trials of AI. *NEJM AI*. 2024;1(11):AIe2400881. doi:10.1056/AIe2400881. PMID 42932765.
6. Hogan JW, Murthy VL. Model calibration, interpretability, and decision-making with AI-based risk scores. *NEJM AI*. 2025;2(5):AIe2500297. doi:10.1056/AIe2500297. PMID 42932538. (Found during verification; not read. Candidate companion source.)

Unverified: none.
