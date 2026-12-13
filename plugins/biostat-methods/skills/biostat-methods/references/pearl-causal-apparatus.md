# Pearl: the formal causal apparatus

**Scope, and the anti-duplication rule for this file.** The `causal-bias-audit` skill owns the *audit workflow* — the three rungs, the instruction to draw a DAG, the back-door concept at working level, the but-for = probability-of-necessity translation, and the framework-worship caution. **None of that is repeated here.** This file holds the *formal apparatus* that a working summary omits: exact criteria, exact formulas, the identification results, and the worked numbers. When auditing, use `causal-bias-audit`; when you must state a criterion precisely, defend a formula, or quote a number, come here.

**Citation stubs:**
³³⁰ Pearl J | *Causality: Models, Reasoning, and Inference* | 2nd ed, Cambridge University Press, 2009 | Book.
³³¹ Pearl J, Glymour M, Jewell NP | *Causal Inference in Statistics: A Primer* | John Wiley & Sons, 2016 | ISBN 9781119186847 | Book. *(Jewell is a biostatistician — this is the biostatistics-facing text of the three.)*
³³² Pearl J, Mackenzie D | *The Book of Why: The New Science of Cause and Effect* | Basic Books, 2018 | Book, popular audience.

**Provenance, graded.** 330 was read on 8 August 2026 by a delegated line-by-line pass: chapters 1, 3, 4, 6, 7, 8, 9, 11 read in full; **chapters 2, 5, 10 and the Epilogue skimmed** — do not quote those from this file. 332 was read the same way: Introduction and chapters 5, 6, 8, 9 in full; chapters 1, 2, 4, 10 in substantial part; **chapters 3 and 7 targeted-search only**. 331 was identified and read directly by me at the sections cited below; its remaining chapters are held, not read. Page offsets differ per volume and, for 332, **drift from −7 to +32** — cite 332 by chapter, never by page. Spot-verify any quotation before filing it.

---

## 1. d-separation, stated exactly (330 Def. 1.2.3, pp 16-17)

A path *p* is d-separated (blocked) by a set *Z* if and only if:
1. *p* contains a chain *i → m → j* or a fork *i ← m → j* with the middle node *m* **in** *Z*; or
2. *p* contains a collider *i → m ← j* with *m* **not in** *Z* **and no descendant of *m* in *Z***.

*Z* d-separates *X* from *Y* iff it blocks **every** path between them. "Path" means any sequence of consecutive edges **of any directionality**.

**The operational restatement** (330 §11.1.2, "d-Separation without Tears," pp 335-37) is the version to use at the whiteboard: Rule 1 — d-connected if some path is traceable without passing through a head-to-head collision. Rule 2 — d-connected given *Z* if some collider-free path traverses no member of *Z*. Rule 3 — "If a collider is a member of the conditioning set *Z*, **or has a descendant in *Z***, then it no longer blocks any path that traces this collider."

**Why it licenses inference in both directions** (Theorem 1.2.4): d-separation in the graph implies conditional independence in *every* compatible distribution; absence of d-separation implies dependence in *almost all* compatible distributions, because independence along an unblocked path requires exact parameter cancellation.

Pearl names collider conditioning **"selection bias or Berkson's paradox"** (330 p 17).

## 2. The do-operator, the truncated factorization, and adjustment

**Causal effect** (330 Def. 3.2.1, p 70): P(y | do(x)) is obtained by "**deleting from the model all equations corresponding to variables in X and substituting X = x in the remaining equations**."

**Truncated factorization / g-formula** (330 eq. 3.10, p 72): P(x₁,…,xₙ | do(xᵢ)) = Π_{j≠i} P(xⱼ | paⱼ) for x consistent with xᵢ, else 0. Footnote 4 credits the equivalence to **Robins's G-computation formula (1986)**. The inverse-probability-weighting form is eq. 3.11: divide the observational joint by P(xᵢ | paᵢ).

**Adjustment for direct causes** (330 Theorem 3.2.2, eq. 3.13): P(y | do(xᵢ)) = Σ_{paᵢ} P(y | xᵢ, paᵢ) P(paᵢ). **Corollary 3.2.6:** identifiable whenever X, Y, and all parents of X are measured.

## 3. Back-door and front-door, stated exactly

