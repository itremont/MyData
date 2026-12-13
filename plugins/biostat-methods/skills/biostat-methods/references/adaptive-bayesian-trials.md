# Adaptive and Bayesian clinical trial design

An adaptive design uses the data accumulating inside a running trial to change that trial's course — sample size, allocation ratio, eligibility, which arms survive, which phase comes next — according to rules written down before the first patient enrolls. The Bayesian perspective fits this naturally because a posterior distribution updates with every new datum, and because the quantity a monitoring committee actually wants — the probability that this trial will succeed if it continues — is a predictive probability that only exists under a Bayesian formulation. Frequentist machinery can run adaptive trials and does, but it computes error rates for a fixed procedure and then has to be repaired every time the procedure moves. This module holds the design taxonomy, the operating characteristics that must be simulated rather than derived, the failure modes that get adaptive protocols rejected, and the specific hazards of running these designs in brain-tumour populations.

## Provenance and status of this module

Three sources, unequal in weight.

**Peer-reviewed:** Berry DA, "Adaptive clinical trials in oncology," *Nature Reviews Clinical Oncology* 2012;9(4):199-207 (PMID 22064459). Everything in Part 1 comes from that article and carries a citation stub. Note that the article's own Review Criteria state: "A formal literature search for this Review was not performed." It is an expert narrative review by an author who declares an association with Berry Consultants and who designed several of the trials he describes.

**Not citable:** two sets of unpublished course notes — "Characteristics and Principles of Adaptive Trial Designs" (presenter Jeongsun Park) and "Ch 4. Common Types of Adaptive Trial Designs" (presenter Chungsoo Kim). Part 2 is built from these. Their factual claims have not been independently verified against primary literature. They carry no citation stub anywhere in this module and are attributed inline as "course notes." Do not cite them in a protocol, a manuscript, or a report.

**Everything else:** any claim I introduce that appears in none of the three files is tagged `[not from the source files — verify before citing]`. Part 3 and Part 4 contain most of those tags, by design.

**Regulatory, added 8 August 2026:** the January 2026 FDA draft Bayesian guidance was read in full from the agency PDF and is the sole source for the full entry in section C of Part 5. It is a draft; nothing in it is binding.

This module is built to be extended. The protocol for adding sources is at the bottom, along with the specific literatures it is currently missing.

---

## Part 1 — Berry 2012: the oncology case for adaptive design

## Adaptive clinical trials in oncology

**Citation stub:** Berry DA | Nat Rev Clin Oncol | 2012;9(4):199-207 | doi:10.1038/nrclinonc.2011.165 | PMID 22064459

**One-line claim:** Oncology phase III trials are large, slow, expensive, and succeed only a third of the time, and a single prospectively specified adaptive trial using Bayesian predictive probabilities and longitudinal biomarkers can answer the population, dose, regimen, and confirmation questions together at a fraction of the patient cost.

**Core mechanics**

- The failure baseline. Only 34% of phase III oncology drug trials with results announced from 2003 to 2010 achieved statistical significance in their primary end points. Phase III is the most expensive and historically one of the riskiest parts of drug development, and registration trials are growing in size, duration, and expense even for orphan indications.
- The cost of the traditional arm structure. Because tradition demands substantial statistical power for every question, adding one more experimental arm to a conventional phase III trial requires increasing the sample size by more than 50%. Sponsors avoid that cost by guessing dose and schedule from little or no information about the trial's clinical end point — and the guess is frequently wrong. Berry's point is that the traditional design makes the same selection with *no* information, while the adaptive design makes it with partial information.
- Regulatory backdrop. FDA's Critical Path Initiative (2004) named biomarker development and streamlining of clinical trials as the two most important areas for improvement (2006 update). CDER and CBER issued draft adaptive-design guidance in 2010; EMA issued its "Reflection Paper on Methodological Issues in Confirmatory Clinical Trials Planned with an Adaptive Design" in 2007. CDRH has encouraged Bayesian adaptive approaches since FDAMA 1997's "least burdensome" language, and more than 25 successful Premarket Approval Applications have taken a Bayesian approach; CDRH issued Bayesian guidance for industry in 2010.
- Uptake. A PhRMA Adaptive Design Working Group was established in 2005. Biswas et al. describe 195 clinical trials designed between 2000 and 2005 from the Bayesian adaptive perspective at MD Anderson. NIH and FDA jointly funded a regulatory-science grant for designing and running adaptive clinical trials in neurology, with an explicit goal of identifying and removing barriers.
- Pre-specification and simulation. FDA guidance and the EMA reflection paper require that all adaptations in registration trials be completely specified before the trial starts, at the design stage, so operating characteristics can be assessed — and the same requirement applies to early-phase trials. In all but the simplest adaptive designs, calculating operating characteristics requires computer simulation. Simulate the trial repeatedly and record the outcomes; a record of 10,000 simulated trials gives accurate distributions of type I error, power, sample size, trial duration, and drug quantity used.
- Adaptation timing. The number of time points at which adaptation can occur is itself a design parameter, ranging from a single interim analysis to continuous monitoring, with the database updated at each decision point — for instance, when the next patient enters.
- Auxiliary markers, not surrogates. Berry defines "auxiliary markers" as markers correlated with and predictive for the primary end point, and argues that the requirement for markers to be "validated" is detrimental to research. Prediction need not be perfect. If a marker turns out to have no relation to the end point, the trial's own data will show that, and little is lost; the cost of a useless marker is logistical burden plus some loss of inferential ability. Markers can be adaptively validated inside the trial.
- Longitudinal modelling of survival. The inferential focus stays on the clinical end point — usually overall survival, sometimes progression-free survival. PFS is a natural auxiliary marker because it correlates with overall survival, but survival post-progression (SPP = OS − PFS) cannot be ignored. SPP is variable but has a predictable probability distribution, so an efficient adaptive design can be built on accruing PFS by modelling SPP through OS = PFS + SPP, even when the definitive analysis is a logrank test on overall survival alone.
- Predictive probability in practice — CALGB 49907. Capecitabine versus standard chemotherapy for delaying recurrence in primary breast cancer at age 65 or older. NCI required a maximum sample size of 1,800 patients for non-inferiority power, but accrual to 1,800 was known to be difficult, so liberal interim predictive probability calculations were built in starting at the 600th patient: "a Bayesian statistical design was used with a range in sample size from 600 to 1,800 patients." These were not boundary-crossing interims; the decision to stop enrollment rested on a prediction that further follow-up would likely give a meaningful answer. At the first interim (600 enrolled) the predictive-probability criterion was met with only 40 events. The DSMB stopped accrual per protocol at a final sample size of 633. Results were announced two years later with 95 events, and the prediction held: capecitabine was compellingly inferior.
- Seamless phase I–II. Huang et al. combined toxicity and efficacy questions in one trial, addressing dose finding on toxicity and efficacy of two agents in combination, concurrently versus sequentially. With three candidate doses per agent, the phase I aspect defines admissible dose combinations within schedule using any 2D dose-finding algorithm — 3+3 or continual reassessment. The lowest doses of both agents are admissible initially for both schedules. The published snapshot shows 10 admissible dose–schedule assignments, four concurrent and six sequential; patients are adaptively randomized among admissible doses to map the dose–efficacy relationship while keeping assignment consistent with observed toxicity.
- Seamless phase II–III. Two variants. *Inferentially seamless*: first-stage patients on the same regimens with the same primary end point are counted in the final analysis, raising power and lowering total sample size, helped by the longer follow-up of early-accrued patients. But selection of better-performing therapies or better-responding subpopulations in stage one inflates the overall type I error rate, so the final analysis must be adjusted — meaning first-stage patients are not fully counted after all — and the adjustment and operating characteristics generally require simulation. *Operationally seamless*: the two stages are analyzed separately, phase II results can be announced and published while confirmation accrues, and monitoring stage-one outcomes after the switch has no impact on the type I error of the phase III component because those patients are not in the confirmation stage. The switch happens during accrual, so some patients enrolled just before the decision contribute nothing to it; add interim analyses in the confirmatory phase to absorb post-switch information.
- The automaton requirement. Sponsors must prospectively set the decision rules that drive the phase switch — "programming an automaton" — because they will not see unblinded data at the decision. In an inferentially seamless trial, blinding must hold throughout and only the DSMB sees the data; the End of Phase II meeting with FDA occurs before the trial completes. The DSMB must accept the automaton's decision unless it judges the decision unsafe for patients. Data used for adaptation must be collected and transmitted in real time; delayed collection, submission, and analysis erase the advantage.
- I-SPY2, the prototype. A multicenter phase II drug-screening process in neoadjuvant breast cancer, run with drugs from many companies against a common control. Primary end point is pathologic complete response at surgery, roughly 5 months after chemotherapy starts. Control chemotherapy is 12 weeks of a taxane followed by four cycles of doxorubicin–cyclophosphamide; experimental agents are added to the taxane portion and must have adequate phase I safety data in combination with a taxane. Up to six treatment arms including control run at any one time. Three experimental drugs were in the trial at publication, from different sponsors, with more than 10 other companies holding more than 20 drugs in the queue. Data become accessible on the I-SPY portal after 6 months of sponsor exclusivity, and some companies without drugs in the trial have contributed funding.
- I-SPY2 biomarker structure. The population is partitioned into eight subtypes by hormone-receptor status, HER2 status, and MammaPrint signature. Prevalences from I-SPY1: MammaPrint-negative — HER2+/HR+ 16%, HER2+/HR− 7%, HER2−/HR+ 23%, HER2−/HR− 6%; MammaPrint-positive — HER2+/HR+ 4%, HER2+/HR− 10%, HER2−/HR+ 6%, HER2−/HR− 28%. Because individual subtypes are too sparse for separate inference, covariate analysis borrows across subtypes: every HER2-positive patient informs efficacy in all HER2-positive subtypes. Disposition decisions are made on 10 biomarker signatures — combinations of subtypes that make biological sense — with estimated prevalences: 1 (All) 100%, 2 (HR+) 49%, 3 (HR−) 51%, 4 (HER2+) 37%, 5 (HER2−) 63%, 6 (MP+) 48%, 7 (HR−,HER2−, i.e. triple-negative) 34%, 8 (HR−,HER2+) 17%, 9 (HR+,HER2+) 20%, 10 (HR+,HER2−) 29%. Signatures overlap and nest: signature 1 contains all others; signature 10 sits inside 2, 5, and 1.
- I-SPY2 adaptive randomization and graduation rules. Randomization is adaptive across arms within biomarker subtypes, with better-performing arms in a subtype assigned to that subtype's patients with greater probability, so better therapies move through faster and get more exposure to responding subtypes. The algorithm continuously computes each regimen's predictive probability of success in a 300-patient phase III confirmatory trial. A regimen **graduates** when that predictive probability of statistical significance in phase III reaches 85% for any signature, provided the regimen has been assigned at least 60 patients in total; all patients on it continue treatment and follow-up. A regimen is **dropped for futility** when its predictive probability falls below 10% for all 10 signatures. If the maximum of 120 patients assigned to a regimen across all subtypes is reached, assignment stops but treatment and follow-up continue. Final analysis declares superiority within a signature at predictive probability of success of at least 85% in a 300-patient trial. The target effect is a signature that at least doubles the odds ratio of pCR versus control.
- I-SPY2 imaging as the longitudinal predictor. MRI tumour volume during treatment is the auxiliary marker. It is not perfectly correlated with pCR but has predictive ability shown in I-SPY1, and that I-SPY1 relationship was built into I-SPY2 as a statistical model that I-SPY2's own data then refine. As patients reach surgery, the observed MRI-to-pCR relationship updates the model, which then predicts pCR for patients who have had at least one MRI but no surgery yet. Patients are followed for longer-term secondary end points including overall survival.
- I-SPY2 operating characteristics. There are as many as five important types of power in this design, because the final analysis declares superiority or not within each of 10 signatures. If the truly responsive subset is triple-negative disease (signature 7), concluding signature 7 is the clean success; concluding signature 5 (HER2-negative) is mixed, correct in containing triple-negative but wrong in also containing HR-positive/HER2-negative disease where the regimen fails; concluding superiority for signatures 2, 4, 8, 9, or 10, which do not contain the true signature, is a pure type I error. The type I error rate in I-SPY2 is controlled to be no greater than 10%, and verifying that requires simulation accounting for the many types of multiple comparison in the trial.
- Efficiency claims. Comparing several agents to a single shared control saves up to 40% of patient resources at the phase II stage with five experimental arms. Taking an agent into phase III in a biomarker-defined responding subset may make the phase III sample size, duration, and expense an order of magnitude smaller. The next generation of such trials would have each agent enter with its own putative signature, and k agents with k distinct targets define 2^k subtypes.
- Costs Berry concedes. Logistics are more complicated than in traditional trials. Outcome data driving adaptation must land in a central database during accrual and follow-up, and that database must connect to the software that assigns treatment — not standard for many CROs or for the information systems of NCI's Cooperative Groups at the time. Dose-ranging trials may need more drug on hand at all sites to preserve flexibility. Start-up costs and time to reach agreement with regulators are higher, though a sponsor's second adaptive trial is faster than its first.

**Decision rule**

- Consider an adaptive design when several questions must be answered at once — population, dose, regimen, combination, and confirmation — and when the alternative is a fixed design that answers one of them and guesses the rest. Before choosing, compare candidate adaptive designs against a fixed design on sample size, cost, duration, accuracy of conclusions, and how well each sets up the next trial.
- Adaptation pays only when information arrives fast enough to act on. If end points are long in coming, either adapt on an auxiliary marker with demonstrated predictive ability, or accept that there is little to gain.
- Use predictive probability, not a boundary crossing, when the decision is "will further follow-up produce a meaningful answer" rather than "has significance been reached." Predictive probabilities based on available data without assuming particular parameter values are available only from a Bayesian perspective.
- Frequentists can use the machinery too: build the design from the Bayesian perspective, obtain its frequentist operating characteristics by simulation, then tune the design until those characteristics are acceptable.

**Failure modes**

- **Response-adaptive randomization may be the wrong tool even on its own terms.** Berry presents adaptive randomization as both more efficient and better for patients. The standing counter-argument, associated with Korn and Freidlin, is that in two-arm trials equal randomization frequently treats *more* patients on the better arm across the whole enterprise — because it reaches the answer with a smaller trial, and every patient outside the trial then benefits sooner — while also being statistically more efficient for the primary comparison; the patient-level benefit of RAR is small and situational, and can be negative. `[not from the source files — verify before citing]` Berry does not engage this critique anywhere in the article.
- **Type I error inflation under adaptation is real and Berry treats it as a solved bookkeeping problem.** He states plainly that selecting better-performing therapies or better-responding subpopulations in the first stage of an inferentially seamless trial inflates the overall type I error rate and requires adjustment. He does not quantify the uncorrected inflation for any design, and he reports I-SPY2's controlled rate as ≤10% — an order of magnitude above the conventional two-sided 5% — without dwelling on what a screening-level error rate means when the output feeds a 300-patient confirmatory trial.
- **Drift and time-trend confounding.** When allocation ratios change over calendar time, any secular change in the enrolled population, supportive care, imaging criteria, or site mix becomes confounded with treatment assignment, because arms are no longer contemporaneously balanced. I-SPY2 changes allocation continuously, adds and drops agents mid-trial, and compares agents accrued in different calendar windows against a common control. `[not from the source files — verify before citing]` The article does not address time trends.
- **Operating characteristics are only as good as the simulation assumptions.** Every performance number Berry quotes — the ≤10% type I error, the five types of power, the 40% saving, the order-of-magnitude phase III reduction — is the output of simulations run under assumed response rates, assumed subtype prevalences taken from I-SPY1, an assumed MRI-to-pCR relationship, and an assumed accrual rate. Change the assumed truth and the operating characteristics change. Simulation validates a design against a scenario list, not against reality.
- **Regulatory and operational acceptance is not guaranteed and costs time.** Berry lists the real obstacles: real-time data flow into a central database wired to the randomization engine, capability many CROs and cooperative groups lacked, greater drug supply at every site, higher start-up cost, and additional time to secure regulator agreement — including an End of Phase II meeting held before the trial is unblinded, which shifts burden onto the agency as well as the sponsor. Barriers exist at every actor: investigators, patients, regulators, IRBs, statisticians, and journals.
- **The author is an advocate, and the article is structured as advocacy.** Berry declares an association with Berry Consultants. He designed CALGB 49907 ("when designing the trial we knew"), built the I-SPY2 model ("we built a statistical model into I-SPY2"), and the seamless phase I–II design he features was developed with him as co-author. The Review Criteria state that no formal literature search was performed and that the content summarizes the author's own work and experience. Read every efficiency figure as a proponent's estimate from his own simulations, not as an independent synthesis.

**Mitigations**

- Against the RAR critique: run the head-to-head simulation yourself. Compare fixed 1:1 against your RAR scheme on power, expected sample size, number of trial patients on the inferior arm, *and* time to answer; adopt RAR only when it wins on the metric you will be asked to defend, and pre-specify a floor on allocation to the control arm so the comparator never starves. `[not from the source files — verify before citing]`
- Against type I error inflation: simulate the entire trial under the global null — Berry states this explicitly for the inferentially seamless case — report the uncorrected and corrected rates side by side, and justify any nominal level above 5% by naming the confirmatory step that follows.
- Against drift: include calendar time or enrollment period as a covariate in the analysis model, keep a concurrently randomized control throughout rather than borrowing from non-contemporaneous controls, and pre-specify a sensitivity analysis restricted to contemporaneous comparisons. `[not from the source files — verify before citing]`
- Against simulation fragility: simulate across a scenario grid spanning pessimistic, planned, and optimistic truths — including the scenario where the auxiliary marker has *no* relation to the end point, which Berry notes the trial will itself reveal — and report the worst cell, not the planning cell. Berry's stated method is 10,000 simulated trials per scenario.
- Against operational failure: settle the data pipeline before the protocol is finalized — real-time transmission, a central database wired to the assignment software, site training, and drug supply sized for maximum flexibility — and budget for the longer first-time regulatory cycle, which shortens on subsequent adaptive trials by the same sponsor.
- Against the advocacy problem: treat Berry as the strongest statement of the case *for* adaptive design and pair it with an independent source before relying on any number in a protocol or a report. Verify each figure against the primary trial publication rather than the review.

**What it kills in review**

- A phase III oncology protocol that fixes dose and schedule on early-phase data with no relation to the phase III end point and then defends the choice as conventional. The convention makes the same selection with no information; a seamless design makes it with partial information and reports how much.
- A single-arm or two-arm phase II screening trial proposed to evaluate one agent in an unselected population, when a shared-control multi-arm structure saves up to 40% of patient resources at five experimental arms and delivers a biomarker signature to carry into confirmation.
- Any adaptive protocol submitted with analytic power calculations and no simulation report. Operating characteristics for all but the simplest adaptive designs cannot be computed in closed form, and both FDA guidance and the EMA reflection paper require complete pre-specification so those characteristics can be assessed.

---

## Part 2 — Design taxonomy and operating principles

All of Part 2 comes from the two sets of course notes unless a claim is tagged otherwise. Nothing here is citable.

The course notes define the adaptive design by two properties: use of accumulating interim data in the form of interim analyses, and a pre-specified plan for how the design adapts. Both must hold. A conventional fixed-sample trial performs a single analysis when the planned sample size is reached, and modifications to it happen as unplanned ad hoc protocol amendments — which the notes correctly frame as the thing adaptive design is meant to replace. Adaptations apply from phase I through phase III and concentrate on three design elements: sample size, allocation ratio, and eligibility criteria.

| Family | What adapts | Trigger | Principal risk |
|---|---|---|---|
| Sequential design | Whether the trial or an arm continues | Interim test statistic crosses a pre-specified threshold for superiority, futility, or harm | Inflated false-positive rate from repeated looks; biased treatment-effect estimate at stopping |
| Sample size re-assessment | Target sample size or number of events | Interim variance, event rate, conditional power, or Bayesian predictive power below plan | Leakage of the interim effect estimate; operational bias; a misleading estimate from small partial data (unblinded case) |
| Minimisation (covariate-adaptive randomisation) | Allocation probability for the next patient | Covariate imbalance among already-enrolled patients on pre-specified prognostic factors | Balance guaranteed only on known chosen factors; allocation concealment is hard, raising complexity and cost |
| Response-adaptive randomisation | Allocation ratio between arms | Interim outcome data favouring one arm | Unequal group sizes and consequent loss of power; contested efficiency and ethical claims |
| Adaptive enrichment | Eligibility criteria | Interim signal that a biomarker-defined subgroup carries the benefit | A false enrichment decision destroys generalizability; recruitment pool shrinks; cost rises |
| Seamless design | Which phase the trial is in | Pre-specified decision rule at the phase-switch point | Type I error inflation when stage-one data are reused (inferentially seamless); administrative and infrastructure load |

