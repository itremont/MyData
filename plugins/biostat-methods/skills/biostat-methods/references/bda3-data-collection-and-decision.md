# Gelman, Carlin, Stern, Dunson, Vehtari, and Rubin, *Bayesian Data Analysis*, 3rd ed: how the data were collected, when Bayes factors mislead, and decisions from posteriors

## Citation stub

Gelman A, Carlin JB, Stern HS, Dunson DB, Vehtari A, Rubin DB. *Bayesian Data Analysis*. 3rd ed. Boca Raton, FL: Chapman and Hall/CRC; 2013. doi:10.1201/b16018 (Crossref-verified November 29, 2026). Not indexed in PubMed (book). Free electronic edition dated January 20, 2025, at https://users.aalto.fi/~ave/BDA3.pdf.

## Provenance

Read November 29, 2026 from the electronic edition of January 20, 2025. Printed page = PDF page minus 10; pages below are printed pages.

Read in full: 1.5 to 1.7 (probability as a measure of uncertainty; football point spreads; record-linkage calibration), the opening of 7.5 (6.3, 7.3, and 7.4 were re-read to confirm that `bda3-map.md` holds them), 8.1, 8.2, 8.4 (sequential designs and the covariate-balanced cow experiment), 8.5, 8.6, 8.7 (variations 1 to 5), 9.1, 9.3, 9.4 (pages 246 to 247 and 254 to 256 only), 9.5, and 18.2.

Mapped only, never to be quoted from this file: chapter 6 outside the passage named, 7.1 and 7.2 and 7.6, 8.3 (sample surveys), the remainder of 8.4, 9.2, the radon model in 9.4 (p 248 to 253), 18.1 and 18.3 to 18.6. The companion file is `bda3-hierarchical-models-and-priors.md`.

## What this file holds that no other file holds

The formal Bayesian account of why study design matters to a posterior (the inclusion-indicator model, ignorability as missing at random plus distinct parameters, and the six-way classification of designs); the die-rolled-ten-sixes example against the naive likelihood-principle argument; the Bayesian case for randomization and its three ways to "cheat"; censoring against truncation in one worked scale example; the bronchoscopy decision tree with every number recomputed; the radon policy comparison; the personal-versus-institutional decision analysis distinction; and the record-linkage demonstration that nominal match probabilities of 10⁻³ to 10⁻⁷ were really near 1%.

## What it deliberately does not restate

- Potential outcomes, SUTVA, ignorability as a causal assumption, propensity scores, instrumental variables, CACE, monotonicity, the exclusion restriction, and principal strata: `gelman-causal-structure.md`. This file adds only BDA3's formal inclusion-model notation and its Bayesian treatment of noncompliance as missing data.
- The four missing-data mechanisms and simple imputation: `gelman-inference-and-design.md`. Rubin's combining rules: `baio-hta-priors-and-survival.md`. MCAR/MAR/MNAR in epidemiology and Diggle-Kenward: `ahrens-pigeot-epi-methods.md`.
- Stopping rules and the likelihood principle from the frequentist side: `cox-inference-principles.md`; from the Bayesian trials side: `berry-bayesian-trials-canon.md`; Savage and the sure-thing principle: `savage-foundations-and-sure-thing.md`.
- Posterior predictive checking machinery, LOO-PIT, and the false-alarm and false-clearance failures of ordinary predictive checks: `bayesian-workflow-modeling.md`.
- Chapters 6 and 7 of BDA3 (posterior predictive p-values, WAIC and LOO, the Bayes-factor verdict) and §5.7: `biostat-methods/references/bda3-map.md`, read August 8, 2026.
- Bayes factor thresholds and intrinsic testing: `bernardo-intrinsic-testing.md`; point-null priors: `biostat-methods/references/robert-bayesian-choice.md`; Bayes factors from summary statistics: `ly-summary-statistics-reanalysis.md`.
- Utility, QALYs, thresholds, value of information computed: `hunink-thresholds-and-test-value.md`, `hunink-value-of-information.md`, `kochenderfer-utility-and-sequential-decisions.md`. Poststratification and the inference-to-decision boundary (ORBITA): `bayesian-workflow-generalization-and-decision.md`.
- Subjective probability foundations: `de-finetti-foundations.md`. BDA3's stance against the subjective reading is recorded below as a contested position, not as a correction of that file.

---

## 1. Probability, objectivity, and calibration

