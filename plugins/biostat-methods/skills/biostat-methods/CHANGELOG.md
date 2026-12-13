# Changelog: biostat-methods

Governed under `ABOUT ME/references/skill-governance.md`. Newest release first. The version is `metadata.version` in SKILL.md and nowhere else.
Semantic versions: MAJOR when a rule, trigger, or output contract changes so that earlier outputs would no longer pass; MINOR when a module, source, script, or trigger is added; PATCH for a correction. `0.9.x` means pre-governance baseline, not yet audited. `1.0.0` is earned by passing the first governed audit (citations re-verified with dates, self-test present and passing, no open item older than one audit cycle).

## Open items
<!-- One dated line per defect, gap, stale citation, or routing extension living outside this skill, appended as found: "- YYYY-MM-DD - what failed or is missing (where it was seen)". Resolve an item by moving its line into the release entry that fixes it. -->

## [2.4.0] - 2026-12-13
- Fixed: converted 1,106 em dashes across SKILL.md and 27 reference files (colons, semicolons, commas, parentheses; empty table cells read "none"). Kept 13 by design: six inside published article titles in citations-ama.md and seven inside verbatim source quotations.
- Added: routing rows for bernardo-reference-analysis (redo-bayes) and bernardo-foundations-exposition (bayes-plain-language); Bernardo cross-link sections in references/robert-bayesian-choice.md and references/bayes-foundations-and-critiques.md.
- Changed: operating rule 9 states the count (fourteen namespaces) in one sentence and requires the full list when asked whether two numerals share a list. tests/acceptance.md row 8 updated from "ten" to "fourteen".
- Acceptance: 8/8 PASS on 2.4.0, 2026-12-13, blind runs on SKILL.md only with a separate grader; row 8 passed on its third run after the rule 9 change.
- Mitigated (outside the skill): claude.ai auto-load misses. CLAUDE.md now routes every statistics or study-design question to load biostat-methods by name. The two duplicate 2026-10-24 lines are merged here; live auto-load itself is platform behavior and stays unverified.
- Resolved open items:
  - 2026-12-13 - 1119 em dashes remain across 28 files (SKILL.md and references/; house rule: none); only bda3-map.md was in scope for 2.3.0 (seen in the 2.3.0 audit)
  - 2026-10-24 - 2026-10-24 - auto-trigger on claude.ai unreliable (3 live rounds, no load); loads every time when named in the prompt. Operating rule: name the skill for must-follow work
  - 2026-10-24 - 2026-10-24 - live claude.ai trigger miss persists after description rewrite (fresh chats, skill enabled); cause outside SKILL.md text
  - 2026-10-18 - tests/acceptance.md not rerun against the 1.3.0 release of 2026-10-18 (Bernardo distillation session); run at next governed audit
  - 2026-10-18 - routing entries bernardo-reference-analysis.md (owner redo-bayes) and bernardo-foundations-exposition.md (owner bayes-plain-language) added 2026-10-18 (LIBRARY-INDEX.md, ROUTING-DETAIL.md); named, not bundled; fold pointers into robert-bayesian-choice.md and bayes-foundations-and-critiques.md at next rebuild

