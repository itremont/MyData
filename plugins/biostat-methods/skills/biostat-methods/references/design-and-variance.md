# Experimental design and variance structure

Four entries covering how noise is distributed across the layers of a design, and what that distribution dictates about allocation, blocking, and the conclusions the design can support. Read alongside `standardization-fallacy.md`, which attacks the reflex to eliminate variability rather than manage it.

---

## Replication

**Citation stub:** Blainey P, Krzywinski M, Altman N | Nat Methods | 2014;11(9):879-880 | doi:10.1038/nmeth.3091 | PMID 25317452

**One-line claim:** In multilevel designs, additional measurements do not add statistical information equally — only replication at the top biological layer raises effective sample size.

**Core mechanics**

- Simulated three-level hierarchy in single-cell RNA sequencing: animal variance 1, cell variance 2 (biological total 3), measurement variance 0.5, total 3.5; mean expression across animals 10.
- Fixed budget of 48 measurements. Effective sample size ranges from about 2 to 48 purely by allocation.
- Variance of the mean: Var(X̄) = σ²_A/n_A + σ²_C/(n_A n_C) + σ²_M/(n_A n_C n_M). Only n_A divides every term, so maximizing the number of top-level units minimizes the variance of the mean regardless of the variance ratios.
- The estimated system variance depends on allocation. One animal with 48 cells gives Var(X) = 2.5, which is the cell plus measurement variance; the animal variance is invisible. One animal, one cell, 48 measurements gives 0.5, technical variance alone. The best estimate of the total 3.5 comes from 48 animals, one cell each.
- Effective sample size n = Var(X)/Var(X̄): 48 at n_A = 48; 25 at (12, 4); about 2 at n_A = 1.
- Power, from 10,000 simulated drug experiments with a 10% prior chance of effect and a two-sample t-test at two-tailed α = 0.05. To detect a twofold variance increase, moving allocation from (8, 6, 3) to (12, 12, 1) raises power from 0.43 to 0.88. To detect a 10% mean shift, moving from (24, 2, 3) to (72, 2, 1) raises power from 0.66 to 0.98.
- Cost model 10 : 1 : 0.1 for animal : cell : measurement. The (12, 12, 1) design costs 278 against 142 for (8, 6, 3) — double the cost for double the power. The (72, 2, 1) design costs 878 against 302 — triple the cost for 50% more power, which is poor value.
- Increasing from 48 to 144 measurements by adding technical replicates improves inference only slightly.

**Decision rule**

- Inference about a biological mean: maximize the count of top-level units. This is optimal irrespective of the variance ratios.
- Inference about variance at a lower layer: balance the counts at the top two layers.
- Include technical replicates only when the measurement variance is itself the quantity of interest.
- Compare candidate designs by effective sample size against replicate cost, not by raw measurement count.

**Failure modes**

- Pseudoreplication. Cells from one animal are statistically correlated and do not represent the animal population; treating them as independent falsely narrows the reported uncertainty.
- Sampling one animal gives a variance estimate of 2.5 that underestimates the true 3.5 by an amount that cannot be determined from the data.
- Mistaking technical variance for biological variance produces an excess of false positives.
- Unusually small error bars on biological measurements are a warning sign of measurement error reported as biological variation.
- Failing to block: samples from different animals and cells must be mixed across sequencing runs, or run-to-run variability confounds the layers.

**Mitigations**

- Report effective sample size alongside raw n, and state the layer at which replication occurred.
- Estimate the top-layer variance from a pilot with at least a handful of top-level units before committing the budget.
- Label each hierarchy step as biological, technical, or variable, and justify the inference layer explicitly.
- Randomize and block assignment across processing batches at the design stage.

**What it kills in review**

- A manuscript reporting n = 48 when the measurements are nested within one or two animals, where the honest effective n is about 2.
- A protocol budgeting three technical replicates per sample for rigor while holding animal count fixed. Reallocating to the top layer doubles power; the extra technical replicates barely move it.
- Confidence intervals computed from technical replicates and interpreted as biological variability.

---

## Nested designs