**Back-door criterion** (330 Def. 3.3.1, p 79): *Z* satisfies it relative to (X, Y) if **(i) no node in *Z* is a descendant of X**, and **(ii) *Z* blocks every path between X and Y that contains an arrow into X**. Adjustment (Theorem 3.3.2): P(y | do(x)) = Σ_z P(y | x, z) P(z). Pearl notes back-door admissibility **is** Rosenbaum & Rubin's "conditional ignorability given Z" and Greenland's "sufficient set."

**Front-door criterion** (330 Def. 3.3.3, pp 82-83) — the tool the skill did not previously hold, and the one that recovers a causal effect **with an unmeasured confounder present**: *Z* satisfies it if (i) *Z* intercepts all directed paths X → Y; (ii) no unblocked back-door path from X to *Z*; (iii) all back-door paths from *Z* to Y are blocked by X. Then (Theorem 3.3.4, eq. 3.29):

**P(y | do(x)) = Σ_z P(z | x) Σ_{x'} P(y | x', z) P(x')**

**Worked, with Pearl's own numbers** (330 Table 3.1, p 84; smoking X, tar Z, cancer Y, unobserved genotype U). Group sizes and cancer rates: (X=0,Z=0) 47.5%, 10%; (X=1,Z=0) 2.5%, 90%; (X=0,Z=1) 2.5%, 5%; (X=1,Z=1) 47.5%, 85%. Front-door gives **P(Y=1|do(X=1)) = .4525** against **P(Y=1|do(X=0)) = .4975** — "contrary to expectation, the data prove smoking to be somewhat beneficial." Pearl says the table was "deliberately crafted so as to support the genotype theory." Use it as the demonstration that the *same* table yields opposite verdicts under different causal structures, never as a claim about smoking.

## 4. do-calculus — the three rules (330 Theorem 3.4.1, pp 85-86)

With G_X̄ = delete arrows **into** X, G_X̲ = delete arrows **out of** X:
- **Rule 1 (insert/delete observations):** P(y|do(x),z,w) = P(y|do(x),w) if (Y ⊥⊥ Z | X,W) in G_X̄.
- **Rule 2 (action/observation exchange):** P(y|do(x),do(z),w) = P(y|do(x),z,w) if (Y ⊥⊥ Z | X,W) in G_X̄Z̲.
- **Rule 3 (insert/delete actions):** P(y|do(x),do(z),w) = P(y|do(x),w) if (Y ⊥⊥ Z | X,W) in G_{X̄,Z(W)‾}, where Z(W) is the set of Z-nodes that are **not ancestors of any W-node** in G_X̄.

**Completeness (new in the 2nd edition, p 86):** the three rules "have been shown to be **complete**, namely, sufficient for deriving all identifiable causal effects" (Shpitser & Pearl 2006; Huang & Valtorta 2006). Deciding *whether* such a derivation exists "has not been systematized."

## 5. Counterfactuals: structure and computation (330 §7.1)

**Potential response** (Def. 7.1.4): Y_x(u) is the solution for Y in the submodel M_x, where the equation for X is replaced by X = x. **Counterfactual** (Def. 7.1.5): "Y would be y had X been x" is Y_x(u) = y.

**The three-step evaluation** (Theorem 7.1.7, p 206) — quote this whenever asked how a counterfactual is computed at all:
1. **Abduction** — update P(u) by the evidence e to obtain P(u | e).
2. **Action** — modify M by do(A) to obtain the submodel M_A.
3. **Prediction** — compute the probability of the consequent in ⟨M_A, P(u|e)⟩.

**Twin-network method** (§7.1.4): two structurally identical networks, actual and hypothetical, **sharing the background variables U**, with arrows into the intervened node deleted in the hypothetical copy. Counterfactual probabilities then reduce to ordinary conditional probabilities in an augmented Bayesian network. A d-separation warning worth carrying: in the chain X → Z → Y, conditioning on Z **d-connects X and Y\*** through the collider at Z, so Y_x ⊥⊥ X | Z does **not** hold — "This conclusion is not easily discernible from the chain model itself."

## 6. Probabilities of causation — the attribution toolkit

Definitions (330 §9.2): **PN** = P(y'_{x'} | x, y); **PS** = P(y_x | x', y'); **PNS** = P(y_x, y'_{x'}). Lemma 9.2.6: PNS = P(x,y)·PN + P(x',y')·PS.