**Everything is subjective, including the likelihood (p 13).** "All statistical methods that use probability are subjective in the sense of relying on mathematical idealizations of the world." Linear regression models "are generally at least as suspect as any prior distribution." Replication of exchangeable units is what allows features of a distribution, including the prior, to be estimated from data. Use on cross-examination: the "Bayes is subjective" attack applies with equal force to the regression the opposing expert ran.

**The authors' stance, contested (p 256).** They say of the subjective view of probability that "we do not generally find [it] useful." This sits against the de Finetti and Savage foundations held in the library. Present both when the foundations matter; for Ivo's purposes the authors' empirical calibration program and the subjective foundations agree on practice: priors must be stated, justified, and checked.

**Football point spreads (p 14 to 16).** 672 professional games. Empirically, Pr(favorite wins) = 410.5/655 = 0.63, and Pr(favorite wins by more than the spread) = 308/655 = 0.47. Sparse cells mislead: 8.5-point favorites won 5 of 5, 9-point favorites 13 of 20. A parametric model (outcome minus spread roughly N(0, 14²)) fixes it. Teaching point: empirical probabilities need a model where cells are thin, the same logic as pooling in the companion file.

**Record-linkage calibration (p 16 to 19; Belin and Rubin 1995, verified).** Matching census records by algorithmic scores. Records assigned nominal false-match probabilities of 10⁻³ to 10⁻⁷ had actual false-match rates "closer to the 1% range"; records at a nominal 1% had an actual 5%. Calibrating the scores against a hand-checked sample with a mixture model fixes it. **Use, expert-witness work:** any algorithm that reports a near-certain match (record linkage, pharmacovigilance signal, AI classifier, database identification) has stated probabilities that mean nothing until checked against a labeled validation set. Ask for the calibration data, not the score.

## 2. Bayesian inference needs a model of how the data were collected

**The naive argument and its flaw (p 198).** "A naive student of Bayesian inference might claim that because all inference is conditional on the observed data, it makes no difference how those data were collected. This misplaced appeal to the likelihood principle" fails because "a complete definition of 'the observed data' should include information on how the observed values arose."

**The die example (p 198).** Ten rolls, all sixes. Your view of the die should differ if (i) these were the only rolls, (ii) the authors rolled 60 times and reported only the sixes, or (iii) they reported honestly that ten sixes appeared but concealed that it took 500 rolls. Use: the plainest available illustration of selective reporting for a jury, a student, or a reviewer, and of why a case series of successes says nothing without the denominator. It fits the unproven-therapy marketing work exactly.

**The machinery (p 199 to 203).** Complete data y, inclusion indicator I, parameters θ for the data and φ for the inclusion process: p(y, I | θ, φ) = p(y | θ) p(I | y, φ). The observed-data likelihood integrates over the missing part. The design is **ignorable** when conditioning on I changes nothing about θ. Two sufficient conditions: **missing at random**, p(I | x, y, φ) = p(I | x, y_obs, φ), and **distinct parameters**, p(φ | x, θ) = p(φ | x). A deterministic rule depending only on observed x (audit every return above $1 million of declared income) is missing at random.

**Six kinds of design (p 203 to 204).**
- Ignorable and known with no covariates: simple random sampling, completely randomized trials.
- Ignorable and known given covariates: stratified sampling, randomized blocks. Include enough covariates in the model to make the design ignorable.
- Strongly ignorable and known: p(I | x, y, φ) = p(I | x). A sequential trial whose allocation depends on earlier outcomes is ignorable but **not** strongly ignorable.
- Ignorable and unknown: nonrandom assignment that depends only on recorded covariates.
- Nonignorable and known: censoring at a known point, rounding.
- Nonignorable and unknown: "the most difficult case." BDA3's clinical example: when treatments expected to have smaller effects are given to more patients, sample size nⱼ is correlated with efficacy θⱼ, the parameters are not distinct, and (nⱼ, yⱼ) must be modeled jointly. This is the formal root of small-study effects in meta-analysis.

**Where the claim of design-irrelevance holds, and where it fails (p 203).** For ignorable designs, with one fixed model and the data fixed, the posterior does not depend on the design, "but excluding both sensitivity analyses and posterior predictive checks." With nonignorable collection "the posterior distribution does vary," even with likelihood, prior, and data fixed.

**Propensity scores are not enough for checking (p 204).** Different designs share the same propensity scores (complete randomization with π = ½ and independent coin flips with π = ½), so propensity scores "never supply enough information for posterior predictive replications." As the fraction of missing information rises, ignorability becomes the assumption that decides the answer; observational causal studies observe at most half of the potential data.

## 3. Sequential designs and stopping

