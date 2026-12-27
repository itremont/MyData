# biostat-methods v2.0.0: installation and verification record

Date of check: 2026-08-08 (sections marked 13 December 2026 were added on that date)

> **Historical record. It does not describe the current version.** Three things have changed since it was written:
>
> - **Reference numbers.** The 300-series named below (300-343) is now the 1300-series (1300-1343). Add 1000 to each number: 341 below is 1341 now. The current 300-series is a different list, starting with odds ratios and Bayesian survival.
> - **Operating rule 10** named below is now operating rule 12 in `SKILL.md`.
> - **Master copy and installation.** This directory is no longer the master copy. The skill is edited in its source edition and exported here. `INSTALL.md` now gives the marketplace commands, not the manual copy steps mentioned below.
>
> Module, entry, and reference counts below are those of the dates given. Version history is in `skills/biostat-methods/CHANGELOG.md`.

## What was wrong

The installed `biostat-methods` skill carried an `INSTALLATION STATUS` banner at the head of
`SKILL.md` stating that four Bayes reference modules were missing. They were: the modules
existed only in a separate package that was not present in the skill directory or anywhere on
the machine.

Audit of the pre-install state:

| Check | Result |
|---|---|
| Reference modules present | 16 |
| Routing rows resolving to a missing file | 4 |
| Distinct 200-series numerals cited in `SKILL.md` with no definition anywhere | 11 (200, 203, 204, 205, 219, 226, 227, 228, 229, 249, 250) |
| Claim sites carrying an unresolvable citation | 14 |
| `citations-ama.md` coverage | 1-59 only; no 200-series block |
| Dangling citations in the other 15 modules | 0 |

The damage was confined to `SKILL.md`. Every other module was internally consistent. The
affected claim sites were triage items 7, 21, 22, 23, 24, 25, four trial-design bullets, and
four expert-witness bullets.

## What was installed

The `biostatmethods.plugin` archive (v2.0.0), supplied by the skill's author. It contains the
four missing modules, a `citations-ama.md` with the 200-series merged in, and a `SKILL.md`
with the banner removed.

Applied to `~/.claude/skills/biostat-methods`:

- added `references/bayes-factors-and-evidence.md`
- added `references/bayesian-priors-and-elicitation.md`
- added `references/bayesian-tests-and-models.md`
- added `references/bayes-foundations-and-critiques.md`
- replaced `references/citations-ama.md` (59 -> 132 defined references)
- replaced `SKILL.md`

The 14 pre-existing modules other than `citations-ama.md` are byte-identical between the
package and the installed skill, which confirms the package was built against this exact
version.

## Post-install audit

| Check | Result |
|---|---|
| Reference modules present | 20 |
| Routing rows | 20, all resolve |
| Dangling citations across all 20 files | 0 |
| References defined | 132 (1-59, plus 200-272) + 44 in the 100-series |
| 200-series contiguity | 200-272, no gaps |
| Installation banner | removed |
| `SKILL.md` frontmatter description | unchanged from the claude.ai manifest |

References 264-270 are defined but never cited by a superscript. This is by design: they sit
under the heading "Library index, held, not read" and are catalogued rather than used.

## Independent citation check

Before the package was supplied, three of the orphaned numerals were traced to primary sources
independently through PubMed and scite, to test whether the underlying claims were sound. All
three matched the package's own citations exactly on DOI, PMID, and pagination:

- **204**: Dienes Z. Using Bayes to get the most out of non-significant results. *Front
  Psychol*. 2014;5:781. doi:10.3389/fpsyg.2014.00781. PMID: 25120503.
- **205**: Hoekstra R, Monden R, van Ravenzwaaij D, Wagenmakers EJ. Bayesian reanalysis of
  null results reported in medicine. *PLoS One*. 2018;13(4):e0195474.
  doi:10.1371/journal.pone.0195474. PMID: 29694370.
- **250**: Morey RD, Hoekstra R, Rouder JN, Lee MD, Wagenmakers EJ. The fallacy of placing
  confidence in confidence intervals. *Psychon Bull Rev*. 2016;23(1):103-123.
  doi:10.3758/s13423-015-0947-8.

