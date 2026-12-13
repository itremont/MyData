# Bayesian inference

Four entries. Read the first two before the third and fourth — the network machinery is Bayes' theorem applied along a graph, and the contrast section below is what makes the advantage arguable rather than assertable.

---

## Why this framework, in plain terms

**What the frequentist calculation gives you.** The probability of seeing data at least this extreme if a stated null were true. It is a statement about data, conditional on a model. It is not a statement about the model.

**What the Bayesian calculation gives you.** The probability of the model given the data. Direct. The frequentist framework treats the parameter as a fixed unknown constant and refuses questions of the form "what is the probability the treatment helps," because the treatment either does or does not; the Bayesian treats the parameter as fixed but describes uncertainty about it with a distribution, which makes that question answerable.¹⁰

**The concrete demonstration.** Three coin tosses, all heads. The frequentist two-sided P value is 0.25, and at α = 0.05 the null of a fair coin is not rejected; the 95% confidence interval is 0.29 < p ≤ 1. From identical data with a uniform prior, the Bayesian posterior is proportional to 4p³, giving posterior mean 0.80, median 0.84, a 95% credible region of [0.47, 1], and — the statement the frequentist cannot make — a 94% posterior probability that p exceeds 0.5, a Bayes factor of 16 in favor of head bias.¹⁰

**Where the advantage is real.**

- Direct probability statements about the parameter, which is what clinical decisions actually need.
- Evidence accumulates coherently: today's posterior is tomorrow's prior, with no re-derivation and no penalty for looking.⁹
- Small samples remain interpretable. The three-toss example yields a defensible Bayes factor of 16 where the frequentist test yields nothing.¹⁰
- Prior information is stated and inspectable rather than smuggled in through design choices.

**Where it costs you.**

- Prior specification is the framework's most contested element, because experience, knowledge, and reasoning differ across investigators.⁹ Mitigation: pre-register the prior, report a sensitivity analysis across a skeptical, an enthusiastic, and a flat prior, and show the prior as pseudo-observations where a conjugate form permits it.
- Prior washout is data-dependent, not automatic. In the worked example, overriding a modest head-weighted prior with contrary evidence took roughly 100 tosses.¹⁰ Mitigation: report the number of observations at which the posterior stops depending on the prior choice.
- A continuous prior cannot test a point null, because any single parameter value carries zero prior and zero posterior mass.¹⁰ Mitigation: pose the question as an interval — a region of practical equivalence — or use a mixture prior with an atom at the null when a point test is genuinely required.
- The likelihood is shared with the frequentist analysis, so a wrong data-generating model corrupts both.¹⁰ Mitigation: posterior predictive checking.

## The modeling layer above the arithmetic

Added 1 October 2026 from Martin, Kumar and Lao, *Bayesian Modeling and Computation in Python*.⁷⁰⁰ Citations here run in the 700-series (see `citations-ama.md`); the full entries live in `references/bmcp-modeling-computation.md`. The entries below establish the theorem and the direct-probability advantage; these five points are the discipline that keeps an applied analysis honest.

- **A Bayesian analysis is three iterated steps:** design the model from assumptions about how the data could have been generated, condition on the data, and criticize the result against the data and domain knowledge. The criticism step is part of the definition, not a courtesy; an analysis that reports a posterior with no model checking is incomplete by the field's own pedagogy.⁷⁰⁰
- **The prior is a choice either way.** "if you are not choosing your priors someone else is doing it for you."⁷⁰⁰ Priors sit on a gradient (conjugate, Jeffreys, maximum entropy, weakly informative, informative) and the justification burden scales with informativeness. Informativeness is context-dependent: a Normal(2, 1) meters prior is uninformative for adult human height and highly informative for giraffe height, so "we used the standard prior" is not a defense.⁷⁰⁰
- **Judge the prior in data space.** Simulate from the prior predictive distribution and ask whether the generated data are possible; a prior that predicts impossible observations is refuted before any data arrive. This is the operational form of the sensitivity mitigations above, and BARG step 1 makes it a reporting requirement.⁵⁰³
- **The posterior is not the prediction.** Predictions generated from a point estimate, the posterior mean included, are systematically narrower than the posterior predictive distribution, whatever point estimate is used.⁷⁰⁰ Interval claims about future observations must come from the predictive distribution.
- **Diagnostics gate everything.** When the posterior comes from Markov chain Monte Carlo rather than conjugate arithmetic, the threshold card in `references/bmcp-modeling-computation.md` (effective sample size, R-hat, Monte Carlo standard error, divergences) decides whether its numbers can be trusted at all.⁷⁰⁰˒⁷⁰¹