**Neither impossible nor trivial (p 217).** "Appropriate Bayesian analysis of sequential experiments is sometimes described as essentially impossible and sometimes described as trivial, in that the data can be analyzed as if the treatments were assigned completely at random. Neither of these claims is true. A randomized sequential design is ignorable conditional on all the variables used in determining the treatment allocations, including time of entry in the study and the outcomes of any previous units that are used in the design."

**Use, response-adaptive and platform trials.** The posterior from an adaptive trial is valid when the model conditions on what drove the allocation: calendar time, entry order, and the outcomes the algorithm used. A Bayesian adaptive protocol that omits time from the model when allocation probabilities drift with time is not protected by "the likelihood principle." This is the Bayesian statement of the time-trend problem in platform trials (`platform-trial-operations.md` holds the operational side). Rosenbaum and Rubin 1984 (verified) show that Bayes inference under data-dependent stopping is sensitive to the model, which is why the stopping rule still belongs in the protocol and in the sensitivity analysis.

## 4. Why randomize, from a Bayesian

**Complete randomization (p 218 to 219).** With no covariates, randomization is the only route to an ignorable design. Among ignorable designs some are better: randomizing exactly half of 10 subjects to each arm beats independent coin flips because equal arms give higher expected posterior precision.

**Randomization given covariates (p 219).** Twelve field plots, random allocation against the systematic pattern ABABABBABABA. Both are ignorable given location. Randomization buys three things: an analysis that pretends x is unknown is still valid, and comparing it with the analysis using x is a model check unavailable to the systematic design; replications for posterior predictive checks; and protection against repeatedly using one systematic design whose validity rests on one modeling assumption.

**Designs that cheat (p 219 to 220).**
1. Assignment by an unrecorded variable (sunny plots get A): nonignorable; selection must be modeled, "at best a difficult enterprise."
2. Assignment by a recorded variable that perfectly aligns with treatment: the likelihood cannot separate them.
3. **Randomization that is still nonignorable:** an experimenter who randomizes completely when expecting large effects and uses blocks when expecting small ones makes φ depend on the prior for θ. Parameters are no longer distinct.

**Re-randomization until balance (p 217 to 218).** Fifty cows, randomized repeatedly until covariates looked balanced. Ignorable (depends only on recorded covariates) but unknown (the re-randomization decisions were not recorded). A better design would have blocked on the covariates. Use in peer review: "we re-randomized until groups were balanced" requires the covariates in the analysis model and the rule stated in the protocol.

**The street-corner survey (p 220).** Interviewing everyone who passes one corner between 11 am and noon: inference about the city is "highly sensitive to the prior distribution unless n/N is close to 1." A convenience sample is a nonrandomized design whose answer is mostly prior.

## 5. Observational studies

**Five conditions for a usable observational study (p 221).** (1) Controls well for background differences; (2) enough independent units per treatment for narrow intervals; (3) designed without reference to the outcome of the analysis; (4) attrition, dropout, and missing data minimized or modeled; (5) the analysis accounts for the information used in the design.

**Model dependence under imbalance (Figure 8.2, p 221 to 222).** With balanced groups the treatment estimate barely depends on the form of the outcome model. With little covariate overlap, a linear fit shows a positive effect and a mildly nonlinear fit of the same data shows none. Estimated propensity scores that fail to overlap reveal the problem even with many covariates. Use, expert reports: before accepting an adjusted observational estimate, ask for the overlap plot; without overlap the estimate is the model's extrapolation.

**Two difficulties (p 222).** Treatments can be so unbalanced that the dataset is "useless in practice for answering questions of substantive interest," and assignment usually depends on unmeasured factors.

**Noncompliance as missing data (p 223 to 224).** The vitamin A trial (Sommer and Zeger 1991, verified): 74 and 11,514 deaths and survivors among controls; never-takers 34 and 2,385; compliers 12 and 9,663 among those assigned. The instrumental-variables CACE estimate (ITT divided by the complier proportion) is "a 'method of moments' estimate, however, which is generally far from satisfactory." The Bayesian approach treats unknown compliance status in the control arm as missing data and can relax the exclusion restriction. The definitions and assumptions are owned by `gelman-causal-structure.md`.

## 6. Censoring and truncation: same 91 numbers, different answers

One object, 100 weighings on a N(θ, 1) scale, 91 values observed (p 224 to 228).

