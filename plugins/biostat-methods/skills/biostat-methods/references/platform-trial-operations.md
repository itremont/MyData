# Platform trial operations: taxonomy, efficiency numbers, temporal drift, and allocation

Five full-text sources read August 12, 2026. This file supplies what `references/adaptive-bayesian-trials.md` (inside the biostat-methods skill) marks as missing or abstract-level: it **supersedes** that module's `[abstract-level]` entry for Saville & Berry 2016 and its stub for Woodcock & LaVange 2017, and fills the module's declared gap on platform methodology and time-trend adjustment. The GBM AGILE worked example lives in `gbm-agile-worked-example.md`. Loads with `biostat-methods` and `protocol-writer`. All five citations verified (PubMed, August 12, 2026; the 2024 paper is not PubMed-indexed and is verified by DOI from the PDF).

## 1. Master protocols: the fixed vocabulary (Woodcock & LaVange 2017)

**Citation stub:** Woodcock J, LaVange LM | N Engl J Med | 2017;377(1):62-70 | doi:10.1056/NEJMra1510062 | PMID 28679092

**One-line claim:** The FDA-authored review that fixed the taxonomy: umbrella (many targeted therapies, one disease), basket (one therapy, many diseases or subtypes), platform (many therapies, one disease, perpetual, entry and exit by algorithm), all under a master protocol.

- A master protocol is one overarching protocol answering multiple questions; the three types share trial network, common screening platform, centralized governance (one steering committee, one IRB, one DSMB), a single randomization system, and shared visit schedules and outcome definitions.
- The two case studies bracket the design space. Lung-MAP: parallel, independent, biomarker-matched substudies, minimal adaptation, substudies registered separately. I-SPY 2: integrated, response-adaptive, Bayesian graduation at 85% or greater predictive probability of success in a 300-patient phase 3.
- Shared controls: drugs entering and exiting at different times can share controls "under the assumption that there have not been substantial ecologic changes"; nonconcurrent controls are permitted "provided the potential for ecologic changes to confound treatment effects is addressed." This is the regulatory hook the Time Machine hangs on.
- Multiplicity position: exploratory platforms identifying therapies for further study, and parallel independent substudies, require no multiplicity adjustment "from a regulatory standpoint"; as subtypes shrink, traditional adjustment becomes impractical and analysis methods must be aligned with objectives at the planning stage.
- Marketplace risk is inherent: nivolumab's approval forced Lung-MAP to redesign its substudies; pertuzumab's approval replaced trastuzumab as the I-SPY 2 control. Master protocols absorbed both in a coordinated redesign, which stand-alone trials cannot; the cost is possible recruitment pauses and revised analysis plans.
- Named costs: longer startup, heavy pretrial negotiation of data use, publication rights, and regulatory submission timing among sponsors.

## 2. Platform efficiency, with the numbers (Saville & Berry 2016; full-text upgrade)

**Citation stub:** Saville BR, Berry SM | Clin Trials | 2016;13(3):358-366 | doi:10.1177/1740774515626362 | PMID 26908536

**One-line claim:** In simulation, an open adaptive platform finds an effective therapy with roughly 60 to 70% fewer patients and failures than serial two-arm trials, and with higher program-level probability of success.

- Setup: control and ineffective arms respond at 0.30, effective arms at 0.50, 10% of the candidate pool is effective, 200 patients per year accrue, each treatment carries its own one-sided alpha of 0.025, priors Beta(1,1), futility drop when Pr(treatment beats control by more than 0.10) < 0.10, success boundaries 0.985 to 0.991 calibrated per design.
- Headline table (means over 5,000 programs; patients, failures, years, probability the program crowns a truly effective treatment): serial two-arm 1,966 / 1,357 / 12.0 / 0.78; serial two-arm with interims 1,338 / 922 / 9.1 / 0.78; closed 5-arm platform 1,528 / 1,045 / 8.0 / 0.86; closed adaptive platform 971 / 663 / 5.5 / 0.82; open adaptive platform with RAR and all controls 769 / 521 / 3.8 / 0.85; the 10-arm variant 640 / 431 / 3.2 / 0.87.
- Where the gains come from, in order: sharing a control arm; interim futility that cycles fast through the 90% of candidates that are ineffective; comparing against all (concurrent plus nonconcurrent) controls; and RAR. RAR adds little when analysis is restricted to concurrent controls (design 3d versus 3c) but adds real efficiency with all controls (3e versus 3b); this conditional verdict on RAR is the paper's most quotable nuance.
- Program-versus-arm alpha: each arm holds 0.025, the program-level false-positive proportion runs 0.022 to 0.027, and the "experiment-wide" question is explicitly left to per-context regulatory discussion.
- Named unsolved problems, still current: outcome delay can negate adaptation (mitigate with predictive probabilities and longitudinal auxiliary models); population drift (model it, or restrict to concurrent controls); blinding across arms with different administration routes is impractical, so patients are typically blinded within arm (active versus placebo), not across arms; type I error for complex platforms is simulation-based and negotiated case by case.
- Limits to keep in the response: binary endpoint, homogeneous patients, no subgroups, arms treated as independent, no head-to-head comparisons, control never replaced by a winner; the authors say so themselves.