---

---

## Bayes' theorem

**Citation stub:** López Puga J, Krzywinski M, Altman N | Nat Methods | 2015;12(4):277-278 | doi:10.1038/nmeth.3335 | PMID 26005726

**One-line claim:** Bayes' theorem inverts a conditional probability, converting P(data | hypothesis) into P(hypothesis | data) by weighting with the prior and dividing by the marginal, and applies iteratively so each posterior becomes the next prior.

**Core mechanics**

- Classical statistics treats population parameters as unknown constants generated by a fixed process. Bayesian statistics treats them as unknown but quantifiable random variables whose uncertainty is described by probability distributions, with probability read as degree of belief.
- The theorem: P(Cb | H) = P(H | Cb) × P(Cb) / P(H). P(Cb) is the prior, P(Cb | H) the posterior, P(H | Cb) the likelihood, P(H) the marginal obtained by total probability.
- Worked coin case. Fair coin C with P(H | C) = 0.5, biased coin Cb with P(H | Cb) = 0.75, equal priors. Marginal P(H) = 0.5 × 0.5 + 0.75 × 0.5 = 0.625. Posterior P(Cb | H) = 0.75 × 0.5 / 0.625 = 0.6.
- Iteration. Second toss uses 0.6 as the new prior: P(H) = 0.5 × 0.4 + 0.75 × 0.6 = 0.65, and P(Cb | HH) = 0.75 × 0.6 / 0.65 = 0.69. Four consecutive heads gives an 84% posterior probability of bias.
- The prosecutor's fallacy is named explicitly: P(H | Cb) and P(Cb | H) are generally not the same. The likelihood is a property of the coin and is unaffected by how likely the coin is to be biased.
- Predictive-value arithmetic. Three conditions with prevalences P(X) = 0.6, P(Y) = 0.3, P(Z) = 0.1; marker A with P(A | X) = 0.2, P(A | Y) = 0.9, P(A | Z) = 0.2. Marginal P(A) = 0.41. Posteriors: P(X | A) = 0.29, P(Y | A) = 0.66, P(Z | A) = 0.05. A positive A makes Y the best guess at 66%, not the most prevalent condition X.
- The rare-condition trap, quantified. P(B | Z) = 0.9, yet observing B gives P(Z | B) = 0.33, below P(X | B) = 0.44. Even at the extreme P(B | Z) = 1 with P(B | X) = P(B | Y) = 0.01, observing B yields only 92% for Z. Flattening prevalence to 1/3 each inflates P(Z | B) to 69% — a gross overestimate produced solely by discarding the base rate.
- Sequential assays chain: the posterior after marker A becomes the prior for marker B. A+B+ gives P(X, Y, Z) = 0.25, 0.56, 0.19; A+B− gives 0.31, 0.69, 0.01, collapsing Z from 19% to 1%.

**Decision rule**

- Use when reasoning from an observed effect back to an unobserved cause, which is the structure of every diagnostic and every causation opinion.
- It supplies the quantity the frequentist calculation does not: P(hypothesis | data).
- Use iteratively when evidence arrives in stages; do not re-derive from the original base rate.

**Failure modes**

- Prior specification is contested precisely because experience and reasoning differ across investigators. The paper's own consolation is limited: prior influence usually diminishes as observations accumulate.
- Inverting the conditional — reading a high P(marker | disease) as a high P(disease | marker).
- Discarding prevalence, which inflated P(Z | B) from 33% to 69% in the paper's own counterexample.
- Treating a highly specific marker as diagnostic when the condition is rare.
- The arithmetic assumes the marker conditionals are independent within each disease state.

**Mitigations**

