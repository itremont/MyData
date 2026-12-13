# Research integrity, reproducibility, and the P value under attack

This module is the evidence base for a single claim: conventional statistical practice, executed exactly as taught and exactly as published, manufactures irreproducible results. The seven sources here are not fringe polemics — they are Nature-family commentary, perspective, and analysis pieces, several of them written by the journals' own editors and by NIH institute leadership, and they document the failure quantitatively: median power of 21% in neuroscience, 42% of fMRI papers in top journals containing circular analysis, 2% of animal papers reporting blinding, a P value of 0.01 that carries at least an 11% false-alarm rate. Use them in peer review to name a specific reviewable defect rather than a stylistic preference, in editorials to justify a policy, and in an expert report or on cross to establish that a study's headline P value is not evidence of anything the opposing expert says it is. Every entry below gives you the number, the source's own limits, and the counter to the pushback.

---

## Circular analysis in systems neuroscience: the dangers of double dipping

**Citation stub:** Kriegeskorte N, Simmons WK, Bellgowan PSF, Baker CI | Nat Neurosci | 2009;12(5):535-540 | doi:10.1038/nn.2303 | PMID 19396166 | PMCID PMC2841687

**One-line claim:** Using the same data to select a subset (voxels, neurons, sensors, subjects) and then to analyze that subset produces distorted descriptive statistics and invalid significance tests whenever the test statistic is not inherently independent of the selection criterion under the null hypothesis.

**Core mechanics**