1. **Missing completely at random, known rate 0.1:** posterior N(ȳ_obs, 1/91), as if n = 91 were fixed.
2. **Unknown failure rate π:** same answer only if θ and π are a priori independent. If π depended on θ, the count of 91 itself would carry information about θ.
3. **Censored at a known 200 kg** (nine "too heavy"): posterior ∝ N(θ | ȳ_obs, 1/91) × [Φ(θ − 200)]⁹. Dropping the nine is wrong.
4. **Censored at an unknown point φ:** θ and φ become dependent in the posterior; the joint posterior must be computed.
5. **Truncated** (the number of weighings is not known): each observed value contributes N(yᵢ | θ, 1)/Φ(200 − θ). Censoring loses the values beyond the threshold but keeps their count; truncation loses both.

**Use, neuro-oncology and litigation.** Survival with administrative censoring is case 3. Registry or case-series data that include only patients who reached a center, survived to surgery, or lived long enough to be enrolled are truncated (case 5), and analyzing them as censored or complete overstates survival. In an expert report, name which case the opposing analysis is and whether its likelihood matches.

## 7. Two directions of error, with pointers for model selection and Bayes factors

**Owned elsewhere.** Selection bias from choosing among many models, the known failures of AIC, DIC, and WAIC, the two-example Bayes-factor verdict (genetics carrier against eight schools), and the interpretation of posterior predictive p-values (not uniform; not Pr(model true); the four stopping rules that leave inference unchanged but change model checking) are read into `biostat-methods/references/bda3-map.md` (chapter 6 and chapter 7 entries, August 8, 2026) and are not restated here. Pages agree between that file's 2021 printing and the 2025 edition used here.

**Two directions of error (p 184).** The posterior overstates uncertainty because not all substantive knowledge is in the model, and understates it because the model is wrong and other reasonable models exist. Hence checking against substantive knowledge and sensitivity analysis.

## 8. Decision analysis

**The four steps (p 238).** (1) Enumerate decisions d and outcomes x; (2) obtain p(x | d) from the posterior (a decision has no probability distribution; everything is conditional on d); (3) define utility U(x), for example QALYs; (4) choose the d with highest expected utility, recomputing at each node of a multistage tree with the information available then. Many applications stop after step 2 and leave the trade-off to decision makers.

**Nonsignificant coefficients still matter (p 237).** In the survey-incentive meta-analysis, coefficients without "statistical significance" are "still highly relevant for the decision problem, and we cannot simply set them to zero." Use: dropping an imprecise harm or cost term because P > .05 biases a decision model.

**The bronchoscopy tree (p 245 to 246; adapted from Moroff and Pauker 1983, verified).** A 95-year-old man with a probably malignant lung tumor: Pr(cancer) 0.9; life expectancy 34.8 months without cancer; with cancer, radiotherapy 16.7, surgery 20.3 with 35% operative mortality, no treatment 5.6; one month subtracted for treatment discomfort. Recomputed November 29, 2026, every figure matches:

| Option | Quality-adjusted life expectancy, months |
|---|---|
| Radiotherapy | 0.9 × 16.7 + 0.1 × 34.8 − 1 = 17.5 |
| Surgery | 0.65 × (0.9 × 20.3 + 0.1 × 34.8 − 1) = 13.5 |
| No treatment | 0.9 × 5.6 + 0.1 × 34.8 = 8.5 |

Bronchoscopy: sensitivity 70%, false-positive rate 2%, procedure mortality 5%. A positive test gives Pr(cancer) = 0.997 and radiotherapy is best (15.8); a negative test gives Pr(cancer) = 0.734 and radiotherapy is still best (20.5). Pr(positive) = 0.632. Expected value with bronchoscopy = 0.632 × 0.95 × 15.8 + 0.368 × 0.95 × 20.5 = 16.6, below 17.5 without it. "Bronchoscopy is pointless, since it would not affect the decision that is to be made."

**Use, clinic and expert work.** The general rule: a test that cannot change management has negative value once its risk is counted. In a standard-of-care dispute over a test not ordered (a biopsy before radiotherapy in a frail patient, a confirmatory scan), compute whether either result would have changed the treatment; if not, the omission caused no harm and may have been correct. The threshold machinery is owned by `hunink-thresholds-and-test-value.md`; this is the cleanest textbook worked tree to put in front of a jury or a resident.