## [2.3.0] - 2026-12-13
- Added: bundled `references/kruschke-nhst-and-ppc.md` and `references/goligher-2024-bayesian-clinical-research.md` (this skill owns both; masters in ABOUT ME/references/), with routing rows.
- Added: routing rows for jeffreys-1946-invariant-prior (redo-bayes), bayes-1763-essay-barnard-1958 (bayes-plain-language; not yet bundled in its owner), bayesian-survival-methods-trio and bartos-2022-informed-bayesian-survival (redo-bayes), and ama-manual-of-style-rules (protocol-writer).
- Fixed: removed all 30 em dashes from references/bda3-map.md (house rule), replaced by colons, commas, semicolons, or parentheses; table cells now read "none".
- Resolved open items:
  - 2026-12-13 - The GitHub plugin edition (itremont/MyData, plugins/biostat-methods, plugin.json 2.1.0) is now behind 2.2.0 and still numbers the Bayes-across-disciplines corpus 300-343. Per Ivo's decision of 13 Dec 2026 edits happen only in skills/src; refresh the public edition by exporting from src (choose the public subset; keep or translate the 1300 numbering) rather than editing Git, and never upload the Git zip to claude.ai (resolved: full 2.3.0 with 1300 numbering merged to itremont/MyData master, PR #2, commit 481562f)
  - 2026-12-06 - routing entries added December 6, 2026 (LIBRARY-INDEX.md, ROUTING-DETAIL.md) for jeffreys-1946-invariant-prior.md, bayes-1763-essay-barnard-1958.md, kruschke-nhst-and-ppc.md, bayesian-survival-methods-trio.md, bartos-2022-informed-bayesian-survival.md, goligher-2024-bayesian-clinical-research.md as routed; fold in at next rebuild
  - 2026-11-29 - references/bda3-map.md carries 39 em dashes from the August 8, 2026 entries (house rule: none); fix at next governed audit (seen November 29, 2026)
  - 2026-10-26 - routing entry ama-manual-of-style-rules.md added October 26, 2026 (CLAUDE.md, ROUTING-DETAIL.md; owner protocol-writer); fold in at next rebuild; JAMA reporting layer (no LOCF, no baseline P values in randomized arms, banned nontechnical terms, multivariable vs multivariate)

## [2.2.1] - 2026-12-13
- Fixed: run-together superscripts on the Bonferroni expert-witness line (¹⁰¹⁴¹⁰¹⁶ -> ¹⁰¹⁴˒¹⁰¹⁶).
- Fixed: removed the stale "Known limits of the 200-series corpus" paragraph that still said Mayo and Senn were unrepresented and 12 of 72 items unverified; replaced with a one-line superseded note pointing to the current section.
- Verified: all 55 routed files present; Shiny check_apps.R passed on the Mac Studio (0 FAIL).