- State the prior and report the posterior at every step, not only at the end. The coin moves 50% → 60% → 69% on the first two tosses and reaches 84% only after four; the trajectory shows how much of the conclusion is prior and how much is data.
- Write both conditionals side by side before interpreting either: P(H | Cb) = 0.75 against P(Cb | H) = 0.6 in the coin case, P(A | Y) = 0.9 against P(Y | A) = 0.66 in the marker case. The inversion becomes visible on the page.
- Carry the prevalence into every posterior and report the marginal used. P(A) = 0.41 is the quantity that converts the likelihoods into predictive values.
- Score a rare-condition claim against the leading common alternative, not against chance. P(Z | B) = 0.33 loses to P(X | B) = 0.44 even at P(B | Z) = 0.9.
- Chain sequential assays posterior-into-prior and state the conditional-independence assumption the chaining rests on; where two markers share a mechanism, estimate the joint conditionals instead of multiplying.

**What it kills in review**

- A biomarker claim that reports sensitivity-style conditionals and concludes about disease probability given a positive result, with no prevalence term and no marginal.
- A claim that a single informative positive assay confirms a rare condition, without showing the posterior exceeds that of a common alternative.
- Sequential testing designs that recompute each test against the original base rate instead of chaining posterior into prior.

**Expert-witness note.** The prosecutor's fallacy is the single most common probabilistic error in litigation. The rebuttal is arithmetic, not rhetoric: demand the base rate, compute the marginal, and show the posterior.

---

## Bayesian statistics

**Citation stub:** López Puga J, Krzywinski M, Altman N | Nat Methods | 2015;12(5):377-378 | doi:10.1038/nmeth.3368 | PMID 26120626 | corrected after print 24 September 2015 (corrigendum: red likelihood curves in Fig. 2 were incorrectly drawn)

**One-line claim:** Bayesian inference places a prior distribution on the unknown parameter and updates it with the likelihood to a posterior, permitting direct probability statements about the model that are meaningless in the frequentist framework.

**Core mechanics**

- Both frameworks regard p as a fixed unknown constant and both use the same likelihood P(Hᵏ | p) = pᵏ. The split is over what carries a distribution: for the frequentist only the data do; the Bayesian additionally puts a distribution on p.
- Frequentist analysis of three heads: H₀: p = 0.5. H3 and T3 are the most extreme outcomes, each with probability 0.125, so the two-sided P value is 0.25. At α = 0.05 the null is not rejected. The 95% confidence interval is 0.29 < p ≤ 1; the guarantee attaches to the procedure — 95% of such intervals cover the true value — not to this interval.
- The frequentist framework does not recognize the legitimacy of "what is the probability that the coin is biased toward heads." The coin either is or is not.
- Discrete-parameter case where both agree: p ∈ {0.5, 0.75} with equal priors gives P(p = 0.5 | H) = 0.4 and P(p = 0.75 | H) = 0.6.
- Priors on continuous p: uniform (nothing known), bell-shaped (probably near fair), or weighted. The prior encodes knowledge about the coin at hand, not an imaginary population of coins.
- Posterior: P(p | H3) = P(H3 | p) × P(p) / P(H3). The marginal is a normalizing constant and is usually dropped, leaving posterior ∝ prior × likelihood. With a uniform prior, P(p | H3) = p³, normalized to 4p³.
- Outputs from that posterior: mean 0.80, median 0.84, mode 1; 95% credible region [0.47, 1]; P(p > 0.5 | H3) = 0.94 and P(p < 0.5 | H3) = 0.06, giving a Bayes factor of 16 in favor of head bias. The corresponding one-tailed frequentist test evaluated at the boundary gives P = 0.125 and no rejection.
- Symmetric limitation: with a continuous prior the point hypothesis of a fair coin cannot be tested, because single values of p carry zero prior and zero posterior probability. Statements are limited to intervals.
- Conjugacy and prior-as-pseudodata. A density ∝ p^(a−1)(1−p)^(b−1) is beta(a, b). A prior "toss outcome" of k heads in n tosses corresponds to beta(k+1, n−k+1), so 15 heads and 5 tails gives beta(16, 6), and the uniform prior is the extrapolation back to zero tosses. Updating is exponent addition: beta(a, b) observing k heads in n tosses gives beta(a+k, b+n−k). With a ≥ 1 and b ≥ 1, (a + b − 2) acts as a generalized number of tosses controlling tightness, and (a − 1) as the number of heads controlling the mode's location. Beta is conjugate to binary outcomes and spans flat, skewed, bell-shaped and U-shaped forms.
- Prior sensitivity demonstrated, not asserted: a weak head-weighted prior ∝ p³(1−p)¹ and a strong one ∝ p¹⁵(1−p)⁵ give, after the same data of 3 heads and 1 tail, posteriors ∝ p⁶(1−p)² and p¹⁸(1−p)⁶.
- Prior washout demonstrated: starting from a head-weighted prior and then observing tail-weighted data at 4, 20, and 100 tosses, the original misjudgment is progressively mitigated and the posterior comes to be shaped by the likelihood.