### Sequential designs

**Definition.** Designs permitting early termination based on interim analyses. At each interim a test statistic is computed and the trial or a specific arm stops if it crosses a predefined threshold. Stopping can be for superiority, for futility, or for harm. The course notes make one point worth keeping: when the design's assumed treatment effect *underestimates* the truth, the planned sample size exceeds what is needed, and interim superiority looks are then valuable specifically for reducing expected sample size.

**Frequentist implementation.** Conditional power — the probability that the final result will be statistically significant at the planned final sample size, given the data observed at the interim and assuming a specified treatment effect. Boundary families named in the course notes are Pocock, O'Brien–Fleming, and Haybittle–Peto. The three differ in how they spend alpha across looks: Pocock uses a constant nominal significance level at every look, making early stopping easy but leaving a substantially attenuated critical value at the end; O'Brien–Fleming spends almost nothing early and nearly the full alpha at the final look, so early stopping requires an extreme result and the final test is close to the unadjusted one; Haybittle–Peto fixes a stringent constant nominal level at each interim (conventionally P < 0.001) and leaves the final analysis essentially unadjusted. `[not from the source files — verify before citing: the course notes name the three boundaries but describe none of them.]`

**Bayesian implementation.** Bayesian predictive probability — the probability of eventual trial success at the future sample size, given current data and the assumed priors. The course notes state that this is less prone to misinterpretation than conditional power and that Bayesian rules are increasing in trial research, and that trial simulation is performed under the null-effect scenario. Berry's CALGB 49907 is the worked instance: predictive probability calculations from the 600th patient, stopping at 633 of a planned maximum 1,800 with 40 events. Posterior probability rules — stop when the posterior probability that the treatment effect exceeds some threshold passes a cut-off — are the other standard Bayesian monitoring form. `[not from the source files — verify before citing.]`

**Documented challenges.** The course notes list the false error rate associated with stopping and bias in the estimate of the treatment effect, then assert that if the burn-in period is adequately large the bias is generally small, and that ethical and efficiency considerations should outweigh the concerns. The first two are correct. The last two are unsupported assertions and are attacked in Part 3.

### Sample size re-assessment

**Definition.** Sample size assumptions are usually taken from historical studies and are frequently wrong. Sample size re-assessment re-estimates the target sample size or number of events mid-trial to preserve power, and the course notes frame its purpose specifically as reducing false negatives from underpowered trials.

**Frequentist implementation.** Conditional power computed at the interim, with the sample size increased to restore conditional power to a target. Blinded re-assessment estimates the nuisance parameters only — variance of a continuous endpoint, or the overall event rate — from pooled interim data without revealing group assignment. Unblinded re-assessment uses the interim treatment-effect estimate itself.

**Bayesian implementation.** Bayesian predictive power, used the same way: re-set the sample size so the predictive probability of success reaches a target. The course notes name conditional power and Bayesian predictive power together as the two options for determining the new sample size.

**Documented challenges.** Leakage of information about the decision — the fact that a sample size increased tells observers something about the interim effect. Operational bias, because investigators' behaviour may change once they infer the interim state. And for unblinded re-assessment, a misleading interim treatment-effect estimate based on small partial data. The distinction that matters and that the notes do not draw: blinded re-assessment of a nuisance parameter has negligible effect on type I error, while unblinded re-assessment based on the observed effect requires an adjusted test statistic or a pre-specified promising-zone rule to preserve it. `[not from the source files — verify before citing.]`

### Minimisation and covariate-adaptive randomisation

**Definition.** Allocation adapts to minimise imbalance in pre-specified prognostic factors between groups. The treatment assignment of each newly enrolling patient is determined from the characteristics of the patients already enrolled.

**Frequentist implementation.** The course notes describe none. Standard practice is to compute, for each candidate assignment, a total imbalance score across the pre-specified factors and assign the arm minimising it — with a random element (assign the minimising arm with probability p < 1) so the sequence is not deterministic — and then to analyse with the minimisation factors included as covariates, or with a randomisation-based test. `[not from the source files — verify before citing.]`

**Bayesian implementation.** Not addressed in either source. Covariate balance is a design-stage device and does not require a posterior; the Bayesian contribution is at analysis, where the same prognostic factors enter the model as covariates. `[not from the source files — verify before citing.]`

**Documented challenges.** Because the procedure depends on known baseline factors, its theoretical properties for balancing *unknown* factors are unclear. If unimportant prognostic factors are chosen, the resulting balance is irrelevant to inference. Practically, allocation concealment is difficult and needs a secure allocation system, raising complexity and cost.

### Response-adaptive randomisation

**Definition.** Allocation ratios shift preferentially toward the arm with the more favourable interim outcome, using both past treatment assignments and patient responses to set the allocation probability for the next patient. The course notes motivate it clinically: clinicians often find randomisation uncomfortable and in tension with patient care, and patient willingness to enter a randomised trial varies; RAR puts more patients on the apparently superior treatment, which the notes call ethically appealing.

**Frequentist implementation.** Not described in the course notes. Classical schemes are urn and play-the-winner rules and their generalisations; frequentist operating characteristics for any of them come from simulation, not closed form. `[not from the source files — verify before citing.]`

**Bayesian implementation.** Berry's I-SPY2 is the concrete design: randomisation is adaptive across arms *within biomarker subtypes*, with better-performing arms in a subtype assigned with greater probability, and disposition governed by the predictive probability of success in a 300-patient phase III trial — graduate at 85% for any of 10 signatures with at least 60 patients assigned, drop at below 10% across all 10, cap assignment at 120.

**Documented challenges.** The course notes list unequal balance of patients, unspecified "statistical challenges," and the claim that "No RCTs have examined the effect of response adaptive randomization (2018)." The first is real — unequal allocation costs power for the primary comparison at fixed total n. The second is not a challenge, it is a placeholder. The third is stale and wrong-headed, and Part 3 deals with it.

### Adaptive enrichment

**Definition.** Modification of eligibility criteria based on an interim analysis, restricting future enrolment to a narrower and more responsive group. Typically driven by predictive biomarkers such as gene mutations. If interim evidence suggests the biomarker-positive subpopulation carries the benefit, the trial either excludes biomarker-negative patients or reduces their enrolment proportion — the positive group is "enriched."

**Frequentist implementation.** Not described in the course notes. The standard apparatus is a closed testing procedure over the full population and the subgroup hypotheses, combined with a conditional error function or a combination test across stages, so that alpha is preserved regardless of which population is carried forward. `[not from the source files — verify before citing.]`

**Bayesian implementation.** Not described in the course notes. Berry's structure is the practical answer: define a fixed set of biologically sensible signatures in advance, borrow strength across overlapping subtypes by covariate analysis so sparse subtypes remain estimable, and drive enrichment by predictive probability of confirmatory success within each signature. In I-SPY2 the 10 signatures overlap and nest, and the design's type I error is controlled at ≤10% by simulation over that entire comparison structure.

**Documented challenges.** Dependence on baseline biomarker status being available and reliable. A smaller eligible pool, making recruitment harder. Added trial cost. And loss of generalizability if the trial makes a false enrichment decision — restricting to a subgroup that was not in fact the responsive one, and never learning that the excluded patients would have benefited.

### Seamless designs

**Definition.** A direct transition from one trial phase to the next without interruption, most often phase IIB/III, reducing total development time.

**Frequentist implementation.** Operationally seamless — the phases are analysed separately, so the later analysis carries no inheritance from the earlier one and standard phase III inference applies. Inferentially seamless — data from both phases enter the analysis, and the selection made at the switch inflates type I error, so the final analysis must be adjusted and the whole trial simulated to quantify both the inflation and the adjustment (Berry).

**Bayesian implementation.** Predictive probability at the switch point, computed on the accumulated first-stage data, is the natural decision rule for whether to proceed, which arm to carry, and how large the confirmatory stage should be. Berry's diabetes example runs the first five adaptation types together: adaptive randomisation across seven doses plus placebo plus an active comparator, with the first stages aiming to identify the dose or doses for the confirmatory stage and to determine the confirmatory sample size.

**Documented challenges.** The course notes name two: early data must be analysed and interpreted fast enough to inform the transition, and the administrative and infrastructure demands are substantial. Berry adds the operational specifics — real-time data transmission, DSMB-only access to unblinded data in the inferentially seamless case, prospectively programmed switch rules because the sponsor cannot see the data, and an End of Phase II meeting with the regulator held before the trial completes.

### Planning and operating workflow

The course notes give a two-phase workflow. **Planning:** review background information, including relevant clinical context and historical data; construct realistic scenarios and run statistical trial simulations; discuss and repeat the simulations as needed; finalize the design; then establish the pre-specified interim analysis plan. **Operating:** enrol subjects; pass through the burn-in period; conduct interim analyses; review the statistical rules if the target sample size is not met; adapt the protocol if required; determine whether the trial can terminate, either because target size is reached or stopping rules are met; conduct the final analysis. Safety and adverse-event monitoring runs regardless of design.

The interim analysis plan must specify the endpoint, the statistical analyses, the decision rules, and the timing and frequency of interim analyses — plus how the interim data will be used, who performs the analyses, and who reviews them. The course notes emphasise that interim analyses are comparative and unblinded, sometimes breaking treatment groups to compare arms for efficacy and safety, and that unblinded analysis is not always necessary — total events observed can be used to re-estimate sample size without unblinding.

### The burn-in period

The course notes define it as a pre-specified initial phase in which patients are enrolled and assigned using a fixed allocation ratio, typically 1:1, before any adaptive analysis or design change occurs. Its purpose is to accumulate enough data for reasonable precision and to keep the trial from making inappropriate adaptations on early, noisy data. That is the whole justification, and it is a good one: the variance of an interim effect estimate at small n is large enough that an unconstrained adaptive rule will chase noise. The notes' closing summary lists the timing of the first interim analysis — the burn-in — as one of the items that must be pre-specified and transparently reported, alongside endpoints, statistical methods, stopping criteria, and the number and frequency of later analyses.

### Operational bias and access control

The course notes are blunt about the mechanism: knowledge of interim data affects stakeholders — sponsor, investigators, site staff — and thereby biases study operations. The control is access limitation. Access to interim data is restricted to preserve scientific credibility and minimise operational bias, pre-specified plans live in the protocol, DSMB charter, and statistical analysis plan, and no ad hoc changes are permitted. The counterpart obligation falls on sites: data must be entered cleanly and on time, or the interim analysis cannot be conducted properly. That in turn puts a training and education burden on participating sites, which the notes list as a genuine limitation of adaptive designs. Berry's version of the same control is stronger — in an inferentially seamless trial, blinding is maintained throughout, only the DSMB sees data, and the sponsor's decision rules are programmed in advance precisely because the sponsor will never be privy to the unblinded interim.

### The a-priori simulation requirement

Regulatory agencies, ethics boards, and funding agencies require a priori evaluation of statistical properties — the course notes name demonstration of expected type I error rate control specifically. The reason simulation is mandatory rather than optional is stated plainly in the notes: for these designs it is not possible to derive closed-form expressions, so trial simulation is required to evaluate statistical properties including expected sample size, type I error rate, and power. Berry says the same from the regulatory side: in all but the simplest adaptive designs, calculating operating characteristics involves computer simulation, and both the FDA guidance and the EMA reflection paper require complete pre-specification of adaptations at the design stage so those characteristics can be assessed.

Simulation also serves design *selection*, not just design validation. The course notes make this the core of "simulation-guided trial planning": clinical designs are not one-size-fits-all, every design has advantages and disadvantages, and multiple design candidates should be simulated during the planning phase so the most effective one is chosen before enrolment starts. The quantities to simulate are sample size, type I error rate, power, other performance characteristics, estimated treatment effects, and the number of patients assigned to each group. Berry's method is the operational recipe: simulate the trial many times, record the outcomes of interest each time, and read the distributions off a record of 10,000 simulated trials.

---

## Part 3 — What the course notes get wrong or leave out

The notes are a competent survey of design *names*. They are not sufficient to design, defend, or attack an adaptive trial, and several of their claims would not survive a hostile statistical reviewer. Seven problems, in order of how badly each would hurt you.

**1. "No RCTs have examined the effect of response adaptive randomization (2018)" is stale and misframed.** Even taken at face value it is a claim about a literature as of 2018, presented in an undated teaching note with no citation. Worse, it frames the RAR question as empirically untouched when the actual state of the field is an active, unresolved methodological dispute conducted largely in simulation. The central critique — that in two-arm trials fixed equal randomisation typically produces a smaller trial, a faster answer, and therefore more patients treated well overall, while RAR loses efficiency for the primary comparison and can, under drift, produce a *worse* allocation than 1:1 — has been argued for years against proponents including Berry. `[not from the source files — verify before citing]` **Add:** the Korn and Freidlin critiques, the published replies, and the specific conditions under which RAR wins (many arms, shared control, screening rather than confirmation, large true effect differences). **Why it matters:** if you propose RAR in a protocol and cannot state the counter-argument and why it does not apply to your design, the reviewer supplies it for you and the design dies.

**2. The notes never quantify type I error inflation — anywhere.** They say a "false error rate associated with stopping" exists and stop. No number for the inflation from repeated looks without adjustment, no comparison of Pocock against O'Brien–Fleming against Haybittle–Peto in terms of alpha spent per look and the resulting attenuation of the final critical value, no statement of the inflation from unblinded sample size re-estimation, no statement of the inflation from subgroup selection in an enrichment or inferentially seamless design. Berry supplies the direction but no magnitude either. **Add:** the standard table of uncorrected type I error against number of equally spaced interim looks, the alpha-spending characterisation of each boundary family, and worked type I error under an unadjusted unblinded sample size increase. `[not from the source files — verify before citing]` **Why it matters:** "type I error is inflated" is an assertion. "Five equally spaced looks at nominal 0.05 give a true rate above 0.14 unadjusted" is an argument, and it is the argument that decides whether a protocol is approved.

**3. Multi-arm multi-stage and platform, basket, and umbrella designs are missing entirely.** The taxonomy stops at six single-question families. It contains no design in which multiple experimental arms are tested against a shared control with arms entering and leaving over time, which is exactly the structure of Berry's own I-SPY2 — the notes list "seamless design" and never describe the master-protocol architecture that makes the modern adaptive literature interesting. **Add:** MAMS designs and their alpha control across arms and stages; platform trials with a perpetual shared control; basket trials (one agent, many histologies, one biomarker) and umbrella trials (one histology, many agents by biomarker); and the distinct multiplicity problem each creates. `[not from the source files — verify before citing]` **Why it matters:** the designs a neuro-oncology investigator will actually be asked to join are platform trials, and the notes give no vocabulary for evaluating one.

**4. Estimation bias after early stopping is named once and then waved away.** The notes list "bias in the estimate of the treatment effect" and immediately assert that "if the size of the burn-in period is adequately large, the bias is generally small," with no definition of adequate, no magnitude, no dependence on the stopping boundary, and no reference. That is false as a general claim: a trial stopped early for efficacy stops precisely because the interim estimate is extreme, so the naive maximum-likelihood estimate at stopping is biased away from the null, and the bias is largest for aggressive early-stopping boundaries and for trials stopped at the first look. **Add:** the conditional-on-stopping bias, and the standard corrections — median-unbiased estimation on the sample-space ordering, bias-adjusted point estimates, and exact confidence intervals ordered by stage — plus the recommendation that stopped trials report both naive and adjusted estimates. `[not from the source files — verify before citing]` **Why it matters:** the effect size from a trial stopped early at the first interim is the number that goes into the label, the guideline, the meta-analysis, and the expert report. If it is inflated and uncorrected, everything downstream inherits the inflation.

**5. The regulatory guidance landscape is absent.** The notes say "regulatory agencies, ethics board, funding agencies require a priori evaluation" without naming a single document. Berry names the 2010 FDA CDER/CBER draft adaptive design guidance, the 2007 EMA reflection paper, the 2010 CDRH Bayesian guidance for medical devices, FDAMA 1997, and the Critical Path Initiative. Berry's citations are to *draft* 2010 guidance and are now more than a decade old. **Add:** the current FDA adaptive design guidance for drugs and biologics and the current FDA guidance on master protocols, with their actual requirements for simulation reports, pre-specification, and independence of the adaptation committee. `[not from the source files — verify before citing]` **Why it matters:** a protocol reviewer's first question is which guidance you are conforming to. "Regulators require it" is not an answer.

**6. Informative dropout and endpoint maturity — the two problems that break adaptive oncology trials — are not mentioned.** The notes treat interim data as if it were a clean random sample of the final data. It is not. Patients who leave the trial because they are deteriorating are informatively censored, which biases the interim estimate in the direction that drives the adaptation; and at an early interim the observed events are dominated by fast progressors, so the interim hazard ratio can differ systematically from the mature one. Berry addresses the adjacent problem — that end points long in coming leave little to adapt on — and gives the auxiliary-marker and OS = PFS + SPP solution, but the notes carry none of it. **Add:** informative censoring as a threat to interim validity, the immortal-time and maturity problems for time-to-event interims, and the requirement that the interim model be specified on the same scale as the final analysis. `[not from the source files — verify before citing]` **Why it matters:** in a brain-tumour trial with slow accrual and steroid-dependent dropout, this is the single most likely reason an adaptive decision is wrong.

**7. "Ethical advantage" is stated as settled fact and it is contested.** The notes list, under Advantages, that adaptive design allows treatment to be halted early and minimises the number of subjects exposed to the less effective treatment, and under sequential-design challenges they write that "Ethical and efficiency consideration should outweigh the concerns" — an instruction, not an analysis. The RAR section repeats it: more patients on the superior treatment is "ethically appealing." The counterposition is that the ethical unit of account is not the trial's patients but all future patients, that a smaller and faster fixed trial gets the answer sooner and therefore treats more people correctly, and that an RAR trial which reaches a wrong or underpowered conclusion harms everyone downstream. **Add:** an explicit statement of both ethical framings — in-trial patient benefit against total patient benefit — and the requirement that any protocol claiming ethical advantage quantify it by simulating patients-treated-well under each design. `[not from the source files — verify before citing]` **Why it matters:** an IRB will accept "ethically appealing" as rhetoric. A methodological reviewer will not, and neither will opposing counsel.

Three smaller defects worth fixing while you are in there. The notes call minimisation a form of randomisation but never mention that pure minimisation is deterministic and therefore predictable unless a random component is added — which is why their own "allocation concealment is difficult" challenge exists. The notes claim adaptive designs "improve statistical power to detect true treatment effect" as a general property; adaptation improves *expected* efficiency under some scenarios and costs power under others, notably unequal allocation from RAR at fixed total n. And the notes' interim-analysis section never distinguishes the DSMB from the independent statistical analysis centre from the sponsor, which is the structural control that makes access limitation real rather than aspirational — Berry's version, where the sponsor programs an automaton because it will never see the data, is the standard to state.

---

## Part 4 — Applying this in neuro-oncology