**Radon policy comparison (p 246 to 247, 254 to 256; Lin, Gelman, Price, Krantz 1999, verified).** Indoor radon: geometric mean 0.67 pCi/L, geometric SD 3.1, mean 1.3; 50,000 to 100,000 homes above 20 pCi/L. Short-term basement canister tests cost $15 to $20 and are biased upward (geometric SD about 1.8 after correction); 12-month tests cost about $50 (geometric SD about 1.2). Under the hierarchical decision strategy at an action level of 4 pCi/L, only about 26% to 28% of the 70 million ground-contact homes would measure and 4.5% remediate, for $7.3 billion and 83,000 lives over 30 years. The policy of uncorrected short-term tests at home sale saves only 64,000 lives at the same cost and needs about $12 billion to match 83,000. Use: a worked national example that targeting testing by prior risk beats universal testing, transferable to screening programs (for example surveillance imaging intensity by predicted risk).

**Personal against institutional decision analysis (p 256 to 257).** For a person, formal analysis "has an element of circular reasoning, in that one can typically come to any desired decision by appropriately setting the subjective inputs." It is most useful when inputs are well defined, as in the bronchoscopy case. **Institutional decision analysis** is "the process of transparently setting up a probability model, utility function, and an inferential framework leading to cost estimates and decision recommendations," where decisions must be justified. Use: goals-of-care conversations in palliative medicine are personal decisions where the utility belongs to the patient, so a formal tree informs and does not decide; guideline and formulary decisions are institutional and owe a transparent model. Attack on a decision analysis offered in litigation: show that a plausible change in one subjective input reverses the recommendation (the circularity point), then ask which input was documented before the outcome was known.

## 9. Multiple imputation, Bayesian reading (p 451 to 454)

Imputations are posterior draws of the missing values. The imputer fits a joint model and then "takes the surprising step of discarding the inferences about the parameters," keeping a few completed datasets for analysts. With simulation, combining is just mixing the draws from each completed-data analysis. When the fraction of missing information is low, inference is insensitive to the missingness model; the authors recommend starting from an ignorable model and exploring plausible nonignorable ones. The combining formulas are owned by `baio-hta-priors-and-survival.md`.

## Use summary

| Setting | Item | Section |
|---|---|---|
| Unproven-therapy marketing, case series of successes | Ten sixes in 500 rolls | 2 |
| Adaptive or platform trial protocol | Model what drove allocation, including time | 3 |
| Peer review, re-randomization or convenience sample | Cheating designs; street-corner survey | 4 |
| Expert report, adjusted observational estimate | Overlap plot; five conditions | 5 |
| Registry or case-series survival | Censored against truncated | 6 |
| Reanalysis reporting Bayes factors | Discrete against continuous hypotheses | `bda3-map.md`, chapter 7 entry |
| Standard of care, test not ordered | Bronchoscopy tree | 8 |
| AI or algorithmic match evidence | Record-linkage calibration | 1 |
| Palliative goals-of-care, guideline decisions | Personal against institutional | 8 |

## Verified sources

1. Gelman A, Carlin JB, Stern HS, Dunson DB, Vehtari A, Rubin DB. *Bayesian Data Analysis*. 3rd ed. Chapman and Hall/CRC; 2013. doi:10.1201/b16018
2. Belin TR, Rubin DB. A method for calibrating false-match rates in record linkage. *J Am Stat Assoc*. 1995;90(430):694-707. doi:10.1080/01621459.1995.10476563
3. Rosenbaum PR, Rubin DB. Sensitivity of Bayes inference with data-dependent stopping rules. *Am Stat*. 1984;38(2):106-109. doi:10.1080/00031305.1984.10483176
4. Sommer A, Zeger SL. On estimating efficacy from clinical trials. *Stat Med*. 1991;10(1):45-52. doi:10.1002/sim.4780100110. PMID: 2006355
5. Moroff SV, Pauker SG. What to do when the patient outlives the literature, or DEALE-ing with a full deck. *Med Decis Making*. 1983;3(3):313-338. doi:10.1177/0272989X8300300309. PMID: 6645821
6. Lin CY, Gelman A, Price PN, Krantz DH. Analysis of local decisions using hierarchical modeling, applied to home radon measurement and remediation. *Stat Sci*. 1999;14(3):305-337. doi:10.1214/ss/1009212411

DOIs resolved through Crossref and PMIDs through PubMed on November 29, 2026. Author initials and order for items 4 to 6 follow the published records as BDA3 cites them; Crossref lists the radon authors in a different order, so confirm order against the journal page before submission.

Cited as the book cites them and not independently verified: Berger and Wolpert 1984 (*The Likelihood Principle*); Gelman 2011 and Gelman and Shalizi 2013 on the authors' philosophy; the 672-game football dataset; Parmigiani 2004; Heitjan, Moskowitz, and Whang 1999; Fouskakis and Draper 2008; Lau, Ioannidis, and Schmid 1997; Boscardin and Gelman 1996; Ford et al 1999.
