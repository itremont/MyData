# State models and neural networks

Five columns, two arcs. The 2019–2020 Markov trio moves from observable state transitions, to latent states behind those observations, to estimating the parameters by expectation–maximization; the 2023 Derry pair moves from fully connected networks to convolutions. Read them as one spectrum: models whose parameters denote something real (transition and emission probabilities, testable against ground truth) against models whose parameters denote nothing and whose predictions are the only quantity with physical meaning.

---

## Markov models — Markov chains

**Citation stub:** Grewal JK, Krzywinski M, Altman N | Nat Methods | 2019;16(8):663-664 | doi:10.1038/s41592-019-0476-x | PMID 31363204

**One-line claim:** A discrete-time, time-homogeneous Markov chain represents a changing system as probabilistic transitions between observed states, and the transition matrix alone fixes long-run occupancy and expected time to absorption.

**Core mechanics**

- Markov property: transition probabilities depend only on the current state, so the future is independent of the past once the present is known. The chain is a sequence (X0, X1, X2, …) where Xi is the vector of state probabilities at step i. Discrete-time means equal time steps; time-homogeneous means fixed transition probabilities.
- Transition matrix T has element Tij = chance of moving from state i to state j; because the entries are probabilities, each row sums to 1. Two-state cell model with growth (G) and mitosis (M): pGM = 0.2, pGG = 1 − 0.2 = 0.8, pMG = 1, pMM = 0, so T = [[0.8, 0.2], [1, 0]]. pGG > 0 lets the cell stay in G for multiple steps; pMG = 1 forces mitosis to take a single step.
- Propagation is matrix multiplication. Starting in G, X0 = [pG = 1, pM = 0]; X1 = X0T = [0.8, 0.2]; X2 = X1T = X0T² = [0.84, 0.16]. After n transitions the system is X0Tn, and (Tn)ij is the probability of starting in i and ending in j after n transitions.
- Long-run behaviour is Tn as n → ∞. The two-state chain converges fast: T² = [[0.84, 0.16], [0.80, 0.20]] and T⁴ = [[0.83, 0.17], [0.83, 0.17]] already approximates the limit to two decimals. Row i gives the probabilities of each state after infinitely many steps having started in i; together they are the limiting distribution [0.83, 0.17] — a 17% chance of finding the cell in M. Both rows of T⁴ are identical, so the answer does not depend on the initial state.
- For irreducible and aperiodic chains the limiting distribution and the stationary distribution are unique and equal. Irreducible: every state is reachable from every other in zero or more transitions. Aperiodic: the chain does not return to a state in a fixed number of steps. Once the stationary distribution is reached, further transitions do not alter it.
- Three-state model adds temporary arrest (A), entered from M with pMA = 0.2 and left with pAG = 0.1: T = [[0.8, 0.2, 0], [0.8, 0, 0.2], [0.1, 0, 0.9]]. Also irreducible and aperiodic, but slower to converge — T50 rows equal [0.625, 0.125, 0.25], so the long-run chance of catching the cell in M is 12.5%.
- Making arrest permanent (a drug inhibiting mitosis) sets pAG = pAM = 0 and gives T = [[0.8, 0.2, 0], [0.8, 0, 0.2], [0, 0, 1]]. A is now an absorbing state and the chain is absorbing, reducible, and aperiodic. T63 = [[0.09, 0.02, 0.89], [0.08, 0.02, 0.91], [0, 0, 1]] — after 63 transitions pG < 0.1 and pM < 0.1 regardless of initial state — and after 153 transitions the system has converged to [0, 0, 1] to two decimals.
- Absorption times come from the fundamental matrix Fn = (I − Q)⁻¹, where Q is the sub-matrix of T holding transition probabilities among nonabsorbing states and I is the identity. Here Fn = [[25, 5], [20, 5]]; summing each row gives expected steps before absorption: 30 starting from G (25 in G, 5 in M) and 25 starting from M (20 in G, 5 in M).
- The 5-step gap has a closed-form explanation. The cell initially spends an average of five steps in G, and once it reaches M it is statistically identical to a chain that started in M, because future states are independent of past states. Five is the absorption time of a biased coin with pH = 0.2: the geometric mean 1/pH = 5, equivalently the scalar Q = pT = 0.8 with Fn = (1 − Q)⁻¹ = 5 — which motivates the matrix form of Q.
- Simulation confirms the algebra. 2,500 absorbing chains started in G with pMA = 0.2 give a mean time to arrest of 30.9 against the expected 30; 2,500 chains started in M give 25.7 ≈ 30.9 − 5, and after the first step their state distribution is identical to that of the G-started chains. Raising the arrest probability to pMA = 0.4 shrinks the fundamental matrix and cuts the mean absorption times to 15 from G and 10 from M (simulated 14.9 and 10.2); the 5-step gap survives, because the expected time in G is fixed at 1/pGM = 5.
- Pathologies and extensions. Periodic chain: pGM = pMG = 1 makes the cell flip deterministically — a stationary distribution [0.5, 0.5] exists but Tn does not converge, so the chain stays there only if it starts there. Reducible chain: pGG = pMM = 1 gives two stationary distributions, [1, 0] and [0, 1], one per initial state. Short-term dependency is handled by higher-order chains — a second-order chain remembers the last two states, as when the third base of a codon is predicted from the first two.

**Decision rule**

