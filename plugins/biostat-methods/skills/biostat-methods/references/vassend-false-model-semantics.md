# Vassend: what a prior on a known-false model means

## Citation stub

Vassend OB. New semantics for Bayesian inference: the interpretive problem and its solutions. *Philosophy of Science*. 2019;86(4):696-718. doi:10.1086/704978. Not indexed in PubMed (philosophy journal); metadata confirmed on the Cambridge Core record October 25, 2026. The uploaded PDF is the author's accepted preprint dated October 29, 2018 (33 pp, author name stripped, "forthcoming in Philosophy of Science"); page numbers below are preprint pages, not journal pages.

## Provenance

Read in full October 25, 2026: all 11 sections, footnotes, and the reference list. Nothing mapped only. Quote journal pagination only after checking against the published version.

## What this file holds that no other file holds

The semantic problem under every Bayesian model the library uses: if background knowledge entails that every hypothesis in the parameter space is false, the probability axioms force a prior of 0 on all of them, yet every applied analyst assigns positive mass. Vassend names this the **interpretive problem**, shows why the obvious patches fail, and offers two equivalent repairs (verisimilitude and counterfactual probability) whose price is that the rational prior becomes **goal-relative**. Nothing else in `references/` answers "what does your posterior probability of 0.93 mean when your own model is admittedly wrong?"

## What it deliberately does not restate

- Coherence, the Dutch Book theorem, exchangeability and the representation theorem: `de-finetti-foundations.md`.
- The practical misspecification toolkit (posterior predictive checks, PSIS-LOO, p_loo as misspecification meter, stacking over Bayes-factor averaging under M-open): `bayesian-workflow-modeling.md` and `bayesian-workflow-computation.md`.
- Scientifically degenerate analysis and the falsificationist workflow: `bayesian-workflow-scientific-coherence.md`.
- Prior elicitation mechanics (SHELF, conflict diagnostics): `ohagan-priors-and-conflict.md`; prior selection for reanalysis: `redo-bayes` `references/priors.md`.
- Inference as a decision under the logarithmic score: `bernardo-foundations-exposition.md`.
- Nothing is superseded.

## 1. The problem, stated so it can be used

Standard axioms (preprint p 4-5): 1S, the prior on a disjunction is 1 whenever background knowledge K entails that one of its members is true; 2S, nonnegativity; 3S, additivity over mutually exclusive hypotheses. If K entails that every θi is false, 1S gives p(not θi) = 1, so p(θi) = 0 for every i. Assigning any positive prior then violates the axioms the analyst claims to follow.

The practice is pervasive, not exotic (p 6-8). Every regression restricted to lines, parabolas, or exponentials is "known to be false" before data arrive; Vassend's case is the wind-pressure law Y = α(1010 − X)^n + ε for tropical cyclones, derived from physically impossible idealizations. Bayesian phylogenetics is the second case. Clinical translation: every proportional-hazards model, every logistic dose-response, every exponential survival prior in a GBM reanalysis is in the same position.

Sprenger called this "the scandal of Bayesianism" (cited by Vassend, p 2). Earlier notices listed by Vassend: Box 1980, Bernardo and Smith 1994, Gelman and Shalizi 2013, Walker 2013.

## 2. Three patches that fail

**Change the algebra** to propositions of the form "θi is the best hypothesis" (p 8-11). Fails twice. Such propositions entail no probability for the data, so the likelihood p(x | θi is best) has no principled value and Bayes' theorem cannot combine it with the prior. And they break de Finetti conditional independence: Bias = 0.3 renders coin tosses conditionally independent; "0.3 is the best value" does not.

**Walker 2013 and Bissiri, Holmes, and Walker 2016** (footnote 8): put the prior on θ* = argmin divergence from the truth. Vassend's objection: the prior then ranges over θ* while the likelihood ranges over θ, two different hypothesis sets, so Bayes' formula does not apply. He concedes Walker is aware of it. This is the formal objection to every "generalized Bayes" or power-posterior defense.

**Morey, Romeijn, and Rouder 2013**: models are "neither true nor false," so use odds, not probabilities (p 11). Vassend: odds of 5 to 1 between two models that are neither true nor false are just as uninterpretable.

## 3. Repair A: verisimilitude probability

pvK(θ) = the probability that θ is closest to the truth among the hypotheses in Θ, under a stated measure v (p 12-13). It is a complex attitude toward θ itself, not a simple attitude toward a complex proposition, which is why it escapes the failure in section 2. Axioms 1V-3V replace "is true" with "maximizes v." If the hypothesis space is closed and bounded and v continuous, some hypothesis is guaranteed to maximize v, so 1V is satisfiable even when all are false.

**The worked demonstration of goal-relativity** (p 15-20). Fit lines to a curve known not to be a line. If the purpose is a structure that must survive peak wind, v = −max distance from the truth; background knowledge that the true derivative is bounded then entails that steep lines cannot be closest, so they get prior 0. If instead v = −min distance (any line that crosses the truth is perfect), steep lines are *more* likely to cross, so they get *more* prior mass. Same data, same hypothesis set, same background knowledge, opposite rational priors.

## 4. Repair B: counterfactual probability (Sprenger)

