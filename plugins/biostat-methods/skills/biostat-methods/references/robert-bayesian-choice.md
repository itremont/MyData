# The Bayesian Choice: the objective-Bayes and decision-theoretic apparatus

**Citation stub:** ³¹⁷ Robert CP | *The Bayesian Choice: From Decision-Theoretic Foundations to Computational Implementation* | 2nd ed (paperback printing), Springer Texts in Statistics, 2007 | Book, not indexed in PubMed. **Held in full** (618-page PDF).

**Why this book repairs a stated gap.** SKILL.md has recorded since the 200-series went in that "neither the objective-Bayes school (Berger, Bernardo, Robert) nor the frequentist reply to the Bayes factor program (Mayo, Senn) is represented by a primary source." Robert is that school, and he supplies something neither Gelman³¹³ nor the Wagenmakers corpus does: **the decision-theoretic machinery that connects Bayesian procedures to frequentist optimality**, plus a critique of default-prior testing written from inside the objective-Bayes camp rather than against it. Mayo and Senn remain unrepresented.

**Provenance.** Read 8 August 2026 by a delegated line-by-line pass. Read closely: ch 1, ch 2 (+ Note 2.8.2 on the Stein effect), ch 3 §§3.4-3.6, ch 5 entire (+ Note 5.7.4), ch 7 §§7.1-7.2 and 7.4-7.6, ch 8 §§8.1-8.5, ch 11. **Declared skimmed:** ch 4 §§4.3-4.5, ch 6 §§6.2-6.4 (MCMC mechanics), ch 7 §7.3, ch 9 §§9.2-9.4, ch 10 §§10.3 and 10.6. Page numbers are book pages; the PDF-to-book offset **drifts** from +25 to +17 across the volume, so locate by running head, not arithmetic. Spot-verify any quotation before filing it.

---

## The testing chapter (ch 5, pp 223-284): what the skill most needed

**One-line claim:** Robert defends Bayes factors and then dismantles the default-prior machinery built to rescue them, and proves, under squared-error loss on the indicator of the null, that the **two-sided p-value is inadmissible** while the one-sided p-value is admissible.

**Numbers to carry.** Berger-Sellke bounds (Table 5.3.1), the minimum posterior probability of H₀ and minimum Bayes factor over *all* priors in the class: p = 0.10 → P = 0.205, B = 0.256; **p = 0.05 → P = 0.128, B = 0.146**; p = 0.01 → 0.035, 0.036; p = 0.001 → 0.004, 0.004. Binomial version (Table 5.3.2): p = 0.0093 → 0.0794; 0.0507 → 0.2210. Lemma 5.3.14: B(x, G_A) ≤ 1 and P(x, G_A) ≤ ½ always; the evidence against a point null is bounded above no matter what prior you pick.

**The improper-prior demonstration, the single most usable page.** For x ~ N(θ,1) with Jeffreys π(θ) = 1, the posterior probability of θ = 0 at x = 0, 1.0, 1.65, 1.96, 2.58 is 0.285, 0.195, 0.089, **0.055**, 0.014: "quite close to the classical significance levels." Rescale the *same improper prior* to π(θ) = 10 and the same data give 0.0384, 0.0236, 0.0101, **0.00581**, 0.00143. An order of magnitude, from a constant that has no meaning. That is the proof that improper priors cannot be used in testing.

**Robert against the repairs.** On point nulls: "**Null probabilities are absorbing states!** Therefore, a point-null hypothesis H₀: θ = θ₀ cannot be tested under a continuous prior distribution." On intrinsic and fractional Bayes factors, from a leading objective Bayesian: "it still does not feel right to use improper priors, like the Jeffreys priors, for two-sided tests because they seem to lead to too much arbitrariness... they are not, strictly speaking, pertaining to the Bayesian paradigm." On the name: "The name intrinsic... tries to convey an idea of quantities solely derived from the distribution, but the diversity of possible answers shows **this is somehow a misnomer!**" And "**every default prior induces a multiplicity of intrinsic Bayes factors!**" Seven enumerated defects follow (pp 240-242): incoherence (B₁₂ ≠ B₁₀B₀₂); recovered "intrinsic priors" that depend on the reference prior and are "hardly intrinsic"; bias (in the translated-exponential example the median intrinsic Bayes factor equals **0.69 × B̃₁₀** and the fractional Bayes factor "is always larger than 1, thus, always favors the alternative hypothesis, according to Jeffreys' scale"; and **non-existence for mixtures**) improper component priors cannot be used "whatever the sample size n," because with probability (1−p)ⁿ no observation is assigned to a component.

**On Jeffreys' evidence scale**, which this skill's 200-series uses throughout: log₁₀(B₁₀) 0-0.5 poor, 0.5-1 substantial, 1-2 strong, >2 decisive; followed immediately by "the precise bounds separating one strength from another are a matter of convention and they can be arbitrarily changed... This is a consequence of the lack of decision-theoretic backup via a loss function. (But the same criticism applies to the conventional α levels of 0.05 or 0.01.)" Quote both halves; the parenthesis is what keeps it from being a one-sided attack.