- **Accrual is the binding constraint, so design for expected sample size, not maximum sample size.** Berry's CALGB 49907 is the template: NCI required a maximum of 1,800 for non-inferiority power, everyone knew 1,800 was unreachable, and the Bayesian predictive-probability design specified a range of 600 to 1,800 and stopped at 633 with 40 events. A glioma trial written with a fixed n that the disease incidence cannot deliver fails silently; the same trial written with a pre-specified predictive-probability stopping rule delivers an interpretable answer at the n you can actually accrue.
- **Borrow strength across arms and subgroups rather than analysing rare strata separately.** Berry's I-SPY2 handles subtypes with prevalences as low as 4% by covariate analysis that borrows across subtypes — every HER2-positive patient informs every HER2-positive subtype — and by making disposition decisions on 10 overlapping, biologically sensible signatures rather than eight sparse cells. IDH-mutant versus IDH-wildtype, MGMT-methylated versus unmethylated, and grade strata in a brain-tumour platform have the same sparsity problem and the same solution. `[not from the source files — verify before citing: the mapping to neuro-oncology subgroups is mine, not Berry's.]`
- **Historical-control borrowing needs a discount, and the discount must be pre-specified.** Recurrent glioblastoma has an unusually deep bank of historical control data, which makes a Bayesian design with an informative prior on the control arm tempting. The honest version specifies how much historical information the prior is worth in patient-equivalents, and down-weights it — power prior, commensurate prior, or a robust mixture with a vague component — so that when the historical and concurrent controls disagree the prior discounts itself. `[not from the source files — verify before citing: neither Berry nor the course notes discuss historical borrowing or discount priors.]`
- **Pseudoprogression is an adaptive-design hazard, not merely a reporting nuisance.** Berry's whole longitudinal apparatus depends on an imaging-derived auxiliary marker predicting the primary end point — MRI tumour volume predicting pCR, with the I-SPY1 relationship built in and refined by I-SPY2's own data. Post-chemoradiation MRI in glioblastoma predicts the opposite of what it appears to for a substantial fraction of patients, so an adaptive rule that reads early radiographic change as treatment failure will drop effective arms. Do not adapt on radiographic response in the first months after radiation, and if you must, model the pseudoprogression rate explicitly and simulate the design under the worst plausible rate. `[not from the source files — verify before citing: pseudoprogression is not discussed in any of the three sources.]`
- **Central, blinded, real-time response assessment is a design requirement, not a quality-assurance nicety.** The course notes state that interim analyses require clean, timely site-entered data and that this burdens sites with extra training; Berry states that data driving adaptation must flow into a central database wired to the assignment software, and that delayed collection erases the advantage. In brain-tumour trials the adaptation-driving variable is a radiologist's call on a contrast-enhancing lesion. Fund central review and build the pipeline before the protocol is signed.
- **Decide in advance which endpoint drives adaptation and which drives the conclusion, and model the gap between them.** Berry's rule is that the inferential focus stays on the clinical end point while adaptation runs on an auxiliary marker, joined by OS = PFS + SPP with survival post-progression modelled from its predictable distribution. In glioblastoma, survival post-progression is long relative to PFS and heavily shaped by salvage therapy, so a design that adapts on PFS and concludes on OS must carry an explicit SPP model or it will over-adapt on a signal that OS never confirms. `[not from the source files — verify before citing: the specific claim about glioblastoma SPP magnitude and salvage-therapy dependence.]`
- **The platform-trial precedent in neuro-oncology exists and is the obvious structure to argue from.** Berry notes that the I-SPY2 process was being extended to melanoma, colorectal cancer, non-cancer diseases, and comparative-effectiveness settings, and that NIH and FDA jointly funded a regulatory-science grant specifically for designing and running adaptive clinical trials in neurology. GBM AGILE is the direct descendant of that lineage — a Bayesian adaptive platform trial in glioblastoma with a shared control, biomarker-defined signatures, and graduation rules of the I-SPY2 type. `[not from the source files — verify before citing: GBM AGILE is named nowhere in the three sources; verify its design parameters against its own protocol publication before quoting any of them.]`
- **A Bayesian interim rule buys something specific when accrual is slow: it answers the question the committee is actually asking.** A frequentist boundary answers "has the evidence crossed a threshold at this look," and every additional look costs alpha that must be spent from a fixed budget. A predictive probability answers "given what we have and how much more we can realistically get, will this trial ever produce an answer" — which is precisely the question in a disease where the difference between 600 and 1,800 patients is the difference between five years and never. That is why CALGB 49907 stopped at 633 with a *correct* prediction of a negative result rather than accruing to a maximum that would not have changed the conclusion.
- **Set a floor on control-arm allocation before proposing response-adaptive randomisation.** In a rare tumour with a shared-control platform, an adaptive allocation that starves the control arm leaves every arm comparison underpowered and every graduation decision fragile. Berry's own I-SPY2 keeps control as one of up to six arms throughout and caps assignment to any regimen at 120 patients, with graduation requiring at least 60 assigned; adopt the same structure — a permanent, protected control and a per-arm floor and cap — and simulate the design at the accrual rate you will actually achieve, not the one in the grant.
- **Write the simulation report as a deliverable, and simulate the null.** The course notes are unambiguous that closed-form expressions do not exist for these designs and that regulators, ethics boards, and funders require a priori demonstration of type I error control by simulation; Berry's practice is 10,000 simulated trials per scenario and, for the inferentially seamless case, simulating the entire trial to obtain type I error. For a neuro-oncology adaptive protocol, simulate at minimum: the global null; the planned effect; a null-with-drift scenario in which control outcomes improve over calendar time; a scenario where the biomarker signature is wrong; and a scenario at half the assumed accrual rate. Report the worst cell.

---

## Extending this module

1. **Extract the source's own numbers before writing anything.** Thresholds, sample sizes, simulated type I error and power, event counts, prevalences, predictive-probability cut-offs, and the number of simulation replicates. Paraphrase loses the argument; the numbers are the argument.
2. **Write to the standard entry template used throughout this skill:** citation stub, one-line claim, core mechanics, decision rule, failure modes, mitigations, what it kills in review. Failure modes must include the genuine controversies in the field, not only the author's own caveats, and every failure mode gets a paired mitigation.
3. **Verify the citation resolves via PubMed before adding it.** Confirm author, journal, year, volume, pages, and DOI against the record — do not trust a citation copied out of another paper's reference list.
4. **Record the PMID, or state plainly that none exists.** FDA and EMA guidance documents, ICH documents, and most methodological monographs have no PMID; write "no PubMed record — regulatory guidance, cite by document title and date" rather than leaving the field blank or inventing an identifier.
5. **Append to `references/citations-ama.md` and to the coverage ledger in `SKILL.md`,** with the module name and the verification status in the same row format as existing entries.
6. **Where new material contradicts what is already here, edit in place.** Do not append a second account. If a primary source contradicts one of the course-notes claims in Part 2, rewrite the Part 2 text, move the corrected claim under a citation stub, and delete the corresponding item from Part 3 — Part 3 is a list of gaps, and it should shrink as the module grows.

### Priority gaps to fill next

- **The response-adaptive randomisation controversy.** Korn EL and Freidlin B on the limitations of RAR in two-arm trials, Berry's published replies, and the simulation literature establishing when RAR wins and when equal randomisation dominates. This is the single largest hole; Part 3 item 1 and Part 4's control-arm floor both depend on it.
- **Current FDA adaptive design guidance for drugs and biologics, plus FDA master-protocol guidance,** and the EMA equivalents. Berry cites only the 2010 draft and the 2007 reflection paper. Needed for the simulation-report requirements, the pre-specification standard, and the independence requirements for adaptation committees.
- **Platform-trial methodology and the GBM AGILE protocol specifically.** Master-protocol architecture, perpetual shared controls, alpha allocation across arms entering and leaving, and time-trend adjustment. GBM AGILE is the neuro-oncology worked example and its design publication should be extracted number-for-number.
- **Bayesian hierarchical borrowing: power priors, commensurate priors, exchangeability-nonexchangeability mixtures, and robust mixture priors.** This is the machinery behind both I-SPY2's borrowing across subtypes and any credible use of historical glioblastoma controls, and Part 4 asserts it without a source.
- **Bayesian dose-finding: the continual reassessment method, escalation with overdose control, and the Bayesian logistic regression model with overdose control.** Berry names 3+3 and continual reassessment in passing and neither source explains any of them; a module claiming to cover phase I through phase III adaptation cannot leave dose-finding as a citation.
- **Estimation after early stopping.** Median-unbiased estimators, bias-adjusted point estimates, and stage-ordered exact confidence intervals, with worked magnitudes of the naive bias by boundary family and stopping stage. Required to close Part 3 item 4.

---

## Part 5 — The contested ground and the literatures this module now names

### Provenance of this part

Assembled from PubMed records and whatever full text PubMed Central would release on 7 August 2026. Not from PDFs supplied by the user. No source file was read from disk.

**Read in full text (PMC):** Wathen & Thall 2017; Lee, Chen & Yin 2012; Robertson, Lee, López-Kolkovska & Villar 2023; Freidlin & Korn 2013; Berry SM, Broglio, Groshen & Berry DA 2013; Hobbs, Carlin, Mandrekar & Sargent 2011; Yuan, Hess, Hilsenbeck & Gilbert 2016 (BOIN). Quantities attributed to these seven are taken from their own text.

**Known only from abstract and PubMed metadata:** Korn & Freidlin 2011; Korn & Freidlin 2017; Korn & Freidlin 2022; Thall, Fox & Wathen 2015; Hey & Kimmelman 2015; Thall & Wathen 2007; Villar, Wason & Bowden 2015; Saville & Berry 2016; Renfro & Sargent 2017; Adaptive Platform Trials Coalition 2019; Alexander et al 2018 (GBM AGILE); Wen et al 2026 (GBM AGILE regorafenib); Alexander et al 2019 and Rahman et al 2023 (INSIGhT); Cho et al 2023; Ibrahim et al 2015; Neuenschwander et al 2010; Schmidli et al 2014; O'Quigley, Pepe & Fisher 1990; Babb, Rogatko & Zacks 1998; Neuenschwander, Branson & Gsponer 2008; Ji et al 2010; Zhou, Yuan & Nie 2018.

**Known only from title and metadata — no abstract exists in the PubMed record:** Berry DA 2011 (the JCO reply to Korn & Freidlin); Yuan & Yin 2011 letter with Korn & Freidlin's author reply; Woodcock & LaVange 2017; Berry SM, Connor & Lewis 2015. For these four I state the bibliographic fact and nothing about their contents except where a full-text source I did read characterises them, in which case the characterisation is attributed to that source, not to the original.

**Not indexed in PubMed at all:** every FDA guidance, the EMA reflection paper, the ICH E20 draft, Ibrahim & Chen's original 2000 power-prior paper, and Liu & Yuan's original 2015 BOIN paper. Regulatory titles and dates were checked against the issuing agencies' own pages; the two statistics papers were not verifiable through any tool available here and are marked accordingly.

Every claim built from an abstract alone carries `[abstract-level — verify against full text before citing]`.

---

### A. Response-adaptive randomization: the case against

Read this section as an open dispute. The empirical work settles less than either side claims.

## Outcome-adaptive randomization: is it useful?
**Citation stub:** Korn EL, Freidlin B | J Clin Oncol | 2011;29(6):771-776 | doi:10.1200/JCO.2010.31.1423 | PMID 21172882
**One-line claim:** In two-arm trials with a control, outcome-adaptive randomization buys nothing over 1:1 that a fixed 2:1 ratio would not buy more cheaply.
**Core mechanics**
- Compares outcome-adaptive randomization against fixed 1:1 and fixed 2:1 in randomized phase II and phase III with a short-term binary outcome. `[abstract-level — verify against full text before citing]`
- Metrics are required sample size, the number of patients with an inferior outcome, and the proportion with an inferior outcome. `[abstract-level — verify against full text before citing]`
- Restricted deliberately to the case where one arm is a control, not two experimental arms. `[abstract-level — verify against full text before citing]`
- Conclusion under equal accrual: no benefit to outcome-adaptive randomization over 1:1; use 1:1. `[abstract-level — verify against full text before citing]`
- Conclusion when the adaptive design is expected to raise accrual because patients and clinicians prefer a higher chance of the experimental arm: use a fixed 2:1, not adaptation. `[abstract-level — verify against full text before citing]`
- Lee, Chen and Yin, whose full text I did read, quote this paper's own summary judgment: outcome-adaptive randomization is "inferior to 1:1 randomization in terms of acquiring information for the general clinical community and offers modest-to-no benefits to the patients on the trial." That is Lee et al's quotation of Korn & Freidlin, verified in Lee et al's text.
- I could not retrieve the article's tables. The specific expected counts of patients assigned to the inferior arm, and the specific percentage power loss, are **not** reproduced here because I could not read them. Do not attribute numbers to this paper on my authority.
**Why it matters here**
- This is the paper the module's Part 3 item 1 and Part 4's control-arm floor were both waiting on.
- Its recommendation — if you want more patients on the experimental arm, fix the ratio rather than adapt it — is the cheapest available answer to the accrual argument for RAR, and it costs no operating characteristics.
- It scopes the debate correctly: the target is two-arm, control-anchored trials. It says nothing about five-arm platforms, which is where the argument actually lives now.
**Failure modes**
- Binary short-term endpoint only; glioblastoma OS is neither.
- The equal-accrual assumption does the work. If the adaptive design genuinely accrues faster, the comparison changes and the paper says so.
- Restricting to the two-arm control-anchored case leaves the multi-arm platform question open, and Berry's reply exploits exactly that gap.
**Mitigations**
- Re-simulate the recommendation for a time-to-event endpoint before importing it into a survival trial.
- Make the accrual assumption an explicit, stated design input and simulate both branches.
- Do not cite this paper as evidence about multi-arm platforms. Cite Wathen & Thall 2017 for that.

## Adaptive clinical trials: the promise and the caution
**Citation stub:** Berry DA | J Clin Oncol | 2011;29(6):606-609 | doi:10.1200/JCO.2010.32.2685 | PMID 21172875
**One-line claim:** Berry's published reply, in the same issue that carried Korn & Freidlin.
**Core mechanics**
- PubMed classifies it as Editorial and Comment, paired to Korn & Freidlin's article in J Clin Oncol 2011;29(6). Confirmed.
- **The PubMed record carries no abstract.** I have the title, authorship, journal, volume, issue, pages and DOI, and nothing else from the source itself.
- Two full-text sources I did read characterise its argument. Lee, Chen and Yin write that Berry, "while acknowledging the added complexity of AR, contended that the benefits are limited but real in two-arm trials, that these benefits can be more evident in trials with more than two arms, and that AR can shorten the time of cancer drug development and better identify responding patient populations."
- Wathen and Thall write: "Berry has argued that the greatest advantages of AR over ER may be obtained in multi-arm trials."
- Both characterisations are second-hand. They are the strongest version of the pro-RAR case available to me without the original.
- Robertson et al quote Berry (their page reference, in their text) as describing RAR as "a middle ground between the community benefit and the individual patient benefit" which "because of this" is "subject to attack from either side."
**Why it matters here**
- It is the canonical reply and any expert-witness account of the controversy that omits it is one-sided.
- The multi-arm claim it makes is the claim that Wathen & Thall 2017 was built to test, and the test partly vindicates it.
- The "attacked from either side" framing is the honest description of where this literature sits.
**Failure modes**
- Citing Berry's specific arguments from my summary would be citing Lee et al and Wathen & Thall, not Berry.
- Editorials carry no simulation and no operating characteristics.
**Mitigations**
- Obtain the PDF before quoting Berry directly; until then attribute every characterisation to the secondary source.

## On the usefulness of outcome-adaptive randomization (letter, with Korn & Freidlin's rejoinder)
**Citation stub:** Yuan Y, Yin G; author reply Korn EL, Freidlin B | J Clin Oncol | 2011;29(13):e390-e392; author reply e393 | doi:10.1200/JCO.2010.34.5330 | PMID 21422433
**One-line claim:** The rejoinder exists and is bibliographically real, but it is not separately indexed.
**Core mechanics**
- PubMed indexes one record, typed Comment and Letter, authored by Yuan and Yin, with the pagination string "e390-2; author reply e393". Confirmed.
- The Korn & Freidlin rejoinder occupies page e393 of the same issue. **It has no PMID of its own.** Searching Korn and Freidlin as authors across every RAR-related record returns nine items and this is not among them.
- **The record carries no abstract.** I have no content from either the letter or the rejoinder.
- Lee, Chen and Yin's full text notes that "additional letters to the editor provided further support for ER over AR," which is consistent with an exchange, not evidence of its content.
**Why it matters here**
- The rejoinder is the third move in the exchange and a witness asked whether the authors answered their critics can now answer with a citation.
- The absence of a separate PMID is itself the practical point: cite it as an author reply within the Yuan & Yin record, never as a standalone article.
**Failure modes**
- Constructing a PMID for the rejoinder. There is none.
- Assuming Yuan & Yin argued against RAR. Yuan and Yin are Bayesian adaptive-design authors; the letter is far more likely a defence. I do not know.
**Mitigations**
- Retrieve pages e390-e393 as a single PDF before characterising either side.

## Practical Bayesian adaptive randomisation in clinical trials
**Citation stub:** Thall PF, Wathen JK | Eur J Cancer | 2007;43(5):859-866 | doi:10.1016/j.ejca.2007.01.006 | PMID 17306975
**One-line claim:** The source of the "TW" tempering rule that almost every subsequent RAR simulation uses as its exemplar.
**Core mechanics**
- Presents Bayesian adaptive randomisation as a compromise between conventional randomisation and treating each patient by physician preference. `[abstract-level — verify against full text before citing]`
- Illustrated by a hypothetical example and then by a randomised trial in unresectable soft tissue sarcoma. `[abstract-level — verify against full text before citing]`
- The mechanism, as reconstructed from Lee et al's and Wathen & Thall's full text: randomisation probability is the posterior probability of superiority raised to a power `c`, then normalised. `c = 0` gives equal randomisation; `c = ∞` gives deterministic play-the-winner.
- The signature Thall–Wathen choice is `c = n / (2N)`, so tempering starts near equal randomisation and reaches `c = 0.5` only at the end of accrual. Verified in Lee et al's full text.
- The sarcoma trial is almost certainly SARC 002 (Maki et al, J Clin Oncol 2007;25(19):2755-2763, PMID 17602081), which assigned 73 of 122 patients (60%) to gemcitabine-docetaxel and 49 (40%) to gemcitabine alone under Bayesian adaptive randomisation. That trial record is verified; the linkage to this methods paper is my inference. `[abstract-level — verify against full text before citing]`
**Why it matters here**
- Every criticism of "RAR" in the Korn–Freidlin and Thall–Fox–Wathen literature is in practice a criticism of a specific rule, and this is usually the rule.
- The tempering exponent is a design lever, not a fixed property of adaptation. Fixing `c` is a protocol decision with quantified consequences.
**Failure modes**
- Treating "adaptive randomization" as one thing. It is a family, and the family members differ by an order of magnitude in their operating characteristics.
**Mitigations**
- Name the rule and its parameters in the protocol. "Bayesian adaptive randomisation" without `c`, without a burn-in, and without clipping bounds is not a specification.

## Worth adapting? Revisiting the usefulness of outcome-adaptive randomization
**Citation stub:** Lee JJ, Chen N, Yin G | Clin Cancer Res | 2012;18(17):4498-4507 | doi:10.1158/1078-0432.CCR-11-2555 | PMID 22753588
**One-line claim:** Read in full text; the most even-handed simulation in the dispute, and the one that shows early stopping erases most of the difference.
**Core mechanics**
- Two-arm binary outcome, control response 0.2, experimental varied 0.05 to 0.95, type I error 10%, power 90%, 500,000 simulations per configuration.
- Sample size required to hit those errors: **134 under equal randomisation, 184 under the aggressive adaptive rule AR2** (`c = (n/N)^(1/10)`, chosen "to produce a larger contrast when comparing the performance of AR versus ER": `c` starts at 0 but reaches 0.87, 0.93 and 0.97 at 25%, 50% and 75% of accrual). AR1 is the Thall–Wathen `c = n/(2N)` rule, which reaches only 0.5 at the end of the trial.
- Randomisation probabilities were clipped to [0.1, 0.9] in all adaptive arms.
- Allocation actually achieved to the experimental arm at experimental response rates of 0.05, 0.2, 0.4, 0.6: **32.5%, 50%, 67.5%, 76.2% for AR1; 19.3%, 50%, 80.6%, 85.9% for AR2.**
- Relative gain in overall response rate for AR2 over equal randomisation, no early stopping: **18%, 12%, 20%, 24%** at experimental response 0.05, 0.4, 0.6, 0.8.
- With efficacy and futility stopping added, maximum sample sizes become **190 (ER), 208 (AR1), 274 (AR2)**, and average sample sizes at experimental response 0.05/0.2/0.4/0.6 are **85.5/162.8/84.0/35.5 for ER versus 134.7/237.5/110.0/39.2 for AR2**. Adaptation is *more* expensive in expectation once stopping rules exist.
- **With early stopping and sample size expanded to 274, the relative gain in overall response rate for adaptation over equal randomisation falls below 5% in every setting tested.**
- Survival endpoint: 170 patients under ER versus 180 (AR1) and 218 (AR2) for 10% type I error and 80% power. Gains in in-trial median survival for AR2 were 15% and 20% at hazard ratios 0.5 and 3 without expansion, falling to 7% or less after expanding ER to 218.
- Three-arm version: ER needs up to 231, AR1 up to 255, AR2 up to 321. ER had the smallest average sample size and fewest non-responders in 6 of 11 scenarios.
- The authors state explicitly that "AR is more prone to the danger of population drift" and that adaptation is "more likely to result in a biased estimate of the treatment difference than ER."
**Why it matters here**
- The 5% residual advantage under early stopping is the single most decision-relevant number in this literature. Any adaptive protocol with interim efficacy and futility rules has already spent most of what adaptation could have paid.
- The paper is the clean statement of the patient-horizon logic: equal randomisation wins when the population outside the trial dwarfs the population inside it; adaptation wins when it does not. Glioblastoma sits closer to the first case than a rare paediatric tumour does.
- Its own recommended mitigations — homogeneous eligibility, a minimum floor on control allocation, block adaptation, covariate adjustment — are the mitigations to write into a protocol.
**Failure modes**
- The 18-24% response-rate gains apply only without early stopping. Quoted alone they overstate the case for adaptation by roughly fourfold.
- Type I error is set at 10%, not 5%. Numbers do not transfer to a confirmatory setting unaltered.
- No time-trend scenario was simulated; drift is discussed but not quantified here.
**Mitigations**
- Always quote the with-early-stopping row alongside the without.
- Re-derive at 5% two-sided before using in a registrational argument.
- Get the drift magnitude from Korn & Freidlin 2022 and Robertson et al 2023, which do quantify it.

## Statistical controversies in clinical research: scientific and ethical problems with adaptive randomization in comparative clinical trials
**Citation stub:** Thall P, Fox P, Wathen J | Ann Oncol | 2015;26(8):1621-1628 | doi:10.1093/annonc/mdv238 | PMID 25979922
**One-line claim:** The two-arm indictment: adaptation can unbalance the trial toward the *inferior* arm, and it inflates the estimated effect.
**Core mechanics**
- 200-patient two-arm trial, four Bayesian adaptive rules against an equally randomised group-sequential design. `[abstract-level — verify against full text before citing]`
- Reported harms: "a high probability of a sample size imbalance in the wrong direction... wherein many more patients are assigned to the inferior treatment arm, the opposite of the intended effect." `[abstract-level — verify against full text before citing]`
- Also: "a greatly overestimated actual treatment effect difference and smaller power to detect a treatment difference." `[abstract-level — verify against full text before citing]`
- "This estimation bias becomes much larger if the prognosis of the accrued patients either improves or worsens systematically during the trial." `[abstract-level — verify against full text before citing]`
- The magnitude of the wrong-direction imbalance is not in the abstract. **Robertson et al 2023, whose full text I did read, report it as "up to 43% for the parameter values considered" for imbalances exceeding 20 patients out of a maximum of 200, under Thompson sampling.** That 43% figure is verified in Robertson et al, describing Thall/Fox/Wathen's result.
- Full text is not released by PMC (PMC4511222 returns an empty body).
**Why it matters here**
- The wrong-direction imbalance is the finding that surprises clinicians, and it is the finding an opposing expert will use.
- The estimation bias, not the power loss, is the deeper problem: a trial can be positive and still report an effect size no confirmatory trial will reproduce.
- Its drift claim is the direct antecedent of Korn & Freidlin 2022.
**Failure modes**
- Two-arm only. Wathen & Thall 2017 shows the two-arm result does **not** transfer to multi-arm.
- The four rules studied are specific; Robertson et al show other rules have wrong-direction imbalance probabilities of 0.01 or less.
**Mitigations**
- Pair this citation with Wathen & Thall 2017 whenever the design has more than two arms; the same group published the correction.

## A simulation study of outcome adaptive randomization in multi-arm clinical trials
**Citation stub:** Wathen JK, Thall PF | Clin Trials | 2017;14(5):432-440 | doi:10.1177/1740774517692302 | PMID 28982263
**One-line claim:** Read in full text; in five-arm trials the common adaptive rules collapse, one clipped rule survives, and running a multi-arm trial without a control is close to worthless.
**Core mechanics**
- Five-arm Bayesian designs, binary outcome, Beta(0.20, 0.80) priors, maximum N of 250 or 500, **burn-in of the first 50 patients equally randomised, exactly 10 per arm**, then adaptation. Futility drops an arm if Pr(π_k > π_C + 0.20 | data) < 0.01. Selection threshold calibrated per design to hold overall false-positive probability at 0.05.
- Four adaptive rules compared to equal randomisation: AR(1,0) (Thompson sampling with burn-in), AR(0.5,0), AR(n/2N,0) (the Thall–Wathen tempering), and **AR(1,0.10)** — Thompson sampling with allocation probabilities clipped to [0.10, 0.90].
- Least-favourable configuration, one arm at 0.40 against control 0.20, N = 250: **probability of correctly selecting the superior arm is 0.44 to 0.48 for AR(1,0), AR(0.5,0) and AR(n/2N,0), versus 0.67 for AR(1,0.10) and 0.66 for equal randomisation.**
- Cause named explicitly: the unclipped rules "get stuck" early. Mean sample size on the superior arm was 23 to 35 for the unclipped rules, one with a 95% interval of (11, 70), against 72 with 95% interval (37, 110) under equal randomisation.
- AR(1,0.10) put a mean of **127 patients** on the superior arm versus **70** under equal randomisation — 57 extra patients on the better treatment — while holding correct-selection probability. Both ER figures are reproduced as printed: the paper gives the ER mean on the superior arm as 72 when comparing it with the unclipped rules and as 70 two paragraphs later, and its own "57 extra patients" arithmetic uses 70.
- Wrong-direction imbalance in the multi-arm setting **reverses**: Pr(n_C ≥ n_k + 10) was **0.05 for AR(1,0.10) versus 0.23 for equal randomisation**, because equal randomisation keeps feeding the control arm after experimental arms are dropped. The authors state plainly: "results of the two arm case cannot be extended to the multi-arm setting."
- At N = 500 under the least-favourable configuration, correct selection is **0.87 for AR(1,0.10) and 0.85 for ER**, against 0.77, 0.67 and 0.53 for the tempered, 0.5-power and Thompson rules. AR(1,0) "would require more than double the sample size to obtain the same" performance.
- Staircase scenario (0.20, 0.25, 0.30, 0.35, 0.40) with a control and N = 250: best-arm selection about 0.65-0.67. **Without a control arm, best-arm selection falls to 0.19-0.26 at N = 250 and only 0.33-0.39 at N = 500**, for every randomisation method.
- Verdict in the authors' own words: "for multi-arm trials, AR(1,0), AR(0.5,0), and AR(n/2N,0) should not be used"; and "conducting a multi-arm trial without a control arm may be a waste of resources."
- The paper explicitly does **not** simulate drift, and names platform designs with arms entering mid-trial as unfinished business.
**Why it matters here**
- This is the paper that makes the multi-arm platform case defensible: clipped Thompson sampling with a burn-in delivers a large patient-allocation benefit at no cost in correct selection.
- It is also the paper that kills the unclipped rules, which are the ones most often written into protocols.
- The no-control finding is decisive for any glioblastoma platform: a shared, permanently protected control is not a nicety, it is the difference between a 0.65 and a 0.22 chance of finding the best arm.
**Failure modes**
- Binary outcome, no drift, no arms entering mid-trial — precisely the three features a real platform has.
- The clipping bound is not arbitrary: the authors note AR(0.5, 0.20) would be close to equal randomisation in a five-arm trial, so the bound must be tuned to the number of arms.
- Every threshold was recalibrated per design to equalise false-positive rate. A design that fixes the threshold at 0.95 instead does not inherit these results.
**Mitigations**
- Specify burn-in size, clipping bounds and per-design threshold calibration in the protocol, and re-simulate at your arm count.
- Simulate drift and mid-trial arm entry yourself; the authors say nobody had.
- Protect the control arm allocation by construction.

## Are outcome-adaptive allocation trials ethical?
**Citation stub:** Hey SP, Kimmelman J | Clin Trials | 2015;12(2):102-106 | doi:10.1177/1740774514563583 | PMID 25649106
**One-line claim:** The ethical premise of adaptation does not survive scrutiny in two-arm or early-phase studies.
**Core mechanics**
- Argues the claimed ethical advantage — better accommodation of clinical equipoise, better informed consent, less exposure to sub-optimal care — "does not stand up to careful scrutiny in the setting of two-armed studies and/or early-phase research." `[abstract-level — verify against full text before citing]`
- Grants that 1:1 is "the default, and most efficient, allocation scheme." `[abstract-level — verify against full text before citing]`
- Keywords on the record: equipoise, therapeutic misconception. The therapeutic-misconception charge is the sharp end — an unbalanced ratio invites the participant to read the trial as treatment. `[abstract-level — verify against full text before citing]`
- Full text is not released by PMC (PMC4482671 returns an empty body).
**Why it matters here**
- It removes the ethics argument as a free move. If adaptation costs power, it must be justified on grounds other than "it is kinder," at least in two-arm and phase I/II settings.
- The scope limitation is deliberate and is the opening the pro-RAR side uses.
**Failure modes**
- Says nothing about multi-arm platforms with a shared control, where the calculus differs.
- An ethics essay, not a simulation. It cannot tell you what a design does.
**Mitigations**
- Read alongside Robertson et al's section 3.6, which argues equipoise is a multi-agent state and that a 50/50 split is not what clinical equipoise requires.

## Adaptive clinical trials: advantages and disadvantages of various adaptive design elements
**Citation stub:** Korn EL, Freidlin B | J Natl Cancer Inst | 2017;109(6):djx013 | doi:10.1093/jnci/djx013 | PMID 28376148
**One-line claim:** Korn and Freidlin's element-by-element taxonomy: interim monitoring good, biomarker adaptation promising, outcome-adaptive randomization not worth it.
**Core mechanics**
- "Classical interim monitoring... has long been known to be extremely useful." `[abstract-level — verify against full text before citing]`
- Phase II/III designs "can be very effective (especially in the setting of multiple experimental treatments and a reliable intermediate end point)" but force early commitment to the phase III question. `[abstract-level — verify against full text before citing]`
- On RAR: "it increases trial complexity and duration without offering substantial benefits to the patients in the trial." `[abstract-level — verify against full text before citing]`
- Master protocols "can be especially efficient in the biomarker setting." `[abstract-level — verify against full text before citing]`
- Worked through BATTLE-2, I-SPY 2 and FOCUS4. `[abstract-level — verify against full text before citing]`
- Full text is not released by PMC (PMC6279284 returns an empty body).
**Why it matters here**
- It is the sceptics' one-stop citation and it does not reject adaptive design — it partitions it. That partition is the honest framing for a report.
- The "increases duration" charge is separate from the power charge and often forgotten: adaptation lengthens trials.
**Failure modes**
- Abstract-level only; the paper's own numbers are unavailable to me.
- 2017 vintage; predates the platform-trial reporting standards and the GBM AGILE readouts.
**Mitigations**
- Pull the full text for the BATTLE-2 and I-SPY 2 critiques before relying on them.

## Time trends with response-adaptive randomization: the inevitability of inefficiency
**Citation stub:** Korn EL, Freidlin B | Clin Trials | 2022;19(2):158-161 | doi:10.1177/17407745211065762 | PMID 34991348
**One-line claim:** The fixes for drift bias cost more efficiency than the drift does — and they cost it whether or not drift occurs.
**Core mechanics**
- States RAR "is inefficient as compared to a fixed 1:1 randomization ratio in terms of increased required sample size." `[abstract-level — verify against full text before citing]`
- Drift sources named: changes in the accrued patient population, changes in evaluation methods, changes in concomitant treatment. `[abstract-level — verify against full text before citing]`
- Analysis methods that fix the bias — time-block stratification, re-randomization tests — "can eliminate this bias." `[abstract-level — verify against full text before citing]`
- The load-bearing claim: those methods "cause a large additional inefficiency of response-adaptive randomization, **regardless of whether a time trend actually exists**." `[abstract-level — verify against full text before citing]`
- Magnitude of that additional inefficiency is not in the abstract and is not reported here.
**Why it matters here**
- This is the drift argument in its strongest form, and it is the argument that matters most for a perpetual platform trial where calendar time is measured in years.
- It converts drift from a contingent risk into an unconditional design tax: you pay for the fix even in the world where you did not need it.
- In glioblastoma the drift sources are live — RANO criteria revisions, MGMT assay drift, shifting salvage practice, TTFields uptake.
**Failure modes**
- A Commentary. Whatever simulation backs it is not in the abstract.
- It does not address whether control-protected or clipped rules escape the tax; Robertson et al say some do.
**Mitigations**
- Read against Robertson et al section 3.4, which reports that "RAR procedures that protect the allocation to the control arm are particularly robust" to the time trends they studied.

## Response-adaptive randomization in clinical trials: from myths to practical considerations
**Citation stub:** Robertson DS, Lee KM, López-Kolkovska BC, Villar SS | Stat Sci | 2023;38(2):185-208 | doi:10.1214/22-STS865 | PMID 37324576
**One-line claim:** Read in full text; the counter-review that shows most of the standard indictment is an indictment of two particular rules, not of adaptation.
**Core mechanics**
- Wrong-direction imbalance, their own new two-arm simulation, control 0.25 and experimental 0.35, N = 200, no early stopping. Probability of a wrong-direction imbalance exceeding 10% of total N: **≈14% for Thompson sampling, ≈7% for equal randomisation, and ≤1% for the RPW, DBCD, ERADE and DTL procedures.** The Thall–Wathen rule sits below Thompson sampling.
- Raising N to 654 — the size at which equal randomisation reaches 80% power for that effect — "substantially reduced" the imbalance probability for every adaptive rule.
- At experimental 0.45 with N = 200, adaptive imbalance probabilities fall below equal randomisation's. Their stated general result: **for experimental response above roughly 0.4, "the probability of a substantial imbalance in the wrong direction is higher for a simple ER design than for all of the other RAR procedures considered."**
- On power: equal randomisation is **not** power-optimal for binary outcomes. Neyman allocation is, and where p_A + p_B < 1 an allocation favouring the better arm is more powerful than 1:1. Equal randomisation maximises power only in specific settings, such as comparing normal means with common variance.
- On drift, their worked example, two-arm binary, N = 100, groups of 10, linear upward trend of magnitude δ from 0 to 0.24 under the global null: **the optimal-allocation rule holds type I error just above 0.05 throughout; the Thall–Wathen rule starts at about 0.09 with no trend at all and rises to nearly 0.15 at δ = 0.24; the forward-looking Gittins index rule runs from 0.05 to nearly 0.25.**
- Their two caveats, verbatim in substance: some power-oriented rules are "effectively immune" to the trends studied, and rules that protect control allocation "are particularly robust."
- Re-randomization tests fix the type I error inflation but at "considerably reduced power." Stratified analysis also fixes it, also at the cost of sample size and more patients on the inferior arm — which is Korn & Freidlin's point, conceded.
- On ethics: they refuse to answer whether RAR is more ethical, and reframe it around patient horizon — the number of patients inside plus outside the trial who will act on its result. Where the horizon is short (rare paediatric cancer, an outbreak), the inferential goal weakens relative to in-trial benefit.
- They note prevalence "is almost never taken into account, neither in practice when designing trials nor in many methodological articles comparing RAR from an ethical point of view."
**Why it matters here**
- It is the citation that lets you present the controversy as unresolved without hand-waving, because it reproduces the critics' results and then shows their scope.
- The finding that equal randomisation is not power-optimal for binary endpoints undercuts the most common one-line dismissal of adaptation.
- The patient-horizon frame is the right one for glioblastoma: incidence is low, the horizon is not trivial relative to a platform's enrolment, and the answer is genuinely contested.
**Failure modes**
- A review with new simulations embedded; the new simulations are two-arm, binary, without early stopping, by design.
- Many of its rebuttals rest on rules (DBCD, ERADE, FLGI, optimal-allocation) that almost nobody has run in an oncology trial.
- It does not rehabilitate Thompson sampling or the Thall–Wathen rule, which are the rules actually used.
**Mitigations**
- If you cite the rebuttal, name the rule class it rescues. Nothing here says "use Thompson sampling."
- Treat the drift numbers as rule-specific, not as a property of adaptation.

## Response-adaptive randomization for multi-arm clinical trials using the forward looking Gittins index rule
**Citation stub:** Villar SS, Wason J, Bowden J | Biometrics | 2015;71(4):969-978 | doi:10.1111/biom.12337 | PMID 26098023
**One-line claim:** The bandit-optimal allocation made randomised and group-sequential, trading a little optimality for the protection randomisation provides.
**Core mechanics**
- The Gittins index is the optimal solution to the multi-armed bandit problem and was originally motivated by patient allocation. `[abstract-level — verify against full text before citing]`
- Two stated reasons it has never been used: it is fully sequential, requiring the endpoint soon after treatment; and it is deterministic, which removes randomisation and its protection against bias. `[abstract-level — verify against full text before citing]`
- Their implementation trades "a small deviation from optimality for a fully randomized, adaptive group allocation procedure," with gains "especially relevant for small populations." `[abstract-level — verify against full text before citing]`
- Robertson et al's full text reports that the FLGI rule has among the highest expected number of successes of any rule tested — close to the oracle — while also being among the worst on wrong-direction imbalance and, in the drift simulation, running type I error from 0.05 to nearly 0.25.
**Why it matters here**
- It is the clean statement of the patient-benefit extreme, and its properties define the far end of the trade-off curve.
- The rare-disease and small-population framing is the argument a neuro-oncologist will hear.
**Failure modes**
- Requires a fast endpoint. Overall survival in glioblastoma is not one.
- Highest patient benefit, worst drift robustness. Both facts are established in Robertson et al.
**Mitigations**
- If a design is proposed on FLGI-style grounds, demand a drift simulation with a linear trend up to δ = 0.24 and report the type I error.

**What the evidence does and does not settle.** It settles that unclipped Thompson sampling and the plain Thall–Wathen rule are poor choices in five-arm trials, at 0.44-0.48 correct selection against 0.66-0.67 (Wathen & Thall, full text). It settles that a burn-in plus clipping to [0.10, 0.90] preserves correct selection while moving 57 additional patients onto the superior arm (same source). It settles that once efficacy and futility stopping rules exist, the response-rate advantage of adaptation falls under 5% (Lee et al, full text). It settles that a five-arm trial without a control arm is close to useless in a realistic staircase scenario — 0.19 to 0.26 correct selection (Wathen & Thall). It settles that some rules inflate type I error to 0.25 under a linear drift of 0.24, and that others do not (Robertson et al). It does **not** settle whether adaptation helps in a perpetual platform with arms entering and leaving over years, because nobody has simulated that: Wathen & Thall name it explicitly as future work. It does **not** settle the ethics; Hey & Kimmelman and Robertson et al disagree on whether unbalanced allocation violates equipoise, and the disagreement is conceptual, not empirical. It does **not** settle anything about time-to-event endpoints at 5% two-sided type I error, because the simulations are binary and mostly at 10%.

---

### B. Platform, basket, and umbrella designs

## Master protocols to study multiple therapies, multiple diseases, or both
**Citation stub:** Woodcock J, LaVange LM | N Engl J Med | 2017;377(1):62-70 | doi:10.1056/NEJMra1510062 | PMID 28679092
**Superseded (12 October 2026):** this abstract-level entry is kept for the vocabulary only; the full-text distillation, with the FDA authors' nonconcurrent-controls hook and marketplace-change cases, is `references/platform-trial-operations.md` in this skill. Quote from there.
**One-line claim:** The FDA-authored review that fixed the vocabulary of umbrella, basket and platform.
**Core mechanics**
- Authored from FDA's Center for Drug Evaluation and Research. Confirmed from the affiliation field.
- **The PubMed record carries no abstract.** I have title, authorship, journal, volume, issue, pages and DOI only.
- Do not attribute design definitions to it from memory. The terminology it standardised is reproduced independently in Renfro & Sargent 2017, which does carry an abstract.
**Why it matters here**
- It is the terminology citation regulators themselves use, and its FDA authorship makes it the most quotable one in a regulatory argument.
**Failure modes**
- Citing its contents without the PDF.
**Mitigations**
- Obtain the article before quoting; use Renfro & Sargent for definitions in the interim.

## The platform trial: an efficient strategy for evaluating multiple treatments
**Citation stub:** Berry SM, Connor JT, Lewis RJ | JAMA | 2015;313(16):1619-1620 | doi:10.1001/jama.2015.2316 | PMID 25799162
**One-line claim:** The two-page JAMA statement that put "platform trial" into general clinical circulation.
**Core mechanics**
- Two pages, JAMA, Berry Consultants authorship. Confirmed.
- **No abstract in the PubMed record.** Contents unknown to me.
**Why it matters here**
- Short, high-visibility, and the standard first citation for the term.
**Failure modes**
- Two pages carry no operating characteristics.
**Mitigations**
- Cite for the concept; cite Saville & Berry or the APT Coalition for anything quantitative or procedural.

## Efficiencies of platform clinical trials: a vision of the future
**Citation stub:** Saville BR, Berry SM | Clin Trials | 2016;13(3):358-366 | doi:10.1177/1740774515626362 | PMID 26908536
**Superseded (12 October 2026):** this abstract-level entry is kept for the one-line claim only; the simulation numbers in full (serial two-arm 1,966 patients and 12 years at 0.78 success against an open adaptive platform at 769 and 3.8 years at 0.85), the Bayesian Time Machine, and the eight-item platform-protocol checklist are in `references/platform-trial-operations.md` in this skill. Quote from there.
**One-line claim:** Simulation evidence that a platform beats serial two-arm trials on patients, failures, time and success probability at once.
**Core mechanics**
- Defines a platform trial as "a clinical trial with a single master protocol in which multiple treatments are evaluated simultaneously." `[abstract-level — verify against full text before citing]`
- Adaptive features listed: dropping treatments for futility, declaring one or more superior, adding new treatments during the trial. `[abstract-level — verify against full text before citing]`
- Simulation compares platform designs against a traditional two-arm strategy. `[abstract-level — verify against full text before citing]`
- Claimed result: platforms "can find beneficial treatments with fewer patients, fewer patient failures, less time, and with greater probability of success." No magnitudes are given in the abstract and none are reported here. `[abstract-level — verify against full text before citing]`
**Why it matters here**
- The affirmative quantitative case for the platform architecture, from the group that designed I-SPY 2 and GBM AGILE.
**Failure modes**
- The comparator is "a traditional two-arm strategy," and the efficiency claim depends entirely on how that comparator is specified.
- Sponsor-adjacent authorship. Say so.
**Mitigations**
- Extract the comparator specification and the simulation assumptions before quoting any efficiency figure.

## Statistical controversies in clinical research: basket trials, umbrella trials, and other master protocols
**Citation stub:** Renfro LA, Sargent DJ | Ann Oncol | 2017;28(1):34-43 | doi:10.1093/annonc/mdw413 | PMID 28177494
**One-line claim:** The definitional review with the challenges named rather than elided.
**Core mechanics**
- Motivation stated as heterogeneity across biomarker- and genetically-defined subgroups plus constrained research funding, driving a need for "improved operational efficiency in studying many agent-and-target combinations in parallel." `[abstract-level — verify against full text before citing]`
- Covers platform, basket and umbrella trials with "recommended terminology, examples, and challenges encountered in their application." `[abstract-level — verify against full text before citing]`
**Why it matters here**
- Non-sponsor, Mayo-authored, and part of the same Annals of Oncology "Statistical controversies" series as Thall/Fox/Wathen. Useful as a neutral definitional anchor.
**Failure modes**
- A review. No new operating characteristics.
**Mitigations**
- Use for taxonomy; use the APT Coalition paper for conduct and reporting obligations.

## Adaptive platform trials: definition, design, conduct and reporting considerations
**Citation stub:** The Adaptive Platform Trials Coalition | Nat Rev Drug Discov | 2019;18(10):797-807 | doi:10.1038/s41573-019-0034-3 | PMID 31462747
**One-line claim:** The consensus statement on how a perpetual multi-arm trial should be run and reported.
**Core mechanics**
- **Corporate authorship — the PubMed record lists no individual authors.** Cite as the Coalition.
- Defines an adaptive platform trial as one that studies "multiple interventions in a disease or condition in a perpetual manner, with interventions entering and leaving the platform on the basis of a predefined decision algorithm." `[abstract-level — verify against full text before citing]`
- Motivating scenarios: comparing multiple interventions, generating separate estimates across related subgroups, minimising downtime between trials. `[abstract-level — verify against full text before citing]`
- Offers "recommendations to promote best practices in their design, conduct, oversight and reporting." Specific recommendations are not in the abstract. `[abstract-level — verify against full text before citing]`
**Why it matters here**
- "Predefined decision algorithm" is the load-bearing phrase for a regulatory or courtroom argument: the adaptation rule is a protocol object, written in advance, not a judgement call.
- Oversight and firewall requirements for a perpetual trial live here.
**Failure modes**
- Consensus documents are not evidence about operating characteristics.
- Corporate authorship complicates AMA formatting; get it right.
**Mitigations**
- Pull the full text for the oversight and reporting checklist before writing an adaptation-committee charter.

## Adaptive Global Innovative Learning Environment for Glioblastoma: GBM AGILE
**Citation stub:** Alexander BM, Ba S, Berger MS, et al | Clin Cancer Res | 2018;24(4):737-743 | doi:10.1158/1078-0432.CCR-17-0764 | PMID 28814435
**One-line claim:** The design paper for the neuro-oncology platform, with a two-stage screening-then-confirmation architecture and an inferentially seamless transition.
**Core mechanics**
- Product of "over 130 oncologists, statisticians, pathologists, neurosurgeons, imagers, and translational and basic scientists." Donald Berry is a listed author, affiliated to MD Anderson and Berry Consultants. `[abstract-level — verify against full text before citing]`
- **Stage 1 is a "Bayesian adaptively randomized screening stage to identify effective therapies based on impact on overall survival compared with a common control."** `[abstract-level — verify against full text before citing]`
- Stage 1 also "finds the population in which the therapy shows the most promise based on clinical indication and biomarker status" — that is, it identifies the signature, it does not merely test within one. `[abstract-level — verify against full text before citing]`
- **"Highly effective therapies transition in an inferentially seamless manner in the identified population to a second confirmatory stage."** `[abstract-level — verify against full text before citing]`
- **"The second stage uses fixed randomization to confirm the findings from the first stage to support registration."** Adaptation is confined to the screening stage; the confirmatory stage is fixed-ratio. `[abstract-level — verify against full text before citing]`
- "Therapeutic arms with biomarkers may be added to the trial over time, while others complete testing." `[abstract-level — verify against full text before citing]`
- No PMC full text. Graduation thresholds, futility thresholds, per-arm caps and the alpha accounting for the seamless transition are **not** in the abstract and are not reproduced here.
**Why it matters here**
- The architecture answers the RAR objection structurally: adaptation buys a screening decision, fixed randomisation buys the registrational claim. That is the design a witness can defend against Korn and Freidlin.
- Signature identification in stage 1 followed by confirmation in the identified population is the biomarker-adaptive element Korn & Freidlin 2017 called the genuinely promising one.
- It is the direct neuro-oncology descendant of I-SPY 2, and it is what Part 4 of this module had asserted without a source.
**Failure modes**
- Abstract-level. Every number a protocol argument would need is behind the paywall.
- "Inferentially seamless" is a claim about type I error accounting that cannot be evaluated from an abstract.
- A 2018 design paper describes intent, not conduct.
**Mitigations**
- Obtain the PDF and extract the graduation and futility thresholds number-for-number before quoting any of them.
- Read the operational readout (Wen et al 2026) alongside the design paper; the thresholds actually used are stated there.

## Evaluation of regorafenib in newly diagnosed and recurrent glioblastoma: GBM AGILE phase II/III Bayesian randomized platform trial
**Citation stub:** Wen PY, Berry DA, Buxton MB, et al | J Clin Oncol | 2026;44(18):1676-1686 | doi:10.1200/JCO-25-01137 | PMID 41980234
**One-line claim:** The first GBM AGILE arm to read out, and the abstract states the actual decision thresholds.
**Core mechanics**
- NCT03970447. Phase II/III Bayesian adaptive platform registration trial, multiple arms against a common control, primary endpoint overall survival. `[abstract-level — verify against full text before citing]`
- **Arm signatures were prospectively defined: newly diagnosed unmethylated (NDU), recurrent (RD), and all (NDU + RD).** `[abstract-level — verify against full text before citing]`
- **As the first investigational arm, regorafenib was equally randomized to control** — the burn-in principle, applied at platform level. `[abstract-level — verify against full text before citing]`
- Control is temozolomide plus radiotherapy in newly diagnosed, lomustine in recurrent. `[abstract-level — verify against full text before citing]`
- **Efficacy threshold: "demonstrated when the Bayesian probability of benefit (HR <1.00) was ≥98%."** `[abstract-level — verify against full text before citing]`
- **Futility rule: "Analysis was performed monthly for limited efficacy, which occurs when the Bayesian predictive power is <25% for all signatures, and determines stopping enrollment."** Monthly interims, predictive power, all signatures must fail. `[abstract-level — verify against full text before citing]`
- Follow-up continued 12 months after accrual stopped. `[abstract-level — verify against full text before citing]`
- Result: stopped for limited efficacy. Median hazard ratios **1.05 (NDU), 1.07 (RD), 1.07 (all)**; final probabilities of benefit **0.421 (NDU), 0.312 (RD), 0.296 (all)**. Increased toxicity relative to control. `[abstract-level — verify against full text before citing]`
- Consequence stated: "Regorafenib has been removed from National Comprehensive Cancer Network guidelines as a treatment option for RD." `[abstract-level — verify against full text before citing]`
- Note the setup: regorafenib entered on the strength of a positive phase II (REGOMA) and the platform reversed it.
**Why it matters here**
- These are the graduation and futility numbers Part 4 needed — 98% posterior probability to graduate, under 25% predictive power across all signatures to stop — and they come from the trial's own report rather than the design paper.
- It is the worked demonstration that a predictive-probability futility rule answers the question a committee actually asks: not "has the boundary been crossed," but "can this trial ever produce an answer."
- It is also a clean example of a platform overturning a positive randomised phase II, which is the strongest available argument for the architecture.
**Failure modes**
- Abstract-level. The alpha accounting, the adaptive randomisation rule actually applied after the first arm, and the burn-in length are not stated.
- A single arm's readout is not evidence about the platform's operating characteristics.
- Regorafenib was equally randomised throughout because it was first; this readout therefore tells you almost nothing about how adaptation behaved.
**Mitigations**
- Obtain the full text and the statistical appendix; the randomisation rule for subsequent arms is the thing to extract.
- Do not present this as evidence that adaptive randomisation worked. Present it as evidence that the graduation and futility rules worked.

## Individualized Screening Trial of Innovative Glioblastoma Therapy (INSIGhT)
**Citation stub:** Alexander BM, Trippa L, Gaffey S, et al | JCO Precis Oncol | 2019;3:PO.18.00071 | doi:10.1200/PO.18.00071 | PMID 32914038 *(the PubMed record gives volume 3 with no page range)*
**One-line claim:** The second neuro-oncology platform, and the one that publishes its randomisation algorithm.
**Core mechanics**
- NCT02977780. Common control of concurrent temozolomide plus radiotherapy followed by adjuvant temozolomide. Primary endpoint overall survival. `[abstract-level — verify against full text before citing]`
- Eligibility: newly diagnosed MGMT-unmethylated, IDH1 R132H mutation negative, with genomic data available for biomarker grouping. `[abstract-level — verify against full text before citing]`
- Three initial arms — neratinib, abemaciclib, CC-115 — each with a proposed genomic biomarker, tested simultaneously. `[abstract-level — verify against full text before citing]`
- **Initial randomisation equal across arms; thereafter randomisation probabilities adapt "using Bayesian estimation of the biomarker-specific probability of treatment impact on progression-free survival."** Adaptation runs on PFS; the conclusion runs on OS. `[abstract-level — verify against full text before citing]`
- Arms may drop for low probability of impact on OS; new arms may be added. `[abstract-level — verify against full text before citing]`
- The authors state they provide "detailed information on the statistical model and randomization algorithm... to stimulate discussion on trial design choices more generally." `[abstract-level — verify against full text before citing]`
**Why it matters here**
- Adaptation on PFS with inference on OS is precisely the auxiliary-endpoint structure Part 4 of this module flagged. INSIGhT does it in glioblastoma and publishes the algorithm.
- It is the second neuro-oncology platform, so the field has two independent architectures to compare, not one.
**Failure modes**
- PFS-to-OS: if the two diverge, adaptation chases a signal the conclusion will not confirm. In glioblastoma survival post-progression is long and salvage-dependent.
- Abstract-level; the algorithm is in the full text I did not retrieve.
**Mitigations**
- Retrieve the full text specifically for the randomisation algorithm and the PFS-OS model.

## Inaugural results of INSIGhT
**Citation stub:** Rahman R, Trippa L, Lee EQ, et al | J Clin Oncol | 2023;41(36):5524-5535 | doi:10.1200/JCO.23.00493 | PMID 37722087
**One-line claim:** Three arms read out; two beat control on PFS, none on OS, and the allocation imbalance is visible in the enrolment numbers.
**Core mechanics**
- 237 patients treated 2017-2021: **71 control, 73 abemaciclib, 81 neratinib, 12 CC-115.** `[abstract-level — verify against full text before citing]`
- Initial assignment 1:1:1:1, then Bayesian adaptive randomisation on biomarker-specific PFS. `[abstract-level — verify against full text before citing]`
- **CC-115 accrued 12 patients against 81 for neratinib — the adaptive rule starved a toxic, inactive arm by a factor of nearly seven.** CC-115 had grade 3 or worse treatment-related toxicity in 58% of patients. `[abstract-level — verify against full text before citing]`
- PFS hazard ratios: abemaciclib 0.72 (95% CI 0.49-1.06, one-sided P = .046); neratinib 0.72 (95% CI 0.50-1.02, one-sided P = .033); CC-115 one-sided P = .523. `[abstract-level — verify against full text before citing]`
- **No experimental arm showed an OS benefit (P > .05 for all).** `[abstract-level — verify against full text before citing]`
- Prespecified biomarker subpopulations were EGFR, PI3K and CDK pathway. `[abstract-level — verify against full text before citing]`
- New arms have since been added. `[abstract-level — verify against full text before citing]`
**Why it matters here**
- The 12-versus-81 split is the most concrete demonstration available in neuro-oncology that adaptive randomisation can spare patients a toxic, inactive drug. It is the affirmative case, in this disease, with numbers.
- The PFS-positive, OS-negative result is the auxiliary-endpoint hazard realised. Two arms cleared the adaptation endpoint and neither cleared the inferential one.
- One-sided P values of .046 and .033 with confidence intervals crossing 1.00 is exactly the fragility Korn & Freidlin warn about.
**Failure modes**
- Abstract-level; no adaptation trajectory, no drift analysis, no estimation-bias assessment.
- A 71-patient shared control across three comparisons is thin.
- The PFS effect estimates are almost certainly upward-biased by adaptation (Thall/Fox/Wathen), and the abstract does not say whether any bias adjustment was applied.
**Mitigations**
- Retrieve the full text and check for a bias-adjusted estimate and a time-trend analysis before citing the hazard ratios.
- Present the 12-versus-81 result as the patient-benefit case and the PFS/OS discordance as the inferential cost, in the same breath.

## The future glioblastoma clinical trials landscape: early phase 0, window of opportunity, and adaptive phase I-III studies
**Citation stub:** Cho NS, Wong WK, Nghiemphu PL, Cloughesy TF, Ellingson BM | Curr Oncol Rep | 2023;25(9):1047-1055 | doi:10.1007/s11912-023-01433-1 | PMID 37402043
**One-line claim:** A review of adaptive design in glioblastoma written for physicians rather than statisticians.
**Core mechanics**
- Explicitly "tailored to physicians," on the stated ground that the methodology and underlying biostatistics "are not widely known." `[abstract-level — verify against full text before citing]`
- Names GBM AGILE and INSIGhT as the two ongoing adaptive platform trials in the disease. `[abstract-level — verify against full text before citing]`
- Covers phase 0 and window-of-opportunity designs alongside adaptive phase I-III. `[abstract-level — verify against full text before citing]`
**Why it matters here**
- Useful as the bridging citation when writing for a clinical audience, and it establishes that both platforms are the field's recognised examples.
**Failure modes**
- Secondary source. Never cite it for a design parameter.
**Mitigations**
- Use for orientation; cite the primary design papers for anything a protocol depends on.

---

### C. Regulatory guidance

Every item in this section is **Not indexed in PubMed.** Titles, issuing bodies and dates were checked against the issuing agencies' own web pages on 7 August 2026. Cite by document title and date; there is no PMID and no DOI.

**FDA — drugs and biologics.** *Adaptive Designs for Clinical Trials of Drugs and Biologics: Guidance for Industry.* CDER and CBER. The PDF cover page is dated **November 2019**; FDA's guidance database lists the issue date as **December 2019** and titles the entry "Adaptive Design Clinical Trials for Drugs and Biologics Guidance for Industry." Final. This supersedes the 2010 draft that Berry 2012 cites and is the current standard for pre-specification, simulation of type I error, and the sponsor's obligation to describe adaptations in advance.

**FDA — devices.** *Adaptive Designs for Medical Device Clinical Studies: Guidance for Industry and Food and Drug Administration Staff.* CDRH and CBER. **July 2016.** Final. Applies to PMA, 510(k), de novo, HDE and IDE submissions. Defines an adaptive design as one allowing "prospectively planned modifications based on accumulating study data without undermining the study's integrity and validity."

**FDA — Bayesian devices.** *Guidance for the Use of Bayesian Statistics in Medical Device Clinical Trials.* CDRH and CBER. **5 February 2010.** Final. Still the most explicit FDA statement on borrowing prior information, on meeting the agency before starting a Bayesian trial, and on simulating operating characteristics across scenarios. It is a device guidance, but it is the document the drug side cites when arguing about priors.

**FDA — master protocols.** *Master Protocols: Efficient Clinical Trial Design Strategies to Expedite Development of Oncology Drugs and Biologics: Guidance for Industry.* Oncology Center of Excellence, CDER and CBER. **March 2022.** Final. Covers trials evaluating "more than one investigational drug and/or more than one cancer type within the same overall trial structure," and generally expects the recommended phase 2 dose to be established before a master protocol is used.

**FDA — complex innovative designs.** *Interacting with the FDA on Complex Innovative Trial Designs for Drugs and Biological Products: Guidance for Industry.* CDER and CBER. **December 2020.** Final. Issued in part under section 3021 of the 21st Century Cures Act. This is the document that governs how and when a sponsor brings a novel adaptive design, and its modelling and simulation, to the agency.

**FDA — Bayesian methods, drugs and biologics.** *Use of Bayesian Methodology in Clinical Trials of Drug and Biological Products: Draft Guidance for Industry.* CDER and CBER. **January 2026.** **Draft**, docket FDA-2025-D-3217. Read in full; the entry is section C.1 below.

**EMA.** *Reflection Paper on Methodological Issues in Confirmatory Clinical Trials Planned with an Adaptive Design.* CHMP, document reference **CHMP/EWP/2459/02**. EMA's own page lists the adoption date and the legal effective date as **01/10/2007**. Addresses "the opportunities for interim trial design modifications, and the prerequisites, problems and pitfalls." It remains the European reference document and has not been superseded by a full guideline. *Note: several secondary sources give the adoption date as 18 October 2007; EMA's page gives 01/10/2007. Verify against the PDF cover before quoting a date.* **UNVERIFIED (date only) — do not cite the exact day until confirmed.**

**ICH.** *E20 Adaptive Designs for Clinical Trials.* Draft guideline, **Step 2b, 2025**. FDA published it for comment in the Federal Register on 30 September 2025 and EMA posted the Step 2b text. Not final. When adopted this will become the harmonised standard and will sit above both the FDA 2019 guidance and the EMA reflection paper.

**Why this section matters here.** The regulatory floor for an adaptive protocol is now explicit: pre-specify the adaptation rule, simulate type I error under the null and under drift, describe the firewall around interim data, and engage the agency early under the CID pathway. The January 2026 Bayesian draft moves borrowing and prior specification from a device-side courtesy to a drug-side expectation. Any expert report that cites only the 2010 draft adaptive guidance is four documents out of date.

---

### C.1. The January 2026 FDA Bayesian draft guidance, read in full

## Use of Bayesian Methodology in Clinical Trials of Drug and Biological Products
**Citation stub:** ¹²⁷ US Food and Drug Administration, CDER and CBER | Draft Guidance for Industry | January 2026 | docket FDA-2025-D-3217 | **Not indexed in PubMed; no DOI.** Read in full from FDA's own PDF, 25 pages plus a 2-page Guidance Snapshot.
**One-line claim:** The first FDA guidance to state, for drugs and biologics rather than devices, what a Bayesian primary analysis has to supply before the agency will review it: a prespecified and justified prior, a success criterion chosen by one of three named routes, operating characteristics computed against the right reference, and a reporting package that goes down to the random seed.

**Bibliographic note.** The cover page and FDA's guidance database title it *Clinical Trials of Drug and Biological Products*; the running title inside the body reads *Clinical Trials of Drugs and Biologics*, as does the Guidance Snapshot and the FDA press release. They are one document. Prepared by the Office of Biostatistics in CDER and the Division of Biostatistics in CBER. Filed under Biostatistics. Comments were due within 60 days of the Federal Register notice of availability, published 12 January 2026. The document states that it is nonbinding, that `should` means suggested or recommended and not required, and that an alternative approach satisfying statute and regulation may be used.

**Scope**

- Applies to INDs, NDAs, BLAs and supplements. The stated primary focus is Bayesian methods used **to support primary inference** in trials intended to support effectiveness and safety. Bayesian machinery used only to govern interim timing, adaptation rules or dose selection for a later trial is acknowledged but is not the focus.
- Section II defines prior, likelihood, posterior, credible interval and Bayes theorem in four bullets. The credible-interval definition given is the correct one: intervals of possible values that contain the parameter with a specified probability under the posterior.

**Core mechanics**

- **Six settings where Bayesian methods have already been used in submissions** (section III), each with a named regulatory instance. Borrowing from previous trials: the REBYOTA phase 3, which formally incorporated the phase 2 placebo-controlled data and supported approval in 2022. Augmenting a randomized concurrent control with external or nonconcurrent control data: **GBM AGILE (NCT03970447)** and Precision Promise (NCT04229004), with Saville et al 2022 cited for the temporal-drift model, plus a pediatric multiple sclerosis non-inferiority study proposed through the Complex Innovative Trial Design program. Pediatric extrapolation: the empagliflozin and linagliptin pediatric type 2 diabetes supplements, where the review team judged the adult information relevant despite differences in disease progression because the pathophysiology was similar. Borrowing across similar diseases or subtypes: basket trials, and a CID-program randomized placebo-controlled study in epilepsy with myoclonic-atonic seizures using a Bayesian hierarchical model to borrow from trials in related epilepsies. Borrowing between subgroups: shrinkage through a one-way BHM, instanced by the liraglutide cardiovascular outcomes trial's cross-region estimates and by the Rinvoq Drug Trials Snapshot. Dose-finding in oncology: CRM, BLRM, BOIN, mTPI and mTPI2 are all named, and the guidance records that **BOIN holds a fit-for-purpose designation for phase 1 dose-finding cancer trials**.
- **Success criteria (section IV.A).** The frequentist default is stated as FWER no greater than 0.025 one-sided. The Bayesian form is `Pr(d > a) > c`, with `d` a population-level summary of effect size, `a` a minimum threshold for benefit and `c` a minimum probability. Choosing a criterion means choosing `a` and `c`, by one of three named routes.
  1. **Calibration to type I error rate.** `a = 0` for superiority or the non-inferiority margin `m` for non-inferiority; `c` then follows from a computation, algebraically for simple conjugate designs and by clinical trial simulation otherwise. The guidance says this route suits designs where Bayesian methods facilitate a complex adaptive design rather than synthesize information sources, and designs with noninformative priors.
  2. **Direct interpretation of the posterior probability.** Where the prior is an accurate summary of pre-trial belief, `Pr(d > a) = c` means the probability the effect is below `a` is `1 - c`. The guidance's own example: posterior probability of effectiveness 0.98 means posterior probability of ineffectiveness 0.02, and the criterion is then a judgment about whether a `1 - c` chance of ineffectiveness is small enough in context. This is the route for analyses that explicitly leverage external data, and it is conditional on the prior reflecting that data "accurately and comprehensively."
  3. **Benefit-risk or decision-theoretic.** Set `a` so benefit outweighs known or potential risk; or build a loss function covering effectiveness and safety and choose the criterion that minimizes expected loss. Disease seriousness and the availability of other approved therapies are named as admissible external factors.
- **The false-positive sentence.** Section IV.B states the distinction that most protocol arguments get wrong: "the concept of a false positive conclusion in a Bayesian framework is conditional on a positive conclusion and not, as in the frequentist framework, on a true null hypothesis." Everything downstream about which operating characteristics apply follows from that one sentence.
- **Operating characteristics (section IV.B).** Calibrated designs report the frequentist set: type I error, power, bias and MSE of point estimates, coverage probability and interval width, generally by simulation, with an iterative loop over sample sizes, priors, criteria and interim boundaries. Non-calibrated designs report **Bayesian power**, the probability of meeting the success criterion averaged over a prior (Spiegelhalter et al 2004); the **probability of a correct decision**, which the guidance likens to a positive predictive value; and expected bias, expected MSE, expected coverage and expected interval width averaged across a prior (Adcock 1988; Joseph and Bélisle 1997).
- **Design prior against analysis prior.** The analysis prior must always be prespecified. Design priors, also called sampling priors, are separate and are what the design characteristics are computed against: in a simulation the design prior draws the parameter values and the analysis prior analyzes the data generated. An example given is a design prior centered on the minimum clinically important difference. The guidance adds that **design priors exploring pessimistic assumptions about the treatment effect should also be considered**, and that differences in design characteristics across design priors are the way to quantify sensitivity to the prior. Sensitivity to the analysis prior is greatest when the sample size is small or an early interim makes it effectively small.
- **Noninformative and minimally informative priors (V.B).** No single approach is universally preferred. These priors often are overwhelmed by the data, but not always: where the data carry little information about a particular parameter, such a prior "may place weight on parameter values we know to be unlikely and may have a large effect on the estimates," with Gelman 2006 cited. They may not be invariant to parameter transformation, so induced priors on transformed parameters must be understood at the design stage. They also serve as the reference scale for effective sample size and as the standard sensitivity comparator.
- **Skeptical priors (V.C).** A named, endorsed category. Appropriate where a therapeutic area has a run of failed trials or drug development programs for closely related drugs, or where a new drug is unlikely to offer more than incremental improvement over existing therapy. The guidance concedes these "have not been standard practice in drug development but could be considered." In adaptive designs a skeptical prior can substitute for modifying the decision rule, because the skepticism counterbalances early random highs and lows so early stopping needs greater early evidence; **enthusiastic priors** can be used the same way to control early stopping for futility.
- **Informative priors to borrow external information (V.D).** The sponsor must supply "strong justification" addressing feasibility of non-borrowing alternatives and relevance of the information. Pediatrics and rare diseases are named as the areas where informative priors have most often been proposed. The guidance advises that it can be advantageous to fix the borrowing method **while still blinded to the results of the trials that will be borrowed**. Prior-data conflict is defined by quotation from Evans and Moshonov 2006, page 894: the prior places mass "primarily on distributions in the sampling model for which the observed data is surprising." Its impact must be explored in design-stage simulations varying the assumed effect across a range that covers plausible degrees of conflict, **including no effect in the target population**.
- **The five factors for evaluating external information (V.D.2).** Data quality and reliability, with the three real-world-data guidances cross-referenced. Pre-specification, including of the construction process and of the source-selection standards, before any systematic search begins. Relevance, broken out into similarity of estimand attributes, differences in measurement, recency, and changes in standard of care over time. The design of the contributing studies, with randomized controlled comparisons resting on "fewer and more plausible assumptions" than single-arm historical controls. Availability of patient-level data, which the guidance says information typically should come from.
- **The assumption taxonomy (V.D.3),** taken explicitly from Spiegelhalter, Abrams and Myles 2004. Equal relevance. **Exchangeability**, defined by a test worth memorizing: outcomes are exchangeable if revealing the values but not their labels leaves the values unhelpful for predicting the labels. The guidance flags that exchangeability of subgroup treatment effects is not always appropriate, gives the molecular-target example where the two orderings are not equally likely, and notes the repair: put known effect modifiers in the model as interactions and treat the residual subgroup effects as exchangeable. A **bias parameter** modeling the source-to-trial relationship, which borrows precision while allowing the effect to differ. **Functional dependence**, predicting the response distribution by a function of systematic predictable processes, as in the empagliflozin and linagliptin pharmacometric models.
- **Why discounting is usually unavoidable.** Stated with a concrete case: if adult results were used to build the prior without discounting in a pediatric extrapolation, the adult evidence alone would already meet usual success criteria and would overwhelm the pediatric data regardless of what the pediatric trial found, which is inconsistent with the actual uncertainty. The remedy named is a prior centered on a similar degree of benefit but with greater variability.
- **Discounting methods (V.D.4).** Static against dynamic (adaptive). Static is easier to design; dynamic protects against prior-data conflict by borrowing less when data are less similar, and is preferred in many cases for bias and MSE, at the cost of more parameters to specify. **Power priors**: raise the external prior to a fixed power below one; a factor of 1 weights an external subject equally with a trial subject, 0 is no borrowing; simple and intuitive but static and therefore potentially worse on operating characteristics. **Commensurate and supervised power priors** make the power depend on observed-to-prior similarity, and the main design problem becomes the rate at which discounting occurs. **Mixture priors**: components with prespecified weights summing to one, interpretable as the probability of applicability of each source; simple to program with well-developed effective-sample-size methods; the difficulty is the weight. **Bayesian hierarchical models**, the main route to exchangeable models. **Elastic priors** (Jiang et al 2023): a congruence measure quantifies similarity, an elastic function maps it to a degree of borrowing between 0 and 1; extremely flexible, which the guidance notes may itself make a particular choice of function hard to justify.
- **Formal expert elicitation** (O'Hagan et al 2006) is permitted for setting the level of borrowing, but the guidance says to consult the Agency on its scope and utility **before conducting it**, and to prespecify the elicitation approach.
- **Quantifying the prior's influence (V.E).** Two metrics are named as having been used in the regulatory setting: the effect estimate implied by the prior alone, usually its mean; and **effective sample size**, with Malec 2001, Morita et al 2008 and Neuenschwander et al 2020 cited for competing methods. Two practical points: prior ESS can **exceed** the source sample size when the target population is more variable than the reference population; and ESS should be quantified across the entire plausible range of outcomes with the maximum and mean reported, not at a single point. Useful extensions are the ratio of prior ESS to intended trial size, or to total information; for a dynamic prior the ESS changes as data accrue and must be reassessed after the trial.
- **Type I error rate is explicitly rejected as a measure of borrowing.** Pennello and Thompson 2007 proposed using the inflation in type I error as the metric. The guidance says it "is not recommended for this purpose," for two stated reasons. First, borrowing assumes the borrowed information is relevant, so evaluating the degree of borrowing by the expected outcome under no effect "is philosophically inconsistent given a prior which assumes a non-zero effect." Second, dynamic methods borrow less when observed effects sit near the null, which mitigates the inflation and makes the metric insensitive to exactly the designs it is meant to police.
- **Estimands and missing data (VI).** ICH E9 and E9(R1) apply unchanged. The additional Bayesian point is alignment: ideally the same primary estimands and estimators in the external source and the prospective trial, because lack of alignment makes the external data less relevant and changes the defensible degree of borrowing. Reanalyzing the external data to align it is offered as the general remedy, with a warning attached: "Reanalyzing completed studies risks overfitting to observed random highs, thereby introducing bias."
- **Software and computation (VII).** FDA does not require specific software, but the sampling algorithm must be reliable for the specific model, with Gelman et al 2020 on Bayesian workflow cited. Approximations fail for identifiable reasons, MCMC failing to sample a region of the posterior among them, so reliability and accuracy should be evaluated by simulation **before final model selection**; where sampling or convergence problems arose, a simulation report with the implementing code is expected.
- **Reporting (VIII).** The protocol must carry the prior's parameterization and underlying assumptions, including any induced priors; a rationale for the plausibility of the assumptions; and the data that informed it. Where an informative prior borrows external information for the primary estimand, seven further items are required, among them a description of **each source used and each source excluded and why**, a discussion of steps taken to ensure information was not selectively obtained, the justification for the discounting parameters, the handling of prior-data conflict, the ESS-based quantification of influence, and the planned sensitivity analyses. For MCMC, the protocol must summarize **the length of warmup or burn-in, the number of iterations, the number of chains, the convergence diagnostics**, and algorithm-specific settings such as the proposal distribution or the target acceptance probability. The study report must carry the marginal posteriors with location and variation, the sensitivity analyses, the posterior under other prior choices with different degrees of borrowing, model checking including an assessment of prior-data conflict and comparison of model predictions to observed data, convergence diagnostics as implemented with any deviation explained, the software and version, documented code, and, for reproducibility, **the seed numbers used during chain initiation**. For complex designs the proposed design's operating characteristics must be compared against alternatives including simpler designs, and FDA recommends a meeting before the trial starts.

**Why it matters here**

- It supersedes nothing in this module but it raises the floor under all of it. Every borrowing entry in section D now has a regulatory text to be measured against, and the ESS reporting that those entries recommend as good practice is now the thing FDA asks for by name.
- **GBM AGILE is named in the guidance by trial number.** For a neuro-oncology protocol or an expert report touching that platform, the agency's own guidance is now a citable source that the design's class of borrowing has been used in submissions.
- The three-route taxonomy for success criteria is the cleanest available answer to the standing question "why is your threshold 0.95 and not 0.975." The answer the guidance accepts is: name the route, then show the computation or the belief that the route requires.
- The design-prior against analysis-prior distinction settles an argument this module's simulation entries make repeatedly without a regulatory citation.
- The rejection of type I error as a borrowing metric is quotable against a reviewer who demands it, and the two reasons given are the ones to quote.
- The warmup-or-burn-in wording is FDA's own, and it is the distinction the `bayes-plain-language` skill insists on. The guidance treats the two words as alternatives for one quantity; a protocol that uses them as separate quantities should say which it means.

**Failure modes**

- **It is a draft and it is nonbinding.** Citing it as a requirement overstates it. The document says `should` means suggested, and that an alternative approach may be used if it satisfies statute and regulation.
- **It has no worked example and no arithmetic.** There is no numeric illustration of a power prior, a mixture weight, an ESS calculation or a calibrated `c`. A protocol cannot be built from this document alone; the methods papers in section D supply what it does not.
- **"Strong justification" is not operationalized.** The guidance lists what the justification must address but sets no threshold at which a justification becomes strong. The same is true of "reasonable degree of borrowing."
- **The success-criteria routes are not ranked, and the choice drives the answer.** Route 1 and route 2 can license materially different thresholds on the same trial. The guidance says the choice "depends on the trial objectives and specific Bayesian methods used" and leaves it there.
- **Route 2 is conditional on a prior that "accurately and comprehensively" reflects the external data,** a condition the guidance nowhere says how to verify. Section V.D's five factors are the nearest thing, and they are qualitative.
- **Regulatory examples are not operating characteristics.** Section III records that methods have been used in submissions, not that they performed well. REBYOTA and the CID case studies establish precedent, not validity.
- **Title drift.** Two titles are in circulation for one document, and a reference list that uses one while a quotation uses the other invites an avoidable challenge.

**Mitigations**

- Cite it as the agency's current thinking and quote the nonbinding sentence yourself before an opponent does; then argue from what the document asks for rather than from its authority.
- Pair every citation to this guidance with the primary method paper that supplies the arithmetic: the power prior with entry 134 and Hobbs et al, MAP with entries 136 and 137, dose-finding with the BOIN and mTPI entries in section E.
- Operationalize "strong justification" yourself by answering, in the protocol, each of the five factors in V.D.2 and each of the seven informative-prior items in VIII.A as a numbered list, so that the sponsor's answer is auditable against the guidance line by line.
- Name the success-criteria route in the protocol, in the guidance's own words, and state why the other two were not used. Where the route is calibration, report the simulated FWER; where it is direct interpretation, state the `1 - c` chance of ineffectiveness in plain words and say who judged it acceptable.
- Report prior ESS as a maximum and a mean across the plausible outcome range, and as a ratio to the prospective trial size, which is precisely what V.E asks for and is more informative than any single number.
- Where a reviewer demands type I error as the borrowing metric, quote V.E's two reasons for not recommending it, and offer ESS and the prior-data-conflict simulation instead.
- Cite the document by the cover-page title, *Use of Bayesian Methodology in Clinical Trials of Drug and Biological Products*, and note the running-title variant in a parenthetical the first time, as the citation list in this module now does.
- Treat section III as precedent and section IV.B as the standard: cite the former for "this has been done," never for "this works."

---

### D. Borrowing strength: hierarchical and informative priors

## Power prior distributions for regression models
**Citation stub:** Ibrahim JG, Chen MH | Stat Sci | 2000;15(1):46-60 | doi: not retrieved | **Not indexed in PubMed. UNVERIFIED — volume, issue and pages are from memory; do not cite until confirmed.**
**One-line claim:** The original power prior: raise the historical likelihood to a power between 0 and 1 and renormalise.
**Core mechanics**
- Mechanics as described in Hobbs et al 2011, whose full text I did read: the conditional power prior is `π(θ | D0, α0) ∝ L(θ | D0)^α0 · π0(θ)`, with `α0 ∈ [0,1]`.
- `α0 = 0` reduces to the initial prior — no borrowing. `α0 = 1` returns the historical posterior — full borrowing.
- For normal historical data with known variance and a flat initial prior, `α0` is a relative precision parameter, so **`α0 · n0` is the effective number of historical patients carried into the analysis**.
- Hobbs et al note the practical reading: `α0` is "the importance of each historical patient relative to each new patient," so values like 1/2 or 1/3 can be chosen directly for approximately Gaussian likelihoods.
- Putting a prior on `α0` rather than fixing it is the standard extension; Ibrahim & Chen's joint version does this.
- **UNVERIFIED — do not cite until confirmed.** Statistical Science is not indexed in PubMed and I could not verify the volume, issue or page range through any tool available here. The bibliographic details above are from memory. The *mechanics* above are verified, from Hobbs et al's full text.
**Why it matters here**
- Every discount-the-historical-controls argument reduces to a choice of `α0`, whether or not the word "power prior" appears.
- The effective-sample-size reading is the one to put in front of a committee: `α0 = 0.3` on 100 historical controls means you are claiming 30 free patients.
**Failure modes**
- A fixed `α0` does not react to prior-data conflict. If the historical controls are wrong, you inherit the error at full weight.
- Hobbs et al report that Ibrahim & Chen's *joint* power prior, formed as the product of the conditional power prior and an independent prior on `α0`, was cautioned against by Neuenschwander and colleagues because **it violates the Likelihood Principle**. The modified power prior, which uses the *normalised* conditional power prior, obeys it.
**Mitigations**
- Use the modified (normalised) form, or a commensurate variant that lets the data move `α0`.
- Report the implied effective historical sample size, not `α0`.

## The power prior: theory and applications
**Citation stub:** Ibrahim JG, Chen MH, Gwon Y, Chen F | Stat Med | 2015;34(28):3724-3749 | doi:10.1002/sim.6728 | PMID 26346180
**One-line claim:** The verified, citable review of the power prior across models and settings.
**Core mechanics**
- "An A-to-Z exposition of the power prior and its applications to date," covering theoretical properties, formulation variants, and use in both design and analysis. `[abstract-level — verify against full text before citing]`
- Models covered: generalized linear models, survival models, random effects models. `[abstract-level — verify against full text before citing]`
- Statistical areas covered: model selection, experimental design, hierarchical modelling, conjugate priors. `[abstract-level — verify against full text before citing]`
- **Frequentist properties of power priors in posterior inference are established, and a simulation study examines empirical performance.** `[abstract-level — verify against full text before citing]`
- Includes real data analyses and Bayesian design of clinical trials. `[abstract-level — verify against full text before citing]`
**Why it matters here**
- This is the power prior citation to use when the 2000 Statistical Science paper cannot be verified. It is PubMed-indexed, it has a DOI, and it is by the same first two authors.
- The frequentist-properties section is what a regulator will ask for.
**Failure modes**
- A review. Its own simulation scope is not stated in the abstract.
**Mitigations**
- Cite 26346180 for the method and reserve the 2000 paper for a priority claim, marked unverified.

## Hierarchical commensurate and power prior models for adaptive incorporation of historical information in clinical trials
**Citation stub:** Hobbs BP, Carlin BP, Mandrekar SJ, Sargent DJ | Biometrics | 2011;67(3):1047-1056 | doi:10.1111/j.1541-0420.2011.01564.x | PMID 21361892
**One-line claim:** Read in full text; makes the amount of borrowing a function of measured agreement between historical and current data.
**Core mechanics**
- Motivating problem stated bluntly: with only one historical study "there is no way to reliably estimate cross-study variability, and so this information must be imparted by the modeler — sometimes with drastic results for power and Type I error."
- Notes this drove FDA's reluctance to permit historical borrowing in that setting, "even though this is clearly suboptimal in terms of cost and efficiency."
- Introduces a commensurability parameter `τ` that parameterises the prior precision of the current parameter `θ` around the historical `θ0`. **As `τ → 0` the historical data are effectively ignored; as `τ → ∞` the result converges on pooling.** The current data help estimate `τ`.
- Also introduces the modified power prior (MPP), which obeys the Likelihood Principle where the joint power prior does not, and a commensurate power prior (LCPP) combining both mechanisms.
- Beta hyperprior on `α0` controls the prior lean: `(a=10, b=1)` "would strongly encourage borrowing," `(a=1, b=10)` "would strongly discourage it," `(a=b=1)` is agnostic.
- Extended to linear models, with a design-matrix formulation for borrowing a historical control arm plus shared covariates.
- Simulation, `n0 = 60` historical observations, current `n = 15, 30, 60`, 5000 replicates. **Full borrowing — plain pooling — produced type I error of approximately 0.8 at `n = 60`**, which the authors call "atrocious."
- Under calibrated testing (tail probabilities adjusted so type I error is 0.05 at every sample size), all adaptive methods still beat the no-borrowing analysis on area under the power curve. The commensurate power prior was most powerful under 95% credible-interval testing; the commensurate prior alone was slightly better once type I error was controlled.
- Illustrated on a colon cancer trial where adaptive borrowing "confer[red] statistical significance to the observed reduction in tumor size."
**Why it matters here**
- The 0.8 type I error under naive pooling is the number to quote when someone proposes using historical glioblastoma controls without a discount.
- Commensurate priors are the honest middle: they buy power over no-borrowing even after type I error is calibrated to 0.05.
- The single-historical-study problem is exactly the glioblastoma situation — one credible prior trial, not eleven.
**Failure modes**
- Adaptive borrowing does **not** control type I error automatically. The authors control it by calibration — by widening the credible interval — not by the model.
- Gaussian data throughout the core development.
- The gain over no-borrowing after calibration is described as slight in places.
**Mitigations**
- Calibrate the decision threshold by simulation and report the calibrated type I error, not the nominal 95%.
- State the effective historical sample size the model actually used, per scenario.

## Summarizing historical information on controls in clinical trials
**Citation stub:** Neuenschwander B, Capkun-Niggli G, Branson M, Spiegelhalter DJ | Clin Trials | 2010;7(1):5-18 | doi:10.1177/1740774509356002 | PMID 20156954
**One-line claim:** The meta-analytic-predictive prior, and the arithmetic that caps how many free patients heterogeneity will let you have.
**Core mechanics**
- Methodology is meta-analytic-predictive: fit a random-effects model to the historical control arms and use the predictive distribution for the *next* trial's control parameter as the prior. `[abstract-level — verify against full text before citing]`
- **"Heterogeneity of control parameters is expressed via the between-trial variation, which is the key parameter determining the prior effective sample size and its upper bound (prior maximum sample size)."** `[abstract-level — verify against full text before citing]`
- Worked magnitudes, from the abstract: **930 control patients across 11 historical trials with small heterogeneity gave a prior effective sample size of about 90.** `[abstract-level — verify against full text before citing]`
- **363 patients in 4 trials with moderate-to-substantial heterogeneity gave about 20.** `[abstract-level — verify against full text before citing]`
- **14 patients in 1 trial with substantial heterogeneity gave about 7.** `[abstract-level — verify against full text before citing]`
- **The stated hard limit: "The prior effective sample size is bounded by the prior maximum sample size (ratio of within- to between-trial variance), irrespective of the amount of historical data."** More history does not buy more borrowing once heterogeneity is fixed. `[abstract-level — verify against full text before citing]`
- Assumes exchangeability of control parameters across trials, and the authors flag the difficulty of quantifying between-trial variability. `[abstract-level — verify against full text before citing]`
- Recommended for non-confirmatory trials, with confirmatory extension possible "under certain circumstances." `[abstract-level — verify against full text before citing]`
**Why it matters here**
- 930 historical patients yielding 90 is the number that ends most optimistic proposals about historical controls. The ratio is roughly one in ten, and that was the *favourable* case.
- The bound is the deeper point: with substantial between-trial heterogeneity, no amount of historical glioblastoma data buys a large prior. Given how much RANO criteria, surgical extent and salvage practice have shifted, heterogeneity is not small.
**Failure modes**
- Exchangeability across trials is an assumption, and in glioblastoma it is a strong one.
- The three effective-sample-size figures are the abstract's summaries of three specific examples, not general results.
- Standard MAP is not robust: if the new control is genuinely different from the historical set, the prior fights the data.
**Mitigations**
- Compute and report the prior effective sample size explicitly, at the heterogeneity you can defend.
- Use the robust mixture version (Schmidli et al) rather than plain MAP whenever prior-data conflict is plausible.

## Robust meta-analytic-predictive priors in clinical trials with historical control information
**Citation stub:** Schmidli H, Gsteiger S, Roychoudhury S, O'Hagan A, Spiegelhalter D, Neuenschwander B | Biometrics | 2014;70(4):1023-1032 | doi:10.1111/biom.12242 | PMID 25355546
**One-line claim:** Add a vague mixture component to the MAP prior so it can abandon the historical data when the new data disagree.
**Core mechanics**
- Derives a MAP prior from historical data, then combines it with new data; equivalent to a meta-analytic combined analysis if parameters are exchangeable across trials. `[abstract-level — verify against full text before citing]`
- The MAP prior has no closed form. **Approximated by two- or three-component mixtures of standard priors**, which for one-parameter exponential families give straightforward posterior calculation. `[abstract-level — verify against full text before citing]`
- **Robustness mechanism: one mixture component is usually vague, so the mixture is heavy-tailed. Adding an extra weakly-informative component gives "further robustness and a more rapid reaction to prior-data conflicts."** `[abstract-level — verify against full text before citing]`
- Explicit link to adaptive design: "Use of historical prior information is particularly attractive for adaptive trials, as the randomization ratio can then be changed in case of prior-data conflict." `[abstract-level — verify against full text before citing]`
- Frequentist operating characteristics and posterior summaries reported across data scenarios. Magnitudes are not in the abstract. `[abstract-level — verify against full text before citing]`
- Illustrated on a phase II proof-of-concept trial with historical controls from four studies. `[abstract-level — verify against full text before citing]`
**Why it matters here**
- This is the version to use. Plain MAP without a robust component is a liability in a disease where the control arm moves.
- The randomisation-ratio response to prior-data conflict is the operational bridge between section D and section A: borrow, and if the borrow fails, put patients back on control.
**Failure modes**
- The weight on the vague component is a design choice and it drives everything. The abstract does not say how to set it.
- Robustness is not free: a heavy-tailed prior borrows less when the historical data are right.
- Still assumes exchangeability for the informative component.
**Mitigations**
- Pre-specify the mixture weight and simulate operating characteristics across a grid of true control rates, including ones far from the historical mean.
- Report the effective sample size of the mixture prior under both concordance and conflict.

## Bayesian hierarchical modeling of patient subpopulations: efficient designs of phase II oncology trials
**Citation stub:** Berry SM, Broglio KR, Groshen S, Berry DA | Clin Trials | 2013;10(5):720-734 | doi:10.1177/1740774513497539 | PMID 23983156
**One-line claim:** Read in full text; the basket-trial hierarchical model, presented by its authors with its own inflation risk stated.
**Core mechanics**
- Four patient groups with differing background response rates. Three designs compared: Simon's Optimal Two-Stage, an independent Bayesian adaptive design with frequent interims, and a Bayesian hierarchical design that borrows across groups.
- Simon's designs set at 10% type I and 10% type II error; the Bayesian designs tuned to match.
- Borrowing is driven by an **inverse gamma hyperprior on the variance of the log-odds of response**. The authors note uniform or half-Cauchy are alternatives and that "there may be no optimal choice for the parametric form."
- Under the null, hierarchical borrowing cut mean sample size by a further **4 to 7 patients per group** beyond the independent Bayesian design (mean N of 16.7-17.1 versus 19.3-24.2 versus Simon's 19.9-26.0), and lowered type I error. The 4-to-7 range is reproduced as printed from the abstract; the paper's own per-group means (17.0, 17.1, 16.7, 17.1 against 19.3, 19.5, 20.5, 24.2) give reductions of 2.3 to 7.1.
- Probability of enrolling to the maximum sample size under the null: **8-11% for the hierarchical design, 20-37% for the independent Bayesian design, 34-46% for Simon's.**
- "Alternative" scenario, where the true response rate equals the target in all four groups: borrowing boosts hierarchical power to **98%-99% in every group**, against Simon's 90.2-90.3% and the independent Bayesian design's 86%, 86%, 92% and 88%.
- "One in the Middle" scenario: hierarchical design gives **91% power in group 3 against 60%** for Simon's and the independent Bayesian design.
- "All in the Middle": hierarchical powers of 90%, 90%, 86%, 71% against Simon's 75%, 75%, 60%, 54%.
- **The failure case, stated by the authors: "One Nugget," where the drug works in one group and is null in three. Hierarchical power in the active group falls to 65%.** And: "When the drug appears promising in some groups and not in others, there is more potential for borrowing to inflate the Type I error rate."
- The authors' framing: hierarchical modelling "inherently considers multiplicities" where parallel independent designs ignore them.
- Software named: FACTS (Berry Consultants and Tessella).
**Why it matters here**
- This is the model behind I-SPY 2-style borrowing and behind most published basket designs. Its authors state its failure mode in their own discussion, which is what makes it citable in both directions.
- The One Nugget scenario is the realistic one in a biomarker-defined glioblastoma basket: one signature responds, the rest do not. Power drops from the 98%-99% borrowing delivers when all four groups are active to 65% precisely there.
**Failure modes**
- One Nugget: 65% power in the only group that matters.
- Type I error inflation in mixed scenarios, acknowledged by the authors.
- The borrowing amount rides on the inverse-gamma hyperprior, which the authors concede has no principled optimum.
- Berry Consultants authorship, and the recommended software is theirs. State it.
**Mitigations**
- Simulate One Nugget and 2-Null-2-Alternative explicitly and report the per-group type I error in each, not just the global rate.
- Run the design under at least two hyperprior families (inverse gamma and half-Cauchy) and show the decision does not flip.

## Borrowing information across subgroups in phase II trials: is it useful?
**Citation stub:** Freidlin B, Korn EL | Clin Cancer Res | 2013;19(6):1326-1334 | doi:10.1158/1078-0432.CCR-12-1223 | PMID 23303215
**One-line claim:** Read in full text; the direct rebuttal — with five to ten subgroups there is not enough information in the data to decide whether borrowing is appropriate.
**Core mechanics**
- Simulated 5- and 10-subgroup settings, 25 patients per subgroup, distinguishing a 30% response rate from 10% with 10% false-positive rate and 90% power (reject at 5 or more responses). Two hierarchical models tested: Thall et al's, at moderate and strong borrowing, and **Berry et al's Model 2 — the design directly above.**
- Cut-offs calibrated to preserve **strong control** of the marginal false-positive rate at 0.1 in every subgroup: 0.850 for moderate borrowing, 0.940 and 0.965 for strong borrowing at 5 and 10 subgroups, and **0.955 and 0.960 for Berry et al's model.**
- Result: "The hierarchical Bayesian strategies are shown to have no better power than the subgroup-specific strategy." Moderate borrowing performs almost identically to no borrowing; strong borrowing and Berry's model have "nontrivially lower power" where the treatment is active in only a minority of subgroups.
- Under the global null, the strong-borrowing models had false-positive rates well below 0.1 — "the price of borrowing across subgroups in a design with strong control of the error rates."
- **The decisive number: relaxing Berry et al's model so the global-null false-positive rate rises to the nominal 0.1 "would increase the false-positive error rate to 0.40 in Case 1 (for the first subgroup)." A fourfold inflation.**
- Interim-monitoring version: hierarchical and subgroup-specific approaches both allowed roughly **20% reduction in accrual** in inactive subgroups. The simple LeBlanc pooled-futility approach saved more but cost power, "substantial" when the active subgroup is the one with low accrual.
- Diagnosis stated plainly: "the essential problem is that there is not enough information in the data to determine whether borrowing is appropriate. Therefore, results obtained are sensitive to the details of the hierarchical model specified... With the same observed response rates but with different model parameterizations, it is possible to make the borrowing across subgroups either extremely difficult or extremely easy."
- Recommendations by scenario: pooling is often defensible across histologies sharing a molecular target — with the BRAF melanoma-versus-colorectal counterexample flagged; scenario-dependent for histological subtypes of one cancer; and **"for biomarker-defined molecular subtypes of a given cancer histology, we generally cannot see any clear rationale for borrowing of information."**
- They concede the method does work where n is large: "in the setting of high-dimensional data where treatment effects on thousands of genes are measured, hierarchical models involving borrowing of information across genes can be quite successful."
**Why it matters here**
- This is the paper that turns "hierarchical borrowing" from a free lunch into a contested claim, and it tests Berry's own model by name.
- The 0.40 figure is the one to put in a report: the observed good behaviour of hierarchical basket designs under the global null is bought by conservatism, and if you spend that conservatism you get a 40% false-positive rate in a plausible configuration.
- Its third recommendation — no clear rationale for borrowing across biomarker-defined subtypes of one histology — applies directly to a glioblastoma signature-defined basket.
**Failure modes**
- Binary response endpoint; five to ten subgroups; phase II screening context. It does not address genomic-scale borrowing, which the authors say works.
- Strong control of marginal error rates is their framing, and someone who accepts only global control will read the results differently. The authors argue the point rather than assume it.
**Mitigations**
- Decide and pre-specify whether you require strong or global error control. The entire comparison turns on that choice.
- Where a biological rationale for similar effect across subgroups genuinely exists, consider simple pooled futility monitoring rather than outcome-adaptive borrowing; it does not inflate type I error, though it can cost power.

---

### E. Bayesian dose-finding

## Continual reassessment method: a practical design for phase 1 clinical trials in cancer
**Citation stub:** O'Quigley J, Pepe M, Fisher L | Biometrics | 1990;46(1):33-48 | doi: none in the PubMed record | PMID 2350571
**One-line claim:** Model the dose-toxicity curve, target a stated toxicity probability, and treat each patient at the current best estimate of it.
**Core mechanics**
- Frames the problem as "an attempt to reconcile the needs of dose-finding experimentation with the ethical demands of established medical practice." `[abstract-level — verify against full text before citing]`
- **Attention "focuses rather on identifying a dose with a given targeted toxicity level and on concentrating experimentation at that which all current available evidence indicates to be the best estimate of this level."** The target toxicity probability is a design input, chosen by the investigator. `[abstract-level — verify against full text before citing]`
- Explicitly disclaims interest in the shape of the curve: "the particular shape of the dose toxicity curve is of little interest." `[abstract-level — verify against full text before citing]`
- Consequence: the model need only "locally (i.e., around the dose corresponding to the targeted toxicity level) reasonably well approximate the true probability of toxic response." A one-parameter working model suffices. `[abstract-level — verify against full text before citing]`
- Updating: Bayesian posterior on the model parameter after each patient, then assign the next patient to the dose whose posterior toxicity estimate is closest to target. `[abstract-level — verify against full text before citing]`
- "Extensive simulations show the model to have real promise." `[abstract-level — verify against full text before citing]`
- **The PubMed record contains no DOI.** Cite by journal, volume, pages and PMID.
**Why it matters here**
- The CRM is the reference standard against which every later design is measured, and Zhou/Yuan/Nie 2018 still find it the most accurate.
- The target toxicity probability being an explicit input, rather than an artefact of a 3+3 rule, is the design's central contribution.
**Failure modes**
- Model misspecification: the working model can produce irrational dose assignments if the true curve departs badly from it.
- Perceived as a black box. Yuan et al 2016 state this directly: practitioners perceive dose allocations "as coming from a 'black box,' which has hindered their use in practice."
- The original formulation escalated aggressively; safety modifications came later.
- Requires toxicity to be observed fast relative to accrual.
**Mitigations**
- Fix a no-skipping rule. Zhou/Yuan/Nie's simulations show skipping "substantially increases the chance of overdosing patients while providing limited gain for identifying the MTD."
- Publish the skeleton and the prior in the protocol.

## Cancer phase I clinical trials: efficient dose escalation with overdose control
**Citation stub:** Babb J, Rogatko A, Zacks S | Stat Med | 1998;17(10):1103-1120 | doi:10.1002/(sici)1097-0258(19980530)17:10<1103::aid-sim793>3.0.co;2-9 | PMID 9618772
**One-line claim:** EWOC — escalate as fast as possible subject to a hard cap on the predicted probability of overdose.
**Core mechanics**
- "Fully adaptive, makes use of all the information available at the time of each dose assignment, and directly addresses the ethical need to control the probability of overdosing." `[abstract-level — verify against full text before citing]`
- **Designed "to approach the maximum tolerated dose as fast as possible subject to the constraint that the predicted proportion of patients who receive an overdose does not exceed a specified value."** The feasibility bound `α` is the design input. `[abstract-level — verify against full text before citing]`
- Compared against four up-and-down designs, two stochastic approximation methods, and a CRM variant. `[abstract-level — verify against full text before citing]`
- Reported results: relative to CRM, EWOC "overdosed a smaller proportion of patients, exhibited fewer toxicities and estimated the maximum tolerated dose with comparable accuracy." Relative to the non-parametric schemes, fewer patients at subtherapeutic or severely toxic doses, more at optimal doses, and smaller bias and mean squared error for the MTD. `[abstract-level — verify against full text before citing]`
**Why it matters here**
- EWOC converts safety from an emergent property into a constraint you state and can be held to. That is the property that matters in a protocol argument.
- The overdose feasibility bound is the number a DSMB should be given.
**Failure modes**
- Conservative. **Zhou, Yuan and Nie's later independent comparison found EWOC and the BLRM "appear excessively conservative. They are safe but have relatively poor accuracy of finding the MTD."** That is a direct contradiction of the 1998 comparable-accuracy claim, and it postdates it by twenty years.
- The 1998 comparison was against a 1990s CRM, not a modern safety-modified one.
**Mitigations**
- Simulate the accuracy-safety trade-off at your own feasibility bound rather than accepting either paper's verdict.
- If accuracy matters more than conservatism, the 2018 comparison points to CRM or BOIN.

## Critical aspects of the Bayesian approach to phase I cancer trials
**Citation stub:** Neuenschwander B, Branson M, Gsponer T | Stat Med | 2008;27(13):2420-2439 | doi:10.1002/sim.3230 | PMID 18344187
**One-line claim:** The two-parameter Bayesian logistic regression model with explicit toxicity intervals — the BLRM, the design most used in industry.
**Core mechanics**
- Relies on "a realistic dose-toxicity model," allows prior information, and "supports clinical decision making by presenting within-trial information in a transparent way." `[abstract-level — verify against full text before citing]`
- "The modeling and decision-making components are flexible enough to be extendable to more complex settings." `[abstract-level — verify against full text before citing]`
- Compared with the CRM using data from an actual trial plus a simulation study; found "similar operating characteristics while avoiding some of the difficulties encountered in the actual trial when applying the CRM." `[abstract-level — verify against full text before citing]`
- **The categorised toxicity intervals (under-dosing, targeted, excessive, unacceptable) and the EWOC-style feasibility bound on the probability of excessive-plus-unacceptable toxicity are the design's defining features, but the specific interval boundaries and the specific bound are not in the abstract and are not reproduced here.** Commonly cited values exist; do not use them without the PDF.
- No PMC full text.
**Why it matters here**
- The BLRM is what most pharmaceutical sponsors run, so it is what a witness will encounter in an IND.
- Its transparency claim — showing the posterior probability of each toxicity category to the investigator meeting — is a genuine practical advantage over the one-parameter CRM.
**Failure modes**
- Same conservatism finding as EWOC in Zhou/Yuan/Nie 2018: safe, but "relatively poor accuracy of finding the MTD."
- Two parameters need more data than one, and phase I has little.
- Prior specification for two parameters plus their correlation is not a small task.
**Mitigations**
- Obtain the paper and extract the interval boundaries and feasibility bound verbatim before writing them into a protocol.
- Simulate against CRM and BOIN at your dose grid; do not assume the 2008 equivalence result holds.

## A modified toxicity probability interval method for dose-finding trials
**Citation stub:** Ji Y, Liu P, Li Y, Bekele BN | Clin Trials | 2010;7(6):653-663 | doi:10.1177/1740774510382799 | PMID 20935021
**One-line claim:** mTPI — a calibration-free interval design whose decision statistic turns out to have a serious flaw.
**Core mechanics**
- Builds on the toxicity probability interval method; the aim is to keep the simplicity while removing the calibration burden. `[abstract-level — verify against full text before citing]`
- **Decision rule uses the unit probability mass (UPM): "for a given interval and a probability distribution, the UPM is defined as the ratio of the probability mass of the interval to the length of the interval."** Escalate, stay or de-escalate according to which of the under-dosing, proper-dosing and over-dosing intervals has the largest UPM. `[abstract-level — verify against full text before citing]`
- Claimed advantages: safer than the original TPI, eliminates the need to calibrate two key parameters, and corresponds to the Bayes rule under a decision-theoretic framework. `[abstract-level — verify against full text before citing]`
- Binary toxicity endpoint. `[abstract-level — verify against full text before citing]`
- **The flaw, from Yuan et al 2016's full text, which I did read.** Target 0.2 with intervals (0, 0.17), (0.17, 0.23), (0.23, 1). Suppose posterior probabilities of 0.01, 0.09 and 0.90. Ninety per cent evidence the dose is overdosing. **mTPI stays at the same dose**, because UPM for proper dosing is 0.09/0.06 = 1.5 and UPM for overdosing is 0.90/0.77 = 1.17. Dividing by interval length rewards the narrow interval regardless of the evidence.
- Yuan et al also state the earlier Ji & Wang simulation claiming mTPI is safer than 3+3 "is biased because of the inappropriate way the sample sizes were matched between the designs."
**Why it matters here**
- mTPI is common in practice and the failure is structural, not a tuning problem. That worked example is the fastest way to explain it to a clinician.
- The keyboard design, equivalently mTPI-2, fixes it by making the intervals equal width.
**Failure modes**
- Systematic overdosing. **Yuan et al's simulations: at a 25% target, "the mTPI design often has more than 40% chance of assigning more than 60% of patients to overly toxic doses, and more than 30% chance of assigning more than 80% of patients to overly toxic doses."**
- Highest risk of underdosing among the three designs compared when the target is 15%.
- Yuan et al are BOIN's authors; the criticism is not disinterested. But Zhou, Yuan and Nie 2018 reproduce it with an FDA co-author, and the worked UPM example is verifiable arithmetic independent of who wrote it.
**Mitigations**
- Use mTPI-2 or the keyboard design, which Zhou/Yuan/Nie report as having operating characteristics similar to BOIN and superior to mTPI.
- Where mTPI is already in a protocol, simulate the risk of assigning more than 60% of patients above the MTD and put the number in front of the DSMB.

## Bayesian optimal interval design: a simple and well-performing design for phase I oncology trials
**Citation stub:** Yuan Y, Hess KR, Hilsenbeck SG, Gilbert MR | Clin Cancer Res | 2016;22(17):4291-4301 | doi:10.1158/1078-0432.CCR-16-0592 | PMID 27407096
**One-line claim:** Read in full text; BOIN reduces the decision to comparing the observed toxicity rate against two fixed numbers, and it matches CRM.
**Core mechanics**
- Decision rule: compute the observed DLT rate at the current dose, compare against a pre-specified escalation boundary `λe` and de-escalation boundary `λd`. Below `λe` escalate, above `λd` de-escalate, otherwise stay.
- **At a 30% target DLT rate, `λe` = 0.236 and `λd` = 0.358.** With cohorts of three: 0/3 escalates, 1/3 stays, 2/3 de-escalates — the 3+3 rule is nested inside BOIN at that target.
- Any target DLT rate can be specified. The paper works 15%, 20%, 25% and 30%, and notes 15-20% may suit populations with effective alternatives while above 30% may be an acceptable trade for efficacy where none exist.
- No fixed cohort size. Decisions can be made at any time, with any number of evaluable patients — the 4-of-6-evaluable case is worked explicitly.
- MTD selected at the end by **isotonic regression pooling across doses**, not by the 3+3 rule of one level below the toxic dose.
- Contains 3+3, accelerated titration and rolling 6 as special cases.
- Simulation: 5 doses, maximum 30 patients, 16 toxicity scenarios per target rate, 10,000 trials each. **BOIN's correct-selection percentage exceeds 3+3 by 12-16 percentage points at a 25% target, and roughly triples it when the MTD is the highest dose.** Against mTPI, BOIN is 6-10 points better at 15% and 20% targets.
- **"The risk of overdosing 80% or more of patients under the BOIN design is less than half of that under the mTPI design in most scenarios."**
- The authors' framing of why any of this matters: with 1 DLT in 6 patients the point estimate is 16.7% but the exact 95% CI is (0.004, 0.641); with 3 in 6 the estimate is 50% and the CI is (0.118, 0.88). The 3+3 design cannot distinguish these.
- CRM was deliberately excluded from the head-to-head; the authors cite other work showing BOIN and CRM "have comparable performance."
**Why it matters here**
- The two-number rule is the answer to the black-box objection that has kept model-based designs out of practice for thirty years.
- The 3+3's 95% CI of (0.004, 0.641) around a 1-in-6 result is the single most useful number for explaining to a clinical audience why the standard design does not work.
- Isotonic regression at the end is where most of the accuracy gain comes from.
**Failure modes**
- **Requires toxicity to be ascertained quickly relative to accrual.** The authors state this as the design's principal limitation and say extension to delayed toxicity is future work. In a glioblastoma trial with late radionecrosis or delayed neurotoxicity this is disqualifying without a time-to-event extension.
- Single binary DLT endpoint; no efficacy, no grading.
- The boundaries are approximately symmetric around the target; a tighter de-escalation boundary reduces overdosing but "may reduce the PCS and the number of patients allocated to the MTD."
- BOIN's authors evaluating BOIN. Say so.
**Mitigations**
- Use a time-to-event extension where DLT windows are long.
- If a lower overdose risk is required, tighten `λd` deliberately and report the correct-selection cost.
- Cite Zhou/Yuan/Nie 2018 for the FDA-co-authored comparison rather than relying on this paper alone.

## Accuracy, safety, and reliability of novel phase I trial designs
**Citation stub:** Zhou H, Yuan Y, Nie L | Clin Cancer Res | 2018;24(18):4357-4364 | doi:10.1158/1078-0432.CCR-18-0168 | PMID 29661774
**One-line claim:** The head-to-head across all six designs, with an FDA co-author, and it does not flatter EWOC or the BLRM.
**Core mechanics**
- Compares three model-based designs — CRM, EWOC, BLRM — and three model-assisted designs — mTPI, BOIN, keyboard/mTPI-2. Third author is at CDER, FDA. `[abstract-level — verify against full text before citing]`
- **"The CRM outperforms EWOC and BLRM with higher accuracy of identifying the MTD."** `[abstract-level — verify against full text before citing]`
- **"For the CRM, skipping a dose is not recommended, as it substantially increases the chance of overdosing patients while providing limited gain for identifying the MTD."** `[abstract-level — verify against full text before citing]`
- **"EWOC and BLRM appear excessively conservative. They are safe but have relatively poor accuracy of finding the MTD."** `[abstract-level — verify against full text before citing]`
- **"The BOIN and keyboard (equivalently mTPI-2) designs have similar operating characteristics, outperforming the mTPI, but the BOIN is more intuitive and transparent."** `[abstract-level — verify against full text before citing]`
- "The BOIN yields competitive performance comparable with the CRM but is simpler to implement and free of the issue of irrational dose assignment caused by model misspecification." `[abstract-level — verify against full text before citing]`
- Numerical magnitudes are not in the abstract and are not reproduced here.
**Why it matters here**
- This is the one comparison in the set with an FDA author, which makes it the most useful citation in a regulatory argument.
- It reverses Babb et al's 1998 conclusion about EWOC's accuracy and qualifies Neuenschwander et al's 2008 equivalence claim for the BLRM. That reversal is the kind of thing an opposing expert will not have read.
- The no-skipping finding is a concrete, protocol-level rule.
**Failure modes**
- Abstract-level; the simulation scenarios and dose grids are not stated here and they determine everything.
- Second author is BOIN's author. The FDA co-authorship mitigates but does not remove this.
- 2018; does not cover time-to-event or drug-combination extensions.
**Mitigations**
- Retrieve the full text before quoting any accuracy figure.
- Where BOIN is being proposed, cite this rather than Yuan et al 2016 for the comparative claim.

---

### Reference list for Part 5

100. Korn EL, Freidlin B. Outcome-adaptive randomization: is it useful? *J Clin Oncol.* 2011;29(6):771-776. doi:10.1200/JCO.2010.31.1423. PMID 21172882.
101. Berry DA. Adaptive clinical trials: the promise and the caution. *J Clin Oncol.* 2011;29(6):606-609. doi:10.1200/JCO.2010.32.2685. PMID 21172875. *(Editorial/Comment; no abstract in the PubMed record.)*
102. Yuan Y, Yin G. On the usefulness of outcome-adaptive randomization [letter]. *J Clin Oncol.* 2011;29(13):e390-e392; author reply e393 (Korn EL, Freidlin B). doi:10.1200/JCO.2010.34.5330. PMID 21422433. *(The Korn & Freidlin rejoinder has no PMID of its own; it is indexed only within this record.)*
103. Thall PF, Wathen JK. Practical Bayesian adaptive randomisation in clinical trials. *Eur J Cancer.* 2007;43(5):859-866. doi:10.1016/j.ejca.2007.01.006. PMID 17306975.
104. Lee JJ, Chen N, Yin G. Worth adapting? Revisiting the usefulness of outcome-adaptive randomization. *Clin Cancer Res.* 2012;18(17):4498-4507. doi:10.1158/1078-0432.CCR-11-2555. PMID 22753588.
105. Thall P, Fox P, Wathen J. Statistical controversies in clinical research: scientific and ethical problems with adaptive randomization in comparative clinical trials. *Ann Oncol.* 2015;26(8):1621-1628. doi:10.1093/annonc/mdv238. PMID 25979922.
106. Wathen JK, Thall PF. A simulation study of outcome adaptive randomization in multi-arm clinical trials. *Clin Trials.* 2017;14(5):432-440. doi:10.1177/1740774517692302. PMID 28982263.
107. Hey SP, Kimmelman J. Are outcome-adaptive allocation trials ethical? *Clin Trials.* 2015;12(2):102-106. doi:10.1177/1740774514563583. PMID 25649106.
108. Korn EL, Freidlin B. Adaptive clinical trials: advantages and disadvantages of various adaptive design elements. *J Natl Cancer Inst.* 2017;109(6):djx013. doi:10.1093/jnci/djx013. PMID 28376148.
109. Korn EL, Freidlin B. Time trends with response-adaptive randomization: the inevitability of inefficiency. *Clin Trials.* 2022;19(2):158-161. doi:10.1177/17407745211065762. PMID 34991348.
110. Robertson DS, Lee KM, López-Kolkovska BC, Villar SS. Response-adaptive randomization in clinical trials: from myths to practical considerations. *Stat Sci.* 2023;38(2):185-208. doi:10.1214/22-STS865. PMID 37324576.
111. Villar SS, Wason J, Bowden J. Response-adaptive randomization for multi-arm clinical trials using the forward looking Gittins index rule. *Biometrics.* 2015;71(4):969-978. doi:10.1111/biom.12337. PMID 26098023.
112. Woodcock J, LaVange LM. Master protocols to study multiple therapies, multiple diseases, or both. *N Engl J Med.* 2017;377(1):62-70. doi:10.1056/NEJMra1510062. PMID 28679092. *(No abstract in the PubMed record.)*
113. Berry SM, Connor JT, Lewis RJ. The platform trial: an efficient strategy for evaluating multiple treatments. *JAMA.* 2015;313(16):1619-1620. doi:10.1001/jama.2015.2316. PMID 25799162. *(No abstract in the PubMed record.)*
114. Saville BR, Berry SM. Efficiencies of platform clinical trials: a vision of the future. *Clin Trials.* 2016;13(3):358-366. doi:10.1177/1740774515626362. PMID 26908536.
115. Renfro LA, Sargent DJ. Statistical controversies in clinical research: basket trials, umbrella trials, and other master protocols: a review and examples. *Ann Oncol.* 2017;28(1):34-43. doi:10.1093/annonc/mdw413. PMID 28177494.
116. The Adaptive Platform Trials Coalition. Adaptive platform trials: definition, design, conduct and reporting considerations. *Nat Rev Drug Discov.* 2019;18(10):797-807. doi:10.1038/s41573-019-0034-3. PMID 31462747. *(Corporate authorship; the PubMed record lists no individual authors.)*
117. Alexander BM, Ba S, Berger MS, et al. Adaptive Global Innovative Learning Environment for Glioblastoma: GBM AGILE. *Clin Cancer Res.* 2018;24(4):737-743. doi:10.1158/1078-0432.CCR-17-0764. PMID 28814435.
118. Wen PY, Berry DA, Buxton MB, et al. Evaluation of regorafenib in newly diagnosed and recurrent glioblastoma: GBM AGILE phase II/III Bayesian randomized platform trial. *J Clin Oncol.* 2026;44(18):1676-1686. doi:10.1200/JCO-25-01137. PMID 41980234.
119. Alexander BM, Trippa L, Gaffey S, et al. Individualized Screening Trial of Innovative Glioblastoma Therapy (INSIGhT): a Bayesian adaptive platform trial to develop precision medicines for patients with glioblastoma. *JCO Precis Oncol.* 2019;3:PO.18.00071. doi:10.1200/PO.18.00071. PMID 32914038. *(The PubMed record gives volume 3 with no page range.)*
120. Rahman R, Trippa L, Lee EQ, et al. Inaugural results of the Individualized Screening Trial of Innovative Glioblastoma Therapy: a phase II platform trial for newly diagnosed glioblastoma using Bayesian adaptive randomization. *J Clin Oncol.* 2023;41(36):5524-5535. doi:10.1200/JCO.23.00493. PMID 37722087.
121. Cho NS, Wong WK, Nghiemphu PL, Cloughesy TF, Ellingson BM. The future glioblastoma clinical trials landscape: early phase 0, window of opportunity, and adaptive phase I-III studies. *Curr Oncol Rep.* 2023;25(9):1047-1055. doi:10.1007/s11912-023-01433-1. PMID 37402043.
122. US Food and Drug Administration, Center for Drug Evaluation and Research, Center for Biologics Evaluation and Research. *Adaptive Designs for Clinical Trials of Drugs and Biologics: Guidance for Industry.* Silver Spring, MD: FDA; November 2019. **Not indexed in PubMed.** *(The PDF cover page reads November 2019; FDA's guidance database lists the issue date as December 2019 and the title as "Adaptive Design Clinical Trials for Drugs and Biologics Guidance for Industry.")*
123. US Food and Drug Administration, Center for Devices and Radiological Health, Center for Biologics Evaluation and Research. *Adaptive Designs for Medical Device Clinical Studies: Guidance for Industry and Food and Drug Administration Staff.* Silver Spring, MD: FDA; July 2016. **Not indexed in PubMed.**
124. US Food and Drug Administration, Center for Devices and Radiological Health, Center for Biologics Evaluation and Research. *Guidance for the Use of Bayesian Statistics in Medical Device Clinical Trials.* Silver Spring, MD: FDA; February 5, 2010. **Not indexed in PubMed.**
125. US Food and Drug Administration, Oncology Center of Excellence, Center for Drug Evaluation and Research, Center for Biologics Evaluation and Research. *Master Protocols: Efficient Clinical Trial Design Strategies to Expedite Development of Oncology Drugs and Biologics: Guidance for Industry.* Silver Spring, MD: FDA; March 2022. **Not indexed in PubMed.**
126. US Food and Drug Administration, Center for Drug Evaluation and Research, Center for Biologics Evaluation and Research. *Interacting with the FDA on Complex Innovative Trial Designs for Drugs and Biological Products: Guidance for Industry.* Silver Spring, MD: FDA; December 2020. **Not indexed in PubMed.**
127. US Food and Drug Administration, Center for Drug Evaluation and Research, Center for Biologics Evaluation and Research. *Use of Bayesian Methodology in Clinical Trials of Drug and Biological Products: Draft Guidance for Industry.* Silver Spring, MD: FDA; January 2026. Docket FDA-2025-D-3217. https://www.fda.gov/media/190505/download. Accessed August 8, 2026. **Not indexed in PubMed.** *(Draft; not for implementation. Read in full from FDA's own PDF, 25 pages plus a 2-page Guidance Snapshot; see section C.1. The running title inside the body, the Snapshot and the FDA press release read "Clinical Trials of Drugs and Biologics"; the cover page and FDA's guidance database read "Clinical Trials of Drug and Biological Products." One document. Federal Register notice of availability published 12 January 2026; comments due within 60 days.)*
128. European Medicines Agency, Committee for Medicinal Products for Human Use. *Reflection Paper on Methodological Issues in Confirmatory Clinical Trials Planned with an Adaptive Design.* CHMP/EWP/2459/02. London: EMA; 2007. **Not indexed in PubMed.** *(EMA's website lists adoption and legal effective date as 01/10/2007; several secondary sources give 18 October 2007.)* **UNVERIFIED (exact adoption date only) — do not cite the day until confirmed against the PDF.**
129. International Council for Harmonisation of Technical Requirements for Pharmaceuticals for Human Use. *ICH E20 Adaptive Designs for Clinical Trials.* Draft guideline, Step 2b. Geneva: ICH; 2025. **Not indexed in PubMed.** *(Published for comment by FDA in the US Federal Register, 30 September 2025.)*
130. Ibrahim JG, Chen MH. Power prior distributions for regression models. *Stat Sci.* 2000;15(1):46-60. **Not indexed in PubMed.** **UNVERIFIED — do not cite until confirmed.** *(Volume, issue and pages are from memory and could not be checked with any tool available here. The method itself is verified via reference 132.)*
131. Ibrahim JG, Chen MH, Gwon Y, Chen F. The power prior: theory and applications. *Stat Med.* 2015;34(28):3724-3749. doi:10.1002/sim.6728. PMID 26346180.
132. Hobbs BP, Carlin BP, Mandrekar SJ, Sargent DJ. Hierarchical commensurate and power prior models for adaptive incorporation of historical information in clinical trials. *Biometrics.* 2011;67(3):1047-1056. doi:10.1111/j.1541-0420.2011.01564.x. PMID 21361892.
133. Neuenschwander B, Capkun-Niggli G, Branson M, Spiegelhalter DJ. Summarizing historical information on controls in clinical trials. *Clin Trials.* 2010;7(1):5-18. doi:10.1177/1740774509356002. PMID 20156954.
134. Schmidli H, Gsteiger S, Roychoudhury S, O'Hagan A, Spiegelhalter D, Neuenschwander B. Robust meta-analytic-predictive priors in clinical trials with historical control information. *Biometrics.* 2014;70(4):1023-1032. doi:10.1111/biom.12242. PMID 25355546.
135. Berry SM, Broglio KR, Groshen S, Berry DA. Bayesian hierarchical modeling of patient subpopulations: efficient designs of phase II oncology clinical trials. *Clin Trials.* 2013;10(5):720-734. doi:10.1177/1740774513497539. PMID 23983156.
136. Freidlin B, Korn EL. Borrowing information across subgroups in phase II trials: is it useful? *Clin Cancer Res.* 2013;19(6):1326-1334. doi:10.1158/1078-0432.CCR-12-1223. PMID 23303215.
137. O'Quigley J, Pepe M, Fisher L. Continual reassessment method: a practical design for phase 1 clinical trials in cancer. *Biometrics.* 1990;46(1):33-48. PMID 2350571. *(No DOI in the PubMed record.)*
138. Babb J, Rogatko A, Zacks S. Cancer phase I clinical trials: efficient dose escalation with overdose control. *Stat Med.* 1998;17(10):1103-1120. doi:10.1002/(sici)1097-0258(19980530)17:10<1103::aid-sim793>3.0.co;2-9. PMID 9618772.
139. Neuenschwander B, Branson M, Gsponer T. Critical aspects of the Bayesian approach to phase I cancer trials. *Stat Med.* 2008;27(13):2420-2439. doi:10.1002/sim.3230. PMID 18344187.
140. Ji Y, Liu P, Li Y, Bekele BN. A modified toxicity probability interval method for dose-finding trials. *Clin Trials.* 2010;7(6):653-663. doi:10.1177/1740774510382799. PMID 20935021.
141. Liu S, Yuan Y. Bayesian optimal interval designs for phase I clinical trials. *J R Stat Soc Ser C Appl Stat.* 2015;64(3):507-523. **Not indexed in PubMed.** **UNVERIFIED — do not cite until confirmed.** *(This is the primary statistical methodology paper for BOIN; reference 142 is the clinical exposition and is verified.)*
142. Yuan Y, Hess KR, Hilsenbeck SG, Gilbert MR. Bayesian optimal interval design: a simple and well-performing design for phase I oncology trials. *Clin Cancer Res.* 2016;22(17):4291-4301. doi:10.1158/1078-0432.CCR-16-0592. PMID 27407096.
143. Zhou H, Yuan Y, Nie L. Accuracy, safety, and reliability of novel phase I trial designs. *Clin Cancer Res.* 2018;24(18):4357-4364. doi:10.1158/1078-0432.CCR-18-0168. PMID 29661774.

*Bibliographic records in references 100-121 and 131-143 were retrieved and verified through PubMed (National Library of Medicine). DOIs are as returned by the PubMed records.*
