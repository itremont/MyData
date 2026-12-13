# biostat-methods v2.0.0 — installation and verification record

Date of check: 2026-08-08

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

- **204** — Dienes Z. Using Bayes to get the most out of non-significant results. *Front
  Psychol*. 2014;5:781. doi:10.3389/fpsyg.2014.00781. PMID: 25120503.
- **205** — Hoekstra R, Monden R, van Ravenzwaaij D, Wagenmakers EJ. Bayesian reanalysis of
  null results reported in medicine. *PLoS One*. 2018;13(4):e0195474.
  doi:10.1371/journal.pone.0195474. PMID: 29694370.
- **250** — Morey RD, Hoekstra R, Rouder JN, Lee MD, Wagenmakers EJ. The fallacy of placing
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

### Closed, earlier: the single-research-group problem

The 200-series corpus was drawn overwhelmingly from one research group in psychological methods.
A twentieth module, `references/bayes-across-disciplines.md`, now holds the 300-series
(references 300-340): the objective-Bayes school, the frequentist and error-statistical reply,
and sociology, political science, economics, ecology, epidemiology, law and forensics. Every
entry there is abstract-level and labeled as such.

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
- **No primary Senn source.** The frequentist reply to the Bayes factor programme is represented
  in the 300-series by Mayo, van Dongen et al, Murtaugh and others, but not by Senn.
- **Nothing in the 300-series has been read in full.** All 41 entries are abstract-level by
  construction, and operating rule 10 in `SKILL.md` forbids quoting from them.
- **Mitigations coverage is not universal, contrary to operating rule 4.** See the next section.

## Grading of the Mitigations blocks

Operating rule 4 in `SKILL.md` reads "Never state a limitation without a mitigation. Every entry
carries a Mitigations block for this reason." The second sentence is not true as written, and the
blocks that exist vary in how much they actually close.

**Coverage.** Across the nineteen full-reading modules there are **107 entries** carrying a
citation stub. **106 carry a Mitigations block.** The one exception is *Statistical decision
theory* (Berger, reference 252) in `bayes-foundations-and-critiques.md`, which states two failure
modes under that heading and no Mitigations heading; its "Decision rule" block and its Provenance
warning do the same work under different labels, so this is a labeling gap rather than a
substantive one. Separately, the twentieth module `bayes-across-disciplines.md` holds **41
entries with no Failure modes and no Mitigations at all**, by design, because it is an
abstract-level locator module. Counting all 148 entries in the skill, Mitigations coverage is
**106 of 148, or 72 percent**, not 100 percent.

**Effectiveness of the 106 blocks.** Each was read against the failure modes it answers and
graded on whether it removes the risk, bounds it, or only flags it.

| Grade | Meaning | n | Share |
|---|---|---|---|
| A | Closes it. Every stated failure mode has a matching, executable remedy: a named substitute source, a specific simulation or test to run, a number to report, a sentence to write. | 78 | 74% |
| B | Bounds it. The remedy is real but at least one stated failure mode is left without an answer, or the answer narrows the use rather than removing the defect. | 25 | 24% |
| C | Flags it only. Tells the reader to retrieve or be careful, without saying against what. | 3 | 3% |
| D | Does not address the stated failure mode. | 0 | 0% |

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
