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
- Verification status is stated per reference: PubMed-verified with PMID, publisher-DOI-verified, preprint, or bibliographic details taken from the PDF and not independently confirmed. Twenty-three references carry PMIDs retrieved from PubMed. Eight are preprints and are marked as such. Twenty-six carry details that could not be independently verified and say so.
- No em dashes. US spelling. Sentence-case headings.
- Full entries were written from complete source text. Compact entries were written from abstracts and first pages and carry an `[abstract-level]` label.

## Known limitations, carried forward

- The corpus is drawn overwhelmingly from one research group in psychological methods. Neither the objective-Bayes school nor the frequentist reply to the Bayes factor programme is represented by a primary source. This is stated at the foot of `SKILL.md`.
- Reference 272 sits outside the order-of-first-appearance sequence. It was missed on the first numbering pass and appended rather than triggering a renumber of all four modules. The exception is documented in both the module and the citation list.
- Three numbering namespaces now coexist in the skill (1-59, the 100-series, the 200-series), so superscripts across the whole skill are not one ascending sequence. Operating rule 9 in `SKILL.md` states this.
- One supplied source, Cioffi on cognitive bias in clinical decision-making, was routed to the `causal-bias-audit` skill rather than included here. It is recorded as reference 271 with a note explaining where it went.