p(θi | Θ): the probability that θi is true on the false supposition that one of the hypotheses in Θ is true, evaluated in the closest possible world (Lewis 1973) under a similarity measure s (p 20-22). Sprenger supplied no account of how to evaluate it; Vassend supplies the Lewisian one. Section 8 (p 23-25) proves the two repairs inter-translatable: a similarity ranking of worlds induces a verisimilitude ranking of hypotheses and conversely, so they are "two sides of the same coin."

**When either reduces to ordinary Bayes** (p 25-26): verisimilitude probability equals standard probability only if v has a unique maximum and that maximum is the truth; counterfactual probability equals it only if one hypothesis is true and similarity satisfies strong centering (the actual world is uniquely closest to itself). Neither condition holds for any model the analyst admits is idealized.

## 5. The conclusion that matters: pragmatic encroachment

Formal argument (p 27-28): P1, every satisfactory solution reinterprets probability; P2, any such reinterpretation needs a ranking, and the rational ranking depends on goals; C, whether a Bayesian prior is rational depends partly on pragmatic factors. Standard decision theory quarantines goals in the utility function; under the interpretive problem, goals enter the probability function itself. Lindley 1972 and Jaynes 2003 both denied this; Vassend argues practice already does it (statisticians choose priors by what they care about).

Closing claim, argued but not proved (p 29): the standard arguments for conditionalization depend on the standard interpretation, so under the new semantics an update rule other than conditionalization, or an evidence measure other than the likelihood, may sometimes be rational. Treat this as a conjecture.

## Use

**Expert report and deposition (opposing counsel's best philosophical attack).** "Doctor, your model is admittedly a simplification, so by the axioms you cite every hypothesis in it has probability zero. Your 93% is meaningless." Answer in three steps. (1) Concede the model is idealized, as all models are, including the frequentist one opposing experts use; the problem is not Bayesian-specific, since a confidence interval is computed inside the same false model. (2) State the semantics: the posterior is the probability that this parameter value is the best approximation, in the stated sense, among the candidates, or equivalently what would be believed if the model family held (Vassend 2019; Sprenger 2020). (3) Show the goal is stated in advance and checked: posterior predictive checks and sensitivity analyses (`bayesian-workflow-modeling.md`) test that the approximation is good for the decision at hand.

**Turned against an opponent.** A frequentist expert who calls Bayesian priors "subjective" while relying on a model chosen for convenience has made the same goal-relative choice silently. Vassend's section 6 shows the choice of loss changes which false model is "best"; ask what loss defines theirs.

**Protocol and statistical analysis plan.** Write the purpose that defines "closest to the truth" next to the prior: for example, "priors on the hazard ratio are calibrated to predict 12-month survival in this population, not to recover a true hazard function." This makes goal-relativity explicit and pre-registered, which is the mitigation for the subjectivity attack.

**Peer review.** When authors defend a prior as "objective" or "uninformative" while using an idealized likelihood, ask what the prior is a probability *of*. When authors use power posteriors or generalized Bayes to handle misspecification, cite footnote 8: prior and likelihood range over different hypothesis sets, and the paper owes a justification.

**Teaching (`bayes-plain-language`).** Analogy: a map is false (the Earth is not flat), yet you can still ask which of three maps is most likely the best for driving to Tampa; the answer changes if the task is sailing. The probability is about "best for this trip," not "true."

**Limits and weaknesses, with mitigations.** (a) Vassend gives no general recipe for turning background knowledge plus v into a prior; his example uses lines and a bounded derivative. Mitigation: state v informally and run sensitivity analyses across plausible v. (b) Goal-relative priors invite the charge of tuning the prior to the desired answer. Mitigation: pre-register the goal and the prior before unblinding. (c) It is a philosophy paper with no clinical example; cite it for semantics, never for a numerical rule.

## Verified sources

1. Vassend OB. New semantics for Bayesian inference: the interpretive problem and its solutions. *Philos Sci*. 2019;86(4):696-718. doi:10.1086/704978
2. Sprenger J. Conditional degree of belief and Bayesian inference. *Philos Sci*. 2020;87(2):319-335. doi:10.1086/707554 (published form of the 2017 manuscript Vassend cites)
3. Gelman A, Shalizi CR. Philosophy and the practice of Bayesian statistics. *Br J Math Stat Psychol*. 2013;66(1):8-38. doi:10.1111/j.2044-8317.2011.02037.x. PMID: 22364575
4. Morey RD, Romeijn JW, Rouder JN. The humble Bayesian: model checking from a fully Bayesian perspective. *Br J Math Stat Psychol*. 2013;66(1):68-75. doi:10.1111/j.2044-8317.2012.02067.x. PMID: 23017054

## Cited as the source cites them and not independently verified

Box GEP, *J R Stat Soc Ser A* 1980;143(4):383-430; Walker SG, *J Stat Plan Inference* 2013;143:1621-1633; Bissiri PG, Holmes CC, Walker SG, *J R Stat Soc Series B* 2016;78(5):1103-1130; Lewis DK, *Counterfactuals*, Blackwell 1973; Lindley DV 1972; Jaynes ET 2003. Verify before any enters a submitted reference list. Source defect: Vassend cites Sprenger only as a 2017 unpublished manuscript; cite the 2020 published version (source 2).