**Citation stub:** Krzywinski M, Altman N, Blainey P | Nat Methods | 2014;11(10):977-978 | doi:10.1038/nmeth.3137 | PMID 25392877 | author correction Nat Methods 2020;17(10):1060, doi:10.1038/s41592-020-0969-7, PMID 32908317

**One-line claim:** When noise sources are hierarchical, nested analysis of variance tests each factor against the mean square of the factor nested inside it — not against the residual — which both attributes variance correctly and supplies the cost-optimal allocation.

**Core mechanics**

- Design: factor A fixed at 2 levels (control mean 10, treatment mean 11), mice nested in A (5 per level, variance 1), cells nested in mice (5 per mouse, variance 2), 3 technical replicates (variance 0.5).
- Analysis of variance table. Sums of squares: A 29.4, mice 154, cells 268, residual 54.6. Degrees of freedom: 1, 8, 40, 100. Mean squares: 29.3, 19.2, 6.7, 0.55. F: 1.52, 2.87, 12.3. P: 0.25, 0.01, <0.001. Estimated variance components: 0.14, 0.84, 2.1, 0.55, recovering the simulated 1, 2, and 0.5. The A row is reproduced as printed in Figure 3, which gives SS 29.4 against MS 29.3 at 1 degree of freedom, where the two must be equal.
- The defining rule: each F uses the mean square of the next nested factor as its denominator. F_A = MS_A/MS_mice, F_mice = MS_mice/MS_cells, F_cells = MS_cells/MSE.
- The F for the fixed top factor has 1 and 8 degrees of freedom and is exactly the two-sample t-test on the five mouse averages per group, with 8 degrees of freedom and t = √F. Expected variance of a mouse average is 1.43; means of 10.1 and 11.0 give t = 1.24 and the same P = 0.25.
- Power. With an effect of 1 and variance 1.43, five mice per group gives power 0.21. Power 0.80 requires 24 mice per group, at which point the effective sample size is 57.
- Cost optimization. Minimize the variance of the treatment mean subject to a budget. The optimum number of technical replicates satisfies n² = (cost of a cell / cost of a measurement) × (technical variance / cell variance) = 10 × 0.5/2 = 2.5, so n = 2. The optimum number of cells satisfies c² = (cost of a mouse / cost of a cell) × (cell variance / mouse variance) = 10 × 2/1 = 20, so c = 5.
- With costs 100 : 10 : 1, the design with 24 mice, 5 cells, 2 replicates costs 3,840, against 3,960 for 3 replicates and 6,327 for 57 mice with one cell and one replicate.
- The design had far more power to detect the noise layers than the treatment effect: power near 1 for the cell layer and 0.72 for the mouse layer, against 0.21 for the treatment.

**Decision rule**

- Use nested analysis of variance whenever lower-level units cannot be reused across upper-level units. If the unit can be reused across treatments, cross it and model it as a block instead.
- It buys a separate variance estimate for every random layer, which then feeds the allocation formulas above.
- To detect a treatment mean difference, take as many top-level units as possible.
- Subreplicate at lower layers only when that layer is both noisy and cheap.

**Failure modes**

- Using the residual mean square as the denominator for every F. This is the classic error and grossly inflates significance for the upper factors.
- Drawing conclusions about a layer that was not replicated.
- Underpowered top-layer allocation presenting as a null result. Here the real effect of 1 was undetectable at P = 0.25 while the noise factors reached P = 0.01 and P < 0.001.
- Treating the fixed factor's variance component as meaningful. For a fixed top factor only the effect on the mean is of interest.
- Reusing level labels across nesting groups, which invites a crossed analysis of a nested design.

**Mitigations**

- State the denominator used for each F ratio in the methods.
- Report the power the design actually had for the primary comparison, computed from the estimated variance components.
- Label nested units uniquely.
- Run the allocation formulas before enrollment and record the answer in the protocol.

**What it kills in review**

- A manuscript running t-tests on all 150 individual cell measurements as if they were independent replicates of the treatment, rather than on the mouse averages with 8 degrees of freedom.
- A no-effect claim from a design whose actual power was 0.21, presented without the calculation showing 24 units per group were needed.
- A justification for technical replicates when the optimization shows the money belongs at the top layer.