- Definition: "double dipping" is the use of the same dataset for selection and selective analysis. Selective analysis is legitimate *only* when the results statistics are statistically independent of the selection criterion under the null. Otherwise it is non-independent selective analysis, which the authors say "should not be acceptable in neuroscientific publications."
- Prevalence audit: all fMRI studies published in 2008 in five journals (Nature, Science, Nature Neuroscience, Neuron, Journal of Neuroscience). Of 134 fMRI papers, 42% (57 papers) contained at least one non-independent selective analysis, not counting supplementary materials. A further 14% (20 papers) may have contained one, but the methods reporting was too thin to decide.
- Mechanism: data are always true effect plus noise, so selection is always partly driven by noise. Selection based on the design matrix creates spurious dependence between the noise in the selected data and the experimental design, violating random sampling. Selection, weighting, and sorting are three forms of the same error; selection is binary weighting, weighting is continuous selection.
- Example 1 (pattern-information analysis, real fMRI + random data): human inferior-temporal voxels selected wherever *any* two-sided pairwise condition contrast reached P < 0.001 uncorrected, using all runs. Data then split cleanly — odd runs for training, even runs for testing — and a nearest-neighbour linear classifier (Pearson correlation across voxels, chance = 50%) applied.
- Example 1 result: both stimulus category and judgment task decoded at accuracies above 90%, significantly above chance. The identical pipeline applied to Gaussian random-generator data, known to contain no information at all, produced equivalent above-chance accuracies. The clean train/test split did not save the analysis, because voxel selection had already used the test runs.
- Example 1 after correction (selection performed on training data only): random data fell to chance. Real data — task decoding fell to chance; stimulus-category decoding fell to about 75% and remained significant, replicating an earlier finding. The "task is decodable from inferior temporal cortex" conclusion was entirely an artefact of selection.
- Example 2 (simulated block-design fMRI): 30 × 30 × 20 voxels, 200 time points, four conditions A/B/C/D. A 100-voxel region (5 × 5 × 4) at the volume centre was simulated active during A and B, inactive during C and D. Independent Gaussian noise added, spatially smoothed with a 3-voxel cubic kernel, analyzed by GLM with the generating design matrix.
- Example 2 mapping was deliberately rigorous: contrast A − D, primary threshold P < 0.0001 uncorrected, then a cluster-size threshold controlling family-wise error at P < 0.05, with the cluster-size null distribution obtained from 1,000 simulations. The ROI correctly highlighted the true region — and was still overfitted, because noise pushed some true voxels below threshold and lifted some null voxels above it.
- Example 2 result: A and B were simulated as equally active, yet the ROI-average analysis on the same data made A look more active than B, at P < 0.01 in the illustrated run. Across 100 repeat simulations the one-sided t test for A − B (ground truth exactly zero) was significant in 20 of 100 at P < 0.05 and 9 of 100 at P < 0.01, versus the nominal 5 and 1. Chi-square against the 0.05 null: P = 0.00005. Defining the ROI on independent data removed the distortion entirely.
- Taxonomy of when selection is safe: anatomical selection criteria are independent and safe; selection on a contrast that shares structure with the test contrast is not. Contrast-vector orthogonality alone is *not* sufficient — selecting on A + B and testing A − B uses orthogonal vectors ([1,1]ᵀ, [1,−1]ᵀ) yet independence still has to be demonstrated. Whole-volume mapping with multiple-comparison correction avoids selection altogether.
- Recommended fixes (the paper's decision flowchart): prefer a nonselective analysis; if selective analysis is needed, demonstrate independence by argument, analysis, or simulation; if you cannot, split the data (selection/weighting on set 1, selective analysis on set 2 only); if neither is possible, model the effect of selection under the null by simulation; failing all of that, label the result circular, mark every selection contrast in the figure, draw no conclusions and perform no inference on circularity-affected effects, and do not run a pattern-classifier analysis at all.
- Named leakage routes: any information from set 2 entering set-1 selection (a mask, map, or mean computed on all data), and passive leakage where slow trends or hemodynamic effects cross the set-1/set-2 boundary.

**Decision rule**

- Deploy in review whenever an ROI, cluster, electrode, cell population, or gene set was defined from a contrast and then tested on the same data — the single most common analytic defect in imaging and electrophysiology manuscripts.
- Deploy in an expert report when an opposing expert relies on an imaging or biomarker "finding" derived from a region or subgroup that was itself chosen because it looked significant.
- Deploy in an editorial to justify requiring authors to state, per figure, which contrasts were used for selection and which for inference.

**Failure modes**

- The 42% prevalence figure counted any paper with at least one non-independent analysis; the authors explicitly say the paper's main claim may not depend on the distorted result, and they had no way to assess the severity of the distortions.
- ROI selection is less badly overfitted than the paper's most dramatic example implies: binary weights plus a contiguity constraint regularize an ROI fit, whereas the discontiguous voxel selection of Example 1 and data sorting are far more susceptible.
- The demonstration uses simulated and random data, so a hostile reader will say it proves what happens in a worst case, not what happened in the specific manuscript under review.
- The paper does not settle the functional-localizer debate it sits inside; its own reference list carries both Friston's critique of functional localisers and Saxe, Brett and Kanwisher's defense of them, and that dispute over how much independent-localizer data costs in power remains live.
- Split-half and independent-localizer designs spend data on selection, reducing power for the test — a real cost the paper does not quantify.

**Mitigations**

- Do not argue prevalence; argue the specific manuscript. Point to the selection contrast and the test contrast and ask the authors to demonstrate independence under the null, which is the paper's actual standard.
- Grade your objection: reserve "invalid" for discontiguous selection, sorting, and classifier weighting; for a contiguous ROI, ask for the effect size from independent data rather than rejecting outright.
- Ask the authors to run the paper's own remedy — subject randomized data to their exact pipeline and report the false-positive rate. That converts a worst-case argument into a measurement of their pipeline.
- Concede the localizer debate and narrow the demand: independence of *the reported inference*, not a blanket ban on ROI analysis.
- Pair the demand for split-data analysis with a demand for an a priori power statement, so the reviewer is not trading one defect for another.

**What it kills in review**

- A bar graph or time course drawn from voxels selected by the very contrast the figure is used to support, presented with error bars and a P value as though it were a test.
- A classifier accuracy reported after feature selection was performed on the full dataset, including the test folds — the accuracy is uninterpretable, not merely optimistic.
- A single-unit or biomarker paper that screens for "responsive" or "selective" units and then reports inferential statistics on that screened subset against the same criterion.

---

## A call for transparent reporting to optimize the predictive value of preclinical research

**Citation stub:** Landis SC, Amara SG, Asadullah K, et al | Nature | 2012;490(7419):187-191 | doi:10.1038/nature11556 | PMID 23060188 | PMCID PMC3511845

**One-line claim:** NINDS convened journals, funders, industry, and academics in June 2012 and concluded that animal studies must, at minimum, report randomization, blinding, sample-size estimation, and data handling — because failure to report these is widespread and is empirically associated with inflated effect estimates.

**Core mechanics**

- The four core items, stated as a minimum floor for both grant applications and publications: (1) whether and how animals were randomized, (2) whether investigators were blind to treatment, (3) how sample size was estimated, (4) how data were handled — including exclusions.
- Randomization, expanded: animals assigned randomly with the randomization method reported; data collected and processed randomly or appropriately blocked; selection and source of controls reported, including whether controls are true littermates. Purpose is to stop batch effects being mistaken for treatment effects — e.g. splitting a study into lots processed separately.
- Blinding, expanded into three distinct requirements: allocation concealment (the investigator does not know which group the next animal from the cage goes to), blinded conduct (caretakers and experimenters blind to the allocation sequence), and blinded outcome assessment (whoever measures or quantifies the outcome is blind to the intervention).
- Sample-size estimation, expanded: compute an appropriate sample size at design and report the statistical method used; use methods that account for multiple evaluations if an interim analysis is performed. The paper frames underpowering as an ethical failure, not merely a statistical one — underpowered animal experiments waste animals and lower positive predictive value.
- Data handling, expanded: stopping rules defined in advance; inclusion/exclusion criteria set prospectively; outlier definition and handling decided at design, with any data removed before analysis reported; primary endpoint selected prospectively with statistical correction if multiple endpoints are assessed; attrition and exclusion reported; pseudo-replication addressed; and a statement of how often the experiment was performed and whether results held under a range of conditions.
- Survey evidence on how rarely this happens — the headline audit: a review of 100 articles published in Cancer Research in 2010 found that only 28% reported that animals were randomly allocated to treatment groups, just 2% reported that observers were blinded to treatment, and *none* stated the methods used to determine the number of animals per group.
- Further survey evidence: a review of 76 high-impact animal studies (each cited more than 500 times) found the publications lacked the methodological information needed for informed judgment; several hundred studies in stroke, Parkinson's disease, and multiple sclerosis models showed the same reporting deficiencies; and an NINDS-funded spinal cord injury replication program found many studies could not be replicated because randomization, group formulation, and attrition/exclusion were described incompletely or inaccurately.
- The bias link, not merely a reporting complaint: in the systematic review and meta-analysis of the free-radical scavenger NXY-059 in ischaemic stroke models, publications that reported randomization, concealment of allocation, or blinded outcome assessment reported significantly *smaller* effect sizes than publications lacking that information.
- Named false-positive generators: interim analysis with continued collection if results are "promising" (sampling to a foregone conclusion), ad hoc exclusion of animals on the basis of outcome, retrospective primary-endpoint selection, pseudo-replication (multiple samples from one litter are one biologic replicate; the unit of assessment is the smallest unit to which the intervention can be independently administered), and reliance on small effect sizes without demonstrated robustness.
- The specific journal-policy recommendation: funders and journals should give reviewers explicit guidance on the Box 1 core features, and authors should be required to append a standardized form to every submission — as simple as a checkbox indicating the page on which each core reporting standard is addressed, exactly as clinical research journals already do. The model is CONSORT, which demonstrably improved transparency in journals that adopted it.
- The internal proof that mandates work: although few animal studies report randomization, blinding, or sample-size determination, most describe compliance with animal-welfare regulations — because journals require it.
- Explicit carve-out: early-stage exploratory work is exempt from these standards but must be labelled hypothesis-generating, with discoveries confirmed by follow-up hypothesis-testing experiments that do meet the standards.
- Publication-bias remedies proposed alongside: incentivize publication of negative outcomes, support independent replication studies, create a negative-results database analogous to ClinicalTrials.gov, and link raw data to publications.

**Decision rule**

- Deploy in review of any animal or preclinical manuscript: ask for the four items by name and treat their absence as an unresolved methodological gap, not a formatting nit.
- Deploy in an expert report when a causation opinion rests on animal data — the NXY-059 result lets you argue that unreported randomization and blinding predict overstated effects, which is a quantitative argument, not an aesthetic one.
- Deploy in an editorial or protocol review to justify a submission checklist with page-number pointers, which is the paper's concrete, low-cost recommendation.

**Failure modes**

- Reporting is not rigour. A well-designed study can be badly reported, and the paper concedes this; conversely a checkbox can be ticked by a study that randomized badly.
- Checklist mandates have a mixed track record: ARRIVE was published in 2010 and subsequent audits found journals largely failed to enforce it and reporting improved little, so "adopt a checklist" is not self-executing.
- The evidence base for the bias link is dominated by stroke and a handful of neurological models; generalization to all preclinical fields is an extrapolation.
- The Cancer Research audit is a single journal in a single year (2010) and is now old; a hostile reader will say practice has moved on.
- The consensus is a workshop product with 36 authors including journal editors, industry, and NIH staff — a critic can frame it as institutional advocacy rather than empirical finding.

**Mitigations**

- Ask for the underlying documents, not the statement: the randomization schedule, the blinding log, the prospective exclusion criteria. Reporting becomes rigour when it is auditable.
- Pair the checklist demand with an enforcement mechanism — editorial verification before acceptance, which is Vaux's parallel recommendation in the same year.
- Confine the bias claim to the domains where meta-epidemiological evidence exists (stroke and the neurological models cited) and state the extrapolation explicitly rather than letting an opponent expose it.
- Cite the audit as establishing a baseline that the manuscript at hand must now beat, and ask the authors for their own reporting rate rather than defending the 2010 numbers.
- Rest the argument on the NXY-059 meta-analysis, which is empirical, and treat the workshop consensus as the policy conclusion drawn from it.

**What it kills in review**

- An animal study that reports N per group but never states how N was chosen — under this paper that is a defect, and the Cancer Research audit shows it is the modal defect.
- Post hoc exclusion of animals ("removed for poor health," "excluded as outliers") with no prospectively defined rule and no attrition accounting, which the paper identifies as a direct false-positive generator.
- A litter-based or cage-based design analyzed as though each pup or each sample were an independent replicate.

---

## Know when your numbers are significant

**Citation stub:** Vaux DL | Nature | 2012;492(7428):180-181 | doi:10.1038/492180a | PMID 23235861

**One-line claim:** Experimental biology routinely computes error bars and P values from technical replicates of a single experiment, which is arithmetically meaningless because N = 1, and journals continue to publish it.

**Core mechanics**

- The specific published failures Vaux names: figures with error bars that do not say what they describe; error bars and P values attached to a single "representative" experiment; and s.e.m. and P values computed from triplicates within one experiment.
- The governing rule: statistics and error bars are for independent data only, never for identical replicates within a single experiment. If a single representative experiment is shown, N = 1 and statistics do not apply.
- The policy failure: Nature adopted a policy eight years earlier (2004) requiring papers with error bars to describe what the error bars represent, and Vaux writes that it remains common to find these and other basic errors in most biology journals — Nature included. His inference is blunt: authors, reviewers, and editors either cannot comprehend the statistics or did not read the paper carefully, or both.
- s.d. — the typical difference between each value and the mean. Formula given: s.d. = √(∑(x − mean)² / (N − 1)). Use: describing how broadly the sample values are distributed. It is a *descriptive* statistic.
- s.e.m. — an estimate of how variable the *means* will be if the experiment is repeated multiple times. Formula given: s.e.m. = s.d./√N. Use: inferring where the population mean lies, or whether sets of samples come from the same population. It is an *inferential* statistic and requires independent data.
- 95% CI — with 95% confidence the population mean lies in this interval. Formula given: CI = mean ± s.e.m. × t(N−1). Use: inferring where the population mean lies and comparing two populations. Also inferential.
- Independent data are values from separate experiments of the same type that are not linked; replicate data are values from experiments where everything is linked as much as possible, and serve only as an internal check on experimental performance. Replicate spread might tell you how good the pipetting was; it has no bearing on the hypothesis being tested.
- Sampling error is expected and calculable, and Vaux insists biologists know the expected magnitude: for binomial outcomes such as live/dead cell counts the expected s.d. is √(N × p × (1 − p)); for Poisson outcomes such as cells per field the expected s.d. is √mean. Sampling error that is too small can reveal bias in the data; too large reveals problems with the conduct of the experiment.
- Vaux's checklist for authors: figure legends must state the number of independent data points; where replicates were performed, only the mean of the replicates is shown, as a single independent data point; no statistics are shown for replicates; descriptive statistics (range, s.d.) only when there are too many data points to visualize; inferential statistics (s.e.m., CI, P value) only when they make the result easier to interpret and do not distract from effect magnitude or biological significance; when N is 2 or 3, plot the individual independent data points and let readers interpret them; always show the full data set rather than withholding non-representative results.
- Vaux's rule for equivocal data: if the data are equivocal or the effect size is small, design an extra, mechanistically different experiment to test the hypothesis — do not repeat the same experiment until P falls below 0.05.
- The concession that bounds his argument: cell and molecular biology can probe a system in multiple independent ways and can often get by with N of three without sophisticated statistics. Watson and Crick's DNA structure paper contains no statistics, no error bars, and no large N.
- Vaux's checklist for journals: publish field-relevant guidelines for authors, reviewers, and editors; follow the Journal of Cell Biology in making a final check of all figures in accepted papers before publication; refuse to publish papers containing fundamental errors and readily publish corrections; engage statistically literate reviewers and editors who can verify the process; and require numerical data to be supplied either in the paper or as linked, computer-interpretable files so readers can perform or confirm the analyses.
- No audit percentages: Vaux presents this as a reviewer's testimony and a set of rules, and cites Landis (2012) for the quantitative reporting-deficiency data rather than generating his own.

**Decision rule**

- Deploy in review of any cell, molecular, biochemical, or classical-genetics manuscript where a P value or s.e.m. appears under a Western blot, a flow plot, or a micrograph — ask what the N counts and whether those units are independent.
- Deploy in an expert report to attack a bench-science exhibit whose error bars derive from technical replicates, which converts an apparently quantitative figure into a single observation.
- Deploy in an editorial to argue for pre-publication figure checking, which is the one concrete enforcement mechanism Vaux proposes.

**Failure modes**

- Vaux offers no audit numbers of his own; the piece is a reviewer's assertion of frequency ("alarming," "still common") backed by citation to others, so a hostile reader can call the prevalence claim anecdotal.
- The blanket rule "no statistics for replicates" is contested. Technical and biological variance can both be modelled — a hierarchical or mixed-effects model uses replicate-level information legitimately rather than discarding it — so Vaux's rule is a safe heuristic, not the only correct analysis.
- "N of three without sophisticated statistics" invites the opposite abuse: three independent experiments with a large claimed effect and no interval estimate is exactly the design that Button shows is most vulnerable to effect inflation.
- Vaux prescribes plotting individual points at N = 2 or 3 but gives no guidance on what inference, if any, is licensed from three points.
- The advice to run "an extra, mechanistically different experiment" rather than repeat is good epistemics and weak statistics — it does not control the multiplicity created by testing several different assays until one works.

**Mitigations**

- Cite Landis for the numbers (28% randomization, 2% blinding, 0% sample-size justification in the Cancer Research audit) and Kriegeskorte for the 42% fMRI figure; use Vaux for the rule, not the prevalence.
- State the rule in its defensible form: replicate-level spread must not be presented as if it estimated between-experiment variation. If the authors want to use both levels, require an explicitly specified hierarchical model.
- Pair Vaux with Button in review — demand both independent N and an effect estimate with an interval, so "N = 3, P < 0.05" cannot stand alone.
- Ask for the full data set and the individual points, which Vaux also demands; three plotted points let a reader judge consistency even where formal inference is unavailable.
- Require the "mechanistically different experiment" to be pre-specified as a confirmatory test, borrowing Landis's prospective-endpoint requirement, so the multiplicity is controlled rather than hidden.

**What it kills in review**

- Any figure whose error bars and P value come from triplicate wells, lanes, or fields within one experiment — this is N = 1 dressed as N = 3, and the reported P value has no sampling interpretation.
- A figure legend that says "mean ± s.e.m." without stating the number of independent experiments, which after the 2004 Nature policy is a straightforward reporting violation.
- A results section built on repeating one assay until P < 0.05, rather than on independent lines of evidence.

---

## Power failure: why small sample size undermines the reliability of neuroscience

**Citation stub:** Button KS, Ioannidis JPA, Mokrysz C, Nosek BA, Flint J, Robinson ESJ, Munafò MR | Nat Rev Neurosci | 2013;14(5):365-376 | doi:10.1038/nrn3475 | PMID 23571845

**One-line claim:** The median statistical power of studies in the neuroscience literature is 21%, which means a nominally significant neuroscience result is unlikely to reflect a true effect and, when it does, overstates its size.

**Core mechanics**

- Headline figure: median statistical power in neuroscience is **21%**. Derived from 49 meta-analyses drawn from 48 articles published in 2011, comprising 730 individual primary studies. Search on 2 February 2012 via Web of Science using "neuroscience" and "meta-analysis": 246 articles identified, 173 screened at full text, 91 assessed in detail, 48 included. Power computed per primary study against the corresponding meta-analytic summary effect at α = 0.05, using G*Power.
- Bimodality: 15 of 49 meta-analyses (31%) comprised studies with median power below 11%; 7 of 49 (14%) exceeded 90% average power; 28 of 49 (57%) had median study power below 31%. Almost 50% of studies had average power below 20%. The seven high-power meta-analyses were all broadly neurological and were built on small contributing studies — four of the seven contained no study with more than 80 participants. **Excluding those seven outliers, the median power falls to 18%.**
- Excess-significance test: the actual number of nominally significant studies (349) significantly exceeded the number expected (254), P < 0.0001 — direct evidence that the published record contains more positive results than the power of the studies can support.
- Neuroimaging subfield: median statistical power of studies of brain-volume abnormalities was **8%**, across 461 individual studies contributing to 41 separate meta-analyses drawn from eight articles published 2006–2009.
- Animal subfield: sex differences in water maze performance (k = 19, summary Cohen's d = 0.49) had median power **18%**; radial maze performance (k = 21, summary d = 0.69) had median power **31%**.
- Animal sample-size arithmetic: mean N was 22 animals (water maze) and 24 (radial maze), median 20 for both. Studies of that size can only detect d = 1.26 (n = 22) and d = 1.20 (n = 24) at 80% power, and d = 1.62 and d = 1.54 at 95% power — far larger than the meta-analytic effects. Achieving 80% power for the true effects would require 134 animals per study (water maze) and 68 (radial maze); 95% power would require 220 and 112. The total animals actually used across the contributing studies were 420 and 514 — more than a single adequately powered study would have needed.
- Overall range: average power in neuroscience is "probably no more than between ~8% and ~31%," and the authors state this is optimistic, since the summary effects used as the truth are themselves likely inflated by publication and selective-reporting bias.
- Positive predictive value: PPV = ([1 − β] × R) / ([1 − β] × R + α), where (1 − β) is power, α is the type I error and R is pre-study odds. Worked example with R = 0.25 (one effect in five truly non-null) and α = 0.05: at 20% power, PPV = 0.05/0.10 = **0.50** — half of claimed discoveries are wrong. At 80% power, PPV = 0.20/0.25 = **0.80**. PPV falls as power falls for any fixed R and α, and in exploratory fields such as much of neuroscience R is low to begin with.
- Winner's curse and effect inflation: whenever discovery requires crossing a threshold, the estimate that crosses it is inflated. Worked example: a true odds ratio of 1.20 in a study with 20% power will not reach significance at OR 1.00 or 1.20; only when random error pushes the estimate to, say, 1.60 does it become "significant" — so the discovered effect is the inflated one. Studies powered between ~8% and ~31% yield initial effect estimates inflated by **25% to 50%**.
- Replication consequence: a study attempting to replicate an effect that only barely reached p ≈ 0.05, using the same sample size as the original, has only ~50% power even if the original estimate were exactly correct. Power calculations for replication built on winner's-cursed effect sizes are therefore systematically over-optimistic.
- Vibration of effects: results move with analytic choices, and move most in small studies. A review of 241 fMRI studies found 223 unique analysis strategies — almost no pipeline occurred twice. Dropping three observations from a 12-sample study can shift an odds ratio from 1.00 to 1.50; the same manipulation in a very large study shifts it from 1.00 to 1.01.
- Supporting prior figures: a simulation of genetic association studies showed a typical dataset would generate at least one false positive almost 97% of the time; two efforts to replicate promising biomedical findings gave replication rates of 25% or less.
- Ethical framing: even a study achieving 80% power carries a 20% chance the animals were sacrificed without detecting the true effect; at 20–30% average power the waste is the dominant outcome. Underpowered research conflicts with the three Rs.
- Proposed remedies (the paper's Box 2): perform an a priori power calculation and, if constrained, say so explicitly and carry the limitation into interpretation; disclose methods and findings transparently, including the move from failed confirmatory analyses to exploratory ones; pre-register the protocol and analysis plan (Open Science Framework); make study materials and raw data available; and work collaboratively in consortia to pool sample size and to replicate. The recommended disclosure sentence: "We report how we determined our sample size, all data exclusions, all data manipulations, and all measures in the study." The paper also points to CONSORT, PRISMA, ARRIVE, the EQUATOR Network, and the CAMARADES ten-item quality checklist, noting the CAMARADES checklist was not yet widely used in primary studies.

**Decision rule**

- Deploy in review whenever a manuscript reports a positive finding without an a priori power calculation — the 21% median plus the PPV formula converts "underpowered" from an adjective into a computed probability that the claim is false.
- Deploy in an expert report to attack the magnitude of an effect an opposing expert relies on: a small significant study's effect estimate is expected to be inflated by 25–50%, so the study cannot support the effect size it reports even if the direction is real.
- Deploy against a failed-replication argument in either direction: a same-size replication of a p ≈ 0.05 finding has ~50% power, so failure to replicate is weak evidence of absence and success is weak evidence of presence.
- Deploy in protocol review or IACUC/IRB settings using the water-maze arithmetic: 420 animals spent across underpowered studies versus 134 in one adequately powered study is an ethics argument with numbers attached.

**Failure modes**

- The power estimates depend on meta-analytic summary effects being the truth, and the authors concede those summaries are themselves inflated — by publication bias, by small-study effects, and by random-effects models applied despite asymmetry. The authors argue this makes their estimate conservative; a critic can argue it makes it uninterpretable.
- The 21% figure is a median across heterogeneous meta-analyses with a strongly bimodal distribution, so it describes no particular study. Quoting it as "neuroscience studies have 21% power" overstates what a median of medians licenses.
- Published correspondence in the same journal contested the framing — Bacchetti argued that small sample size is not the real problem and that post hoc power framing misstates the inferential issue, and Quinlan defended small-scale science; Button and colleagues replied. The dispute is on the record and an opposing expert will find it.
- The animal-model conclusion rests on only two meta-analyses (water maze and radial maze), and the authors say explicitly that one should be cautious extrapolating from that.
- The whole analysis is confined to questions that have been meta-analyzed, which biases toward mature, contested literatures and away from novel work.

**Mitigations**

- Use the direction of the bias, not just its existence: inflated summary effects make computed power *too high*, so the true figure is lower. State that explicitly and the concession becomes an argument.
- Do not quote the median as a property of an individual study. Use the PPV formula on the study in front of you, with its own power and a stated pre-study odds, and show the answer's sensitivity to R.
- Cite the correspondence yourself and answer it: the paper's core arithmetic (PPV, winner's curse, ~50% power for same-size replication) is not disputed by those critiques, which target the interpretation of median power rather than the mathematics.
- Present the animal figures as an illustration of the sample-size arithmetic (22 animals detect only d ≥ 1.26 at 80% power), which is a fact about the design, not an inference from two meta-analyses.
- Where no meta-analysis exists, fall back on the design-level statement: report the minimum detectable effect at 80% power for the actual N, which requires no literature at all.

**What it kills in review**

- A "significant" small study offered as evidence for the *magnitude* of an effect — the winner's curse means the reported effect is expected to be 25–50% too large.
- A replication attempt powered on the original study's effect estimate, presented as a fair test; it is not, and a null result from it is close to uninformative.
- A negative small study presented as evidence of no effect, when at 8–31% power the study was never capable of detecting the effect it claims to exclude.

---

## Weak statistical standards implicated in scientific irreproducibility

**Citation stub:** Check Hayden E | Nature news, published online 11 November 2013 | doi:10.1038/nature.2013.14131 | not indexed in PubMed

**One-line claim:** Valen Johnson's uniformly most powerful Bayesian tests show that P ≤ 0.05 corresponds to Bayes factors of only 3–5 — weak evidence — and that as many as 17–25% of findings meeting that cutoff are probably false.

**Core mechanics**

- The comparison problem: frequentist tests measure how unlikely a finding is to occur by chance; Bayesian tests measure the likelihood that a hypothesis is correct given the data. The two had not been compared directly because they ask different questions.
- Johnson's method: because Bayesian tests require the tester to specify an alternative hypothesis — a subjective step — Johnson constructed a "uniformly most powerful" Bayesian test that defines the alternative in a standard way, one that in his words "maximizes the probability that the Bayes factor in favor of the alternate hypothesis exceeds a specified threshold." The threshold can be chosen so that the Bayesian and frequentist tests reject the null for the same test results, making P values and Bayes factors directly comparable.
- The result: a P value of 0.05 or less — the conventional evidence standard in fields including social science, where non-reproducibility is a recognized problem — corresponds to Bayes factors of between **3 and 5**, which are conventionally considered weak evidence.
- The false-finding claim: as many as **17–25%** of findings meeting that cutoff are probably false. Hayden's headline states it as one-quarter of studies meeting the commonly used statistical cutoff may be false.
- The proposed shift in threshold: Johnson advocates a more stringent standard of **P ≤ 0.005**. His empirical support: "Very few studies that fail to replicate are based on P values of 0.005 or smaller."
- The attribution claim: Johnson holds that use of the 0.05 standard may account for most of the problem of non-reproducibility in science — more than biases and more than scientific misconduct.
- Independent endorsement of the specific novelty: Eric-Jan Wagenmakers (Amsterdam) — "It shows once more that standards of evidence that are in common use throughout the empirical sciences are dangerously lenient." He locates the contribution precisely: earlier arguments centred on P-hacking, that is, abusing standard procedures to get the desired result, whereas "the Johnson paper shows that there is something wrong with the P value itself."
- The practical objection recorded in the piece: reaching a 0.005 cutoff requires more subjects, hence more time and money, and researchers are wedded to 0.05 — the mindset is hard to change.
- Ioannidis, quoted: "The family of Bayesian methods has been well developed over many decades now, but somehow we are stuck to using frequentist approaches. I hope this paper has better luck in changing the world."
- Underlying source: Johnson VE, Proc Natl Acad Sci USA (2013), doi:10.1073/pnas.1313476110. Prior calls for more stringent tests are cited to Ioannidis, Tarone & McLaughlin, Epidemiology 2011;22:450-456.

**Decision rule**

- Deploy when an opposing expert treats P < 0.05 as the threshold of scientific proof: the answer is that a P at the cutoff corresponds to a Bayes factor of 3–5, which is weak evidence by the standards of the Bayesian literature.
- Deploy in review or editorial to argue for a two-tier convention — 0.005 for discovery claims, 0.05 for suggestive findings requiring replication.
- Deploy in cross-examination to attach a number to reproducibility: 17–25% of results at the conventional cutoff are probably false.

**Failure modes**

- This is a news report of a single PNAS paper, not a systematic review or a peer-reviewed analysis in its own right; cite Johnson's PNAS paper for the claim and Hayden only for the framing and the reactions.
- The 17–25% figure is model-dependent: it follows from Johnson's specific uniformly-most-powerful construction and its implied prior odds, and different alternative specifications give different answers. Johnson's UMP construction was itself contested by Bayesian statisticians who argue the choice of alternative drives the numeric result.
- Lowering the threshold to 0.005 does not touch selective reporting, optional stopping, or circular analysis; a P-hacked 0.005 is no better than a P-hacked 0.05, and Wagenmakers's framing (that the P value itself is the problem) can obscure that the two problems are additive.
- The 0.005 proposal is actively disputed. The later "Redefine statistical significance" campaign made the same recommendation and drew a substantial published rebuttal arguing that a fixed lower alpha is arbitrary and that alpha should be justified per study rather than redefined by convention.
- Requiring 0.005 raises sample sizes substantially, which in fields with severe recruitment constraints trades a false-positive problem for a false-negative one.

**Mitigations**

- Cite Johnson VE, PNAS 2013 as the authority and use Hayden for the quotations and the reception; do not rest a report on a news item.
- Present the number as a range with its assumption attached — "under Johnson's uniformly most powerful Bayesian test, 17–25%" — rather than as an unconditional fact.
- Pair the threshold argument with the design arguments from Landis, Button, and Kriegeskorte, so the opinion does not depend on the cutoff alone.
- Frame the recommendation as Johnson's own — a stricter threshold for *discovery claims* — and acknowledge the "justify your alpha" counter-position rather than being confronted with it.
- Where sample size is genuinely constrained, shift the demand from a lower alpha to pre-registration plus an interval estimate, which achieves the same protection without demanding subjects that do not exist.

**What it kills in review**

- The claim that a P value just under 0.05 constitutes strong evidence for a hypothesis — on the comparable Bayesian scale it is a Bayes factor of 3–5, which is weak.
- An expert report that equates "statistically significant" with "scientifically established," when between one in six and one in four such findings are probably false.
- A discovery claim resting on a single 0.04 result in a field with a known replication problem, offered without replication or pre-registration.

---

## Scientific method: Statistical errors

**Citation stub:** Nuzzo R | Nature | 2014;506(7487):150-152 | doi:10.1038/506150a | PMID 24522584

**One-line claim:** P values are neither as reliable nor as objective as scientists assume, because they cannot answer the question researchers actually ask — the odds that a hypothesis is true — and that answer depends on the plausibility of the hypothesis before the experiment.

**Core mechanics**

- The Motyl case: in 2010 Matt Motyl, a psychology PhD student at the University of Virginia, found in data from nearly 2,000 people that political moderates saw shades of grey more accurately than either left-wing or right-wing extremists — extremists "quite literally see the world in black and white." The results were "plain as day"; the hypothesis was "sexy" and "the data provided clear support." The P value was **0.01**, conventionally read as "very significant," and publication in a high-impact journal seemed within reach.
- The collapse: sensitive to reproducibility concerns, Motyl and his adviser Brian Nosek replicated the study. With the extra data the P value came out as **0.59** — not close to the conventional 0.05. The effect had disappeared. The problem lay neither in the data nor in the analyses, but in the P value itself.
- The correct expectation, which nobody had: the probability of replicating the original result was not 99%, as most would assume, but closer to **73%** — or only **50%** if he wanted another "very significant" result. Motyl's failure to replicate was about as surprising as calling heads and getting tails.
- The false-discovery arithmetic (Goodman's rule-of-thumb conversion): a P value of **0.01 corresponds to a false-alarm probability of at least 11%**, depending on the underlying probability that a true effect exists; a P value of **0.05 raises that chance to at least 29%**. Motyl's finding therefore had a greater than one-in-ten chance of being a false alarm from the outset.
- Berger's odds-based table (the "Probable cause" graphic, sourced to Sellke, Bayarri and Berger, Am Stat 2001;55:62-71). Three prior-plausibility scenarios, each shown at P = 0.05 and P = 0.01:
  - **The long shot**, 19-to-1 odds against (5% prior chance of a real effect): P = 0.05 leaves only an **11%** chance of a real effect (89% no real effect); P = 0.01 leaves **30%** (70% no real effect).
  - **The toss-up**, 1-to-1 odds (50/50): P = 0.05 gives **71%** chance of a real effect (29% no real effect); P = 0.01 gives **89%** (11% no real effect).
  - **The good bet**, 9-to-1 odds in favour (90% prior): P = 0.05 gives **96%** (4% no real effect); P = 0.01 gives **99%** (1%).
- The prior-odds argument in plain form: a P value summarizes the data assuming a specific null hypothesis and cannot work backwards to make statements about the underlying reality. That requires a second input — the odds that a real effect was there in the first place. Ignoring it is like waking with a headache and concluding you have a rare brain tumour: possible, but so unlikely that it requires far more evidence to displace an everyday explanation such as an allergic reaction. The more implausible the hypothesis — telepathy, aliens, homeopathy — the greater the chance an exciting finding is a false alarm, whatever the P value.
- Ioannidis 2005: epidemiologist John Ioannidis of Stanford suggested in PLoS Medicine that most published findings are false; since then a string of high-profile replication problems has forced scientists to rethink how they evaluate results. Ioannidis was, at the time of writing, mining PubMed to see how authors across fields use P values — "A cursory look at a sample of recently published papers is convincing that P values are still very, very popular."
- Goodman quotes — Steven Goodman, physician and statistician at Stanford: "**The P value was never meant to be used the way it's used today.**" Also: "Change your statistical philosophy and all of a sudden different things become important... Then 'laws' handed down from God are no longer handed down from God. They're actually handed down to us by ourselves, through the methodology we adopt." And: "The wake-up call is that so many of our published findings are not true"; "The problems that statisticians have predicted are exactly what we're now seeing. We just don't yet have all the fixes." Stephen Ziliak, separately: "P values are not doing their job, because they can't."
- Historical mechanism of the error: Fisher introduced the P value in the 1920s as an informal way to judge whether evidence was worth a second look — one part of a fluid, non-numerical process blending data and background knowledge. Neyman and Pearson built a rival rule-based framework in the late 1920s with power, false positives and false negatives, and pointedly left the P value out. Textbook authors, many of them non-statisticians who understood neither system thoroughly, welded Fisher's easy-to-calculate P value into Neyman and Pearson's rule-based system — which is when P = 0.05 became enshrined as "statistically significant."
- Effect size versus significance: a study of more than 19,000 people showed that people who meet their spouses online are less likely to divorce (P < 0.002) and more likely to have high marital satisfaction (P < 0.001). The effects were tiny — the divorce rate moved from **7.67% to 5.96%**, and happiness from **5.48 to 5.64 on a 7-point scale**. Geoff Cumming's term for pouncing on small P values while ignoring magnitude is the "seductive certainty of significance": "We should be asking, 'How much of an effect is there?', not 'Is there an effect?'"
- P-hacking: Uri Simonsohn's term for trying multiple things until you get the desired result, even unconsciously; also known as data-dredging, snooping, fishing, significance-chasing and double-dipping. Simulations show that changes in a few data-analysis decisions can raise the false-positive rate in a single study to **60%**. An analysis found many published psychology papers report P values clustering suspiciously around 0.05, exactly as expected if researchers fished until they found one. Practices like these turn exploratory findings, which should be treated sceptically, into what look like sound confirmations that vanish on replication.
- Reform proposals recorded in the piece: (1) always report **effect sizes and confidence intervals**, which convey what a P value does not — the magnitude and relative importance of the effect (Cumming); (2) **Bayesian methods**, which make it comparatively easy to incorporate what is known about the world and to calculate how probabilities change as evidence arrives, at the cost of admitted subjectivity; (3) an **ecumenical approach** — try multiple methods on the same data, and when they disagree, treat the disagreement as a prompt to find out why (Senn); (4) **full disclosure** — Simonsohn's "P-certified, not P-hacked" statement: "We report how we determined our sample size, all data exclusions (if any), all manipulations and all measures in the study"; (5) **two-stage analysis, or "preregistered replication"** (Gelman) — run two small exploratory studies without worrying about false alarms, then decide exactly how to confirm the findings, publicly pre-register that intention in a database such as the Open Science Framework, run the replications, and publish both together, keeping exploratory and confirmatory analyses labelled and separate.
- The framing conclusion: Richard Royall's three questions a scientist might ask after a study — "What is the evidence?", "What should I believe?", "What should I do?" No single method answers all three. Goodman: "The numbers are where the scientific discussion should start, not end."
- Reform has been slow and the culture is entrenched: the basic framework has been virtually unchanged since Fisher, Neyman and Pearson; John Campbell complained as editor of the Journal of Applied Psychology in 1982 that "it is almost impossible to drag authors away from their p-values, and the more zeroes after the decimal point, the harder people cling to them"; Kenneth Rothman discouraged P values in Epidemiology from 1989, but left in 2001 and P values have since returned.

**Decision rule**

- Deploy on cross when an expert says a P value of 0.01 means a 1% chance the result is a false alarm — that is the single most common statistical misstatement by qualified witnesses, and the Sellke/Berger table gives you the correct numbers for three prior scenarios.
- Deploy in review when a manuscript pairs an implausible mechanism with a marginal P value: the prior-odds argument shows the posterior probability of a real effect is low regardless of the P value.
- Deploy in an editorial to justify requiring effect sizes with intervals, a disclosure statement, and separation of exploratory from confirmatory analyses.
- Deploy the Motyl narrative in a report or at trial where a concrete story is more effective than a formula: P = 0.01 on nearly 2,000 subjects, P = 0.59 on replication, same investigator, same hypothesis.

**Failure modes**

- The 11% and 29% false-alarm figures are lower bounds computed under a specific Bayesian framework — the Sellke–Bayarri–Berger calibration, which places a point mass on the null and takes the most favourable alternative. Statisticians who reject point-null priors reject the calibration.
- The prior-odds argument requires a prior. In an expert-witness setting the choice of prior is contestable, and an opponent will argue you selected one to reach your conclusion.
- This is a news feature, not primary research; every number in it traces to a cited source and should be cited to that source.
- The Motyl example is a single anecdote from psychology, and an opposing expert will say it says nothing about the field at issue.
- The reform menu is internally inconsistent — Bayesian methods, confidence intervals, ecumenical multi-method analysis, and pre-registration solve different problems, and the piece does not adjudicate between them. Notably, confidence intervals are mathematically dual to P values and carry the same sampling variability, so "report CIs instead" is not by itself a fix.

**Mitigations**

- Present the figures as lower bounds under a stated calibration and give the sensitivity: at 50/50 prior odds P = 0.05 still leaves 29% chance of no real effect, so even the most favourable prior does not rescue the conventional cutoff.
- Do not pick a single prior — present the table's three scenarios and let the fact-finder see that the conclusion changes with plausibility, which is itself the point being made.
- Cite Sellke/Bayarri/Berger (Am Stat 2001) for the calibration, Ioannidis (PLoS Med 2005) for the false-findings claim, and Simmons/Simonsohn for the 60% false-positive simulation; use Nuzzo for the synthesis and the quotations.
- Anchor the anecdote to the arithmetic: Motyl's expected replication probability was 73%, not 99%, so the collapse was predictable from the original P value alone — that generalizes beyond psychology.
- Rank the reforms rather than reciting them: pre-registration and full disclosure address P-hacking; effect sizes with intervals address magnitude; Bayesian calibration addresses the false-alarm rate. Say which defect you are attacking.

**What it kills in review**

- The statement, in a manuscript or an expert report, that "P = 0.01, so there is a 1% probability this result is due to chance" or "a 99% probability the effect is real" — the P value cannot work backwards to a statement about reality.
- A result reported only as significant, with no effect size, where the actual magnitude is trivial — the online-dating study moved divorce from 7.67% to 5.96% at P < 0.002.
- An exploratory analysis presented as confirmatory, which is the mechanism by which P-hacking reaches print and the specific thing two-stage pre-registration is designed to prevent.

---

## The fickle P value generates irreproducible results

**Citation stub:** Halsey LG, Curran-Everett D, Vowler SL, Drummond GB | Nat Methods | 2015;12(3):179-185 | doi:10.1038/nmeth.3288 | PMID 25719825

**One-line claim:** The P value varies so widely from sample to sample that, unless statistical power is very high, it carries almost no information about what a replication would find — making it a direct cause of irreproducibility rather than a safeguard against it.

**Core mechanics**

- The simulation setup: two normally distributed populations, A and B, with a true difference between the means of **0.5** (the true effect size) and a standard deviation of **1** in each population. Samples drawn at random, compared with a two-sample two-tailed t-test.
- The four-replicate demonstration (n = 10 per group, four simulated experiments on the *same* two populations). Estimated effect size and P value: **1.46 (P = 0.005); −0.08 (P = 0.82); 0.08 (P = 0.85); 0.74 (P = 0.09)**. Same populations, same true effect, same design — one result would be published as highly significant, two point the wrong way, one is a near miss.
- Sample size, theoretical power, and empirical power (1,000 simulated comparisons each): n = 10 → 18% theoretical power, 186/1,000 significant; n = 30 → 48%, 469/1,000; n = 64 → 80%, 819/1,000; n = 100 → 94%, 948/1,000. Counts at or below P = 0.001 / 0.01 / 0.05 / 1 respectively: n = 10: 6, 53, 186, 1,000; n = 30: 61, 245, 469, 1,000; n = 64: 316, 604, 819, 1,000; n = 100: 598, 839, 948, 1,000.
- The replication predictions, which are the paper's operative numbers: if a study obtains **P = 0.03**, there is a **90% chance a replicate returns a P value somewhere between 0 and 0.6** (90% prediction interval), and the chance that the replicate gives P < 0.05 is only **56%**. If a single replicate returns **P = 0.05**, there is an **80% chance a repeat returns P between 0 and 0.44**, and a 20% chance P is even larger — regardless of the study's statistical power.
- Dependence on power: the P value does not reliably measure evidence against the null unless power is very high (>90%). Even near 90% power the P value is not stable. Only at power of at least 90% is a repeat experiment likely to return a similar P value — and at that point, the authors note, the effect is so clear that statistical inference is probably unnecessary.
- Power in the wild: most scientific studies have much less than 80% power — often around 50% in psychological research and averaging **21% in neuroscience** (citing Button et al.). A medium effect size of 0.5 with 30 per group gives only **49%** power — reproduced as printed, the paper's running text giving 49% for the same n = 30 simulation its figures label 48%. Weak power comes from small samples — encouraged in animal work for ethical reasons but increasing sample variability — or from designing to previously published, inflated effect sizes.
- The either-or framing and its limit (Box 1): power plus a dichotomous read of P tells you how often replicates will be called significant — at 80% power, about 80 of 100 replicates. That is the *only* sense in which power quantifies repeatability, and it is flawed, because the strength of evidence against the null is a continuous function of the magnitude of P. In the real world power is not known, only estimated.
- Effect-size exaggeration (winner's curse): when power is low, a low P value occurs only when the sample drawn is relatively extreme, and such samples give an exaggerated impression of the difference between the populations. Among simulations that reached P < 0.05, the estimated effect size exceeded the true 0.50 in **100% of simulations at n = 10 (18% power), 97% at n = 30 (48% power), 64% at n = 64 (80% power), and 55% at n = 100 (94% power)**.
- The spread of "significant" effect estimates, largest and smallest among simulations with P < 0.05: n = 10 → 1.76 and 0.68; n = 30 → 1.23 and 0.44; n = 64 → 1.03 and 0.32; n = 100 → 1.07 and 0.28. Against a true effect of 0.50, the small-sample significant results overstate it by up to 3.5-fold.
- Precision improves with N: 1,000 simulated comparisons at each sample size show both the range and the scatter of the 95% CI widths falling as N rises from 10 to 30 to 64 to 100 — the estimate becomes both narrower and more consistent, which the P value does not.
- The recommendation: discard the P value and report **effect size estimates with their 95% confidence intervals**, aided by graphical presentation. Effect size answers the question scientists actually ask — how big is the difference, how strong is the relationship — and the 95% CI shows the uncertainty by giving the range within which the true effect is likely to lie. Effect sizes and CIs can be defined for goodness of fit, correlation, and proportions as well as mean differences; software is readily available; and unlike P values they can be combined across studies by meta-analysis to obtain more accurate effect estimates.
- Adjacent recommendations: decide before analysis what effect size would be important in context; use bootstrap and permutation methods for the small samples common in biology; and replace power analysis with "planning for precision," which computes the sample size needed for the effect estimate to reach a defined degree of precision.
- The scope of the problem: the authors call for re-examining and, where possible, replicating the vast body of already-published work that rests on P values, noting that poorly reproducible studies impede and misdirect science, may do harm if applied therapeutically, and may discourage funding of future research.

**Decision rule**

- Deploy whenever an argument depends on the *specific value* of a P value — that P = 0.001 is stronger than P = 0.04, or that a replication's higher P value contradicts the original. The prediction intervals show a single P value barely constrains the next one.
- Deploy in review to require effect size and 95% CI reporting, with the P value demoted, and to require a statement of what effect size would have been important.
- Deploy against an opposing expert who treats a failed replication as proof the original was wrong, or a successful one as confirmation: at typical power, both outcomes were substantially likely either way.

**Failure modes**

- The central recommendation is contested on mathematical grounds: a 95% confidence interval and a P value are duals computed from the same data, so the CI's endpoints "dance" from replicate to replicate exactly as the P value does. Switching to CIs improves what is displayed — magnitude and precision — but does not reduce sampling variability, and critics have made this point directly.
- The prediction-interval results are simulations on two well-behaved normal populations with known parameters. Real data are non-normal, clustered, and censored, and a hostile reader will say the demonstration is a textbook illustration rather than evidence about any real study.
- "P is fickle unless power exceeds 90%" is close to self-defeating, since the authors concede that where power is that high the effect is obvious enough that inference is unnecessary — which leaves no regime in which the P value is both needed and reliable. That is rhetorically strong and practically unhelpful.
- The variability of P across replicates is not news to statisticians and has been in the literature for years; the paper's own citations acknowledge this. It is a pedagogical intervention, not a discovery.
- "Planning for precision" and effect-size-first reporting do not by themselves control multiplicity, selective reporting, or circular analysis — the defects the other six sources document.

**Mitigations**

- State the duality plainly and shift the argument to what the CI *displays*: the range of effects compatible with the data, including whether clinically important effects remain in play, which a P value hides. That advantage survives the duality objection intact.
- Point out that the simulation is the most favourable possible case — normal populations, correct model, no multiplicity, no selective reporting. Real data can only be worse, so the demonstration is a floor on the variability, not a ceiling.
- Use the practical form of the claim rather than the absolute one: at the powers actually observed in biomedicine (21% median in neuroscience, 49% for d = 0.5 with n = 30), a single P value near 0.05 predicts almost nothing about the next study.
- Cite the paper for the specific quantities — the P = 0.03 → 0–0.6 prediction interval, the 56% and 80% figures, the effect-inflation percentages — rather than for the general proposition, which is where its added value lies.
- Pair Halsey with Landis and Kriegeskorte in any full critique, so the statistical-reporting reform is coupled to design and analysis reform.

**What it kills in review**

- A discussion section that treats a difference between P = 0.04 and P = 0.06 across two arms, two timepoints, or two studies as a substantive finding — the sampling variability of P swamps that difference.
- A claim of confirmation or refutation based on whether a replication crossed 0.05, when a P = 0.03 original predicts a replicate below 0.05 only 56% of the time.
- An effect size taken at face value from a small significant study: at n = 10 with 18% power, every significant simulation overestimated the true effect, with the largest overestimate 3.5 times the truth.

---

## Using this module against an opposing expert

- **They say:** "The P value was 0.01, so there is only a 1% chance this result is a false alarm." **You answer with Nuzzo (Nature 2014;506:150-152)** and the Sellke–Bayarri–Berger calibration reproduced there: a P of 0.01 corresponds to a false-alarm probability of at least 11%, and 0.05 to at least 29%. If the underlying hypothesis was a long shot — 19-to-1 odds against — then P = 0.05 leaves only an 11% chance of a real effect and P = 0.01 only 30%. Then hand them Motyl: P = 0.01 in nearly 2,000 subjects, P = 0.59 on replication by the same investigator.

- **They say:** "This finding is statistically significant, therefore it is scientifically established." **You answer with Check Hayden (Nature news, 11 November 2013, doi:10.1038/nature.2013.14131)** and Johnson's underlying PNAS analysis: on a directly comparable Bayesian scale, P ≤ 0.05 corresponds to a Bayes factor of only 3 to 5 — weak evidence — and 17–25% of findings meeting that cutoff are probably false. Johnson's own observation is the follow-up question: very few studies that fail to replicate were based on P values of 0.005 or smaller. Ask whether their study met 0.005.

- **They say:** "The study was small, but it found a large and significant effect, which makes the effect more impressive, not less." **You answer with Button et al. (Nat Rev Neurosci 2013;14:365-376)**: that is the winner's curse, and it is backwards. Studies powered between ~8% and ~31% produce effect estimates inflated by 25% to 50%, because in a low-powered design only a chance-inflated estimate can cross the significance threshold. **Reinforce with Halsey et al. (Nat Methods 2015;12:179-185)**: in simulations at n = 10 with 18% power, 100% of the significant results overestimated the true effect of 0.50, with estimates running as high as 1.76.

- **They say:** "The replication failed, so the original finding was wrong" — or the mirror image, "the replication succeeded, so the finding is confirmed." **You answer with Halsey**: an original result of P = 0.03 predicts a replicate P anywhere from 0 to 0.6 with 90% probability, and gives only a 56% chance the replicate falls below 0.05. **And with Button**: a replication using the same sample size as an original that barely reached p ≈ 0.05 has only about 50% power even if the original estimate were exactly right. Neither outcome carries the weight they are placing on it.

- **They say:** "The imaging study identified a region showing a significant difference in the plaintiff's brain." **You answer with Kriegeskorte et al. (Nat Neurosci 2009;12:535-540)**: ask whether the region was defined from the same data used to test it. In their simulation, an ROI defined by rigorous, multiple-comparison-corrected mapping on contrast A − D produced a spuriously significant A − B difference — ground truth exactly zero — in 20 of 100 runs at P < 0.05 and 9 of 100 at P < 0.01. And in their audit, 42% of 134 fMRI papers in Nature, Science, Nature Neuroscience, Neuron, and the Journal of Neuroscience contained at least one such analysis. Then ask what the effect is in independent data; in their own worked example, task decoding fell from above 90% to chance.

- **They say:** "This is a peer-reviewed animal study published in a reputable journal, so the design was adequate." **You answer with Landis et al. (Nature 2012;490:187-191)**: peer review does not police this. In 100 animal papers published in Cancer Research in 2010, only 28% reported random allocation, 2% reported blinded observers, and none stated how the number of animals per group was determined. Ask which of the four core items — randomization, blinding, sample-size estimation, data handling and exclusions — the study reports, and note the NXY-059 meta-analysis: stroke studies that did report randomization, allocation concealment, or blinded outcome assessment reported significantly *smaller* effects than those that did not.

- **They say:** "The bench data show a highly significant difference — see the error bars and the P value." **You answer with Vaux (Nature 2012;492:180-181)**: ask what the N counts. If the error bars and P value come from triplicate wells or lanes within one experiment, N = 1 and statistics do not apply; replicate spread measures pipetting fidelity and has no bearing on the hypothesis. Nature has required figures to state what their error bars represent since 2004, and Vaux's point is that the requirement is routinely ignored.

---

## Cargo cult science: the integrity rules stated as procedure

**Citation stub:** Feynman RP | Eng Sci | 1974;37(7):10-13 | https://resolver.caltech.edu/CaltechES:37.7.CargoCult | no DOI, no PMID | reference 1100. Companion: reference 1101 (Rogers Commission, Appendix F). Verified strings and limits: `feynman-scientific-integrity.md` (master in `ABOUT ME/references/`, owned by `causal-bias-audit`). Full text read November 6, 2026.

**One-line claim:** the defects this module quantifies were named as rules of conduct in 1974, and each rule maps to a checkable item.

**Core mechanics, each with its pin**
- Publication bias, defined in one clause: "publication probability depends upon the answer. That should not be done" (p 12). Rule: decide to publish "whichever way it comes out."
- Complete reporting: "report everything that you think might make it invalid" and "put down all the facts that disagree with it" (p 11). This is CONSORT and STROBE limitations reporting, stated as duty.
- HARKing and overfitting: a theory must make "something else come out right, in addition," not only the things that suggested it (p 11). Same logic as Kriegeskorte's double dipping above.
- Replication before extension: a student had to "repeat in her laboratory the experiment of the other person" before changing a condition (p 12).
- The control experiment: Young's 1937 rat corridor, which found every cue the rats used (texture, smell, light, the sound of the floor) and was then ignored (p 13).
- The decline effect: parapsychology effects shrank as techniques improved "until they gradually disappear" (p 13).
- Anchoring on an accepted value: the electron-charge measurements after Millikan crept upward because results far from his value were searched for errors and results near it were not (p 12).
- Base rates against asserted reliability: reference 1101, 121 failures in nearly 2,900 rocket flights against a management estimate of 1 in 100,000.

**Decision rule:** cite Feynman for the rule; cite this module's quantitative sources for the size of the problem. Never cite him alone.

**Failure mode and mitigation:** a reviewer or judge may read the citation as appeal to authority. Mitigation: one Feynman citation per section, beside the empirical source.

**What it kills in review:** "we report the analyses that reached significance" (publication-by-answer); a model validated only on the data that built it; an extension of a result never reproduced in the authors' hands.