- Use a first-order chain when states are directly observable and the next state depends only on the current one. If recent history carries signal, go to a second- or higher-order chain rather than pretending the dependence is absent.
- Quote a limiting distribution only after confirming the chain is irreducible and aperiodic. Otherwise report the answer conditional on the initial state and name the absorbing states.
- Answer "how long until event X" with the fundamental matrix Fn = (I − Q)⁻¹, and use simulation as a check on it, not as the estimate.

**Failure modes**

- A periodic chain has a stationary distribution but no limiting distribution. With pGM = pMG = 1 the chain flips every step and Tn never converges, so [0.5, 0.5] describes only a system that began there.
- A reducible chain has initial-state-dependent limits. With pGG = pMM = 1 there are two stationary distributions, [1, 0] and [0, 1].
- Convergence rate depends entirely on T. The two-state chain is settled by n = 4; the three-state absorbing chain needs 63 transitions to push pG and pM below 0.1 and 153 to reach [0, 0, 1] to two decimals. A Tn evaluated at an arbitrary n is a snapshot, not a limit.
- The Markov property discards history by construction: once the chain enters M it is indistinguishable from one that started in M. A system whose future genuinely depends on its trajectory is misrepresented by a first-order chain.

**Mitigations**

- Test aperiodicity before quoting any limit; for a periodic chain report the stationary distribution and state explicitly that it is reached only from that starting condition.
- Check that all states communicate. If they do not, report the limiting distribution per initial state and identify the absorbing states, as the column does when arrest becomes permanent.
- Increase n until Tn is stable to the number of decimal places you intend to report, and state the n used — the column reports T⁴, T50, T63, and T153 for exactly this reason.
- Fit a second-order (or higher) chain when recent past states carry information; the codon third-base example is the template.

**What it kills in review**

- A steady-state occupancy reported for a chain that contains an absorbing state. The true limit is [0, 0, 1]; every intermediate value is a time point, and the manuscript must say which one.
- A stationary distribution quoted for a periodic chain as though the system converges to it.
- A mean time-to-event taken from simulation with no analytic check. Fn gives 30 steps from G against a simulated 30.9, and that comparison is the audit a reviewer should demand.

---

## Markov models — hidden Markov models

**Citation stub:** Grewal JK, Krzywinski M, Altman N | Nat Methods | 2019;16(9):795-796 | doi:10.1038/s41592-019-0532-6 | PMID 31471599

**One-line claim:** When the states driving observed behaviour cannot be seen, an HMM couples a Markov chain over hidden states to an emission matrix, and forward probabilities recover both the marginal probability of an observation and the most likely hidden path behind a sequence.

**Core mechanics**

- Architecture: transitions occur between hidden states according to transition matrix T, and those hidden states emit observed values according to emission matrix E. Hidden states plus observed values compose the HMM.
- Unstable coin: 20% chance of silently switching between a fair (F, 50% tails) and biased (B, 90% tails) state after every toss. T = [[0.8, 0.2], [0.2, 0.8]] over (F, B); E = [F: H 0.5, T 0.5; B: H 0.1, T 0.9]. On average the coin is fair as often as it is biased, so the state must be deduced from the frequency of tails.
- Why the observed-state chain fails. Under the original three-state cell chain, GGGMGGMGGG is unremarkable — 8 Gs and 2 Ms is the most likely proportion among all 1,536 possible sequences of length 10. But AAAAAMMGAA is impossible: the model cannot produce MM, AM, or GA, and the chance of two or more runs of As is 3%. A hidden mode that permits previously impossible sequences and predisposes to arrest is the justified hypothesis.
- Cell-growth HMM. Regular hidden states RG, RM, RA emit G, M, A respectively with probability 1. Sedentary hidden state SA emits A with probability 1; SGM emits G or M with probability 0.5 each. G, M, and A are now observed values, not states.
- Hidden transition matrix T over (RG, RM, RA, SA, SGM): RG [0.8, 0.2, 0, 0, 0]; RM [0.8, 0, 0.2, 0, 0]; RA [0.1, 0, 0.4, 0.5, 0]; SA [0, 0, 0.1, 0.8, 0.1]; SGM [0, 0, 0.4, 0.5, 0.1]. Transitions among R states copy the original chain. Other entries are set so a sedentary cell spends on average 90% of its time in A and the rest equally between G and M; the column reports that setting the SGM-to-SA transition probability to 40% raises the chance of a length-10 observation with two or more runs of As to 28% — reproduced as printed, since the column's own Figure 1b matrix puts SGM→SA at 0.5 and SGM→RA at 0.4.
- The hidden chain is irreducible and aperiodic, so it has a unique limiting distribution independent of initial state: π = [p(RG), p(RM), p(RA), p(SA), p(SGM)] = [0.32, 0.06, 0.13, 0.44, 0.05]. The cell is sedentary π(SA) + π(SGM) = 49% of the time.
- Marginal observed probabilities treat observations as joint probabilities of hidden states and the values they emit: p(G) = Σi p(xi, G), with p(xi, G) = p(G | xi)p(xi) = E(xi, G)π(xi) by Bayes. For example p(RG, G) = 1 × 0.32 = 0.32. The full vector is the row product πE = [p(G), p(M), p(A)] = [0.35, 0.09, 0.56].
- Forward probability αt(xt, y1:t) is the joint probability of being in hidden state xt at time t with observed history y1:t. At the first step it uses π: α1(x1, y1) = p(y1 | x1)π(x1). For y1 = M, only RM and SGM emit M, giving p(x1 = RM, y1 = M) = E(RM, M)π(RM) = 0.06 and p(x1 = SGM, y1 = M) = E(SGM, M)π(SGM) = 0.025.
- The second step cannot use π, because p(x2) ≠ π(x2) — x2 sits inside a Markovian chain and is conditionally dependent on all possible x1, so p(x2 = RA) = T(RM, RA)α1(RM, M) + T(SGM, RA)α1(SGM, M). Explicitly, for y1y2 = MA: the RM route gives p(A | RA)T(RM, RA)p(M | RM)π(RM) = 1 × 0.2 × 1 × 0.06 = 0.012, the SGM route gives p(A | RA)T(SGM, RA)p(M | SGM)π(SGM) = 1 × 0.4 × 0.5 × 0.05 = 0.01, so p(x2 = RA, y1y2 = MA) = 0.022. Likewise p(x2 = SA, y1y2 = MA) = 0.012.
- Most likely hidden path (Viterbi path) is the path with the largest probability product. For MAG, RM RA RG wins at 2.9 × 10⁻⁶ against 1.9 × 10⁻⁷ for SGM SA SGM — both values reproduced as printed in the column, which does not match its own π, T and E for these paths (they give 1.2 × 10⁻³ and 6.3 × 10⁻⁴). Observing three more steps to give MAGMAA moves the answer to RM RA RG RM RA SA: at t = 5 the cell is still regular, α5(RA) = 1.0 × 10⁻⁴ > α5(SA) = 1.5 × 10⁻⁵; at t = 6 it switches, α6(SA) = 6.3 × 10⁻⁵ > α6(RA) = 4.3 × 10⁻⁵. Some paths are forced by structure: SGM SGM SGM is the only hidden path for MMG and SGM SGM SA the only one for MGA, since RM RM and RM SGM are impossible. Zeros in T and E limit the number of terms and the paths to consider.
- Extensions. The backward algorithm complementarily computes hidden-state probabilities retroactively from subsequent observations. Hidden states need not have meaning — they can absorb measurement error, compress multi-modal observations, or stand for unobservable events, as SGM does for two possible observed values in the sedentary mode. A factorial HMM built from two independent hidden chains, (R, S) and (Ah, Mh, Gh), describes the cell by one state from each chain, decomposes the system into features, and stores the same information with fewer states.

