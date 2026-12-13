# Kruschke on NHST intentions and Bayesian posterior predictive checks (two primary papers)

## Citation stub

1. Kruschke JK. Bayesian data analysis. Wiley Interdiscip Rev Cogn Sci. 2010;1(5):658-676. doi:10.1002/wcs.72. PMID 26271651 (verified on PubMed, December 6, 2026).
2. Kruschke JK. Posterior predictive checks can and should be Bayesian: comment on Gelman and Shalizi, "Philosophy and the practice of Bayesian statistics". Br J Math Stat Psychol. 2013;66(1):45-56. doi:10.1111/j.2044-8317.2012.02063.x. PMID 23003325 (verified on PubMed, December 6, 2026).

## Provenance

Both read December 6, 2026 in full from uploaded PDFs (journal pagination). The 2010 paper's hierarchical ANOVA example (learning-experiment reaction times) and the filtration-condensation power example were read; their cognitive-science specifics are mapped only and not carried here.

## What this file holds that no other file holds

The stopping-intention critique of p-values and confidence intervals with Kruschke's worked critical values, the three-type taxonomy of Bayesian power (prospective, retrospective, cumulative replication probability), and the worked demonstration that the Bayesian p-value from a posterior predictive check is ambiguous and cherry-pickable, with the model-expansion prescription. These are the citable primary sources behind two attack lines the skills already use informally.

## What it deliberately does not restate