**Theorems with a sign attached.** Prop 5.4.1: under L₂(θ,φ) = (φ − 1_{Θ₀}(θ))², the posterior probability is the Bayes rule. **Thm 5.4.7: for continuous sampling distributions the two-sided p-value is inadmissible under this loss**; Ex 5.4.5-5.4.6: the one-sided p-value *is* admissible in the normal and binomial cases. Thm 5.3.19 (Casella-Berger): for symmetric MLR families testing H₀: θ ≤ 0, the p-value equals the lower bound on posterior probability over unimodal symmetric priors; the one place the two paradigms coincide exactly. Jeffreys' objection to Neyman-Pearson, quoted: rejection is based on "**unlikely events that did not occur**."

---

## Decision theory and admissibility (ch 2, pp 51-104; ch 8, pp 391-426)

**One-line claim:** Every admissible estimator is a limit of Bayes estimators, so a frequentist who wants admissibility is forced into the Bayesian class, and Robert says so.

- **Three factors, not two** (p 53): the model f(x|θ), the prior π(θ), and the loss L(θ,δ). "**Classical decision-theoreticians omit the second point.** The frequentist criticisms of the Bayesian paradigm often fail to take into account the problem of the construction of the loss function, even though this may be at least as complicated as the derivation of the prior distribution."
- **Stein's necessary and sufficient condition** (Thm 8.3.9, after Stein 1955b / Farrell 1968b): under continuity and strictly convex unbounded loss, δ is admissible **if and only if** it is a limit of Bayes estimators in the Bayes-risk sense. Wald's complete class theorem (8.4.3) for compact Θ. Berger-Srinivasan: in exponential families under quadratic loss, "every admissible estimator is a generalized Bayes estimator." Brown's boundary (Thm 8.2.17) for N_p(θ,I_p) with δ(x) = (1−h(‖x‖))x: inadmissible if ‖x‖²h(‖x‖) < p−2−ε, admissible if ≥ p−2; Poisson analogue replaces p−2 by p−1.
- **The p-value is itself a generalized Bayes estimator** (Ex 2.4.26) of 1_{H₀} under Lebesgue measure and quadratic loss: admissible in that framing. Hold this beside Thm 5.4.7: the one-sided and two-sided cases genuinely differ.
- **Against minimax:** "to perceive Nature (or reality) as an enemy involves a bias toward the worst cases and prevents the statistician from using the available information." The minimax binomial estimator δ*(x) = (x + √n/2)/(n + √n) has constant risk 1/[4(1+√n)²] but its least favorable prior shows "unrealistic concentration around 0.5" as n grows.
- **Stein effect** (Note 2.8.2): James-Stein δ^JS = (1 − (p−2)/‖x‖²)x for p ≥ 3; Baranchick's positive-part truncation dominates for p−2 ≤ c ≤ 2(p−2); Gutmann (1982) (the effect **cannot occur in finite parameter spaces**; Brown (1980) "Berger's phenomenon") the admissibility boundary dimension can be made arbitrary by choice of loss. Robert's verdict: the paradox marked "**the end of a Golden Age for classical Statistics, since it shows that the quest for the best estimator... is hopeless.**"
- **Why frequentist risk is the wrong client-facing quantity:** "it is not so appealing for a client, who wants optimal results for her data x, not that of another's!"

**What this kills in review.** An opposing statistician who dismisses Bayesian estimates as subjective and unprincipled, when the complete-class theorems say his own admissible procedure is a Bayes rule under some prior he has not disclosed.

---

## Priors: Jeffreys, reference, and their pathologies (ch 3, pp 105-164)

- Jeffreys π*(θ) ∝ I(θ)^{1/2}, multivariate ∝ [det I(θ)]^{1/2}; justified by the transformation identity I(θ) = I(h(θ))(h′(θ))².
- **Framing to adopt** (with Kass-Wasserman): "noninformative priors cannot be expected to represent exactly total ignorance about the problem at hand, but should rather be taken as **reference or default priors**... they cannot be said to be less informative than others." And Lindley (1990), quoted approvingly: "**the mistake is to think of them as representing ignorance.**"
- **Jeffreys violates the likelihood principle** (Ex 3.5.7): binomial gives Be(½,½); negative binomial with proportional likelihood gives π₂(θ) ∝ θ⁻¹(1−θ)^{−1/2}; improper, and different.
- **Two pathologies worth carrying.** *Neyman-Scott* (x_ij ~ N(μ_i,σ²), j = 1,2): Jeffreys σ^{−n−1} gives E[σ²|x] = s²/(2n−2) → σ²/2, inconsistent; the reference prior gives s²/(n−2), consistent. *Stein's ‖θ‖²*: Jeffreys π(θ) = 1 on N_p(θ,I_p) yields E[‖θ‖²|x] = ‖x‖² + p, uniformly dominated by ‖x‖² − p.
- **Marginalization paradoxes** (Dawid-Stone-Zidek 1973), diagnosis stated flatly: "the improper distribution π(dη,dθ) = π(η) dη dθ does not induce the pseudo-marginal distribution π(dη) = π(η) dη." Ch 9 shows right Haar measures avoid them, but only for invariantly estimable functions, and several invariance groups give contradictory answers, "**which contradicts the Likelihood Principle**."
- **On probability matching priors:** "there is also a conceptual difficulty in asking for frequentist coverage when constructing a prior distribution, whose goal is to condition on the observation rather than to rely on frequentist long-term properties... **Therefore, we do not recommend it.**" Welch-Peers: coverage error O(n^{−1/2}) generally, O(n^{−1}) for Jeffreys.
- **Improper over vague-proper** (endorsing Berger 2000): "improper priors should be preferred to vague proper priors such as a N(0,100²) distribution say, because the later gives a false sense of safety owing to properness, while lacking robustness." Note the tension with Gelman §5.7³¹³, which prefers weakly informative half-Cauchy; a live disagreement between two primary sources this skill now holds.