The two numbers quoted in triage item 22 were checked against the full text of reference 205
(PubMed Central, PMC5919013) and are reproduced correctly in `SKILL.md`: the P value explains
8.39% of the variance in the log Bayes factors (r = 0.29), and the Bayes factors across the 43
null results range from 2.42 to 560.9.

## Why this copy exists

`~/.claude/skills` in a Claude Code session is a synced, ephemeral copy. Edits made there do
not propagate back to claude.ai and are lost when the container is reclaimed. This directory is
the durable master copy; reapply it with the steps in `INSTALL.md` after any plugin refresh or
in any new session.

## Gaps that were open, and what closed them

### Closed, 13 December 2026: the FDA Bayesian draft guidance

The January 2026 FDA draft guidance *Use of Bayesian Methodology in Clinical Trials of Drug and
Biological Products* (docket FDA-2025-D-3217) has been **read in full** from FDA's own PDF, 25
pages plus the 2-page Guidance Snapshot, and written into a complete entry at section C.1 of
`references/adaptive-bayesian-trials.md` with Core mechanics, Why it matters, Failure modes and
Mitigations. `www.fda.gov` had to be added to this environment's network allowlist first.

Note on the title: the cover page and FDA's guidance database read *Clinical Trials of Drug and
Biological Products*; the running title in the body, the Snapshot and the FDA press release read
*Clinical Trials of Drugs and Biologics*. One document. Reference 127 now carries both.

### Closed, 13 December 2026: the missing primary Senn source

Earlier versions of this file recorded that "the frequentist reply to the Bayes factor programme
is represented in the 300-series by Mayo, van Dongen et al, Murtaugh and others, but not by
Senn," and that Senn appeared only as a name inside reference 43. Closed. Reference **341**,
Greenland S, Senn SJ, Rothman KJ, Carlin JB, Poole C, Goodman SN, Altman DG, *Statistical tests,
P values, confidence intervals, and power: a guide to misinterpretations*, *Eur J Epidemiol*
2016;31(4):337-350, doi:10.1007/s10654-016-0149-3, PMID 27209009, PMC4877414, was retrieved from
PubMed Central and **read in full**. Senn is a named author. The paper's twenty-five numbered
misinterpretations are now the skill's primary audit instrument for P value and confidence
interval language, and the entry is graded A.

### Closed, earlier: the single-research-group problem

The 200-series corpus was drawn overwhelmingly from one research group in psychological methods.
A twentieth module, `references/bayes-across-disciplines.md`, now holds the 300-series
(references 300-343): the objective-Bayes school, the frequentist and error-statistical reply,
and sociology, political science, economics, ecology, epidemiology, law and forensics. As of
13 December 2026 the module runs in two tiers: **ten entries read in full** (329, 330, 331, 333,
335, 336, 337, 341, 342, 343, covering Part 8 bar one item and Part 9 bar one), each with Failure
modes and Mitigations and a note naming where the full text came from, and **thirty-four
abstract-level locators**, each labeled as such. Operating rule 10 was rewritten to match.

### Partly closed, 13 December 2026: the unverified 200-series citations

The superseded text of this section said "Of the 73 items in the 200-series, 26 carry
bibliographic details that could not be independently confirmed and 8 are preprints." The 26 was
wrong. A recount against `citations-ama.md` gives: **73 numbered items, 200-272, contiguous**;
7 of them (264-270) are the "Library index, held, not read" block and 1 (271) is filed to another
skill, leaving **65 incorporated**. Of those 65, **10** carried self-declared unverified
bibliographic details (213, 214, 221, 222, 223, 248, 254, 255, 257, 258) and **8** are preprints
(212, 217, 236, 241, 246, 249, 256, 261), with a ninth preprint (264) inside the library index.

Those 10 were then worked one at a time against PubMed and Consensus. **Nine are now confirmed**
and carry their journal, year and DOI in `citations-ama.md`:

