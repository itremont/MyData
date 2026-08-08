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

## Gaps that remain open

These are stated in `SKILL.md` and are not closed by this package:

- The January 2026 FDA draft guidance *Use of Bayesian Methodology in Clinical Trials of Drug
  and Biological Products* (docket FDA-2025-D-3217) has not been read into an entry. Nothing in
  the 200-series corpus addresses current regulatory guidance.
- The 200-series corpus is drawn overwhelmingly from one research group in psychological
  methods. Neither the objective-Bayes school (Berger, Bernardo, Robert) nor the frequentist
  reply to the Bayes factor programme (Mayo, Senn) is represented by a primary source.
- Of the 73 items in the 200-series, 26 carry bibliographic details that could not be
  independently confirmed and 8 are preprints. Each says so in `citations-ama.md`.