## [2.2.0] - 2026-12-13
- **Merge of the two lines (Ivo's decision of 13 December 2026: merge as 2.2.0; skills/src stays the single source, the GitHub plugin itremont/MyData becomes a slimmer public edition).** The 2.x edition in the Git marketplace (plugin.json 2.1.0; prebuilt claude.ai zip 2.0.0) had branched from this skill before August 2026 and was developed separately: it lacked 33 reference modules added here from August to November (BDA3 maps, JAMA Guide series, van Zwet, Kronthaler-Held, Breslow-Day, McElreath, Pearl, BMCP and others; 1.66 MB against 0.88 MB of references) and re-opened the queue of references 53-58 eliminated here on 8 August 2026 on Ivo's instruction. Rule applied: this file is the base; a Git change was taken only where it was demonstrably new (dated 13 December 2026, or adding information); where Git only deleted or held an older state, this file's text stands.
- **Added `references/bayes-across-disciplines.md` (twenty-ninth module), renumbered.** Git numbered its corpus 300-343, which collides with this skill's own 300-series (odds ratios, Bayesian survival: e.g. 313 is BDA3 here, a sociology paper there). Renumbered to the **1300-series**, keeping the last two digits (Greenland, Senn et al. 2016, Git's 341, is **1341** here). 298 occurrences converted by script with DOIs, URLs, PMIDs and page ranges protected (Greenland's 31(4):337-350 and the DOI dyi312 left intact; every converted plain number reviewed); all 44 numbers cited exist in the list. Reference list section added to `citations-ama.md`; new operating rule 12 (the two tiers: quote only from the ten read in full); rule 9 names the 1300-series; routing row, reading-order sentence (reconciled with rule 12), reference-table row and the 1300-series history block added to SKILL.md (the 2.x-only INSTALL.md remark dropped).
- **FDA January 2026 Bayesian draft guidance:** the prose full entry in `adaptive-bayesian-trials.md` replaced by Git's structured section C.1 (citation stub, bibliographic note, section-by-section reading, 13 December 2026); this file's cross-reference notes kept; reference 127 keeps its URL and access date (Git had dropped them, which AMA requires for a web document) and gains Git's page-count note.
- **200-series bibliography (Git's 13 December 2026 work):** references 213, 214, 221, 222, 223, 248, 254, 255, 257, 258 now carry Git's confirmations; stub 217 gains its full author list and arXiv DOI, plus the publication-status note (still a preprint) in `bayesian-priors-and-elicitation.md`. Reference 213: a Crossref search from the Mac on 13 December 2026 found no record (Git had recorded Crossref as unreachable), so volume, pages and DOI stay unestablished.
- **Citations verified 13 December 2026** for everything this release adds or changes (61 checks: PubMed esummary for each PMID, Crossref or doi.org for each DOI, titles matched): all resolve; 217 and 1342 are arXiv DOIs (DataCite, resolve at doi.org); 258 stays marked unverified as before; 213 has no identifier (above).
- Version note: 2.2.0 is set by hand (skillctl bump cannot jump from 1.12.0) so it is unambiguously above the Git edition's 2.1.0.

## [1.12.0] - 2026-11-29
- Folded the November 29, 2026 BDA3 distillation: bundled bda3-hierarchical-models-and-priors.md and bda3-data-collection-and-decision.md (masters in ABOUT ME/references/, partitioned against bda3-map.md so nothing is stated twice); routing rows, three expert-witness rebuttals, two trial-design rules placed at their workflow steps; bda3-map.md status and extension queue updated; BDA3 R-hat 1.1 and n_eff 5m marked superseded by the computation gate; ledger row 313 extended. Citations verified November 29, 2026 (PubMed, Crossref). Light path (content only).
- Resolved: 2026-11-29 - routing entries bda3-hierarchical-models-and-priors.md (owner), bda3-data-collection-and-decision.md (owner), ros-active-statistics-gap-fill.md added November 29, 2026 (LIBRARY-INDEX.md, ROUTING-DETAIL.md); fold in at next rebuild; bundle both bda3 files as vendored copies; BDA3 R-hat 1.1 and n_eff 5m flagged superseded by bayesian-workflow-computation.md

## [1.11.0] - 2026-11-25
- Bundled and routed five owned files: vanzwet-2024-cochrane-p-value-calibration, hogan-2026-model-guided-trial-design, jama-2026-fda-bayesian-guidance-debate, vassend-false-model-semantics, hardt-recht-ml-verdict; named redo-bayes-owned nejm-evidence casebook and marin-robert verdict. Light path (content only).
- Resolved: 2026-11-25 - routing entry nejm-evidence-bayesian-commentary-cases.md, marin-robert-bayesian-essentials-verdict.md added 2026-11-25 (LIBRARY-INDEX.md, ROUTING-DETAIL.md); fold in at next rebuild
- Resolved: 2026-11-25 - routing entry vanzwet-2024-cochrane-p-value-calibration.md added 2026-11-25 (LIBRARY-INDEX.md, ROUTING-DETAIL.md); fold in at next rebuild
- Resolved: 2026-11-25 - routing entry hogan-2026-model-guided-trial-design.md added 2026-11-25 (LIBRARY-INDEX.md, ROUTING-DETAIL.md); fold in at next rebuild
- Resolved: 2026-11-17 - routing entry jama-2026-fda-bayesian-guidance-debate.md added November 17, 2026 (LIBRARY-INDEX.md, ROUTING-DETAIL.md); fold in at next rebuild
- Resolved: 2026-10-25 - routing entry hardt-recht-ml-verdict.md added October 25, 2026 (LIBRARY-INDEX.md, ROUTING-DETAIL.md); fold in at next rebuild
- Resolved: 2026-10-25 - routing entry vassend-false-model-semantics.md added October 25, 2026 (LIBRARY-INDEX.md, ROUTING-DETAIL.md); fold in at next rebuild

## [1.10.0] - 2026-11-17
- Added references/jama-guide-statistics-methods-2019-2026.md: the remaining 67 articles of the JAMA Guide to Statistics and Methods collection (sections A.6-M, items 30-167), read in full from jamanetwork.com, citations verified November 17, 2026 by PubMed and Crossref; routing row and compatibility field updated
- Second pass the same day: page ranges and PMIDs for 45 items completed against PubMed (items 43, 49, 76, 123 keep their own notes); master copy placed in ABOUT ME/references/ with LIBRARY-INDEX.md and ROUTING-DETAIL.md entries

## [1.9.0] - 2026-11-14
- 1.9.0: trigger row for bayesian-workflow-prior-and-loo-cases.md (prior mechanics, conflict tail behavior, count-model LOO ladder); folds the November 13, 2026 routing entry
- Resolves open item: 2026-11-14 - routing entry bayesian-workflow-prior-and-loo-cases.md added November 13, 2026 (LIBRARY-INDEX.md, ROUTING-DETAIL.md): ch 17 prior-specification procedure, sec 5.10 tail doctrine, ch 24 count-model LOO ladder, sec 8.1-8.2 rootogram and PAV calibration; fold in at next rebuild

## [1.8.0] - 2026-11-07
- Folded November 7, 2026 routing entry: bundled jama-guide-statistics-methods.md and schetinin-bayesian-trees-verdict.md (master in ABOUT ME/references/), trigger placed at the workflow step, compatibility field shortened under 500 characters; citations verified November 7, 2026 by PubMed, Crossref, CourtListener, or official source
- Resolves open item: 2026-11-07 - routing entry jama-guide-statistics-methods.md and schetinin-bayesian-trees-verdict.md added November 7, 2026 (LIBRARY-INDEX.md, ROUTING-DETAIL.md); owner of both, bundle copies; fold in at next rebuild

## [1.7.0] - 2026-11-06
- 1200-series: Julia/Turing.jl references (Fjelde 2025, Elmokadem 2023, Roesch 2023, Datseris 2024, Storopoli); BARG step 2 independent-implementation line

## [1.6.0] - 2026-11-06
- Feynman layer (6 Nov 2026): verified Caltech/NASA/Crossref citations of Feynman's method and epistemology writings added at the steps that use them; strings, pins, and attacks in feynman-scientific-integrity.md (master in ABOUT ME/references/, owned by causal-bias-audit)

## [1.5.0] - 2026-10-28
- Project Euclid 2011-2016 working rules (16 papers, 15 read in full text, DOIs and PMIDs verified 2026-10-28), written into workflow steps; master ABOUT ME/references/bayesian-analysis-journal-2011-2016.md, bundled in redo-bayes

## [1.4.0] - 2026-10-24
- Description rewritten so claude.ai loads the skill: added the trigger phrasings that missed in the live run of 2026-10-24 (skill never loaded).

## [1.3.4] - 2026-10-25
- Rule 5 defines R-hat below 1.01 and ESS above 400 as the convergence thresholds, the 10,000-draw figure as HDI stability only, with namespace numerals and the deciding threshold named

## [1.3.3] - 2026-10-24
- Operating rule 9 now says ten numbering namespaces and describes the 900-series (citations-ama.md); item 56 R-hat wording aligned to 'below 1.01'; acceptance row 8 expected text updated

## [1.3.2] - 2026-10-24
- Operating rule 9 now says nine numbering namespaces (1-52 plus the 100 to 800 series; counted). ESS wording made to agree with the cited source (bmcp-modeling-computation.md, Vehtari 2021, reference 700: ESS > 400): rule 5, item 51 and kruschke-dbda.md changed from 'at least 400' to 'above 400' (primary paper not re-read this session). Compatibility field corrected: pearl-causal-apparatus.md sits in this skill's own references folder. Acceptance rows 7-8 added, pending.

## [1.3.1] - 2026-10-21
- Acceptance row 6 added for evidence_and_design (shiny/check_apps.R 10 PASS, 0 FAIL on the Mac Studio, 2026-10-21; launch wording not yet run blind). Bundled de-finetti-foundations.md checked identical to the ABOUT ME master. Row cap retired 2026-10-21. No SKILL.md rule or script changed.
- Resolves open items:
  - 2026-10-18 - tests/acceptance.md has no prompt for shiny/evidence_and_design; cap retired 2026-10-21 (at least 3 rows, no maximum): add the row at the next rebuild (1.1.0 build)
  - 2026-10-21 - de-finetti-foundations.md extended 2026-10-18; refresh the bundled master at this skill's next rebuild (transferred from redo-bayes and bayes-plain-language Open items at their governed audits, 2026-10-21)

## [1.3.0] - 2026-10-18
- Bundles bernardo-intrinsic-testing.md (owner): intrinsic discrepancy, Bayesian reference criterion with its 1999-2015 calibration drift, intrinsic regions, the case against point-mass Bayes factors, RV144 and two-means methods, discussant attacks and concessions; routing row and coverage-ledger row 909-916 added. 10 DOIs Crossref-verified 2026-10-18.
- Vendored file: `references/bernardo-intrinsic-testing.md` (master `ABOUT ME/references/bernardo-intrinsic-testing.md`, copied 2026-10-18, refreshed at each rebuild).
- Governance note: `tests/acceptance.md` not rerun against 1.3.0 in the distilling session; rerun at the next governed audit (logged as an Open item).

## [1.2.0] - 2026-10-18
- MINOR: de-finetti-foundations.md bundled into references/ (this skill owns it; it had no routing row and was unreachable from its own skill) after the master was merged with the page-cited passages read October 18, 2026 (La prévision 1937 at numdam; Statistica 2016, 2017, 2010; Good 1977; Berkovitz 2019 preprint; Dawid and Musio 2014 arXiv). Routing row added. Expert-witness section: outcome-bias bullet gets its primary source; new just-opinion bullet (coherence, evidence-ranked prior, proper scoring) with the rule that the slogan is never quoted bare. citations-ama.md 903-908 verified (Crossref DOIs resolve; numdam item page) October 18, 2026. Coverage ledger row 903-908. Compatibility field declares the bundled file (475 characters). Acceptance tests not rerun (documentation only).

## [1.1.0] - 2026-10-18
- MINOR: local Shiny app, requested by Ivo 16 October 2026. New shiny/evidence_and_design (evidence calibrator: Sellke-Bayarri-Berger and Goodman lower bounds on the Bayes factor for a point null and the lowest posterior probability of the null against any prior probability; Bayesian two-arm binary design simulator: beta distribution priors, decision rule on P(p_T > p_C | data), up to six analyses, optional futility, Monte Carlo standard errors, threshold calibrated on one set of null trials and checked on a fresh set), launch.R (127.0.0.1 only), check_apps.R (headless). SKILL.md: two routing rows (the app; the Baio fold-in below), Interactive tools section, coverage ledger 900-902, compatibility. references/citations-ama.md 900-series: Sellke, Bayarri, Berger 2001 doi:10.1198/000313001300339950 Crossref-verified; Goodman 1999 PMID 10383350 PubMed-verified; Berry, Carlin, Lee, Muller 2010 doi:10.1201/EBK1439825488 Crossref-verified; all 18 October 2026. Verification on the Mac Studio, 18 October 2026 (R 4.5.3, shiny 1.14.0): check_apps.R 10 PASS, 0 FAIL (bound at P = .05 0.40716 and minimum posterior probability of the null 0.289 as published; beta quadrature against 1e6 draws; one-look type I error 0.0245; five looks 0.0705; calibrated threshold 0.9882 gives fresh-set type I error 0.0238 against 0.025); served on 127.0.0.1 only; viewed rendered.
- Resolves open item (resolved in this release): 2026-10-16 - CLAUDE.md routing bullet baio-hta-priors-and-survival.md added 2026-10-16 (owner redo-bayes); fold in a Reference library entry at next rebuild. Folded as a routing row naming the redo-bayes skill as owner of the bundled file.

## [1.0.0] - 2026-10-13
- Governed audit passed 2026-10-12: citations verified (94 PMIDs via PubMed with first-author match, 131 DOIs via Crossref or doi.org, 12 October 2026; DOIs for 700 and 702 corrected; 503 tag corrected to full text), acceptance 5/5 (blind runs, separate grader), routing folded: platform-trial-operations.md and kronthaler-held-2026-edgington-prediction.md bundled into references/ with routing rows and triage item 60 (reference 800), supersession notes written into adaptive-bayesian-trials.md (Woodcock-LaVange, Saville-Berry), kruschke-dbda.md (R-hat 1.1 and the 10,000 ESS heuristic), triage item 51, and BARG step 2; compatibility field declares the named external files. Added a Hard rules output contract (prior as a named distribution with constants, bias audits routed to causal-bias-audit with the Kahneman statement, Bayes-factor-alone answer, unmeasured-confounder answer, the Kruschke 10,000 attribution).
- Resolves open item (resolved in this release): 2026-10-12 - Reference 503 (BARG): SKILL.md says read in full, reference list still tags it abstract-level (blind run, 2026-10-12)
- Resolves open item (resolved in this release): 2026-10-12 - acceptance row 4 failed blind run on v0.10.1: FAIL: does not state that Kahneman is read into causal-bias-audit, not this skill (tests/acceptance.md, 2026-10-12)
- Resolves open item (resolved in this release): 2026-10-12 - acceptance row 1 failed blind run on v0.10.1: FAIL: primary prior stated as "flat prior on log HR" with no distribution constants (tests/acceptance.md, 2026-10-12)
- Resolves open item (resolved in this release): 2026-10-11 - Routing bullet in ABOUT ME/CLAUDE.md extends this skill with kronthaler-held-2026-edgington-prediction.md (prior-free prediction intervals, Edgington confidence distributions); fold into the meta-analysis module at the next MINOR rebuild (2026-10-11).
- Resolves open item (resolved in this release): 2026-10-03 - Routing bullets in ABOUT ME/CLAUDE.md extend this skill from outside (platform-trial-operations.md supersedes two in-skill entries; computation thresholds superseded by bayesian-workflow-computation.md). Fold the supersessions into the in-skill module text at next rebuild so the bundle is self-consistent (2026-10-03).

## [0.10.1] - 2026-10-12
- Tversky routing now names the owning skills that bundle each file instead of ABOUT ME paths; resolves the 2026-10-12 external-dependency open item

## [0.10.0] - 2026-10-12
- Routing row to tversky-*.md for human probability judgment, calibration and resolution, partition dependence, and choice-based elicitation; new trial-design rule on prior-elicitation formats; dated note

## [0.9.1] - 2026-10-11
- Resolved: bayesian-survival.md Schetinin 2013 entry had figures from related-work cohorts (8,509; 13,164) attributed to the authors' experiments and a survey-depth flag; re-read in full 2026-10-11 and corrected (this session)
- PATCH: references/bayesian-survival.md, Schetinin 2013 entry rewritten from the full preprint read 2026-10-11 (14,840 NTDB patients with 11-15 injuries; HL 3680.5 to 93.4; accuracy 0.832 to 0.894; Table 2 and Table 3 figures; related-work cohorts no longer attributed to the authors); survey-depth flag retired. New library file kronthaler-held-2026-edgington-prediction.md routed to this skill via ABOUT ME/CLAUDE.md (interim extension; fold in at next MINOR).

## [0.9.0] - 2026-10-03
- Governance baseline. Version stamp and this changelog introduced. Changes before this date were not recorded per change; the only trace is the dated bundles in dist/ and archive/: 2026-08-08 2026-08-09 2026-08-12 2026-10-02.
- Not yet audited under governance: citations not re-verified with dates, no self-test in tests/acceptance.md. Both are required before 1.0.0.

Vendored files (refreshed from `ABOUT ME/references/` at each rebuild): `references/platform-trial-operations.md`, `references/kronthaler-held-2026-edgington-prediction.md` (added 1.0.0, 2026-10-12).