| Ref | What was added | Strength |
|---|---|---|
| 213 | Ramos-Vera & Ogundokun, *J Hum Sport Exerc* 2021 | authors, title, journal, year; no DOI, no pagination |
| 214 | Jamil et al, *Educ Psychol Meas* 2017;77(5):819-830, doi + PMID + PMCID | full, from PubMed |
| 221 | van den Bergh et al, *Adv Methods Pract Psychol Sci* 2021, doi:10.1177/2515245921992035 | author order and journal from full text; no pagination |
| 222 | Etz et al, *Psychon Bull Rev* 2018;25(1):219-234, doi + PMID | full, from PubMed |
| 223 | Sarafoglou et al, *Psychol Learn Teach* 2022;21(2):138-150, doi | full, from the article's own first page |
| 248 | Dienes et al, *Psychologica Belgica* 1997, doi:10.5334/pb.910 | journal, year, DOI; no pagination |
| 254 | Killeen, *Psychol Sci* 2006, doi:10.1111/j.1467-9280.2006.01758.x | journal, year, DOI; no pagination |
| 255 | Wang, *Artif Intell* 2004;158(1):97-106, doi:10.1016/j.artint.2003.09.003 | journal, year, DOI confirmed; pagination corroborated from the author's own later self-citation, not from Crossref |
| 257 | Easwaran, *Noûs* 2016, doi:10.1111/nous.12099 | journal, DOI; the supplied PDF was a 2013 manuscript version |

**One remains unverified: 258** (Piaser, *Bayesianism: explanations from Asterix, Tintin, and
Captain Haddock*, IPAG Business School, 28 November 2024). A dedicated search returned nothing
matching author, title or subject. Treat it as an unpublished working paper.

So the corrected figure is **1 of 65 incorporated 200-series items with unconfirmed
bibliographic details**, down from 10, plus 8 preprints that are correctly labeled as preprints.

## Gaps that remain open

- **Pagination for six of the nine confirmations above.** The `api.crossref.org` host is blocked
  by this environment's network policy, so volume, issue and page ranges could not be retrieved
  for 213, 221, 248, 254 and 257, and 255's pagination rests on a self-citation. Cite those six
  by DOI, which is authoritative, and do not quote a page number from them.
- **Reference 258** is still unverified, as above.
- **Reference 217 is still a preprint.** The published version of Bartoš et al, *Empirical prior
  distributions for Bayesian meta-analyses of binary and time to event outcomes*, was looked for
  on 13 December 2026 through six independent routes: the arXiv journal-reference field for
  2306.11468 (empty, single v1 submission dated 20 June 2023), three PubMed searches (by author
  and title, by author and topic, and by the title phrase across all authors, all returning no
  matching record, while PubMed indexes *Research Synthesis Methods* currently including a
  November 2026 paper by the same first author), an academic-index lookup (Consensus, which
  classifies the item as a preprint with an OSF DOI and no journal), and two web searches, one
  extended, which found only arXiv, ResearchGate, ADS and conference-slide mirrors plus RoBMA
  documentation that still cites it without journal details. Under operating rule 6 the preprint
  flag stays. The audit trail is recorded in the entry itself in
  `references/bayesian-priors-and-elicitation.md`.
- **Thirty of the forty-four 300-series entries still have unconfirmed pagination.** The Crossref
  API remains unreachable from this environment. All ten full readings now carry individually
  sourced pagination, and four further items carry it from named secondary attestations.
  Reference 332's pagination could not be attested from any reachable source and no figure is
  claimed for it.
- **References 332 and 334 have not been read, only substituted for.** 332 is paywalled behind a
  publisher that refuses automated retrieval; reference 342, an arXiv preprint by the same two
  authors on the same problem, was read in full in its place and given its own number. 334 is
  paywalled with no open-access copy of clear reuse rights; reference 343 was read in full in its
  place. Both substitutions are stated in the entries. Reference 342 is itself unrefereed.
- **Mitigations coverage is not universal, contrary to operating rule 4.** See the next section.

## Grading of the Mitigations blocks

Operating rule 4 in `SKILL.md` reads "Never state a limitation without a mitigation. Every entry
carries a Mitigations block for this reason." The second sentence is not true as written, and the
blocks that exist vary in how much they actually close.

**Coverage.** Across the nineteen core full-reading modules there are **107 entries** carrying a
citation stub. **106 carry a Mitigations block.** The one exception is *Statistical decision
theory* (Berger, reference 252) in `bayes-foundations-and-critiques.md`, which states two failure
modes under that heading and no Mitigations heading; its "Decision rule" block and its Provenance
warning do the same work under different labels, so this is a labeling gap rather than a
substantive one. The twentieth module `bayes-across-disciplines.md` adds **ten further entries
with Failure modes and Mitigations**, written from full readings on 13 December 2026 (329, 330,
331, 333, 335, 336, 337, 341, 342, 343), and still holds **thirty-four entries with no Failure
modes and no Mitigations at all**, by design, because they are abstract-level locators.