**Decision rule**

- Escalate from a Markov chain to an HMM when observed sequences are impossible or grossly improbable under the observed-state model — here MM, AM, and GA appear, and runs of As become common.
- Add hidden states only to explain observations you cannot otherwise explain. The column refuses to split SGM into SG and SM because more states than are needed to explain the observed behaviour is over-parameterization; states can be added later.
- Match the tool to the question: use π for long-run occupancy (49% sedentary), πE for the probability of a single future observation, and the maximum-product path for "which hidden sequence produced this observation".

**Failure modes**

- Over-parameterization. More hidden states than are absolutely necessary to explain the observations makes the model harder to interpret and harder to justify.
- Numerical underflow. Forward probabilities are already at 4.3 × 10⁻⁵ by t = 6 in a six-step sequence; cumulative products in longer sequences become exceedingly small and hit machine precision.
- Misuse of the limiting distribution past the first step. p(x2) ≠ π(x2), because x2 is conditionally dependent on all possible x1.
- Forward-only inference. α uses observed history alone, so a hidden-state estimate at time t ignores everything observed after t.
- Architecture is the hard part. Building the HMM is generally the most challenging modeling step, and every calculation here assumes initial guesses for T and E.

**Mitigations**

- Justify each hidden state by a specific observation the previous architecture could not produce, and grow the model only when a new observation forces it.
- Rescale probabilities for each state at each time step to keep them inside machine precision.
- Propagate p(xt) forward through T and the previous step's α values rather than substituting π at every step.
- Run the backward algorithm, which computes hidden-state probabilities retroactively given subsequent observations, and combine with α.
- Train T and E on observed sequences rather than reporting the initial guesses, and evaluate the fitted model by how well it predicts new observed sequences.

**What it kills in review**

- A most-likely hidden state sequence reported without saying it was obtained by maximizing the joint probability over whole paths — or, worse, assembled by taking each step's most likely state independently.
- A stationary distribution used as the hidden-state prior at every time point instead of only at t = 1.
- Hidden states presented as biological entities on no evidence. The column is explicit that hidden states can equally be bookkeeping for measurement error, compressed multi-modal data, or unobservable events.

---

## Markov models — training and evaluation of hidden Markov models

**Citation stub:** Grewal JK, Krzywinski M, Altman N | Nat Methods | 2020;17(2):121-122 | doi:10.1038/s41592-019-0702-6 | PMID 32020103

**One-line claim:** Baum–Welch estimates an HMM's initial, transition, and emission probabilities by iterating forward and backward probabilities to a local likelihood maximum, and even a two-state coin needs 156,000 observations to reach 1% relative parameter error.

**Core mechanics**

