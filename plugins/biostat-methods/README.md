# biostat-methods

A working reference of design and inference methods for clinical trial design, statistical peer review, and expert-witness work. Every entry carries the exact formulas, thresholds, and worked numbers from its primary source, so an argument can be made with quantities rather than adjectives.

## Install

```
/plugin install biostat-methods --marketplace itremont/MyData
```

Requires Claude Code 2.1.275 or later for the one-step form. Update commands and other install routes are in
`INSTALL.md`. The marketplace manifest lives at
`.claude-plugin/marketplace.json` in the root of this repository and lists this plugin under the
name `biostat-methods`.

## What is in it

One skill, `biostat-methods`, with 55 reference modules listed in its routing table and a 253-entry AMA reference list. `adaptive-bayesian-trials.md` carries a further 44 references (100-143) of its own. Loads automatically when a question involves study design, statistical inference, Bayesian methods, survival analysis, causal inference, regression, diagnostics, hierarchical models, or research integrity.

**Version 2.4.0** (December 13, 2026) replaces em dashes throughout with standard punctuation (published titles
and verbatim quotations unchanged), adds routing to Bernardo's reference-analysis and exposition sources,
states the fourteen citation namespaces in one rule, and passes all eight acceptance tests in blind runs.

**Version 2.3.0** (December 13, 2026) is exported from the author's source edition. It adds 35
reference modules, among them odds ratios, Bayesian survival, the epidemiology cluster (bias analysis,
descriptive epidemiology, Breslow and Day), Pearl's causal apparatus, Kruschke, McElreath, Robert,
BDA3, Bayesian computation and diagnostics, Bernardo's intrinsic testing, de Finetti's foundations,
the JAMA Guide to Statistics and Methods, platform-trial operations, and the van Zwet P value
calibration table, plus the BARG reporting module in SKILL.md and a local Shiny teaching app. The
cross-disciplinary corpus is renumbered from 300-343 to 1300-1343 so it sits beside the new
odds-ratio and Bayesian-survival 300-series without a clash. Version history is in
`skills/biostat-methods/CHANGELOG.md`.

**Version 2.1.0** adds a twentieth module, `bayes-across-disciplines`, the cross-disciplinary
counterweight: 44 sources from the objective-Bayes school, the frequentist and error-statistical
reply, sociology, political science, economics, ecology, epidemiology, and law and forensic
science. Ten of those are read in full, including the Greenland and Senn guide to
misinterpretations, Fenton on Bayes and the law, and Gelman, Hwang and Vehtari on predictive
information criteria; the other 34 are abstract-level locators and are labeled as such. Totals
at that release were 169 verified sources, 136 read in full. The 44 sources were numbered 300-343 then and
are 1300-1343 now.

**Version 2.0.0** added four Bayesian modules built from 73 sources:

- `bayes-factors-and-evidence`: what a Bayes factor means, how to grade it, evidence for the null, interval nulls, optional stopping, replication Bayes factors, reporting standards
- `bayesian-priors-and-elicitation`: default against informed priors, expert elicitation, empirical priors from the Cochrane database, borrowing from nonrandomized data, prior-data conflict
- `bayesian-tests-and-models`: Bayesian trial designs, phase II error rates, basket trials, survival analysis, model-averaged meta-analysis, the standard tests, JASP and jamovi
- `bayes-foundations-and-critiques`: the Jeffreys-Lindley paradox, what a confidence interval does not mean, decision theory, the case against Bayesianism

Plus five new triage items, three trial-design rules, four expert-witness rebuttals, and a numbering-namespace rule.

## How citations are graded

Every reference states its own verification status: PubMed-verified with a PMID, verified against publisher DOI metadata, preprint, or bibliographic details taken from the source PDF and not independently confirmed. Entries written from an abstract rather than full text are labeled `[abstract-level]` and are not citable until checked.

Fourteen numbering series coexist: 1-52, the 100-series to the 900-series, and the 1000-series to the 1300-series. Superscripts across the skill are not one ascending sequence. Operating rule 9 in `SKILL.md` says what each series covers.

## Known limits

- The 200-series is drawn overwhelmingly from one research group in psychological methods. The 1300-series was added to supply the objective-Bayes school and the frequentist reply.
- Of the 73 items in the 200-series, 65 are incorporated. One of these 65 items (reference 258) has bibliographic details that could not be verified, and eight are preprints.
- Of the 44 items in the 1300-series, 34 were read only as abstracts. Do not quote numbers from them.
- The January 2026 FDA guidance on Bayesian methodology is read into section C.1 of `adaptive-bayesian-trials.md`. It is a draft and is nonbinding.