Counting all **151** entries in the skill, Mitigations coverage is **116 of 151, or 77 percent**,
not 100 percent. The arithmetic: 107 + 44 = 151 entries; 151 − 116 = 35 uncovered, which is the
34 locators plus *Statistical decision theory*.

**Effectiveness of the 116 blocks.** Each was read against the failure modes it answers and
graded on whether it removes the risk, bounds it, or only flags it.

| Grade | Meaning | n | Share |
|---|---|---|---|
| A | Closes it. Every stated failure mode has a matching, executable remedy: a named substitute source, a specific simulation or test to run, a number to report, a sentence to write. | 85 | 73% |
| B | Bounds it. The remedy is real but at least one stated failure mode is left without an answer, or the answer narrows the use rather than removing the defect. | 28 | 24% |
| C | Flags it only. Tells the reader to retrieve or be careful, without saying against what. | 3 | 3% |
| D | Does not address the stated failure mode. | 0 | 0% |

**The ten blocks added 13 December 2026**, graded on the same rubric. **A, seven:** 329 (*Bayes
and the law*), 333 (*The Bayes' factor: the coherent measure*), 335 (*Abandon statistical
significance*), 336 (*The ASA's statement on p-values*), 337 (*Moving to a world beyond
"p < 0.05"*), 341 (*A guide to misinterpretations*) and 343 (*Understanding predictive
information criteria*). **B, three:** 330 (*The role of the Bayes factor in the evaluation of
evidence*), whose calibration mitigation concedes it assumes adequate training data and whose
conjunction mitigation hands the decisive question to the law; 331 (*Likelihood ratio as weight
of forensic evidence*), whose last mitigation states in terms that reference 330's objection "is
not answered in this paper"; and 342 (*Reconciling the Bayes factor and likelihood ratio*), whose
first mitigation narrows the use by requiring it to be cited as an unrefereed preprint and whose
Monte Carlo mitigation points outside the corpus. **C, none.**

The three C-graded blocks are all in `adaptive-bayesian-trials.md`: *Are outcome-adaptive
allocation trials ethical?*, *Adaptive clinical trials: advantages and disadvantages of various
adaptive design elements*, and *Adaptive platform trials: definition, design, conduct and
reporting considerations*. In each the mitigation is "read the full text" or "read alongside
another paper," which is a task handed to the reader rather than a remedy.

**Three systematic weaknesses in the A and B blocks.**

1. **Retrieval as remedy.** About ten blocks answer "I read only the abstract" with "obtain the
   PDF before quoting." That correctly bounds the citation, and the better ones name exactly
   which number to extract, but it does not close the gap; it defers it.
2. **The remedy is sometimes in the wrong block.** In at least three entries the disclosure
   instruction sits in Failure modes as an imperative ("Sponsor-adjacent authorship. Say so.";
   "Berry Consultants authorship... State it."; "BOIN's authors evaluating BOIN. Say so.") while
   the Mitigations block addresses something else. The instruction is there, under the wrong
   heading.
3. **Unanswered failure modes.** The 25 B-graded blocks each leave one or more stated failure
   modes with no matching bullet. The commonest orphans are "this is a commentary, not a
   simulation," "the development is Gaussian throughout," and "the vintage predates the current
   standards."

**Where the blocks are strongest.** The *Nature Methods* Points of Significance modules
(`foundations.md`, `design-and-variance.md`, `comparison-and-multiplicity.md`,
`diagnostics-and-classifiers.md`, `estimation-and-display.md`, `linear-regression.md`,
`regression-robustness.md`, `sequence-and-learning-models.md`, `survival-and-causal-inference.md`,
`hierarchical-and-genomic.md`) are graded A almost without exception: five failure modes, five
mitigations, mapped one to one, with the column's own arithmetic carried into the remedy.
`research-integrity.md` is the single strongest module in the skill on this criterion, because
its mitigations are written as adversarial moves (what to concede, what to narrow the demand to,
which source to cite for which number) rather than as generic good practice.
