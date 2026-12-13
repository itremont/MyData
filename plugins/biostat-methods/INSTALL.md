# Installing this package into the biostat-methods skill

## Why this is a manual copy

The `biostat-methods` skill is installed as a plugin and its directory is mounted read-only. The `save_skill` mechanism replaces only `SKILL.md` and preserves existing reference files; it cannot add new ones. The four new modules therefore have to be copied in by hand.

## What is in this folder

| File | Destination |
|---|---|
| `SKILL.md` | replaces the existing `biostat-methods/SKILL.md` |
| `references/bayes-factors-and-evidence.md` | new file |
| `references/bayesian-priors-and-elicitation.md` | new file |
| `references/bayesian-tests-and-models.md` | new file |
| `references/bayes-foundations-and-critiques.md` | new file |
| `references/citations-ama-addendum.md` | **append its contents** to the existing `references/citations-ama.md`, immediately before that file's closing "Verification note" section. Delete the addendum file afterwards, or keep it as a record. |

Nothing in the fifteen pre-existing reference modules is changed. `SKILL.md` is rewritten but keeps every existing routing row, triage item, and ledger line; the additions are the four new routing rows, five new triage items (21 to 25), four new ledger rows, a new operating rule 9 on numbering namespaces, and a new limits paragraph at the end.

## Steps

1. Locate the installed skill directory. It is the folder containing `SKILL.md` and a `references/` subfolder with `adaptive-bayesian-trials.md` in it.
2. Back up the existing `SKILL.md` and `references/citations-ama.md`.
3. Copy the four new module files into `references/`.
4. Append the contents of `citations-ama-addendum.md` to `references/citations-ama.md`, before the "Verification note" heading.
5. Replace `SKILL.md`.
6. Confirm the skill still loads, and that the four new routing rows resolve to files that exist.

## Caveat about the plugin cache

If the skill lives in a plugin cache directory that is regenerated on update, these files will be overwritten when the plugin refreshes. Keep this folder as the master copy so the edits can be reapplied. The durable fix is to move `biostat-methods` out of the plugin cache into a user-level skill directory, which is a decision outside this package's scope.

## Verification performed on this package

- All 73 supplied documents are accounted for. Reference numbers 200 to 272 are contiguous, every number cited in a module appears in the citation list, and every number in the citation list is cited in a module.
- Verification status is stated per reference: PubMed-verified with PMID, publisher-DOI-verified, preprint, or bibliographic details taken from the PDF and not independently confirmed. Twenty-three references carry PMIDs retrieved from PubMed.

  **Corrected count, recounted against the reference list.** Of the 73 documents, seven (264-270) are a library index held but not read and one (271) is filed to another skill, leaving 65 incorporated. Ten of the 65 carry bibliographic details that could not be independently verified: 213, 214, 221, 222, 223, 248, 254, 255, 257, 258. Eight of the 65 are preprints (212, 217, 236, 241, 246, 249, 256, 261), with a ninth preprint in the library index (264). This supersedes the figure of twenty-six given in earlier versions of this file and the figure of twelve given in earlier versions of `SKILL.md`; the two disagreed with each other and with the list.
- No em dashes. US spelling. Sentence-case headings.
- Full entries were written from complete source text. Compact entries were written from abstracts and first pages and carry an `[abstract-level]` label.

## Known limitations, carried forward

- The 200-series corpus is drawn overwhelmingly from one research group in psychological methods. **This has since been addressed by a fifth module, `references/bayes-across-disciplines.md`, holding the 300-series (references 300-343).** It supplies primary sources for the objective-Bayes school (Berger, Bernardo, Sun, Consonni, Kass and Wasserman, Gelman and colleagues), for the frequentist and error-statistical reply (Mayo on the fallacy of non-exhaustive alternatives, with the van Dongen, Sprenger and Wagenmakers paper it answers; Murtaugh in defense of the P value; the Bayes-frequentist compromises of Schnuerch and of De Santis), and for the Bayesian literature of sociology, political science, economics, ecology and wildlife biology, epidemiology, and law and forensic science. It also supplies a Bayesian case against the Bayes factor as default instrument (McShane, Gal, Gelman, Robert and Tackett; Spiegelhalter's DIC; Tendeiro and Kiers). **Both of the limits this paragraph used to state have since been worked on, and the residue is stated in the module and at the foot of `SKILL.md`.** A primary Senn source was obtained: reference 341, the Greenland and Senn guide to misinterpretations, read in full from PubMed Central. And ten 300-series entries are now read in full (329, 330, 331, 333, 335, 336, 337, 341, 342, 343), covering the law and forensic science Part bar one item and the cross-field statistics Part bar one; numbers may be quoted from those ten, and operating rule 10 now restricts quoting to the thirty-four that remain abstract-level. Two paywalled items, 332 and 334, were not obtained and instead carry named full-reading substitutes, 342 and 343. Volume, issue and pagination are now recorded and sourced for all ten full readings and for four further items; for the remaining thirty the Crossref API is still unreachable from this environment and the DOI is the identifier the skill stands behind.
- Reference 272 sits outside the order-of-first-appearance sequence. It was missed on the first numbering pass and appended rather than triggering a renumber of all four modules. The exception is documented in both the module and the citation list.
- Four numbering namespaces now coexist in the skill (1-59, the 100-series, the 200-series, the 300-series), so superscripts across the whole skill are not one ascending sequence. Operating rule 9 in `SKILL.md` states this. The 300-series was opened as a separate namespace rather than extending the 200-series, so that nothing in it can be mistaken for recovery of the 200-series numbering.
- One supplied source, Cioffi on cognitive bias in clinical decision-making, was routed to the `causal-bias-audit` skill rather than included here. It is recorded as reference 271 with a note explaining where it went.