---

## Two-factor designs

**Citation stub:** Krzywinski M, Altman N | Nat Methods | 2014;11(12):1187-1188 | doi:10.1038/nmeth.3180 | PMID 25584374

**One-line claim:** A complete factorial that explicitly models the interaction moves the interaction sum of squares out of the residual, shrinking the error mean square and raising sensitivity to both main effects — and where interaction exists, main effects alone mislead.

**Core mechanics**

- A 2 × 2 complete factorial has four treatments. The main effect of a factor is the difference in its level means averaged over the other factor; the interaction is the difference in one factor's effect across levels of the other.
- Worked example. Treatment means 0, 1, 0.5, 3. Main effect of A = 1.25, main effect of B = 1.75, interaction = 1.5. The synergy ratio 2/0.5 = 4 says A is four times as potent when B is present.
- Interaction can exist with zero main effect. Cell means 0, 1, 1, 0 give a level mean of 0.5 everywhere, so both main effects vanish while the factors genuinely interact.
- Simulation with 8 units, 2 per treatment, noise variance 0.25. Analyzing one factor at a time fails: one-way analysis on A alone gives P = 0.48, because B's variation is dumped into the residual.
- Sum-of-squares partition: A 1.5, B 8.9, interaction 4.6, total 16.9 — the total is reproduced as printed in Figure 2b, whose own components (1.5 + 8.9 + 4.6 + 2.0) sum to 17.0. The additive model leaves a residual of 6.6 with error mean square 1.3 on 5 degrees of freedom. Relaxing additivity moves the interaction out, giving a residual of 2.0 and error mean square 0.5 on 4 degrees of freedom. Because F is inversely proportional to the error mean square, sensitivity rises for both factors (A from P = 0.34 to 0.16; B from 0.05 to 0.01; interaction P = 0.04).
- Confidence intervals from the analysis. Standard error of a main effect is √(2 × MSE/n) = 0.5; the critical t at 4 error degrees of freedom is 2.78. Main effect A = 0.9 ± 1.4; main effect B = 2.1 ± 1.4; interaction 3.0 ± 2.8.
- Adding a random block on a known nuisance grouping cuts the residual to 0.8 with error mean square 0.25 — both reproduced as printed in the column, which implies 3.2 error degrees of freedom where the randomized complete block design leaves 3 (0.8/3 = 0.27) — at which point A (P = 0.04), B (P = 0.01), the interaction (P = 0.04) and the block (P = 0.01) are all detected.
- Scaling: 2^k treatments for the smallest k-factor design. A 2 × 2 × 3 design has 12 treatments and permits all pairwise plus the three-way interaction. Fractional factorials trade treatments for factor count.

**Decision rule**

- Run the complete factorial when two agents can be co-administered. It is the only design that can estimate synergy, and it is more sensitive than varying one factor at a fixed level of the other.
- Fit the interaction term whenever degrees of freedom allow.
- If the interaction is significant, report simple main effects. If not, compare level means averaged over the other factor.
- Add a random block on a known nuisance grouping to shrink the residual further.

**Failure modes**

- Studying factors separately. The real main effect of 1.25 returned P = 0.48 when B's variation was absorbed into the residual.
- Reporting main effects as general when an interaction is present.
- Using two-sample degrees of freedom for contrasts among treatment means instead of the residual degrees of freedom from the analysis of variance.
- Fitting the additive model when interaction exists, which silently loads the interaction into the error and depresses every F ratio.
- Ignoring block structure, such as two samples from the same animal.

**Mitigations**

- Design the factorial before running either agent alone.
- Report the interaction P value alongside the main effects, and report simple effects when it is significant.
- Take the critical value from the analysis-of-variance error degrees of freedom.
- Pre-specify the blocking variable and include it in the model.

**What it kills in review**

- Combination-treatment papers that ran two agents in separate experiments and then claim additivity or synergy. No interaction term was ever estimable.
- A two-way analysis reporting main effects as the headline conclusion alongside a significant interaction.
- Post-hoc contrasts computed with two-sample degrees of freedom, which understates the critical value.

