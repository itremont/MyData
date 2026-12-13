# The 2026 JAMA debate over FDA's Bayesian draft guidance: three Perspectives, for, qualified, and against

## Citation stub

Three Perspectives published online together in *JAMA* on March 23, 2026, in print May 19, 2026, vol 335, issue 19:

- Evans SR, Fleming TR, Janes H, Dodd LE. Reflections on FDA draft guidance on Bayesian methods in trials: protecting scientific integrity and evidentiary standards. pp 1659-1661. PMID 41870422; PMC13508263.
- Gelman A, van Zwet E, Wiecek W. FDA draft guidance for the use of Bayesian methods in clinical trials. pp 1662-1663. PMID 41870890.
- Lee JJ, Harrell FE, LaVange LM, Spiegelhalter DJ. Embracing Bayesian methods in clinical trials: FDA's long-awaited draft guidance. pp 1664-1666 (end page read from the JAMA article page; PubMed and Crossref give only the first page). PMID 41870893.

## Provenance

Read November 17, 2026. Evans et al in full from PubMed Central. Gelman et al and Lee et al from the full-text HTML on the JAMA Network article pages (free access), extracted by a fetch; the Lee figure was read from its description, not from the image. Every argument below is from those readings. The guidance itself is not restated here; it was read in full on August 8, 2026 and lives in `biostat-methods` (`adaptive-bayesian-trials.md`, section C, reference 127).

## What this file holds that no other file holds

The three positions that senior statisticians took on the draft guidance in the same JAMA issue, with the arguments each one makes, the examples each one uses, and the weak points in each. It turns the guidance from a regulatory text into a contested one, which is what a protocol justification, a peer review, or a cross-examination about a Bayesian design actually meets.

## What it deliberately does not restate

- The guidance's content (success criterion Pr(d > a) > c, the three routes to choosing a and c, borrowing, estimands, computation, named precedents): `biostat-methods` (`adaptive-bayesian-trials.md`, section C).
- Published reanalyses and their defects: `jama-bayesian-reanalysis-exemplars.md`.
- Operating characteristics and type I error simulation for Bayesian designs: `biostat-methods` (`adaptive-bayesian-trials.md`) and `protocol-writer` (`bayesian-design.md`).
- Daubert and Rule 702 mapping of a Bayesian analysis: `bayes-plain-language` (`audiences.md`) and `rmse4-defensibility.md`.

## 1. For: Lee, Harrell, LaVange, and Spiegelhalter

The guidance "dispels the misconception that FDA opposes the use of bayesian methods" and, in their reading, "establishes bayesian methods as viable options in all contexts." History given: CDRH's 2010 Bayesian device guidance; PDUFA VI and the 21st Century Cures Act (2016) leading to the Complex Innovative Design pilot; the 2019 adaptive design guidance.

Core argument: a P value answers an indirect question (are these data unlikely if the drug does nothing); a posterior answers the direct one (does the drug work). One transparent choice, the prior, replaces several frequentist choices (multiplicity adjustment, noninferiority machinery, adaptive-trial corrections).

Worked figure: response 12 of 22 vs 5 of 22, analyzed under a weak and a moderate normal prior on the log odds ratio, with regions for similarity (OR 0.80 to 1.25), harm, benefit, and substantial benefit (OR > 2). One reported 95% CrI for the OR is 0.62 to 5.43.

Four uses named: borrowing (prior trials, real-world data, basket subgroups); continuous learning at interim looks, with key adaptations prespecified; skeptical, optimistic, or noninformative priors, skeptical suiting noncurative therapies; and operating characteristics defined by the Bayesian model itself, distinct from type I error. International alignment: ICH E9, E11A, draft E20; an EMA reflection paper on Bayesian methods in its 2025-2026 workplan.

Their own limits: Bayesian methods are "not a panacea", can need larger samples, and priors need justification and sensitivity analysis; they ask for education, usable software, and reporting standards.

**Weak points.** The claim that one prior replaces multiplicity adjustment holds only if the prior on the multiple contrasts is itself defensible, which moves the multiplicity problem rather than removing it. "Viable in all contexts" is advocacy; the guidance's own scope is primary inference in drug and biologic trials.

## 2. Qualified support: Gelman, van Zwet, and Wiecek

They welcome formal, transparent use of prior information and note that frequentist sample-size planning already uses prior information informally.

**Type I error.** They call it "a major break from the past" that "the FDA no longer insists on type I error control" when the prior is informative. Their argument: when substantial prior information exists, the point null that defines type I error may itself be implausible, so other success criteria, including explicit risk-benefit analysis, are appropriate.

**Borrowing as partial pooling.** Historical controls, extrapolation, subgroups, and external controls are all hierarchical-model and meta-analysis problems; Bayesian methods should apply to all trials, not only pediatrics and rare disease.

**Their two rules for priors:** "the prior should be clearly stated", and the reader must be able to see how much the prior moved the result. Success criteria should be agreed in advance; the guidance is less concrete there than it should be. Data models need prespecification and checking (simulation, posterior predictive checks).

**Bayes for the regulator.** FDA's own approval reasoning could be Bayesian. They cite Janiaud et al (2021) for FDA decisions not citing earlier reasoning, and the February 2026 refuse-to-file letter for an mRNA influenza vaccine (reversed in about a week) as a case where hierarchical modeling of existing data could have answered the older-adult question without a new trial.

**Weak points.** The Janiaud denominator: 912 applications were reviewed, but the finding rests on 22 applications that had extra review for efficacy, 7 of which were approved on reinterpretation alone (verified in PubMed). Quote it as 22 close calls, never as 912 decisions. The vaccine episode is a news event, not peer-reviewed evidence. "No longer insists on type I error control" is their reading; the guidance keeps calibration to type I error as one of its three routes.