## 3. The Bayesian Time Machine (Saville et al 2022)

**Citation stub:** Saville BR, Berry DA, Berry NS, Viele K, Berry SM | Clin Trials | 2022;19(5):490-501 | doi:10.1177/17407745221112013 | PMID 35993547

**One-line claim:** Model time instead of choosing between wasting nonconcurrent controls and being biased by them: a second-order normal dynamic linear model smooths the control rate over time bins, uses every randomized patient, and beats both extremes on mean squared error.

- The model: linear predictor g(mu) = gamma + theta_j + x'beta + alpha_t; time since trial start cut into T bins counted backward from the most recent (alpha_1 = 0 for identifiability); alpha_2 ~ N(0, 1/tau); alpha_t ~ N(2*alpha_(t-1) - alpha_(t-2), 1/tau) for t >= 3 (the second-order NDLM, "the distribution of each bin's effect centered on the linear extrapolation of the previous two"); tau ~ Gamma(a, b), a weight of 2a bins centered at a/b. Simulations used Gamma(0.1, 0.01): 0.2 bins of weight centered at tau = 10, variance 1,000, which lets the data set the smoothing.
- All arms, not just controls, estimate the drift; overlapping arms bridge nonconcurrent controls to each comparison, the platform analogue of connectedness in network meta-analysis.
- Simulation verdict (binary outcome, 5 staggered arms, 10 bins of 100 patients, 10,000 replicates per scenario): concurrent-controls analysis is unbiased with the widest standard errors; pooled controls under linear drift carries log-odds-ratio bias 0.36 to 0.43 and type I error 0.27 to 0.33; the Time Machine has the best mean squared error against both the concurrent and the time-categorical analyses in every scenario, at the price of small bias and type I error at most about 0.03 when arms drop staggered.
- The two competitors are special cases: a tight prior at small tau gives the time-categorical model (bins, no smoothing); a tight prior at large tau gives pooling. State the tau prior or you have not stated the analysis.
- The six assumptions to check in any protocol that uses it: drift is population-wide (all arms shift together); treatment effects are constant over time on the linear-predictor scale; bin length matches the times at which randomization probabilities change; the generalized linear model applies; sequential overlap exists between arms (little overlap or randomization pauses degrade it); and the tau prior was calibrated by simulation for this endpoint, disease, and population. Nonadditive drift (time-by-treatment interaction) violates the second assumption and is the standing attack; see source 5.
- Practical notes: intervals are defined by randomization time, not data-collection time, for delayed endpoints; comparisons against arms with zero concurrent controls become possible at degraded precision; disclosure of a completed arm's results mid-platform can leak information about ongoing arms; under expected heavy drift the authors themselves prefer the simpler concurrent-controls analysis, and under sudden jumps the time-categorical version.
- Deployed in I-SPY 2, GBM AGILE, Precision Promise, REMAP-CAP, PRINCIPLE; origins in bridging eras in sports statistics.

## 4. Covariate balance inside RAR (Saville & Berry 2017)

**Citation stub:** Saville BR, Berry SM | Pharm Stat | 2017;16(3):210-217 | doi:10.1002/pst.1803 | PMID 28261972

**One-line claim:** RAR shrinks losing arms and therefore invites chance covariate imbalance; fix it by dividing each arm's RAR odds, within each stratum, by the observed odds ratio of past assignment to that arm in that stratum.

- Mechanics in four steps: take the global RAR probabilities; for each stratum s and arm j compute the assignment odds ratio gamma*_sj from the counts so far (add 0.5 to all cells if any count is zero); divide the arm's global odds by gamma*_sj; renormalize within stratum. Overrepresented cells get pushed down, underrepresented cells up; perfect balance returns the global probabilities unchanged.
- Simulation (3 arms, continuous outcome, 3 binary covariates, n = 100): power for naming the best arm rises from 0.74 (plain RAR) to 0.80 with the correction, matching stratified fixed randomization (0.78) while keeping RAR's allocation benefit (about 58 of 100 patients on the best arm); the treatment-by-strata chi-squared falls from mean 14.2 (4% of trials significantly imbalanced) to 5.7 (0%).
- Operating requirements: update globally and within stratum frequently (per patient in the simulations); run a fixed-randomization burn-in before activating RAR; usable with any RAR rule and any outcome type; categorized strata only, so it degrades with many strata or continuous covariates.
- Protocol-review use: a platform protocol proposing RAR with no covariate-balancing mechanism and no time adjustment has two known failure modes with published fixes; cite this for the first and the Time Machine for the second.

## 5. Allocation method versus time trends, head to head (Berry LR et al 2024)

**Citation stub:** Berry LR, Lorenzi E, Berry NS, Crawford AM, Jacko P, Viele K | Stat Biopharm Res | 2024;16(4):512-525 | doi:10.1080/19466315.2023.2298961 | **Not indexed in PubMed** (verified by DOI from the PDF). All authors are Berry Consultants employees; the disclosure is printed in the paper.

