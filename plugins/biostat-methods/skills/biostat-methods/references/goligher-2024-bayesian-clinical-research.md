# Goligher, Heath, and Harhay 2024: the Lancet review of Bayesian statistics for clinical research

## Citation stub

Goligher EC, Heath A, Harhay MO. Bayesian statistics for clinical research. Lancet. 2024;404(10457):1067-1076. doi:10.1016/S0140-6736(24)01295-9. PMID 39277290, PMC12051211 (verified on PubMed, December 6, 2026). Held PDF is the accepted author manuscript; panel and figure numbers may differ slightly from the typeset version, so check against the journal copy before quoting page-specific text.

## Provenance

Read December 6, 2026 in full, including the reference list. Panels and figures are described from the manuscript text.

## What this file holds that no other file holds

The current front-door citation when a clinical manuscript, protocol, or report needs one authoritative general reference for "why Bayesian" aimed at clinicians, plus three citable specifics nothing else in the library carries: the Wijeysundera systematic reanalysis numbers, the multiplatform COVID anticoagulation borrowing example with its moderate-versus-severe split, and the Cornfield stopping-rule quotation.

## What it deliberately does not restate

- The EOLIA Bayesian reanalysis itself and the other published reanalysis exemplars: `jama-bayesian-reanalysis-exemplars.md` and `nejm-evidence-bayesian-commentary-cases.md` (this review's Panel 1 is EOLIA; cite the exemplar file's entry for the reanalysis numbers).
- Prior taxonomy and construction (neutral, skeptical, enthusiastic, MAP, elicited): `ohagan-priors-and-conflict.md` and the redo-bayes prior ledger; this file keeps only the review's one-line justifications for citation.
- Adaptive designs, error control by simulation, regulatory posture: `berry-bayesian-trials-canon.md`, `korn-freidlin-counter-canon.md`, `jama-2026-fda-bayesian-guidance-debate.md`.
- Credible versus confidence interval misinterpretation evidence (Hoekstra et al): already carried in the biostat-methods teaching layer; this review is a second citable source.
- Decision theory and expected value: `medical-decision-analysis` and `baio-hta-decision-and-evidence.md`.
- Hierarchical models at textbook depth: `bda3-hierarchical-models-and-priors.md`.

## The citable specifics

**Wijeysundera reanalysis numbers (their reference 33, quoted in the review).** Across 49 trials with non-significant P values, the posterior probability of benefit ranged from 2% to 97% and exceeded 80% in 15 of 49; across 39 "statistically significant" trials, 9 had posterior probability below 70% for a clinically large effect (HR < 0.8). Both directions of the standard misreading in two sentences: non-significant is not "no benefit," significant is not "clinically meaningful benefit." Verify the primary (Wijeysundera et al, J Clin Epidemiol 2009) before citing it directly rather than through this review.

**The intention irony (their Table 1 discussion).** Frequentists reject belief-based probability as subjective, yet frequentist inference conditions on the investigator's intentions (planned sample size, stopping rule, which outcome was primary) through the hypothetical replication set. The review states the likelihood principle consequence plainly: provided the prior is prespecified, the posterior is unaffected by why the study stopped. Pairs with the worked critical values in `kruschke-nhst-and-ppc.md`.

**Cornfield (their reference 37):** "To most scientists without previous exposure to statistics, as well as to most intelligent laymen, any dependence on stopping rules ... seems like a violation of common sense." The quotable authority for the same point from inside the NIH trial establishment.

**The Research in Context panel as Bayes.** Every Lancet-family paper already runs the Bayesian structure in prose: "Evidence before this study" is the prior, "Added value" the likelihood, "Implications of all the available evidence" the posterior. Ready-made teaching device and a disarming opener for a skeptical editor or jury.

**Hierarchical borrowing, worked (their Table 3).** In the COVID-19 multiplatform anticoagulation trial, moderate and severe patients sat in one hierarchical model: estimated effects differed sharply between severity strata, so the model borrowed almost nothing across them, while the three D-dimer subgroups within moderate disease were similar and pooled toward a common benefit. Borrowing is data-driven, not assumed: the clean two-sided example for protocols that propose hierarchical subgroup models.

**Thresholds and sample size.** No standard posterior-probability threshold declares a result practice-changing; the threshold is context-specific (cost, invasiveness, alternatives), and reporting prior plus posterior lets each stakeholder apply their own. Bayesian sample-size methods can target estimation precision rather than power, controlling the information the study will add. Hybrid designs keep Bayesian analysis while demonstrating frequentist operating characteristics by simulation for regulators.