**Decision rule**

- Use when the scientific question concerns the parameter rather than the compatibility of data with a null.
- Use conjugate priors where available; the posterior follows by adding observed successes and failures to the exponents, with no integration.
- Use when defensible prior information exists about this system. At small n the same data that the frequentist declares non-significant at P = 0.25 still support head bias at a Bayes factor of 16.

**Failure modes**

- Prior sensitivity is explicit and quantified above; identical data give materially different posteriors under weak and strong priors.
- Washout is data-dependent — roughly 100 contrary tosses in the worked example.
- Continuous priors forbid point-null testing.
- Credible and confidence intervals answer different questions and must not be swapped.
- The posterior is only as good as the likelihood, which both frameworks share.

**Mitigations**

- Pre-specify a sensitivity analysis across skeptical, enthusiastic, and flat priors, and show each prior as pseudo-observations where the conjugate form permits it — the weak p³(1−p)¹ prior is 3 heads in 4 tosses, the strong p¹⁵(1−p)⁵ prior is 15 in 20. A reader can then judge whether that much prior data is defensible.
- Report the sample size at which prior choice stops changing the answer — roughly 100 contrary tosses here — instead of asserting that data will overwhelm the prior.
- Pose a point null as an interval, or use a mixture prior with an atom at the null. Under a continuous prior no single value of p carries mass, so the point test does not exist.
- Label every interval as credible or confidence and state which question it answers: [0.47, 1] is a statement about p; 0.29 < p ≤ 1 is a statement about the procedure that generated it.
- Check the likelihood by posterior predictive comparison before trusting either analysis, since the frequentist and Bayesian fits stand or fall on the same data-generating model.

**What it kills in review**

- A paper interpreting a 95% confidence interval as a 95% probability that the parameter lies in the range. That reading requires a stated prior.
- A paper reporting a non-significant P value as evidence for the null, when the same data give 94% posterior probability of an effect and a Bayes factor of 16.
- A "Bayesian" analysis that reports posteriors without stating the prior, without a sensitivity check, or that claims to have tested a point null under a continuous prior.

---

## Bayesian networks

**Citation stub:** López Puga J, Krzywinski M, Altman N | Nat Methods | 2015;12(9):799-800 | doi:10.1038/nmeth.3550 | PMID 26554085

**One-line claim:** A Bayesian network is a directed acyclic graph with conditional probability tables in which Bayes' theorem propagates evidence in both directions, and observing a node can create or block dependencies that no edge represents.

**Core mechanics**

- Nodes are entities; an edge A→B means parent A influences child B; the graph must be acyclic. Root nodes carry marginal probabilities, others carry probabilities conditional on their immediate parents only. A node's table is expressed in terms of its parents alone — although A influences E, only the state of C enters E's table.
- Worked five-node network. A and B activate C; B inhibits D; C inhibits E. Roots P(A) = 80%, P(B) = 10%. For C: P(C | AB) = 90%, P(C | Ab) = 75%, P(C | aB) = 60%, P(C | ab) = 5%. For D: P(D | B) = 20%, P(D | b) = 75%. For E: P(E | C) = 15%, P(E | c) = 95%.
- Marginalizing over parent states gives priors P(C) = 63%, P(D) = 69%, P(E) = 44%.
- The joint factorizes along the graph: P(ABCDE) = P(A)P(B)P(C | AB)P(D | B)P(E | C) = 0.2%, while P(AbCDe) = 34%, because B is inhibitory and rarely active.
- Forward inference. Observing A active gives P(C | A) = 0.1 × 0.9 + 0.9 × 0.75 = 0.765, up 13 points from the 63% prior; P(E | A) = 34%, down 11 points. B and D are unaffected, since A and B share no edge and no common ancestor.
- Backward inference. P(A | C) = 0.765 × 0.8 / 0.63 = 97%, up 17 points; P(B | C) = 13%, up 3; P(E | C) = 15%, down 29. Knowing the state of an effect informs about the cause.
- Explaining away, quantified. Given C active, additionally observing A active attributes C's activation to A and lowers belief in B: P(B | AC) = P(C | AB)P(B | A)/P(C | A) = 0.9 × 0.1 / 0.765 = 12%, down from 13%. Symmetrically, if A is observed inactive, P(B | aC) = 57%, up from 13% — a more than fourfold swing driven only by the state of the other cause.
- Connection types govern conditional independence. Serial A→C→E: information runs both ways along the chain, but once C is observed, E is conditionally independent of A. Diverging C←B→D: children are coupled through the parent, and observing B makes them independent. Converging A→C←B: observing the common child C makes A and B conditionally dependent although they share no edge.
- Which observation does what: observations on A or D create no new conditional relationships; observing B means changes in D no longer affect C and E; observing C connects A–B and A–D while disconnecting the effects of A, B, and D on E; observing E connects A to B and to D. Observing E inactive updates A to 95%, B to 13%, C to 97%, D to 67.9%.
- Scope. Used for genetic analysis, data integration, signaling-pathway modeling, diagnostics, classification, and prediction. Feedback loops and time series require dynamic Bayesian networks, which permit cycles. Structure learning from data is difficult but can reveal latent structure in large databases.