- Parameters λ comprise the initial probabilities π, the transition matrix T, and the emission matrix E. HMM training has no closed-form solution, so it uses the iterative expectation–maximization forward–backward or Baum–Welch (BW) algorithm to find the estimate λ̂ that best explains training observations X and maximizes P(X | λ̂). BW starts from an initial λ and a set of training sequences, then updates Ê and T̂ from forward (α) and backward (β) probabilities each iteration, repeating until the changes fall below a threshold or a fixed number of iterations is reached.
- Worked example. Ground truth for the unstable coin: E = [F: H 0.5, T 0.5; B: H 0.1, T 0.9] and T = [F: F 0.8, B 0.2; B: F 0.2, B 0.8]. Initial estimates encode a suspicion of tail bias and equal time in each state: Ê0 = [F: 0.5, 0.5; B: 0.3, 0.7] and T̂0 = [F: 0.6, 0.4; B: 0.4, 0.6]. Training sequence HHTTT, with the stationary distribution π = [0.5, 0.5] used for the starting state.
- Forward pass. α1F = πF Ê0FH = 0.5 × 0.5 = 0.25 and α1B = πB Ê0BH = 0.5 × 0.3 = 0.15. At t = 2 there are four hidden paths, two ending at F and two at B: α2F = (α1F T̂0FF + α1B T̂0BF) Ê0FH = 0.105 and α2B = (α1B T̂0BB + α1F T̂0FB) Ê0BH = 0.057. Repeating to the end of the sequence gives α5F = 0.014 and α5B = 0.021.
- Backward pass. βt(xi, yt+1:T) is the probability of being in xi at t and seeing the future observations yt+1…yT; yt is excluded. Initialize β5F = β5B = 1, the probability of emitting nothing after the last step. Then β4F = TFF EFT β5F + TFB EBT β5B = 0.580 and β4B = TBB EBT β5B + TBF EFT β5F = 0.620. Stepping back past the first observation replaces the transition probability with the initial probabilities: β0F = πF EFH β1F = 0.023 and β0B = πB EBH β1B = 0.012.
- Likelihood identity and its use. β0F + β0B = β0 = 0.035 is the probability of observing HHTTT irrespective of initial hidden state, and P(X = HHTTT | λ̂) = α5 = β0 = 0.035. At any time point αtFβtF + αtBβtB = β0, because α and β together explain the likelihood of the hidden state at t given all observations before and after — α2Fβ2F is the probability of observing HH with the system in F at t = 2 and then observing TTT.
- Emission update: Ê(xi, yj) is revised to the fraction of times the system emitted yj while in xi. For ÊBH, H was observed at t = 1 and t = 2, and the probability of being in B at those steps is α1Bβ1B + α2Bβ2B = 0.012 + 0.013 = 0.025, against Σt αtBβtB = 0.088 for B at any time point, giving ÊBH = 0.025/0.088 = 0.289. Analogously α1Fβ1F + α2Fβ2F = 0.023 + 0.022 = 0.045 and Σt αtFβtF = 0.087 give ÊFH = 0.045/0.087 = 0.512. Parameters known by definition — a fair state has EFH = EFT = 0.5 — can be fixed and held during training.
- Transition update needs the probability of transitioning from xi to xj at time t: ξt(xi, xj) = αt(xi) T̂(xi, xj) Ê(xj, yt+1) βt+1(xj), combining the probability of being in xi at t having emitted y1:t, the transition to xj, the emission of yt+1 from xj, and the probability of evolving from xj through yt+2:T. For example ξ1FF = α1F T̂FF ÊFH β2F = 0.016. Summing over t: Σt ξtFF = 0.041 and Σt ξtFB = 0.032 give T̂FF = 0.041/(0.041 + 0.032) = 0.563; Σt ξtBF = 0.023 and Σt ξtBB = 0.044 give T̂BF = 0.023/(0.023 + 0.044) = 0.349. All these probabilities are conditional on the training sequence; the usual 1/P(X | λ̂) factor cancels in the ratios.
- Training protocol at scale. BW was run on an ensemble S of n = 1–190 training sequences, each L = 1,000 flips generated from the ground-truth HMM, starting from the initial estimates above. At every iteration λ̂i was computed for each sequence and the λ̂i with the largest ensemble P(S | λ̂i) was chosen; training continued to 1,000 iterations or until P(S | λ̂i) began to decrease. Accuracy was scored by maximum relative error, maxRE = maxij |Êij − Eij| / Eij, against ground truth.
- Data requirement. maxRE < 0.1 for both Ê and T̂ was reached at n = 20 (20,000 training flips); maxRE < 0.01 for both required n = 156 (156,000 flips). Considerable fluctuation in maxRE remains even at large n. For calibration, estimating whether a single coin is fair to within e = 1% at 95% confidence (z = 1.96) needs z²/4e² = 9,603 flips on average — and an HMM has hidden structure on top of that.
- Converged estimates at 156,000 flips: Ê156 = [F: H 0.50269, T 0.49731; B: H 0.09916, T 0.90084] and T̂156 = [F: F 0.79905, B 0.20095; B: F 0.19995, B 0.80005], against the ground truth 0.5/0.5, 0.1/0.9, 0.8/0.2, and 0.2/0.8.
- Evaluation. A trained HMM predicts the most likely hidden state sequence explaining observed behaviour, and the likelihood of any new observed sequence identifies anomalies: a very low likelihood indicates a branch of events not incorporated in the model, possibly rare, or an error in data gathering.

**Decision rule**

- Use BW when hidden-state labels are unavailable; training proceeds regardless of whether information about the hidden states is known.
- Stop on a criterion, not on convenience: when the change in model likelihood falls below a threshold, or at a preset maximum number of iterations.
- Fix parameters that are true by definition (EFH = EFT = 0.5 for a fair state) rather than estimating them and spending data on a known quantity.
- Size the training set to the accuracy you intend to claim: 20,000 flips bought 10% relative error here, 156,000 bought 1%.

**Failure modes**

