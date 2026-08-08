# Standardization, heterogenization, and external validity

Standardization buys power inside one experiment and spends it on agreement between experiments. The simulation below prices that trade and names the alternative — controlled heterogenization.

---

## The standardization fallacy

**Citation stub:** Voelkl B, Würbel H, Krzywinski M, Altman N | Nat Methods | 2021;18(1):5-7 | doi:10.1038/s41592-020-01036-9 | PMID 33408399

**One-line claim:** Holding a confounding factor at a fixed level raises power within a study but, when that factor interacts with treatment, yields a lab-specific and biased effect estimate that does not replicate — while systematically varying the factor across blocks costs little power and restores external validity.

**Core mechanics**

- Model and parameterization. R = dX1 + X2 + X3 + X1X2 + βX1X3 + ε, with X1 the treatment factor, X2 a blocking factor, X3 a continuous confounder, d the treatment effect, β the treatment × confounder interaction, ε random error. Three-factor design, n = 8. The simulation sets X1 = –0.5 (control) and 0.5 (treatment) and X2 = –0.5 or 0.5, keeping zero mean and unit difference between levels; X3 and ε are drawn from the standard normal.
- Agnostic design (AGN). X3 is ignored and randomization balances it across treatment and blocks. X3 varies unpredictably and its effect joins the unexplained residual — now the sum of the variance of X3, of βX1X3, and of ε. That inflated variance reduces power, and AGN has the lowest power of the three designs at every d tested.
- Standardized design (STD). X3 is held at a fixed level k, so it no longer contributes to response variation and residual variance falls from Var(ε) + Var(X3) to Var(ε) alone. Power rises, but the variation is artificially low: observations from mice of a given strain, age, or housing may not apply to all mice. The design stays internally valid and loses external validity.
- STD cannot see the interaction it depends on. With β = 0 the choice of X3 = k affects neither power nor the observed effect. With β ≠ 0 the observed effect is φ = d + βk — a biased estimate of d that depends on both β and the lab's arbitrary k. At d = 3 and β = –2, a lab with k = 0 observes 3, k = 1 observes 1, and k = 3 observes –3. Same truth, opposite sign. STD removes variability within an experiment and does nothing about its effects across experiments or labs, so reproducibility of the observed effect is poor and power is inconsistent between labs.
- Randomized complete block (RCB) heterogenization. Two levels of X3 are chosen and aligned with the X2 blocks; the simulation uses the minimum and maximum of the AGN draws. Significance comes from comparing between-group variation to within-group variation within blocks. Because RCB accounts for the variance of both X2 and X3, it has higher power than AGN. It cannot untangle X1X2 from X1X3, because the levels of X2 and X3 are not sampled independently.
- Fully crossed factorial (FCF) heterogenization. X3 is sampled independently of X2, which decomposes variance into components attributable to each factor and to interactions and, given replicates within a block, isolates unexplained residual variation. Each block needs more subjects, so power falls unless n rises: at n = 8 FCF tracks RCB with lower power and is dropped from the comparison; at n = 16 its power catches RCB and it becomes viable when the interaction itself must be measured. The number of factors crossable this way is limited by economic, ethical, and logistic cost.
- Simulation and analysis protocol. 25,000 experiments, n = 8, effect sizes d = 0–5, run with β = 0 and β = –2. Linear regression (ANOVA) fits R and returns the significance (α = 0.05), magnitude, and direction of the estimate φ. Tests are one-sided, requiring φ > 0. Power P is the probability of a significant positive estimate (φ+*); estimates are also tracked as non-significant (φns) and significant-but-negative (φ–*). Reproducibility is the probability of making the same inference — rejecting or not rejecting the null — twice.
- No interaction (β = 0). STD and RCB perform equivalently, because the impact of X3 on control and treatment groups is identical and cancels out. AGN trails both.
- Interaction (β = –2), at a true null d = 0, where every significant estimate is a false positive. AGN P = 0.03 with mean φ+* = 2.18; STD P = 0.20 with mean φ+* = 2.82; RCB P = 0.08 with mean φ+* = 1.92. STD leads because it has the largest variance in φ, crossing the significance threshold by grossly under- or overestimating the actual effect — this is the standardization fallacy in one number.
- Interaction (β = –2), small and large true effects. At d = 1: STD P = 0.35 with φ+* = 3.13 (triple the truth), AGN P = 0.11 with 2.60, RCB P = 0.26 with 2.24; significant negative estimates still occur at substantial rates under STD, while AGN and RCB almost never yield φ < 0. At d = 4: RCB P = 0.94 with φ+* = 4.11, STD P = 0.83 with 4.62, AGN P = 0.69 with 4.40. STD out-powers RCB only for d < 1.8. The width and bias of STD's φ+* distribution shrink very slowly with d, leaving a strong right skew even at d = 4, and RCB reproducibility exceeds STD reproducibility at every d.

**Decision rule**

- Standardize a factor only when its interaction with treatment is known to be absent. With β = 0 the level k changes neither power nor the estimate, and fixing it buys real precision.
- Heterogenize when the confounder plausibly interacts with treatment. RCB out-powers STD for d > 1.8, beats it on reproducibility at every d, and gives the least biased estimate — the average φ+* closest to true d.
- When the experiment already runs in blocks (batches, cages, cohorts, runs), fold additional heterogenization factors into the existing block structure. No sample-size increase is required.
- Choose FCF over RCB only when the interaction itself is a target, and budget the subjects: FCF needs n = 16 to match RCB's power at n = 8.

**Failure modes**

- Internal validity mistaken for external validity. A standardized design can be internally valid while its result fails to generalize beyond the strain, age, or housing that was fixed.
- STD conceals the interaction that determines whether it is safe. The design cannot determine whether X3 interacts with X1.
- Heterogenization scales badly. As more confounders are added, the number of blocks — and hence subjects — increases quickly, practically restricting the approach to a few confounders.
- RCB cannot decompose the X1X2 and X1X3 interaction terms, because the levels of X2 and X3 are not sampled independently.
- More subjects means more power, which at d = 0 means more false positives.

**Mitigations**

- Report the standardized levels as scope conditions of the claim and refuse to extrapolate past them; or heterogenize the factor and show the effect survives the variation.
- Measure β in a fully crossed or fractional factorial design before deciding to standardize. Treat a null interaction as an estimate, not an assumption.
- Screen candidate confounders with fractional factorial designs to identify the few that matter, then heterogenize those; where blocking already exists, the added factors cost no extra n.
- Use FCF when the two interactions must be separated — independent sampling of X3 against X2 is exactly what makes the decomposition possible.
- Hold α fixed as n grows and judge the design by reproducibility (the same inference twice) rather than by a single significant result; report the effect estimate alongside the P value so an inflated φ+* is visible.

**What it kills in review**

- The protocol that justifies single-strain, single-housing, single-lab standardization as "controlling variability to increase rigor," with no test for treatment × environment interaction. Under β = –2 that design returned significant positive effects 20% of the time with a mean estimate of 2.82 when the true effect was zero.
- The manuscript that treats a standardized single-lab estimate as generalizable, or that explains away a failed replication as the other lab's technique. φ = d + βk makes inter-lab disagreement a predicted output of the design: d = 3 reads as +3, +1, or –3 depending only on each lab's k.
- The objection that a heterogenized or multi-batch design is underpowered and therefore weaker. RCB out-powers STD for d > 1.8, wins on reproducibility at every d, and estimates the effect more accurately (φ+* = 4.11 versus 4.62 at d = 4).