**Decision rule**

- Use when many causes and effects interact and coherent multivariate updating is needed rather than pairwise tests.
- It buys bidirectional inference from a single model: forward prediction and diagnostic reasoning, plus explaining-away arithmetic.
- Use it before an experiment to identify which observation is informative. Once C is observed, further measurement of A tells you nothing about E.
- Use dynamic networks when the biology has feedback or time dependence.

**Failure modes**

- The graph must be acyclic; feedback, ubiquitous in signaling, cannot be represented statically.
- Independence is conditional on what has been observed. Two nodes with no edge and no common ancestor become dependent once their common child is observed. Treating adjacency as the definition of dependence is wrong.
- Observed intermediates block real influence; reporting "A affects E" after conditioning on C reports an effect the model sets to zero.
- Every number is conditional on the probability tables being correct, and learning them from data is difficult.
- The assumption that each node depends only on immediate parents is a modeling commitment, not a fact about the pathway.

**Mitigations**

- Move to a dynamic Bayesian network wherever the biology has feedback or time dependence; those networks permit cycles and a static acyclic graph does not.
- State the conditioning set with every dependence claim and name the connection type producing it — serial, diverging, or converging. A and B share no edge yet become dependent the moment C is observed.
- List which nodes were observed before quoting any influence. Conditioning on C sets the A-to-E effect to zero by construction, so the same network supports opposite statements depending on what was measured.
- Run a sensitivity analysis over the conditional probability tables and mark each entry as elicited or estimated. P(B | C) swings from 12% to 57% on the state of A alone, so table error propagates through every downstream number.
- Justify the immediate-parent restriction node by node, or add the missing edge. E's table names only C even though A influences E, and that is a modeling choice open to challenge.

**What it kills in review**

- A pathway paper inferring upstream activation from a downstream readout without accounting for alternative parents — explaining away moves P(B | C) from 13% to 57% depending on the state of A alone.
- A dependence or independence claim stated unconditionally, when the relation flips depending on which nodes were measured.
- A model drawn with feedback arrows and analyzed as a static network, or a node conditioned on non-parent ancestors.

---

## Supplementary — the primer and the exchange

### What is Bayesian statistics?

**Citation stub:** Eddy SR | Nat Biotechnol | 2004;22(9):1177-1178 | doi:10.1038/nbt0904-1177 | PMID 15340486

**One-line claim:** Eddy reduces "Bayesian" to three commitments — integrate over uncertain parameters instead of point-estimating them, invert P(data | model) into P(model | data) with Bayes' theorem, and read probability as degree of belief — and demonstrates on a puzzle with a verifiable answer that the point estimate gets it badly wrong.

**Core mechanics**