- HDI, ROPE, and the estimation-versus-Bayes-factor decision (Kruschke's own apparatus): the Kruschke modules inside `biostat-methods`; the four-way outcome classification is in `fina-hofacker-null-results-verdict.md`.
- R-hat, effective sample size, and MCMC audit thresholds: `bayesian-workflow-computation.md` (which supersedes Kruschke's older thresholds).
- Posterior predictive checking as workflow, Gelman's side of this exchange: `bayesian-workflow-modeling.md`. This file carries the counter-position.
- Bayes factor sensitivity to diffuse alternative priors and testing precise nulls: `bernardo-intrinsic-testing.md`.
- Hierarchical shrinkage as the Bayesian answer to multiple comparisons, at textbook depth: `bda3-hierarchical-models-and-priors.md`. This file keeps only the primary citation and the worked contrast.
- Stopping rules and the likelihood principle at foundational depth: `cox-inference-principles.md`; the clinical-trial monitoring consequences: `berry-bayesian-trials-canon.md` and `bartos-2022-informed-bayesian-survival.md`.

## Paper 1 (2010): the intention critique, with the numbers

**The core demonstration (pp 658-660).** The same two-group data, t = 2.35, N = 6 per group. If the experimenter intended fixed N = 6, the two-tailed critical value is 2.23 and the result is significant. If the intention was to collect for two weeks at a mean rate of six subjects per week (Poisson accrual), the correct critical value is 2.44 and the same t = 2.35 is not significant. The three-assistants story (p 660): research assistant (ran two weeks), graduate student, and lab director (ordered N = 6) hold different intentions for the identical data, so NHST gives different verdicts depending on whom you ask.

**Multiple comparisons as intentions (pp 659-660).** Five groups, N = 6 each: a single planned comparison needs t > 2.23; group 1 against the four others, t > 2.95; all ten pairwise comparisons post hoc, t > 3.44. An observed t = 2.95 for groups 1 versus 2 is then highly significant, marginal, or not significant depending only on what else the analyst intended to test. Corollary Kruschke presses (p 661): any result can be made non-significant by earnestly intending enough future comparisons.

**Confidence intervals inherit the defect (p 660).** The CI is the set of parameter values not rejected under the same intention-dependent sampling distribution, so its width changes with the stopping rule (2.23 versus 2.44 standard-error multiples in the example) although the data are identical.

**The coin and the poll (p 662).** 535 heads in 1000 mint-coin flips and 535 of 1000 poll respondents preferring candidate A give the identical p = 0.015; rational belief differs because the priors differ. NHST ignores the prior but respects the stopping intention; Bayesian analysis does the reverse, which is the defensible asymmetry.

**Bayesian power (pp 665-667).** Three replication probabilities, all computed by simulating data and tallying goal attainment: prospective (data generated from a hypothetical parameter distribution), retrospective (data generated from the actual posterior of a completed study), and cumulative (actual posterior as both generator and prior). Goals can be HDI excluding a ROPE or reaching a target precision; Kruschke notes the precision goal is the more robust one, since more data always buys precision but cannot guarantee excluding a ROPE.

**Cautions he states himself (pp 663-665):** Bayesian analysis is not immune to false alarms; a 95% HDI excludes a true null value 5% of the time at any sample size unless a ROPE is used; and Bayes factor model comparison is hypersensitive to the diffuseness of the alternative prior, including the case where the comparison favors the null while the HDI excludes it (the Lindley-Jeffreys situation, his reference 40).

## Paper 2 (2013): the Bayesian p-value is ambiguous; expand the model instead

**Setup (pp 48-50).** Data simulated from a quadratic regression with t-distributed noise are first fit with a linear-normal model. Visually the misfit is obvious. A discrepancy statistic T for curvature (sum of end residuals minus middle residuals, eq 3) gives a Bayesian p-value of .116: the linear model is not rejected, although it is wrong by construction.

**The reversal (pp 51-53).** Fitting the expanded model directly (quadratic term, t likelihood) gives a quadratic coefficient with 95% HDI 0.201 to 0.258, decisively nonzero: the structure the p-value missed. Then a second, cherry-picked T ("torsion" in the residuals, eq 6) applied to the true expanded model gives p = .032, rejecting the model that generated the data. One statistic misses real structure; another rejects the truth.

**The lesson in his words (p 51):** analysts "who harbour a desire to reject the model can keep trying until they find a definition of T for which p is small," and those who do not can stop early. The Bayesian p-value inherits the garden of forking paths inside the posterior predictive check.

**His prescription (pp 53-54):** consummate every predictive check, graphical or numerical, with an explicit expanded model estimated in the Bayesian way; for nested expansions read the posterior of the new parameter instead of comparing models, because Bayes factor comparison needs informed priors the analyst rarely has. Expansion is not a free pass: extra parameters widen the posterior, and a skeptical prior on the new parameter builds the penalty for arbitrariness that T lacks.

## Use

- Peer review: when a paper validates a model with one Bayesian p-value, ask (a) how T was chosen and whether other T were tried, and (b) why the suspected structure was not written into an expanded model with its parameter estimated. When a paper rejects a model on one small Bayesian p-value, the 2013 p = .032 example shows a true model failing a cherry-picked check.
- Expert work: a report that leans on "the model passed posterior predictive checks" claims less than it seems; the check only screens the discrepancies someone thought to encode. Conversely a report attacked for failing one check can answer with the expanded-model estimate.
- redo-bayes practice: the 2010 power taxonomy names what `redo-bayes` design simulations do (retrospective replication probability when seeded from a published posterior); cite PMID 26271651 for it. Note the tension recorded in `bartos-2022-informed-bayesian-survival.md` over monitoring posteriors versus Bayes factors; Kruschke's HDI-ROPE monitoring is the position Bartos's reference 50 (Ibrahim) disputes.
- Teaching analogy: the stopping-intention flaw is a butcher who weighs your steak correctly but charges by what he planned to sell that day; the price of the same meat changes with his plans, not its weight.

## Verified sources

1. Kruschke JK. Bayesian data analysis. Wiley Interdiscip Rev Cogn Sci. 2010;1(5):658-676. doi:10.1002/wcs.72. PMID 26271651.
2. Kruschke JK. Posterior predictive checks can and should be Bayesian. Br J Math Stat Psychol. 2013;66(1):45-56. doi:10.1111/j.2044-8317.2012.02063.x. PMID 23003325.
3. Gelman A, Shalizi CR. Philosophy and the practice of Bayesian statistics. Br J Math Stat Psychol. 2013;66(1):8-38. doi:10.1111/j.2044-8317.2011.02037.x. PMID 22364575, pages 8-38 (the target article; verified on PubMed, December 6, 2026).

Cited by the sources and not independently verified: Gelman et al, Bayesian Data Analysis 2nd ed pp 160, 164 (ranked-data T precedents); Solari et al 2008 (tomato manuring example); Rouder et al RT distribution models.