## Use

- Manuscripts and protocols: the default single citation for a Bayesian-methods justification paragraph aimed at clinical reviewers; pair with `jama-2026-fda-bayesian-guidance-debate.md` when the venue is regulatory.
- Peer review: when a trial discussion equates P > .05 with absence of effect, the Wijeysundera 2-97% range is the one-line rebuttal; when a significant trial claims clinical importance, the 9/39 figure cuts the other way.
- Expert work and depositions: the Cornfield quotation and the Research in Context framing translate the Bayesian position into lay-credible language; the review's "no standard threshold" point also needs defending in reverse, since opposing counsel can cast context-specific thresholds as movable goalposts, so prespecify the threshold in the analysis plan and say who chose it and why.
- Teaching: diagnosis as Bayesian updating (pretest to posttest probability) is the review's opening analogy and matches the bayes-plain-language companion-mode script.

## Verified sources

1. Goligher EC, Heath A, Harhay MO. Bayesian statistics for clinical research. Lancet. 2024;404(10457):1067-1076. doi:10.1016/S0140-6736(24)01295-9. PMID 39277290.
2. Goligher EC, Tomlinson G, Hajage D, et al. Extracorporeal membrane oxygenation for severe acute respiratory distress syndrome and posterior probability of mortality benefit in a post hoc Bayesian analysis of a randomized clinical trial. JAMA. 2018;320(21):2251-2259. doi:10.1001/jama.2018.14276. PMID 30347031 (verified on PubMed, December 6, 2026; the exemplar file owns its content).
3. Wijeysundera DN, Austin PC, Hux JE, Beattie WS, Laupacis A. Bayesian statistical inference enhances the interpretation of contemporary randomized controlled trials. J Clin Epidemiol. 2009;62(1):13-21.e5. doi:10.1016/j.jclinepi.2008.07.006. PMID 18947971 (verified on PubMed, December 6, 2026). The primary's own abstract: 88 trials, 39 positive, hence the 49 negative trials quoted by Goligher.
4. Cornfield J. Sequential trials, sequential analysis and the likelihood principle. Am Stat. 1966;20(2):18-23. doi:10.2307/2682711 (verified December 6, 2026 against the JSTOR record and the reference list of JRSS-B 1989;51:334, both giving pages 18-23).
5. Greenhouse JB. On becoming a Bayesian: early correspondences between J. Cornfield and L. J. Savage. Stat Med. 2012;31(24):2782-2790. doi:10.1002/sim.5604. PMID 22941781 (verified on PubMed, December 6, 2026; the source of the review's Cornfield characterization).
6. Hoekstra R, Morey RD, Rouder JN, Wagenmakers EJ. Robust misinterpretation of confidence intervals. Psychon Bull Rev. 2014;21(5):1157-1164. doi:10.3758/s13423-013-0572-3. PMID 24420726 (verified on PubMed, December 6, 2026).
7. Spiegelhalter DJ, Myles JP, Jones DR, Abrams KR. Methods in health service research: an introduction to Bayesian methods in health technology assessment. BMJ. 1999;319(7208):508-512. doi:10.1136/bmj.319.7208.508. PMID 10454409 (verified on PubMed, December 6, 2026).
8. Lawler PR, Goligher EC, Berger JS, et al (ATTACC, ACTIV-4a, REMAP-CAP). Therapeutic anticoagulation with heparin in noncritically ill patients with Covid-19. N Engl J Med. 2021;385(9):790-802. doi:10.1056/NEJMoa2105911. PMID 34351721 (verified on PubMed, December 6, 2026).
9. Goligher EC, Bradbury CA, McVerry BJ, et al (REMAP-CAP, ACTIV-4a, ATTACC). Therapeutic anticoagulation with heparin in critically ill patients with Covid-19. N Engl J Med. 2021;385(9):777-789. doi:10.1056/NEJMoa2103417. PMID 34351722 (verified on PubMed, December 6, 2026).
10. Goligher EC, Lawler PR, Jensen TP, et al. Heterogeneous treatment effects of therapeutic-dose heparin in patients hospitalized for COVID-19. JAMA. 2023;329(13):1066-1077. doi:10.1001/jama.2023.3651. PMID 36942550 (verified on PubMed, December 6, 2026; the HTE companion to the Table 3 borrowing example).

Everything named in this file is now verified.