- The table game. Alice and Bob play to 6 points on a pool table they cannot see. Before play the Casino rolls an initial ball to a completely random position and marks it; each point is decided by rolling another ball, left of the mark for Alice, right for Bob. Call the fraction of table left of the mark p, so Alice takes a point with probability p and Bob with 1 − p. The mark is set once per game, so p is fixed for every point, and before any point was decided every value of p was equally probable. Alice leads 5–3 and bets she will win. What are fair odds?
- If p were known. Alice needs one point, so Bob wins only by taking the next three: (1 − p)³, and Alice wins with 1 − (1 − p)³. At p = 0.5 — the mark exactly mid-table, or a fair coin — Bob's chance is 1/8, Alice's is 7/8, fair odds 7:1. This is P(data | model), the familiar direction. The same "share problem," first posed in the 1300s, drew published answers of 2:1 and 3:1 for centuries; Pascal's mid-1600s correspondence with Fermat deriving the correct 7:1 is considered an origin of probability theory.
- The maximum-likelihood shortcut, and its failure. Estimate p from the data as the frequency at which Alice has won, 5/8. Then Bob wins with (3/8)³ = 27/512 and Alice with 485/512, fair odds about 18:1. Eddy's verdict on it: "way off."
- What is actually wanted. E(Bob wins) = ∫₀¹ (1 − p)³ P(p | A = 5, B = 3) dp — the weighted average of (1 − p)³ over all possible values of p, not its value at one estimate of p. Refusing point estimates of uncertain parameters and integrating over them instead is the first distinctive feature of a Bayesian approach.
- Inversion. P(p | A = 5, B = 3) is not P(A = 5, B = 3 | p); this is an inverse probability problem. The solution is Bayes' theorem, which Eddy calls a trivial algebraic truism for two random variables: P(X | Y) = P(Y | X)P(X) / P(Y) = P(Y | X)P(X) / Σ_X′ P(Y | X′)P(X′). Here P(p | A = 5, B = 3) = P(A = 5, B = 3 | p)P(p) / ∫₀¹ P(A = 5, B = 3 | p)P(p) dp — posterior proportional to likelihood times prior, normalized by an integration from p = 0 to p = 1 because p is continuous. Inverse probability via Bayes' theorem is the second distinctive feature.
- The two terms and the closed form. The likelihood is the one we know how to compute, a binomial: P(A = 5, B = 3 | p) = (8!/5!3!)p⁵(1 − p)³. The prior P(p) is the problematic term, a probability of p before any data have been observed. The table game is contrived so that P(p) is well defined — p is drawn from a uniform distribution, so P(p) is a constant and cancels out of the equation, leaving E(Bob wins) = ∫₀¹ p⁵(1 − p)⁶ dp / ∫₀¹ p⁵(1 − p)³ dp. Both are beta integrals, ∫₀¹ p^(m−1)(1 − p)^(n−1) dp = Γ(m)Γ(n)/Γ(m + n), with Γ(n + 1) = n! for integer n. Plugging in: (5!6!/12!)/(5!3!/9!) = 1/11 for Bob, 10/11 for Alice. Fair odds are 10:1 — against 18:1 from maximum likelihood and 7:1 from assuming the mark sits mid-table.
- The answer is checkable. Every term has a frequentist interpretation, because the physical process of rolling a trial ball to choose p can be repeated. Write a program to simulate the table game many times and count how often Alice versus Bob wins after the score reaches 5–3 in Alice's favor: 10:1. Eddy adapted the game from the key example in Bayes' posthumous 1763 paper, whose table-and-balls analogy supplies a physical mechanism for drawing a probability from a uniform prior, integrals with analytic solutions, and a verifiable inverse probability problem in one stroke.
- Degree of belief. Everyone accepts P(data | model) as a frequency in the limit of infinite trials. But a one-time, nonrepeatable event that is either true or false has no frequency interpretation, so probability there means confidence or degree of belief. That is the third distinctive feature, and Eddy records that it "remains controversial amongst good statisticians."
- Where it pays in biology. In phylogenetic analysis the probability of an evolutionary tree given observed DNA sequences is conditional on a multiple alignment, an evolutionary model, and branch lengths on the tree — all substantially uncertain, and all point-estimated by traditional methods. Bayesian methods integrate over those uncertainties instead. The resulting robustness in the face of partial information and poorly determined parameters is what lets one use more complicated, more realistic probability models, which is the argument for their use on large, noisy post-genomic data sets.

**Why it earns a place here**