**One-line claim:** For the find-the-best-arm goal, arm dropping on Pr(best) and RAR perform equivalently and both far beat fixed allocation; additive time trends are handled fully by a time covariate, and omitting it doubles type I error for any design that lets the control ratio float.

- Design: 4 experimental arms plus control, binary endpoint, n = 240, run-in of 48 at 2:1:1:1:1, interims every 24. Procedures: fixed sqrt(J):1:1:1:1 (Dunnett-optimal); arm dropping on p-value futility bounds (Hwang-Shih-DeCani gamma = -0.5); arm dropping when Pr(arm is best) < 0.10 ("AD MAX," introduced here); RAR proportional to Pr(best) with control pinned at 1/3 and arms zeroed below 0.125 for one period. Each in a version A (control count fixed per block) and B (2:1 control-to-arm ratio preserved). Final analysis Bayesian logistic regression; success threshold calibrated by simulation to one-sided 2.5% under the flat-time null.
- No-drift results: AD MAX A and RAR are jointly best across power, best-arm identification, MSE, sample size on the selected arm, and regret; AD PBO (p-value dropping) keeps power but wastes patients and estimates worse; fixed allocation is worst on every metric. Dropping on Pr(best) beats dropping on comparison-to-control whenever the goal is the best arm: align the adaptation quantity with the trial's goal.
- Drift without adjustment: designs that preserve the 2:1 ratio (Fixed, B versions) are protected against additive drift by construction; designs whose control ratio floats (A versions, RAR) hit one-sided type I error of 5 to 6% under a linear-up trend and deflated error under linear-down. The mechanism is compositional: arms and control end up drawing from different mixes of calendar time.
- Drift with a time covariate (indicator per randomization period): type I error is controlled across all five trend shapes for all designs, and the no-drift ordering of methods returns. The insurance premium when no drift exists: 1 to 5% power, 1 to 2% MSE. Recommendation: include the time covariate whenever feasible; the FDA 2019 adaptive guidance is quoted for simulating "a limited set of scenarios that adequately represent the plausible range."
- Boundary of validity, stated by the authors: all simulated trends are additive; with time-by-treatment interactions the additive adjustment misestimates every period (Roig et al), and the logistic-regression covariate arithmetic differs from the continuous-outcome case (Robinson and Jewell: covariates only increase coefficient variance in logistic models, while omitting a real one biases toward zero).

## Standing checklist: what to demand of any platform protocol (synthesis; tag as mine where not in the sources)

1. Which controls count for each arm (concurrent, pooled, or time-adjusted), and if time-adjusted, the exact bin definition and tau prior with its simulation calibration (source 3).
2. A control-allocation floor and what happens to the ratio when arms drop (sources 2, 5); whether the design preserves ratio or control count, since it cannot do both.
3. Time in the analysis model, and a stated position on nonadditive drift (sources 3, 5).
4. A covariate-balance mechanism if RAR is used, with burn-in length and update frequency (source 4).
5. Per-arm type I error stated and defended as the regulatory quantity, with the master-protocol-wide rate reported but not controlled (module entry for Berry SM 2020, PMID 32484902: the MPWER argument, nonconcurrent controls "the only difference is time," basket type I error definitional dispute, and the infeasibility of cross-arm blinding with DIAN-TU's pooled-placebo precedent).
6. Simulation scenarios that include drift shapes, accrual-rate misses, and the null with staggered arm dropping (sources 3, 5; FDA 2019).
7. Blinding stated per arm, not per trial; patients blinded within arm is the honest default (source 2).
8. Arm-specific appendices with explicit precedence over the master protocol, so the platform survives marketplace changes (source 1; Berry 2025 JCM on EPAD).

## Reference list

1. Woodcock J, LaVange LM. Master protocols to study multiple therapies, multiple diseases, or both. *N Engl J Med.* 2017;377(1):62-70. doi:10.1056/NEJMra1510062. PMID 28679092.
2. Saville BR, Berry SM. Efficiencies of platform clinical trials: a vision of the future. *Clin Trials.* 2016;13(3):358-366. doi:10.1177/1740774515626362. PMID 26908536.
3. Saville BR, Berry DA, Berry NS, Viele K, Berry SM. The Bayesian Time Machine: accounting for temporal drift in multi-arm platform trials. *Clin Trials.* 2022;19(5):490-501. doi:10.1177/17407745221112013. PMID 35993547.
4. Saville BR, Berry SM. Balanced covariates with response adaptive randomization. *Pharm Stat.* 2017;16(3):210-217. doi:10.1002/pst.1803. PMID 28261972.
5. Berry LR, Lorenzi E, Berry NS, Crawford AM, Jacko P, Viele K. Effects of allocation method and time trends on identification of the best arm in multi-arm trials. *Stat Biopharm Res.* 2024;16(4):512-525. doi:10.1080/19466315.2023.2298961. **Not indexed in PubMed.**
6. Berry SM. Potential statistical issues between designers and regulators in confirmatory basket, umbrella, and platform trials. *Clin Pharmacol Ther.* 2020;108(3):444-446. doi:10.1002/cpt.1908. PMID 32484902.

*PMIDs verified through PubMed on August 12, 2026; reference 5 verified from the article PDF and DOI.*