- Local optima. Even with a large training set, expectation–maximization can become stuck in locally optimal solutions.
- Zero-initialized parameters. If any Ê or T̂ element is set to 0, the corresponding transition or emission will never be observed. Sometimes that is correct — systems whose transitions are restricted by temporal order — but a zero or near-zero value arising from the model's inability to capture rare behaviour is systematic error.
- Underflow. Forward and backward probabilities become exceedingly small for long sequences and hit machine precision.
- Residual estimation noise. maxRE fluctuates considerably even at large n, so a single training run at any given n can miss.

**Mitigations**

- Run multiple training instances or ensemble methods, and select among solutions by the likelihood of validation sequences computed from P(X | λ̂).
- Use pseudocounts — prior knowledge used to artificially augment emission and transition counts during training — to prevent parameters from becoming too small; reserve exact zeros for transitions the system's structure genuinely forbids.
- Rescale α and β per state per time step; the 1/P(X | λ̂) normalizing factor cancels in the update ratios, so rescaling costs nothing.
- Report maxRE (or equivalent) against a stated target and use the ensemble maximum-likelihood selection rule rather than reporting a single fit.

**What it kills in review**

- HMM parameters reported from one BW run with no convergence criterion and no evidence against a local optimum.
- Structural zeros in T or E that were introduced by initialization rather than by the biology. That parameter was asserted, not estimated, and the model can never recover from it.
- Trained-parameter accuracy claimed from a training set orders of magnitude smaller than the 156,000 observations a two-state coin needed for 1% relative error.

---

## Neural networks primer

**Citation stub:** Derry A, Krzywinski M, Altman N | Nat Methods | 2023;20(2):165-167 | doi:10.1038/s41592-022-01747-1 | PMID 36627451

**One-line claim:** An artificial neural network composes linear combinations with nonlinear activations, so adding hidden neurons buys arbitrarily complex decision boundaries at the cost of interpretability and of overfitting.

**Core mechanics**

- Test problem. Two genes A and B interact epistatically: overexpression of one produces a phenotype, but when both are over- or underexpressed the phenotype is masked. Training set of n = 200 fold-change expression pairs from a bivariate standard normal, labelled 0 (masked) or 1 (expressed). The data are not linearly separable, a single logistic regression cannot converge to a good solution, and adding quadratic terms does not help — no single curve separates the classes.
- Logistic regression is a special case of a single-neuron ANN with the logistic sigmoid activation: σ(β1x1 + β2x2 + β0) = ŷ. Classification accuracy on the training data is 0.570. Each neuron is a linear transformation of its inputs followed by a nonlinear activation function, acting as a simple pattern recognizer that transmits a larger output when it detects a particular pattern in its input.
- Two hidden neurons produce hidden outputs a1 = σ(β11x1 + β21x2 + β01) and a2 = σ(β12x1 + β22x2 + β02), corresponding to two independent linear regressions, which are then combined linearly and mapped onto a sigmoid by the output neuron: ŷ = σ(w1a1 + w2a2 + w0). Trainable parameters split into weights (β1, β12, w1) and biases (β0, β02, w0). The estimate now relates nonlinearly to the original features through the intermediate variables and the σ transformations, and accuracy rises from 0.570 to 0.735.
- Two hidden neurons are still not enough: the boundary is no longer linear but still partitions the space into two regions and cannot separate the large cluster of points near the origin with low fold change in both genes. One more neuron supplies the necessary complexity — a three-hidden-neuron ANN classifies the data with accuracy 1.000.
- Activation functions. Logistic σ has the benefit that its output reads as a probability estimate. tanh has zero-centred output. ReLU = max(0, input) has a constant derivative, which reduces computing time, but can create dead neurons that get stuck in negative input, always outputting 0 and never recovering because the slope there is zero. The derivative of the activation matters because it is a key input to gradient descent.
- Depth and width. Stacking hidden neurons in multiple hidden layers captures hierarchical relationships: earlier layers detect low-level patterns and later layers process their output for higher-level ones. Many layers is deep, many neurons per layer is wide, and a network that is both can have excellent representational power.
- Hidden neurons have no intrinsic meaning. Their activation correlates with the relative expression of each gene — average activation of the second hidden neuron is inversely related to gene B, at 0.84 and 0.86 where expression is high and 0.98 and 0.99 where it is low — but retraining the model produces a different activation pattern with equally accurate phenotype predictions.
- Interpretability is the trade. ANNs are black boxes for the processes and mechanisms producing the outcome: you cannot understand the prediction by inspecting learned parameters, and because the model assumes nothing about the true data distribution, statistical inference on those parameters is not available. Contrast probabilistic graphical models such as HMMs, whose hidden states and transitions correspond to specific probabilistic quantities in a well-defined state space that represents the data-generating process.
- Modularity is a blessing and a curse. A large number of neurons, and therefore parameters to optimize, makes the network susceptible to overfitting. The overfitting is visible even in this three-hidden-neuron model: the decision boundary in the upper right quadrant is incorrectly curved because training points are absent there. Perfect training accuracy does not carry over to independent test data. Generally, the larger the training set, the more parameters can be carried without overfitting.
- Control of complexity. Cross-validation and regularization set the optimal number of layers and neurons per layer and thereby the bias–variance tradeoff. Dropout randomly sets each neuron's activation to zero with some probability (for example 50%) during training. Early stopping cuts training short on the value of a tracked metric — accuracy or area under the receiver operating characteristic curve — computed on a held-out validation set.
- Training rests on gradient descent; the column defers the training algorithm itself to a following column and develops only the fact that the activation's slope feeds it. Beyond fully connected networks, recurrent networks, convolutional networks, and transformers each suit particular applications or data types and can be combined, but all neural networks share the same building blocks: weight matrices, nonlinear activation functions, and gradient-descent training.