**Under exogeneity + monotonicity** (Theorem 9.2.14): PNS = P(y|x) − P(y|x') (the risk difference, "also misnomered 'attributable risk'"); **PN = [P(y|x) − P(y|x')] / P(y|x)** — the excess risk ratio, which Pearl says is "often misnomered as the 'attributable fraction'… Taken literally, the ratio presented in (9.22) has nothing to do with attribution, since it is made up of statistical terms and not of causal or counterfactual relationships"; PS = [P(y|x) − P(y|x')] / [1 − P(y|x')].

**Monotonicity but NOT exogeneity** (Theorem 9.2.15, the result that lets confounded observational data be combined with experimental data):

**PN = [P(y) − P(y_{x'})] / P(x, y)**, decomposing (eq. 9.31) as

**PN = ERR + CF**, where ERR = [P(y|x) − P(y|x')]/P(y|x) and CF = [P(y|x') − P(y_{x'})]/P(x,y).

Pearl's warning on magnitude: "**because of the division by P(x,y), the PN bias can be many times higher than the causal effect bias.**"

**The Primer's bound form** (331 §4.5.1, eqs. 4.30-4.34) — the most directly usable version for a report: **LB = ERR + CF**, **UB = ERR + q + CF**, with q = P(y'|x)/P(y|x). Three features the Primer draws out: the interval width UB − LB depends on only one observable, P(y'|x)/P(y|x); **the confounding correction CF can raise the lower bound past the "more probable than not" threshold PN > ½ when ERR alone would not**; and the only quantity needed from the experimental data is CF — the causal effect itself is not needed.

**Assumption-free sharp bounds combining experimental and observational data** (330 §11.9.2, eq. 11.42, new in the 2nd edition):

max{0, [P(y) − P(y_{x'})]/P(x,y)} ≤ PN ≤ min{1, [P(y'_{x'}) − P(x',y')]/P(x,y)}

Pearl's own gloss: "the standard lower bound used by epidemiologists to establish legal responsibility, the **Excess Risk Ratio, can be substantially improved** by using the lower bound of (11.42). Likewise, the upper bound can be used to **exonerate** the drug maker."

**Empirical test of monotonicity** (eq. 9.32): P(y_{x'}) ≤ P(y) ≤ P(y_x). Violation signals incompatible experimental and observational samples.

**Table 9.3 (330 p 304) — what PN you can compute, given what.** Exogeneity + monotonicity → ERR from experimental, observational, or combined data. Exogeneity, no monotonicity → bounds only. No exogeneity + monotonicity + covariate control → corrected ERR from observational or combined. Neither → **bounds only, and vacuous (0 ≤ PN ≤ 1) unless experimental and observational data are combined.** *Source erratum, marked: the 2nd edition's footnote to this table misprints ERR as "1 − P(y|x′)/P(y′|x′)"; per eq. 9.22 it is 1 − P(y|x′)/P(y|x).*

### The two worked attribution examples, with their numbers

**Radiation and leukemia** (330 §9.3.3, Table 9.1, after Finkelstein & Levin 1990). High exposure: 30 deaths, 69,130 survivals. Low: 16 deaths, 59,010 survivals. Under exogeneity and monotonicity: PNS = 0.0001625; **PN = 0.37535**; PS = 0.0001625. *(The prose reports "37.544%" where eq. 9.46 prints 0.37535 — quote the equation.)*

**The drug-death case** (330 §9.3.4, Table 9.2, p 302) — **the single most important worked example in this file for expert work.** Experimental arm: 16 deaths / 984 survivals on the drug, 14 / 986 off. Observational: 2 / 998 on the drug, 28 / 972 off. Then P(y_x) = 0.016, P(y_{x'}) = 0.014, P(y) = 0.015, P(y,x) = 0.001, and

**PN = (0.015 − 0.014)/0.001 = 1.00**

— "the data provide us with 100% assurance that drug x was in fact responsible for the death of Mr. A" — while the naive experimental excess-risk ratio gives **(0.016 − 0.014)/0.016 = 0.125**. An eight-fold divergence between the correct attribution and the number a court would ordinarily be handed. Pearl's defense of the individual-level claim (330 §11.9.1): "By using the wording '**more probable than not**,' lawmakers have instructed us to ignore specific features for which data is not available, and to base our determination on the most specific features for which reliable data is available."

## 7. Mediation (330 §4.5, rewritten for the 2nd edition)

**Controlled direct effect:** P(y | do(x), do(s)) holding other variables fixed. **Natural direct effect** (eq. 4.11): DE = E[Y(x', Z(x))] − E[Y(x)] — "involves probabilities of **nested counterfactuals and cannot be written in terms of the do(x) operator**. Therefore, the natural direct effect **cannot in general be identified, even with the help of ideal, controlled experiments**." **Natural indirect effect** (eq. 4.14): IE = E[Y(x, Z(x'))] − E[Y(x)]. **Eq. 4.15:** TE = DE − IE(reverse transition); only in linear models does TE = DE + IE.

**The Mediation Formula** (eqs. 4.17-4.18, p 132), valid for "**any nonlinear system, any distribution, and any type of variables**":

DE = Σ_z [E(Y | x', z) − E(Y | x, z)] P(z | x)  ;  IE = Σ_z E(Y | x, z) [P(z | x') − P(z | x)]

**Pearl's own retraction, worth citing when someone quotes the first edition:** §11.4.2 retracts the 1st edition's statement (p 165) that "indirect effects lack intrinsic operational meaning" — "**they do possess intrinsic operational meaning.**"

**The discrimination framing**, quoted by Pearl from *Carson v. Bethlehem Steel Corp.*, 70 FEP Cases 921 (7th Cir. 1996): "The central question in any employment-discrimination case is whether the employer **would have taken the same action had the employee been of a different race (age, sex, religion, national origin etc.) and everything else had been the same.**" Discrimination = the **direct effect**.

## 8. Simpson's paradox: the formal resolution

**Theorem 6.1.1 (Sure-Thing Principle)** (330 p 181): "An action C that increases the probability of an event E in each subpopulation must also increase the probability of E in the population as a whole, **provided that the action does not change the distribution of the subpopulations**." Pearl: the sure-thing principle "**need not be stated as a separate postulate — it follows logically from the semantics of actions as modifiers of structural equations.**"

**The decisive point** (330 Fig. 6.2, three models generating identical data): if the stratifying variable is **gender**, use the sex-specific tables; if it is **post-treatment blood pressure**, use the combined table, "because it resides on the very causal pathway that we wish to evaluate." Choosing the table "is a **special case of the covariate selection problem**."

**Numbers.** 330 Fig. 6.1: combined drug 20/40 = 50% vs no drug 16/40 = 40%; males drug 18/30 = 60% vs 7/10 = 70%; females drug 2/10 = 20% vs 9/30 = 30%. The Primer's version (331 Table 1.1, 700 patients) is the cleaner teaching table: men drug 81/87 = 93% vs 234/270 = 87%; women drug 192/263 = 73% vs 55/80 = 69%; combined drug 273/350 = 78% vs 289/350 = 83%.

## 9. When adjustment HURTS — the section to read before any "we controlled for" sentence

- **The three first principles of the back-door criterion** (330 §11.3.1): "1. We block all spurious paths from X to Y, 2. We leave all directed paths unperturbed, **3. We create no new spurious paths.**" Principle 3 is why descendants of X are excluded — conditioning on a descendant makes an intermediate a collider and manufactures a dependency.
- **This threatens randomized trials too** (330 p 340, verbatim): "**the danger of creating new bias by adjusting for wrong variables can threaten randomized trials as well.** In such trials, investigators may wish to adjust for covariates despite the fact that, asymptotically, randomization neutralizes both measured and unmeasured confounders." Footnote 3: "it took epidemiologists another six years (Weinberg 1993) to discover that adjusting for factors affected by the exposure would introduce bias."
- **Data cannot select the covariate set** (330 §11.3.4): in Fig. 11.8(b) the full covariate set and its statistically irreducible subset are **both inadmissible**. "**Having given a conditional-independence characterization of c-equivalence does not solve the problem of identifying admissible sets; the latter is a causal notion and cannot be given statistical characterization.**"
- **On propensity scores** (330 §11.3.5) — the passage to have ready when propensity matching is offered as a solution to confounding, and the direct counterweight to this skill's propensity entry²⁹: "it is not enough to warn people against dangers **they cannot recognize**… By failing to equip readers with tools (e.g., graphs) for recognizing how 'strong ignorability' can be violated or achieved, they have encouraged a generation of researchers (including federal agencies) to assume that ignorability either holds in most cases, or can be made to hold by clever designs."
- **Nonidentifiability facts** (330 p 94): an unblockable back-door path is *necessary but not sufficient* for nonidentifiability; a confounding arc between X and a child of X on a path to Y *is* sufficient; and "**local identifiability is not sufficient for global identifiability**."

## 10. Instrumental variables and bounds under noncompliance (330 ch 8)

**Instrument** (Def. 7.4.1): graphically, (i) (Z ⊥⊥ Y | S) in G_X̄ and (ii) Z not independent of X in G.

**Natural bounds** (eq. 8.17): ACE ≥ P(y₁|z₁) − P(y₁|z₀) − P(y₁,x₀|z₁) − P(y₀,x₁|z₀); ACE ≤ P(y₁|z₁) − P(y₁|z₀) + P(y₀,x₀|z₁) + P(y₁,x₁|z₀). Width = the noncompliance rate. Sharp (linear-programming) bounds can collapse to a point "**even under conditions of 50% noncompliance**."

**Cholestyramine** (§8.2.6, LRC-CPPT, 337 subjects): compliance 0.61, naive difference 0.662, ITT 0.465; bounds **0.392 ≤ ACE ≤ 0.780** — "although 38.8% of the subjects deviated from their treatment protocol, the experimenter can categorically state that… the treatment is **guaranteed to increase by at least 39.2%** the probability of reducing cholesterol by 28 points or more." ETT = 0.465/0.610 = **0.762**.

**PeptAid (§8.3)** — the cleanest demonstration anywhere that **population benefit and individual attribution can point in opposite directions**: sharp bounds give −0.23 ≤ ACE ≤ −0.15 (the drug *helps* the population), while for the plaintiff's stratum 0.93 ≤ P(Y_{x₀} = y₀ | z₁, x₁, y₁) ≤ 1.00 — "at least 93% of the people in the plaintiff's category would not have developed ulcers had they not taken PeptAid."

**Instrumental inequality** (eq. 8.21): four constraints of the form P(y₀,x₀|z₀) + P(y₁,x₀|z₁) ≤ 1. Violation falsifies randomization or exclusion — "**exogeneity can be given an empirical test.**"

## 11. Limits, in Pearl's own words

- **The assumptions are mostly untestable** (330 §3.6.1, pp 94-96): "**The causal assumptions in themselves cannot generally be tested in nonexperimental studies**, unless they impose constraints on the observed distributions"; only "a small fraction" are testable, "the bulk of those assumptions must be substantiated from domain knowledge." And: "**the primary use of the methods described in this chapter lies not in testing causal assumptions but in providing an effective language for making those assumptions precise and explicit.**"
- **Sampling variability is essentially not treated** in *Causality*: "The mathematical derivation of causal effect estimands should be considered a first step toward supplementing these estimands with confidence intervals and significance levels." Combine with this skill's estimation entries; do not present a do-expression as if it carried its own uncertainty.
- **The counterfactual notions are coarse** (p 293): Y_x(u) and Y_{x'}(u) are "**too crude to fully characterize the many nuances of causation**" — actual/token causation needs chapter 10 (skimmed; do not quote).
- **No transportability theory here.** "External validity" appears nowhere in the 2nd edition and "transportability" only twice; the formal theory (Pearl & Bareinboim) postdates it. What exists is the remark that the effect of X is "**more meaningful or more transportable to other situations**" than the effect of an instrument, which "is **not stable**."

## 12. What the popular book (332) adds that the technical books do not

Held for **communication and history only** — never cite 332 for a technical result. Pearl declares his own method: "I accept the mantle of Whig historian with pride." Claims about Fisher's motives, Lindley's private remarks, and what statistics "could not say" are interpretive.

- **Cornfield's inequality, the best jury-facing argument in the corpus** (ch 5): "If smokers have **nine times** the risk of developing lung cancer, the confounding factor needs to be at least **nine times more common** in smokers to explain the difference in risk… If **11 percent** of nonsmokers have the 'smoking gene,' then **99 percent** of the smokers would have to have it. And if even **12 percent** of nonsmokers happen to have the cancer gene, then it becomes **mathematically impossible** for the cancer gene to account fully for the association." Pearl frames it as the seed of sensitivity analysis: the analyst "evaluates **how strong alternative relationships must be** in order to explain the observed data." This converts "you cannot exclude an unmeasured confounder" — the standard defense attack — into an arithmetic burden on the person asserting it. Pair with the E-value machinery in `causal-bias-audit`.
- **The two-coin collider demonstration**, the best lay device for selection bias: record two simultaneous coin flips only when at least one is heads; in roughly 75 of 100 recorded trials the flips appear dependent. "The correlation we observe is, in the purest and most literal sense, an illusion… an illusion we brought upon ourselves by **choosing which events to include in our data set**."
- **Berkson with real numbers** (Sackett 1979): bone disease affects about **7.5%** of the general population but **25%** of hospitalized people with respiratory disease.
- **The birth-weight paradox**: Yerushalmy 1959, >15,000 children; low-birth-weight infants had death rates "more than twenty times higher," smokers' babies were lighter "by seven ounces," yet low-birth-weight babies *of smokers* survived better — collider conditioning. "Lacking such diagrams, epidemiologists argued about the paradox for forty years."
- **Tourniquets** (Kragh, 2015) — the survivorship/mediator case study most transferable to trauma, ICU, and neuro-oncology outcome data: tourniquets are estimated to have saved **2,000 military lives** 2002-2012, yet in-hospital data showed slightly *better* survival among soldiers who did **not** receive one. Diagnosis: studying only patients who reached the hospital conditions on the mediator Pre-Admission Survival, so the estimate is the **direct** effect, "essentially zero."
- **Scurvy** as the wrong-mediator catastrophe: citrus → acidity → scurvy was the assumed mechanism, so the Navy switched to limes with "**only a quarter of the vitamin C**" and cooked the juice — "**disabling the mediator**." Scurvy killed an estimated **2 million sailors between 1500 and 1800**.
- **Mammography, fully lay-presentable** (ch 3): 40-year-old woman, prior **1 in 700**; sensitivity **73%**; false-positive rate **~12%**; posterior after a positive test **under 1%** — "only **3 out of 363** forty-year-old women who test positive for breast cancer actually have the disease."
- **The observational-study defense** (Honolulu Heart Program, NEJM 1998; 8,000 men, sample 707): twelve-year death rate **43%** in casual walkers versus **21.5%** in intense walkers; age-adjusted **41% vs 24%**. The authors disclaimed causal inference; Pearl answers: "**this caution is overexaggerated. Why else would one bother adjusting for all these confounders, if not to get rid of the spurious part of the association?**… knowing the set of assumptions that stand behind a given conclusion is not less valuable than attempting to circumvent those assumptions with an RCT."
- **Hill's criteria, demolished one by one** — useful in both directions: "Consistency by itself proves nothing; if thirty studies each ignore the same confounder, all can easily be biased"; strength — "children's shoe sizes are strongly associated with but not causally related to their reading aptitude"; temporality — "a rooster crow does not cause the sun to rise, even though it always precedes the sun." Verdict: "**Hill's criteria are best read as a historical document**… as a guide to future research, they are inadequate." Note this **conflicts with the Reference Manual on Scientific Evidence**, which the courts use and which treats the Hill factors as the general-causation framework. Know both; do not volunteer the demolition unless the opposing expert has over-claimed from Hill.
- **The standard to concede on cross**: "**it is okay to base your claims on assumptions as long as you make your assumptions transparent so that you and others can judge how plausible they are and how sensitive your claims are to their violation.**"

## 13. Teaching path

For learning or teaching this apparatus: **331 (the Primer)** first — it is the only one of the three written as a course, with a biostatistician co-author, worked 2×2 tables, and study questions; then **330 chapters 3, 4, 9, 11** for the criteria and the attribution mathematics; **332** only for framing a lay explanation. The `causal-bias-audit` skill remains the thing you actually run on a report.