- The Nature Methods columns build from coins and markers to networks and establish the arithmetic. Eddy supplies the intuition a biologist can carry away in one sitting: the point estimate gives 18:1, the integral gives 10:1, and simulation says 10:1. The cost of point-estimating a nuisance parameter is demonstrated against ground truth rather than asserted.
- It gives a usable test of the word "Bayesian" in a title — integrate over uncertain parameters, invert with Bayes' theorem, treat probability as degree of belief. A paper that does none of these has borrowed the label.
- It states the computational-biology payoff the Nature Methods columns do not reach: integrating over alignment, evolutionary model, and branch lengths buys robustness, and robustness is what permits a more realistic model in the first place.

**Failure modes**

- Computational. Bayesian calculations almost invariably require integrations over uncertain parameters, and these often have no analytical solution, requiring computationally intensive numerical integration such as Markov-chain Monte Carlo. Until computers, Bayesian approaches often were not feasible. The table game's analytic tractability is the exception, engineered into the puzzle.
- Priors are often themselves unknown, and analyses fall back on so-called uninformative (often uniform) priors. Introducing subjective assumptions into an inference is unpalatable to some statisticians.
- Treating parameters or hypotheses as random variables is not universally accepted. Probability as degree of belief has no frequency interpretation for a one-time event, and the objection is unresolved.

**Mitigations**

- Say which integrals were solved analytically and which numerically, and name the sampler; do not present a worked closed-form example as representative of what a real model costs.
- Put the prior on the page. Eddy's counterargument is that non-Bayesian methods make comparable assumptions implicitly, and it is probably better to have one's assumptions out in the open — which only holds if the prior is actually stated, and if a physical or design-based justification for it exists, as it does here.
- Where the process can be repeated, verify by simulation. A 10:1 answer confirmed by counting outcomes does not depend on winning the argument about what a probability means.

### The correspondence: when Bayesian statistics are better

**Citation stub:** Herzog S, Ostwald D | Nature | 2013;494(7435):35 | doi:10.1038/494035b | PMID 23389534

**One-line claim:** Herzog and Ostwald answer a call for better classical statistics by showing the classical interval cannot support the inference biologists actually draw from it; Vaux concedes the definition and denies it matters at the sample sizes cell biologists work with.

**The exchange**

- The setup. David Vaux argued (Nature 492, 180–181; 2012) that experimental biologists should be better versed in classical statistics. Herzog and Ostwald, of the Max Planck Institute for Human Development in Berlin, suggest they might also join the shift to Bayesian statistics that is already under way in many other areas of science.
- The specific charge. Vaux defined the 95% confidence interval as "with 95% confidence, the population mean will lie in this interval," adding that it is commonly used "to infer where the population mean lies, and to compare two populations." Herzog and Ostwald: a 95% CI merely tells us that if we were to sample from the population many times and calculate a 95% CI for each sample, 95% of the calculated CIs would, on average, contain the true population mean.
- Why the correction is not pedantry. Classical statistics concern conditional probabilities of data based on assumed true parameter values — the plausibility of the observed or more extreme data, given our assumptions — so the 95% CI does not allow a probabilistic inference about where the population mean lies. Bayesian statistics give conditional probabilities of parameter values given the data, and therefore do allow such inferences (they cite Kruschke, J. Exp. Psychol. Gen., 2012). They add that researchers routinely confuse P values with Bayesian posterior probabilities (Gigerenzer, J. Socio-Econ. 33, 587–606; 2004), and name the reason it matters: the posterior is what scientists are ultimately interested in.
- What Vaux concedes. His reply is printed on the same page under the heading "David Vaux replies" and has no separate PubMed record — cite it to Nature 494(7435):35. He agrees that it is often preferable to use Bayesian rather than classical statistics, and that he did not give the full and precise definition of 95% confidence intervals in his Comment.
- What he does not concede. He holds that the distinction is unimportant for experiments in which N is 3 or less, where N is the number of independent samples. He quotes Rutherford — "If your experiment needs statistics, you ought to have done a better experiment" — and advises that where N is small, cell and molecular biologists would do well to plot all data points rather than showing any statistics, classical or Bayesian.
- The practical point. Nobody in the exchange defends the interpretation most papers put on a confidence interval; the argument is about the regime in which the correction bites. Two rules follow. If N is small enough that every data point fits in the figure, plot every data point — no framework rescues three replicates. If the claim genuinely requires a probability attached to a parameter, only the Bayesian calculation produces one, and producing it means stating and defending a prior.