**Decision rule**

- Reach for an ANN when the prediction, not the parameter, is the object — the column's examples are computer vision, sequence modeling, and associating omics data with disease outcomes.
- Add hidden neurons until the decision boundary can express the structure of the data: one neuron gives 0.570 here, two hidden neurons 0.735, three hidden neurons 1.000.
- If parameters must carry meaning or support inference, use a probabilistic model such as an HMM instead; ANN parameters support neither.
- Choose the activation for the property you need: σ when the output should read as a probability, tanh for zero-centred output, ReLU when training cost dominates.

**Failure modes**

- Perfect training accuracy is not performance. The three-hidden-neuron boundary curves incorrectly where the training set has no points, which is the signature of overfitting.
- Learned parameters and hidden activations are unstable across training runs, so any narrative built on them is a narrative about one fit.
- ReLU dead neurons stick in negative input, output 0 forever, and never recover because the slope there is zero.
- Parameter count outrunning training-set size makes the model susceptible to overfitting.
- No statistical inference is available on the learned parameters, because the model assumes nothing about the true data distribution.

**Mitigations**

- Report cross-validated or held-out accuracy, and use early stopping on a validation metric such as accuracy or AUROC.
- If hidden-unit activations are shown, show an independent training round alongside them — the column plots exactly that second round to demonstrate the instability.
- Check for units that never activate and switch activation function where the constant-derivative advantage of ReLU is not worth the risk.
- Regularize — dropout at, for example, 50%, plus explicit regularization to select layer and neuron counts — and enlarge the training set, since more data supports more parameters.
- Frame the ANN result as prediction only, and state which quantities in the manuscript are predictive rather than inferential.

**What it kills in review**

- Training-set accuracy reported as model performance. The 1.000 in this column is the overfitting exhibit, not the result.
- Hidden-layer weights or activations interpreted as biological mechanism, when retraining changes them and leaves the predictions equally accurate.
- P-values or confidence intervals attached to ANN parameters.

---

## Convolutional neural networks

**Citation stub:** Derry A, Krzywinski M, Altman N | Nat Methods | 2023;20(9):1269-1270 | doi:10.1038/s41592-023-01973-1 | PMID 37580560

**One-line claim:** Replacing a fully connected hidden layer with convolutional filters whose weights are shared across positions cuts a sequence classifier from 51,521 parameters to 208 and raises AUROC from 0.849 to 0.929.

**Core mechanics**

- Task and encoding. Predict whether a protein localizes to the nucleus from its sequence. Each position takes one of 20 values, so it is one-hot encoded as a length-20 column vector with a single nonzero element. A sequence of N = 16 residues needs 16 such vectors, 20 × 16 = 320 elements, generically called features.
- Fully connected cost. Connecting each hidden neuron to every input feature requires 20N + 1 = 321 learnable weights Wij per neuron, including the bias b. With H hidden neurons and a single binary output neuron (H + 1 parameters), the model has 322H + 1 parameters, and the output is σ(Σj=0..15 Σi=0..19 Wij xij + b).
- The numbers. At H = 160, half the feature count and an arbitrary but reasonable choice, the FCN has 321 × 160 + 161 parameters — printed as 51,512 in the running text and as 51,521 in the figure and in the head-to-head comparison, which is what the arithmetic gives. For a more typical protein of N = 300 there are 6,000 features and at least 960,321 parameters (6,001 × 160 + 161), likely more, since additional and larger hidden layers would be needed to capture complex hierarchical patterns. Such a model is both highly susceptible to overfitting unless the sample size is very large and computationally expensive to train.
- The structural flaw. An FCN is insensitive to input order — shuffling the sequence has no impact — while localization is driven by short, ordered patterns. FCNs suit tabular data whose rows and columns have no inherent order, such as gene expression; they are less suitable when spatial order (sequences, images) or temporal order (electrocardiograms) is critical to interpretation.
- Convolution. The hidden layer is replaced by a layer with relatively few neurons that each process residues only within a small window. These neurons are called filters or kernels, because they are equivalent to convolution filters in image processing such as smoothing. In the example the layer has 3 filters, each processing a window of F = 3 residues centred on a sequence position, stepping with stride S = 1, with the input padded at the edges to accommodate the window. Each filter has 20F + 1 = 61 parameters (weights Wik and bias b) shared among all positions and updated as the window steps along, so 3 × 61 = 183 in the convolution layer. Each filter computes σ(Σk=0..2 Σi=0..19 Wik xi(p+k) + b) at each window start p.
- Feature map. Each filter emits a unique activation value per position; taken together these form an output feature map of size 3N = 48 for the three filters.
- Pooling. Each pair of values in a filter's output feature map is max-pooled — replaced by their maximum — which further reduces complexity and makes the model invariant to small translations of the input patterns. Mean-pooling is possible, but max-pooling is common because it captures local features without considering background variation.
- Output and total. The pooling layer feeds a single fully connected neuron with sigmoid activation that computes the final output probability, contributing 3N/2 + 1 = 25 parameters. Total: 183 + 25 = 208. That fully connected layer is mathematically equivalent to a convolutional layer whose filter size equals the input size (F = N).
- Filters and hyperparameters. CNNs usually have multiple filters; each is randomly initialized and converges to a different set of parameters during training, so each detects a different pattern. Filter number and filter size are hyperparameters — fixed, not learned, designed features of the model, just like H in an FCN.
- Head-to-head benchmark. Synthetic sequences of N = 16: a sequence localizes if it contains the motif of two positively charged residues (K, H, or R), any residue, then two negatively charged residues (D or E). 500 localizing sequences each carry a randomly sampled instance of the motif (for example RHCED) and 500 non-localizing sequences carry only the upstream (RH) or downstream (ED) pair; 400 per class for training and 100 held out. Even though the CNN has fewer parameters than a single hidden neuron of the FCN, it outperforms the FCN by about 9%: AUROC 0.929 for 208 parameters versus 0.849 for 51,521.
- Hyperparameter surface and filter behaviour. With only one filter the CNN performs poorly unless the filter is size 6, expected since the motif is 5 amino acids long. More filters compensate for short ones — 3 filters of size 3 perform similarly to 2 filters of size 5 — and 3 filters of size 6 reach almost perfect classification, AUROC > 0.98. Plotting each filter's activation by position shows why: size-3 filters cannot capture the full motif and each responds to a different short aspect of it, their outputs combining for the final call, while a size-5 filter produces high activation across the whole motif. A key strength is translation equivariance — a shift in input pattern location produces an equal shift in output feature location — and filters extend to 2D image and 3D video inputs by changing their size and shape, for example 3 × 3.