## 3. Against, or at least for restraint: Evans, Fleming, Janes, and Dodd

Bayesian methods have earned their place in diagnosis, prediction, early-phase trials, and rare disease; in confirmatory trials they have mostly been supplementary. Three risks for confirmatory use: (i) giving up the benefits of randomization by combining external information with randomized data; (ii) loss of objectivity through sponsor- or investigator-specific priors; (iii) loss of robustness through strong, sometimes unverifiable assumptions.

**Randomization.** Its value is protection against unknown confounders and a valid basis for error rates and interval coverage. Informative priors can bias effect estimates and alter error rates; simulation "cannot cover the full range of possibilities," so frequentist operating characteristics must still be assessed.

**Objectivity.** Many RCTs have overturned expert opinion. If the investigator's goal is to "establish" rather than to "determine whether," selection of the evidence behind the prior will be biased, more so if done post hoc. Priors "are not universal": sponsor, regulator, payer, IRB, patient, and data monitoring committee may hold different ones. Uninformative priors maximize objectivity and often reproduce the frequentist answer.

**Robustness.** Against the guidance's adult-to-child example: STARTS-2, sildenafil in pediatric pulmonary arterial hypertension, found mortality HR 3.95 (95% CI, 1.46-10.65) for high vs low dose, an effect not seen in adults. They point to FDA's ADEPT 7 workshop and validated bridging biomarkers.

**Transparency.** Quantify the relative influence of prior and data; a frequentist analysis, or a Bayesian one with a noninformative prior, should be a standard supplementary analysis. They reject the FDA news release's framing of the guidance as "modernizing statistical methods": methods that preserve randomization are principled, not outdated. Precision bought with bias is a bad trade, because bias is harder to see.

**Weak points.** STARTS-2 is a dose comparison within children from the long-term extension of a dose-randomized trial, and the trial's own authors say "multiple analyses raised uncertainty about the survival/dose relationship" (verified in PubMed). It shows that children can differ from adults, not that a downweighted adult prior would have hidden the signal; a robust mixture prior is built for that case. The randomization argument applies equally to frequentist trials that use external controls, as Evans et al concede, so it is an argument about external data, not about Bayes.

## 4. Where all three agree

All three demand a stated, justified prior; a visible measure of the prior's influence; prespecification; and sensitivity analysis. None defends a prior chosen after the data. That shared floor is what a protocol must meet whichever camp the reviewer belongs to.

## 5. Use

**Protocol (`protocol-writer`).** Write the prior justification so that it answers all three Perspectives at once: state the prior and its effective sample size; show the share of posterior precision it would carry at the planned sample size; prespecify the success criterion route (calibration to type I error, or a stated decision-theoretic route); report simulated frequentist operating characteristics; plan a noninformative-prior analysis as a supplementary analysis.

**Peer review (`clinical-peer-review`).** Ask the Evans questions (who chose the prior, when, from which evidence, selected how) and the Gelman questions (is the prior stated, can I see its influence). Use the Lee figure as the model for clinically defined posterior regions.

**Expert witness (`medical-expert-report-builder`, `expert-witness-deposition-prep`).** Expect opposing counsel to read Evans et al aloud: "the integrity of randomization could be further compromised by incorporating prior beliefs." Answer: the opinion uses a noninformative or skeptical prior as the primary or a co-primary analysis, shows the prior's share of the posterior, and agrees with the frequentist result on direction; all three Perspectives accept that. Do not quote "the FDA no longer insists on type I error control" as the agency's position; it is Gelman's reading of a draft.

**Teaching (`bayes-plain-language`).** The three Perspectives are a ready classroom debate: same document, three readings, one shared floor.

## Verified sources

1. Evans SR, Fleming TR, Janes H, Dodd LE. Reflections on FDA draft guidance on Bayesian methods in trials: protecting scientific integrity and evidentiary standards. *JAMA*. 2026;335(19):1659-1661. doi:10.1001/jama.2026.4175. PMID: 41870422
2. Gelman A, van Zwet E, Wiecek W. FDA draft guidance for the use of Bayesian methods in clinical trials. *JAMA*. 2026;335(19):1662-1663. doi:10.1001/jama.2026.4178. PMID: 41870890
3. Lee JJ, Harrell FE, LaVange LM, Spiegelhalter DJ. Embracing Bayesian methods in clinical trials: FDA's long-awaited draft guidance. *JAMA*. 2026;335(19):1664-1666. doi:10.1001/jama.2026.4179. PMID: 41870893 (end page from the JAMA page only)
4. Janiaud P, Irony T, Russek-Cohen E, Goodman SN. U.S. Food and Drug Administration reasoning in approval decisions when efficacy evidence is borderline, 2013-2018. *Ann Intern Med*. 2021;174(11):1603-1611. doi:10.7326/M21-2918. PMID: 34543584
5. Barst RJ, Beghetti M, Pulido T, et al. STARTS-2: long-term survival with oral sildenafil monotherapy in treatment-naive pediatric pulmonary arterial hypertension. *Circulation*. 2014;129(19):1914-1923. doi:10.1161/CIRCULATIONAHA.113.005698. PMID: 24637559

**Cited as the Perspectives cite them and not independently verified:** the February 2026 mRNA influenza vaccine refuse-to-file letter and its reversal (Gelman et al); the ADEPT 7 workshop (Evans et al); the FDA news release language "modernizing statistical methods" (Evans et al); the EMA 2025-2026 workplan item (Lee et al).