---

## Sources of variation

**Citation stub:** Altman N, Krzywinski M | Nat Methods | 2015;12(1):5-6 | doi:10.1038/nmeth.3224 | PMID 25699313

**One-line claim:** Internal validity and external validity trade off, and the resolution is to minimize nuisance variance by blocking at the topmost layer while deliberately sampling the biological variation you intend to generalize over.

**Core mechanics**

- Two governing principles: the standard error of a mean is σ/√n, and independent variance sources add. The 95% interval shrinks as t*/√n, with t* falling from 4.3 at n = 3 to 2.0 at n = 50.
- Each source's variance is divided by the number of times that source is independently sampled. One cell measured once carries mouse + cell + technical variance; n_M mice, n_C cells, n_e measurements carries M/n_M + C/(n_M n_C) + e/(n_M n_C n_e).
- Worked variances: mouse 1, cell 4, technical 0.25, total 5.25. To cut total variance to a quarter, either 4 mice with one cell each or 3 mice with 3 cells each — both allocations are reproduced as printed (n_M = 4, n_C = 1 or n_M = n_C = 3), though only the first lands on the stated quarter (1.31); the second overshoots to 0.81.
- Technical replication is nearly worthless here. One mouse, one cell, ten measurements reduces variance by 5%, and the floor is the mouse plus cell variance of 5. Sampling one mouse floors the variance at the mouse term and forbids any inference about the mouse population.
- Power example. Allocation (10, 5, 3) gives Var(X̄) = 0.18; the variance of a difference of two means is 0.36; power to detect an effect of 1.5 is 0.65.
- Blocking at the top layer. Partition the mouse variance into maternal, culture, and residual components. Sibling pairs split between treatment and control cancel maternal effects; concurrent euthanasia and joint culture preparation cancel culture effects. If those components sum to half the mouse variance, the variance of the difference drops from 0.36 to 0.26 and power rises from 0.65 to 0.79.
- Effective sample size: 15 unblocked, 20 blocked. Halving the top-layer variance gives n = 20 and power 0.79; a proportional halving one layer down gives only n = 19 and power 0.76; reducing technical variance has essentially no effect. Block at the top layer, because that layer's noise is independently sampled the fewest times.
- Factor classification. Gender is fully controllable and can be a fixed factor. Genotype can be fixed (mutant against isogenic wild type) or random (several strains representing a population). Diet, temperature, and housing are partially controlled. Unknown factors are handled by randomization against bias, replication for precision, and blocking to isolate noise.
- Only deliberately introduced variability licenses general statements, and only across the factors that were varied.

**Decision rule**

- Block a noise variable whenever a difference can be taken within the same level of that variable. The paired t-test is exactly this.
- Block at the highest layer available.
- Choose blocks that span the population's range of variability, so within-block precision and between-block coverage coexist.
- Compare designs by effective sample size, not by raw measurement count.

**Failure modes**

- Perfect internal validity with no external validity. A single clonal aliquot measured on a precise instrument needs no replication and tells you about exactly one cell from one animal.
- Averaging over homogenized tissue makes the reported variability essentially measurement error. The reproducibility of a tissue average is not the response of individual cells, which can vary widely.
- Piling on technical replicates. Ten measurements on one cell of one animal cut total variance by 5%.
- Failing to recognize block boundaries, such as a spatial boundary between cell types in heterogeneous tissue.
- Treating an uncontrolled but unrandomized nuisance factor as if it were controlled.

**Mitigations**

- State which layers were varied and restrict conclusions to those layers.
- Report the variance components, not only the summary error bar.
- Compute effective sample size before enrollment and choose the allocation from it.
- Randomize assignment for factors that cannot be controlled or blocked.

**What it kills in review**

- A claim generalized to a population from an experiment in which that layer was never varied.
- Tight error bars from replicate measurements on homogenized tissue presented as evidence of low biological variability.
- A design that spends its budget on within-subject replication when the dominant term is top-layer variance.