**Decision rule**

- Use an FCN for tabular data with no inherent row or column order; use a CNN when spatial or temporal order carries the signal.
- Set filter size to at least the expected motif length. The 5-residue motif here is served by F = 5 or 6 and fragmented by F = 3.
- Compensate for short filters with more of them rather than assuming one filter suffices: 3 filters of size 3 match 2 filters of size 5.
- Add a second convolutional layer when second-level patterns among filter activations matter; a single convolutional layer is limited in how it combines the outputs of multiple filters.

**Failure modes**

- The fully connected alternative explodes: N = 300 gives at least 960,321 parameters, high overfitting risk unless the sample is very large, and expensive training.
- CNNs do not explicitly model the sequential nature of the input, so subtle differences in order are difficult to detect.
- Convolution and pooling operations obscure the exact positions of patterns.
- CNNs require all inputs to be of equal dimension, which is usually not the case with sequence data.
- A single short filter underperforms because it cannot span the pattern it is meant to detect.

**Mitigations**

- Share weights across positions and let the architecture, not the parameter count, carry the capacity: 208 parameters beat 51,521 by about 9% AUROC on the same task.
- Where order beyond the local window is the signal, move to architectures that model sequence explicitly; the column defers these to its follow-up on embeddings.
- Where position matters, read the per-position filter activation profile relative to the motif start rather than only the classification output.
- Pad inputs to a common length — the column pads to accommodate the sliding window at edge positions — or adopt an architecture that accepts variable-length input.
- Sweep filter number and filter size as a grid and report the surface: performance moves from poor with one small filter to AUROC > 0.98 with 3 filters of size 6.

**What it kills in review**

- A fully connected network applied to ordered data, with tens of thousands of parameters, presented as evidence that the problem is hard. The 0.849 AUROC is an artifact of the architecture, not a ceiling — a 208-parameter CNN reaches 0.929.
- A single filter size reported without a hyperparameter sweep, when performance across that grid ranges from poor to AUROC > 0.98.
- A claim that a CNN localized a motif to a specific sequence position. Convolution and pooling blur exact positions by construction, and max-pooling in pairs is deliberately translation-invariant.

---

## Supplementary — the primer

### What is a hidden Markov model?

**Citation stub:** Eddy SR | Nat Biotechnol | 2004;22(10):1315-1316 | doi:10.1038/nbt1004-1315 | PMID 15470472

**One-line claim:** An HMM couples a hidden Markov chain of sequence labels to per-state emission probabilities, so Viterbi returns the best label path and posterior decoding returns how much of that path to believe — demonstrated on a three-state, 26-nucleotide 5′ splice-site problem.

**Core mechanics**