---

## Model choice (ch 7) and empirical Bayes (ch 10)

- **A rule the skill needs:** "**parameters common to several models must be treated as separate entities.** This point is often neglected in the literature, including Jeffreys (1961)."
- **On BIC:** derived by Laplace expansion, then rejected; "**we do not see the relevance of this criterion in a Bayesian setting**, since (a) the dependence on the prior assumption disappears; and (b) the approximation only works for regular models." Fails outright for mixtures. Galaxy data Schwartz criteria: S₁ = −271.8, S₂ = −249.7, S₃ = −256.7, S₄ = −263.6 → two components.
- **Against model averaging:** the opposite of McElreath³¹⁸: "model averaging... is not acceptable... because, by preserving all models which are compatible with the data, one adopts an estimation perspective which **amounts to a lack of decision!**" Two primary sources, two opposite operational rules; know which one you are invoking.
- **On goodness-of-fit:** "the Bayesian paradigm... cannot provide an answer about the validity of the model without moving 'outside' the model... **That the Bayesian paradigm fails to produce an answer to a poorly posed problem does not imply that other systems that produce such an answer, such as the χ² test, are in any way validated!**"
- **Empirical Bayes, disowned:** "The method we examine... **does not follow from the Bayesian principles**, since it approximates the prior distribution by frequentist methods," and the footnote: "**the appellation empirical Bayes is doubly defective because firstly, the method is not Bayesian and, secondly, genuine Bayesian methods are empirical, since they are based on the data!**" Ex 10.5.1 derives shrinkage twice (the MLE of τ² gives the positive-part James-Stein (1 − p/‖x‖²)⁺x, the UMVU estimator of 1/(1+τ²) gives the original (1 − (p−2)/‖x‖²)x) with **no principle to choose between them**. That is the argument for doing partial pooling hierarchically rather than by plug-in.
- **MCMC caution to quote beside any Stan/JAGS recommendation:** "a significant increase in the facility of using a given technique is accompanied by the corresponding increase in potential misuses... **the propriety of the posterior distribution... may fail to hold without the user being aware of it.**"

---

## Robert's own cautions (ch 11, pp 507-518)

Ten arguments for the Bayesian choice, then three self-administered criticisms: cite these when you want to look candid rather than partisan.

- **The clinical argument, verbatim** (point 9): "for a decision-maker ('the client'), these long-term properties have little appeal because she is interested by the performances of the proposed procedure for the problem at hand. For instance, **the fact that a drug is successful 99% of the time is not reassuring for a particular patient, compared with that patient's chances of recovery!**"
- **Criticism (i):** the paradigm does not explain how prior information becomes a prior distribution; "The diversity of information sources, the various degrees of precision of this information and the assessment of the consequences of the prior distribution selection **keep modeling closer to an art than to science.**"
- **Criticism (ii):** "the recourse to an additional factor in the inferential model can always be diverted and misappropriated. **Dirac masses as prior distributions are a straightforward illustration of such a danger**, but there are also subtler devices to produce inference at will." The standard he sets: the prior must be "justifiable (or testable)."
- **Criticism (iii):** in a fully noninformative setting the noninformative prior "has no justification whatsoever"; answered only by "no more ad hoc than the maximum likelihood method." He also concedes non-consistent Bayes estimators exist (Note 1.8.4).

**Expert-witness use.** Point 9 is the sharpest available sentence for explaining to a jury why a population-level success rate is not the answer to *this* patient's question. Criticisms (i)-(iii) are what you concede on cross before opposing counsel raises them.

## Cross-links: Bernardo

For the reference-prior apparatus that Robert's chapter 3 surveys, the primary account is Bernardo's own: `bernardo-reference-analysis.md` (owner `redo-bayes`; master in `ABOUT ME/references/`), covering the 2005 Handbook chapter, the Berger-Bernardo-Sun 2009 formal definition, and overall objective priors. For precise-null testing without a point-mass prior, read `bernardo-intrinsic-testing.md` in this skill. For plain-language exposition, `bernardo-foundations-exposition.md` (owner `bayes-plain-language`).