- The problem class. Biological sequence analysis is often just putting the right label on each residue: exon, intron, or intergenic in gene identification; homologous residue correspondence in sequence alignment. Ad hoc programs fail in three recurring ways — combining heterogeneous evidence (splice-site consensus, codon bias, exon/intron length preferences, open reading frame analysis) into one scoring system with defensible weights; interpreting a best score probabilistically; and extending the model without collapse under its own weight. Eddy's summary: "HMMs are the Legos of computational sequence analysis."
- The toy problem. A DNA sequence begins in an exon, contains one 5′ splice site, and ends in an intron; find where the switch occurred. Assumed composition: exons uniform on average (25% each base), introns A/T rich (40% each for A and T, 10% each for C and G), and the 5′SS consensus nucleotide almost always a G (95% G, 5% A).
- The model. Three states, one per label: E (exon), 5 (5′SS), I (intron). Emission probabilities — E: A 0.25, C 0.25, G 0.25, T 0.25; 5: A 0.05, C 0, G 0.95, T 0; I: A 0.4, C 0.1, G 0.1, T 0.4. Transition probabilities — Start → E 1.0; E → E 0.9, E → 5 0.1; 5 → I 1.0; I → I 0.9, I → End 0.1. The transitions encode the linear order expected of the states: one or more Es, one 5, one or more Is.
- What is hidden. Imagine the HMM generating a sequence: visit a state, emit a residue from that state's emission distribution, then choose the next state from that state's transition distribution. Two strings come out — the underlying state path (the labels) and the observed sequence (the DNA), each residue emitted from one state in the path. The state path is a Markov chain, since the next state depends only on the current state. Only the sequence is given, so the path is hidden, and the hidden labels are exactly what we want to infer.
- Scoring a path. P(S, π | HMM, θ), the probability that an HMM with parameters θ generates state path π and observed sequence S, is the product of every emission and transition probability used. For the 26-nucleotide sequence C T T C A T G T G A A A G C A G A C G T A A G T C A and the state path E E E E E E E E E E E E E E E E E E 5 I I I I I I I there are 27 transitions and 26 emissions, 53 probabilities to multiply; taking the log, log P(S, π | HMM, θ) = −41.22. Because an HMM is a full probabilistic model — parameters and overall sequence scores are all probabilities — Bayesian probability theory applies to these numbers in standard ways, including optimizing parameters and interpreting the significance of scores.
- Finding the best path. Many state paths can generate the same sequence; the analysis problem is to find the one with the highest probability. Here only 14 paths have nonzero probability, because the 5′SS must fall on one of the 14 internal As or Gs. Eddy enumerates the six highest-scoring paths, with log probabilities −41.22, −43.90, −43.45, −43.94, −42.58, and −41.71; the best, −41.22, infers that the most likely 5′SS position is at the fifth G. For most problems there are far too many possible state sequences to enumerate, and the efficient Viterbi algorithm is guaranteed to find the most probable state path given a sequence and an HMM. Viterbi is a dynamic programming algorithm quite similar to those used for standard sequence alignment.
- Confidence, not just a winner. One alternative path differs only slightly in score from putting the 5′SS at the fifth G: −41.71 against −41.22. The probability that residue i was emitted by state k is the sum of the probabilities of all state paths that use state k to generate residue i (πᵢ = k), normalized by the sum over all possible state paths — in this toy model, one path in the numerator and a sum over 14 in the denominator. That gives 46% that the best-scoring fifth G is correct and 28% that the sixth G position is correct. This is posterior decoding. (Figure 1 prints a third bar at 11%; the text does not name its position.) For larger problems, posterior decoding uses the Forward and Backward dynamic programming algorithms, which are essentially like Viterbi but sum over possible paths instead of choosing the best.
- What makes something an HMM — four items. (i) The symbol alphabet, K different symbols (e.g., ACGT, K = 4); (ii) the number of states in the model, M; (iii) emission probabilities eᵢ(x) for each state i, summing to one over the K symbols, Σₓ eᵢ(x) = 1; (iv) transition probabilities tᵢ(j) for each state i going to any other state j including itself, summing to one over the M states, Σⱼ tᵢ(j) = 1. Any model with these properties is an HMM. A new HMM is therefore made by drawing a picture corresponding to the problem at hand, and that graphical simplicity lets one focus clearly on the biological definition of the problem.
- Extension by drawing. Unhappy with the discrimination power of a single consensus nucleotide, put a row of six HMM states in place of the '5' state to model a six-base ungapped GTRAGT consensus, parameterizing the emission probabilities on known 5′ splice sites. To model a complete intron, add a row of states for the 3′SS consensus and a 3′ exon state so the observed sequence can end in an exon instead of an intron. Then keep going toward a complete gene model — whatever is added, it is just a matter of drawing what you want.

**Why it earns a place here**

- The Nature Methods Markov trio works a cell-cycle chain and an unstable coin. Eddy works the canonical biological-sequence problem the machinery was built for, and prints the entire model — three states, twelve emission numbers, five transition numbers — small enough to check by hand.
- It supplies the four-item definition and the design claim that follows from it: any drawing whose emissions and transitions each sum to one is a legal HMM, so building the model is architecture rather than algebra. The Nature Methods HMM column names architecture as the hardest modeling step; this primer gives the procedure and shows the extension path from a one-base consensus to a whole gene model.
- It names the structural limit rather than the operational ones. The Nature Methods columns list over-parameterization, underflow, and local optima; Eddy states what an HMM cannot represent at all — correlations between residues — and where that bites, namely RNA secondary structure.

**Failure modes**

- Correlations between residues. HMMs assume each residue depends only on one underlying state, so a state path has no way of remembering what a distant state generated. RNA secondary structure analysis is the standard example where HMMs are usually inappropriate: conserved base pairs induce long-range pairwise correlations, in which one position might be any residue but its base-paired partner must be complementary.
- A best path is not a confident path. In the toy model the runner-up scores −41.71 against −41.22, and the winning 5′SS position carries only 46% posterior probability with 28% on the neighboring G. A Viterbi parse reported alone conceals that.
- Enumeration does not scale. Fourteen paths here, because the 5′SS must fall on one of 14 internal As or Gs; for most problems there are so many possible state sequences that they could not be enumerated at any cost.

**Mitigations**

- Where residues are correlated, either bend the rules without breaking the algorithms — genefinding wants a correlated triplet codon rather than three independent residues, and HMM algorithms readily extend to triplet-emitting states — or move to the more powerful, less efficient classes of probabilistic models that exist beyond HMMs. The basic HMM toolkit can only be stretched so far.
- Report posterior decoding alongside every parse: the probability that residue i came from state k, summed over the paths using k at i and normalized by the sum over all paths. The pair 46% and 28% on adjacent Gs is the result a reader needs, not the winning path alone.
- Use Viterbi for the best path and Forward–Backward for the posterior probabilities, rather than enumerating paths; they are the same dynamic programming, summing over paths instead of maximizing over them.
