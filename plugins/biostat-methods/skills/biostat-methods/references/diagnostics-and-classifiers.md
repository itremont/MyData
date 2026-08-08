# Diagnostic testing and classifier evaluation

Four columns that run from prevalence to predictive value, and from predictive value to the curves and baselines used to judge a classifier. Together they supply the arithmetic for the two errors that dominate diagnostic-accuracy and machine-learning manuscripts: reading sensitivity as though it were positive predictive value, and reporting accuracy or area under the curve without the class distribution and the naive model that give those numbers meaning.

---

## Testing for rare conditions

**Citation stub:** Altman N, Krzywinski M | Nat Methods | 2021;18(3):224-225 | doi:10.1038/s41592-021-01089-4 | PMID 33674793

**One-line claim:** Sensitivity and specificity are not the error rate of a test — when prevalence is low the positive predictive value collapses even for excellent tests, and only compound testing, screening enrichment, or pooling restores it.

**Core mechanics**

- Notation and the unit-total 2 × 2 (Table 1). P = sensitivity, B = specificity, A = the fraction of samples that are truly positive (prevalence). Truly positive samples split into PA (test +) and (1 – P)A (test –), row total A. Truly negative samples split into (1 – B)(1 – A) (test +) and B(1 – A) (test –), row total 1 – A. Column totals are PA + (1 – B)(1 – A) and (1 – P)A + B(1 – A); grand total 1.
- Rates. Sensitivity is the true positive rate TPR = TP/(TP + FN); specificity is the true negative rate TNR = TN/(TN + FP). Errors divide into the false positive rate FPR = 1 – TNR (fall-out) and the false negative rate FNR = 1 – TPR (miss rate). The best tests have high P and B, equivalently low FPR and FNR.
- Predictive value. The proportion of positive tests that are true is the precision or positive predictive value, PPV = (P × A)/[P × A + (1 – B) × (1 – A)]. The negative column of Table 1 gives the complement directly, NPV = B(1 – A)/[(1 – P)A + B(1 – A)] — the column writes out the formula only for PPV.
- Worked PPVs. A test with P = B = 99% has PPV = 84% at A = 5% and PPV = 50% at A = 1% — an even chance of being wrong despite excellent sensitivity and specificity. A test with P = B = 80% has PPV = 17% at A = 5% and PPV = 4% at A = 1%, where 24 of every 25 positive tests are false positives.
- Accuracy needed at low prevalence. At A = 1%, false positive and false negative rates of 1 in 1,000 (P = B = 99.9%) are required for 91% of positive tests to be true; at 2 errors per 1,000 that drops to 83%. Generally, for a given A, a test needs P and B better than 1 – A to reach PPV > 0.5. A one-in-a-million condition needs P = B = 99.9999% before a patient can be told they have an even chance. This is why random testing for rare conditions is seldom useful for detection.
- Compound tests (Table 2). Two independent tests with (P, B) and (p, b). For a truly positive sample the joint cells are Pp (++), (1 – P)(1 – p) (– –), P(1 – p) (+ –), (1 – P)p (– +); for a truly negative sample, (1 – B)(1 – b), Bb, (1 – B)b, B(1 – b).
- Compound worked example, P = p = 80% and B = b = 90%. Two independent positives on a truly positive sample occur only Pp = 64% of the time, but two negatives occur just (1 – P)(1 – p) = 4% of the time. Requiring at least one positive gives sensitivity 96% and specificity Bb = 81%. Requiring both positive gives sensitivity Pp = 64% and specificity 1 – (1 – B)(1 – b) = 99%, and the higher PPV at a given prevalence.
- Correlation between the two tests. If the tests share reagents or similar data inputs, the probability that a negative sample yields a false positive twice exceeds (1 – B)(1 – b). In the extreme case the results are identical and the second test adds no information.
- Screening to enrich. Symptoms, family history, contact tracing, or a cheap test raise the proportion of true positives entering the confirmatory test. The screen may have low sensitivity as long as its PPV is substantially above A. At A = 1%, screening with P = 10% and B = 99.9% gives PPV = 50% — a 50-fold increase in A. Following up with a more sensitive but less specific test (P = 80%, B = 90%) then achieves PPV = 89%, more than tenfold the PPV = 7% that same follow-up test would have on the general population.
- Pooled testing. At A = 1% with pools of 4, the probability of at least one positive in a pool is 1 – 0.99⁴ = 4%. For 400 samples: 100 pools of 4, an expected 4 positive pools retested individually (16 further tests), 116 tests in total rather than 400.
- Pooling costs. Dilution of a positive sample among negatives can reduce sensitivity, and the pooling protocol plus collection of extra samples for retesting adds expense. Pooling is most cost-effective when pool members can be identified — for example by barcoding in genetic screens.
- Prevalence from the positivity rate. If a proportion Q of tests are positive, the first column total inverts to the method-of-moments estimator A = (Q + B – 1)/(P + B – 1), which may be lower or higher than Q. Q = 35% with P = B = 70% implies A = 12%; raising specificity to B = 90% makes the same Q imply A = 42%. A perfect test (P = B = 100%) gives A = Q for all Q. The expected proportion of positive tests cannot fall below A or 1 – B, whichever is smaller, though sampling variability can push observed Q lower. The estimate extrapolates to the general population only if testing is truly random.

**Decision rule**

- Do not interpret a positive result without A for the tested subpopulation. Compute PPV; sensitivity and specificity alone do not give the error rate of the test.
- Before deploying a test for detection, check that P and B exceed 1 – A. If they do not, PPV is below 0.5 and a positive call is worse than a coin flip.
- Pick the compound rule by which error costs more: require both positives when a false positive is expensive (64% sensitivity, 99% specificity), require at least one when a miss is expensive (96% sensitivity, 81% specificity).
- For prevalence surveillance rather than individual diagnosis, use random pooled testing with the moments estimator — the probability of two positives in one pool is usually negligible, which removes the need for individual retesting.

**Failure modes**

- Sensitivity and specificity presented as the test's error rate. At A = 1% a 99%/99% test is wrong half the time it calls positive.
- Compound or confirmatory tests treated as independent when they share reagents, platform, or data inputs, inflating the apparent specificity gain.
- Pooling dilutes positive samples and can reduce sensitivity, and adds protocol and re-collection costs.
- Screening enrichment breaks the link to population prevalence: a PPV measured in an enriched cohort does not transfer, and prevalence estimated from non-random testing does not extrapolate.
- Sampling variability can drive the observed positivity rate Q below its expected floor, destabilizing the moments estimate of A.

**Mitigations**

- Report PPV and NPV with the prevalence used to compute them, for the subpopulation actually tested, and show the arithmetic.
- Build compound tests on different chemistries, and measure the joint false positive rate empirically rather than assuming (1 – B)(1 – b).
- Size the pool against A so that both retest burden and dilution stay bounded — at A = 1%, pools of 4 cost 116 tests per 400 with only 4% of pools positive.
- Quote population prevalence only from random sampling, and label any enriched-cohort PPV as conditional on the screen that produced the cohort.
- Bound the estimate using the constraint that expected Q cannot be below min(A, 1 – B), and report the estimate with its sampling interval rather than as a point.

**What it kills in review**

- The biomarker or diagnostic manuscript that reports 99% sensitivity and 99% specificity as "excellent accuracy" for a condition with A = 1%, where half the positive calls are false.
- The proposal to screen an unselected population for a rare condition, where the arithmetic requires P = B = 99.9999% for a one-in-a-million condition to reach even odds.
- The claim that a confirmatory second test settles a positive result, when both tests share a platform and the repeat false positive probability exceeds (1 – B)(1 – b).

---

## Graphical assessment of tests and classifiers

**Citation stub:** Altman N, Krzywinski M | Nat Methods | 2021;18(8):840-842 | doi:10.1038/s41592-021-01232-1 | PMID 34316067 | author correction Nat Methods 2021;18(10):1265, doi:10.1038/s41592-021-01289-y, PMID 34531569

**One-line claim:** ROC and precision–recall curves both summarize a decision function across all thresholds, but only the PR curve responds to class prevalence — so a strong ROC and area under it can conceal unusable precision when positives are rare.

**Core mechanics**

- Decision function and threshold. The function f is generally continuous and takes sample attributes (mean, standard deviation, sample size) as input; its output is compared to a threshold f₀. In Table 1 the decision is positive when f(x) < f₀ and negative when f(x) ≥ f₀; the direction reverses for some functions — logistic regression calls positive when f > f₀. For a P value, f < f₀ means rejecting the null at type I error level α = f₀. Function plus threshold constitute the decision rule.
- Confusion matrix (Table 1). Rows are the truth classes with m⁺ truly positive and m⁻ truly negative samples; columns are the decision classes with n⁺ positive and n⁻ negative decisions; cells are TP, FN, FP, TN.
- ROC axes. The y axis is TPR = TP/m⁺, the fraction of successes in the diseased class (power). The x axis is FPR = FP/m⁻, the fraction of wrong decisions in the normal class (type I error). Both are relative to row sums, so neither depends on m⁺/m. The curve plots the pair at each threshold value; for logistic regression the range is 0 ≤ f₀ ≤ 1, with larger f₀ more conservative.
- Simulated example. Enzyme A is normally distributed with mean 1.0 in normal cells and 1.2 in diseased cells, s.d. 0.2. Enzyme B is exponentially distributed with mean = s.d. = 1 in normal cells and 0.29 in diseased cells. A logistic regression classifier is trained on 100 cells (50 normal, 50 diseased) and tested on 10,000 cells, with balanced classes m⁺/m = 50%.
- ROC endpoints are uninformative. At f₀ = 1 the classifier never calls positive: FPR = 0 and TPR = 0. At f₀ = 0 it never calls negative: FPR = 1 and TPR = 1. What matters is the shape between them.
- Operating points on the curve. At f₀ = 0.61 the classifier detects half the diseased cells (TPR = 50%) while misclassifying FPR = 17% of normal cells — successes in the diseased class outnumber failures in the normal class 3:1. At f₀ = 0.34, power rises to 90% but FPR = 62% and the success-to-failure ratio falls to 3:2.
- Reference classifiers. A perfect classifier passes through (FPR, TPR) = (0, 1). A random classifier that calls positive with probability f₀ has TPR = FPR, a diagonal line; at f₀ = 0.5 it misclassifies 50% of normal cells and correctly classifies 50% of diseased cells. Curves below the diagonal are worse than random — including the always-wrong edge case — and can be made better than random by negating the decision.
- Monotonicity. The ROC curve increases monotonically in both FPR and TPR, because lowering the threshold always produces more positive decisions and therefore more of both false and true positives.
- Precision–recall curve. Precision is TP/(TP + FP), plotted against TPR (recall) on the horizontal axis by convention. Unlike the ROC endpoints, PR endpoints depend on m⁺/m: when the classifier always calls positive there are no false negatives (TP = m⁺) and no true negatives (FP = m⁻), so precision hits its minimum m⁺/m; the random classifier is a horizontal line at m⁺/m. The other end sits at the most conservative threshold for which TPR is minimum but at least one positive decision keeps precision defined. The point (TPR, precision) = (0, 1) is never on the curve — it is an impossible combination.
- Prevalence changes PR and not ROC. With balanced classes (m⁺/m = 0.5) the classifier reaches precision 75% at power 50%. With a rare disease state (m⁺/m = 0.1) it reaches only 25% precision at the same power 50%. The ROC curve is identical in both cases, because decision errors in the larger normal class (FP) can greatly outnumber successes in the positive class (TP) without changing either row-relative rate.
- Areas under the curves (Fig. 3). ROC AUC is 0.85 for the classifier trained on both enzymes, 0.76 for enzyme A alone and 0.77 for enzyme B alone — A and B cross, and A performs better for FPR < 0.25 despite the marginally lower AUC. PR AUC at m⁺/m = 0.5 is 0.83 (A and B), 0.75 (A) and 0.70 (B). At m⁺/m = 0.1 it is 0.40, 0.28 and 0.22, so the proportional gap between A and B widens when disease is rare.
- Choosing between curves. Both are built from the confusion matrix and do not depend on the value or scale of the decision function. When two curves cross and neither reaches the desired (FPR, TPR) or (TPR, precision) combination, take the larger AUC. The ROC curve is useful when TP and TN are equally likely; the PR curve when classes are unbalanced.

**Decision rule**

- Plot precision against recall whenever class imbalance is suspected. The ROC curve cannot show that precision fell from 75% to 25% at fixed power.
- Read a point on a ROC curve as a decision rule and the whole curve as a decision function. Compare classifiers as curves, and choose f₀ at the operating point you will actually deploy.
- Use AUC to arbitrate only when curves cross and neither reaches the target combination; otherwise choose by performance in the region you operate in — enzyme A beats enzyme B for FPR < 0.25 while having the lower AUC.
- Report AUC for both curve types when prevalence differs between development and deployment: the same classifier moves from PR AUC 0.83 to 0.40 as m⁺/m falls from 0.5 to 0.1.

**Failure modes**

- ROC AUC read as evidence of usefulness under rare positives, when neither TPR nor FPR responds to m⁺/m.
- AUC comparison masking crossing curves — enzyme B's 0.77 beats A's 0.76 overall while losing throughout FPR < 0.25.
- A single operating point reported as if it characterized the classifier, with no threshold stated.
- PR curves compared across cohorts with different prevalence, when both endpoints and the random-classifier floor sit at m⁺/m.
- Classifiers falling below the diagonal reported as failures.

**Mitigations**

- Plot the PR curve at deployment prevalence and report precision at the operating power, not just AUC.
- Overlay competing curves, report the crossing region, and state performance in the FPR or recall window that matters clinically.
- Report the full curve with threshold-labeled points (the column steps f₀ by 0.1) and name the chosen f₀ with its TPR and FPR.
- State m⁺/m with every PR curve and its AUC, and recompute at the target prevalence before comparing.
- Negate the decision — a sub-diagonal classifier carries usable information and becomes better than random.

**What it kills in review**

- The diagnostic machine-learning manuscript that reports only ROC AUC, computed on a balanced or artificially enriched test set, then claims clinical utility for a rare condition where precision at the same power is 25%.
- The "our model outperforms theirs, AUC 0.77 versus 0.76" claim on curves that cross, where the loser is better across the entire low-FPR region that matters.
- The single-threshold sensitivity/specificity table with no curve, no threshold value, and no statement of the class balance in the test set.

---

## The class imbalance problem

**Citation stub:** Megahed FM, Chen YJ, Megahed A, Ong Y, Altman N, Krzywinski M | Nat Methods | 2021;18(11):1270-1272 | doi:10.1038/s41592-021-01302-4 | PMID 34654918

**One-line claim:** Training a classifier on accuracy with imbalanced classes makes it abandon the minority class entirely; rebalancing the training set or training on a robust metric restores minority-class detection up to about IR = 100, and nothing rescues IR = 333.

**Core mechanics**

- Accuracy — the fraction of correctly classified observations — is the key and often default metric for both training and evaluation, and it misleads when one class is rare because it varies across classes. As a training metric it assigns too much weight to the majority (negative) class and too little to the minority (positive) class.
- The accuracy paradox in the column's own example: bypass surgery has an average survival rate of 95%, so a trivial classifier that always predicts survival achieves 95% accuracy across classes and perfect accuracy within the negative class (specificity), while its accuracy within the minority class (sensitivity) is 0%. The model is useless.
- Imbalance ratio IR = M/m, where M and m are the numbers of observations in the negative and positive classes. Two practical strategies: subsampling to transform the imbalanced training set into a more balanced one, and/or a robust performance metric. Collecting more positive-class data is possible but can be prohibitively time-consuming and is not treated.
- Rebalancing methods on a 55-cell set with M = 50 normal and m = 5 diseased cells (IR = 10). Undersampling randomly removes 45 normal cells, leaving 5 (IR = 1). Oversampling adds 45 cells to the diseased class by sampling that class with replacement (IR = 1). SMOTE adds 45 synthetic positive observations along line segments between k-nearest neighbors in the positive class (IR = 1): for each positive observation x it generates k observations along the segments between x and its k nearest positive neighbors, with the amount of oversampling required determining k.
- Undersampling and oversampling are not mutually exclusive and can be combined when classes are extremely unbalanced (IR > 100): undersample the negative class to a target IR, then oversample the positive class — for example with SMOTE — to reduce the imbalance further.
- Experimental design. A CART decision tree across six scenarios, IR = M/m ≈ 1, 5, 10, 25, 100 and 333. Each imbalanced training set has M + m = 1,000 cells with m = 500, 167, 91, 38, 10 and 3 respectively. Training metric is accuracy or AUROC; evaluation is on a balanced test set of 10,000 cells; ten independent rounds per IR, averaged. The synthetic data are the two-enzyme normal/diseased cells.
- Without rebalancing and training on accuracy, performance deteriorates quickly from IR = 1 to IR = 5. At IR ≥ 10 the classifier completely ignores the positive class: 100% specificity (all calls negative), 0% sensitivity, and AUROC drops to 0.5 — the value of a classifier that is random or predicts a constant class.
- With undersampling to IR = 1, performance stays relatively constant for IR ≤ 25. Training on accuracy, rebalancing is needed for IR ≥ 5 to obtain a usable classifier, and this holds generally rather than only for this dataset.
- Training on AUROC instead, which is more robust against imbalance, allows rebalancing to be skipped: at IR ≤ 10 it delivers roughly the same AUROC as accuracy-plus-rebalancing, and nearly a fourfold increase in sensitivity (0.05 versus 0.18).
- At IR = 10 in detail. Without rebalancing, AUROC = 0.72; at a decision threshold giving 63% sensitivity the classifier reaches 74% specificity (misclassifying 26% of negative cells) and 71% precision. With undersampling, AUROC = 0.78 and at the same specificity the classifier reaches 75% power and 76% precision. Once the set is rebalanced there is no benefit to using AUROC as the training metric — training on accuracy produces exactly the same ROC curve.
- Method comparison with accuracy as the training metric. Undersampling and SMOTE-oversampling both yield better sensitivity and AUROC than generic oversampling for IR ≤ 100; generic oversampling shows a steep drop in sensitivity at IR = 25.
- At IR = 333 no rebalancing strategy works and each yields a naive model. The undersampled training set had only six observations, so the tree overweighted the disease class and made only positive calls (0% specificity, 100% sensitivity). Oversampling and SMOTE had only three positive-class observations to work from — too few for reliable generation of additional observations — producing a severely overfitted classifier that made only positive calls in the training set and only negative calls in the test set (100% specificity, 0% sensitivity).

**Decision rule**

- Try undersampling first; if predictive performance is acceptable, more advanced methods are unnecessary.
- Train on AUROC (or area under the precision–recall curve) when the set is left imbalanced. At IR ≤ 10 this matches accuracy-plus-rebalancing; if the set is fully balanced to IR = 1, the optimization metric no longer matters and tuning it is wasted effort.
- Above IR = 100, partially rebalance — undersample the negative class, then SMOTE-oversample the positive — and train with AUROC or AUPRC. Expect rebalancing alone to fail.
- Let the dataset decide the method: combine undersampling and SMOTE-oversampling when rules must be accurate for both the majority and the rare class.

**Failure modes**

- Accuracy used as the training or reporting metric under imbalance produces a classifier indistinguishable from the constant predictor (95% accuracy, 0% sensitivity in the surgical example; 100% specificity and 0% sensitivity at IR ≥ 10).
- Undersampling can discard valuable information — an infrequent level of a categorical predictor may be removed entirely.
- Oversampling by sampling with replacement causes overfitting, with the model performing better on training than on test data.
- The three rebalancing methods are not interchangeable: generic oversampling collapses in sensitivity at IR = 25 while undersampling and SMOTE hold to IR = 100.
- At extreme imbalance (IR = 333) every strategy produces a naive model, because six undersampled observations or three positive observations cannot train or seed anything reliable.

**Mitigations**

- Train and report on AUROC or AUPRC, and always report sensitivity and specificity separately so an all-negative or all-positive classifier is visible.
- Check that every level of every categorical predictor survives undersampling; use partial undersampling combined with SMOTE rather than deep undersampling.
- Generate synthetic positives with SMOTE instead of resampling with replacement, and report training and test performance side by side to expose overfitting.
- Benchmark undersampling, oversampling, and SMOTE against each other at the actual IR of the dataset rather than assuming equivalence.
- Above IR = 100, acquire more positive-class observations or state that the classifier cannot be trained; report the naive-model signature (all calls one class) instead of a headline AUROC.

**What it kills in review**

- The manuscript reporting 95%-plus accuracy for a rare outcome with no per-class sensitivity — arithmetically indistinguishable from the classifier that always predicts the majority class.
- The model trained on a rebalanced set and evaluated only in aggregate, with no sensitivity reported at the imbalance ratio present in deployment.
- The claim that SMOTE handled an imbalance in the hundreds: at IR = 333 three positive observations produced a classifier that called everything positive in training and everything negative in test.

---

## Comparing classifier performance with baselines

**Citation stub:** Megahed FM, Chen YJ, Jones-Farmer LA, Rigdon SE, Krzywinski M, Altman N | Nat Methods | 2024;21(4):546-548 | doi:10.1038/s41592-024-02234-5 | PMID 38519801

**One-line claim:** A classifier's accuracy, sensitivity, or precision is uninterpretable without a dataset-specific naive baseline and its sampling distribution, and under class imbalance the choice among uniform, proportional, and most-frequent baselines changes the verdict.

**Core mechanics**

- Baselines are generated independently for each dataset using very simple models. They set the minimum acceptable performance level and enable comparison of relative improvement. The analogue in regression is the implied baseline behind R², which uses no predictors and estimates the response for every observation by the mean of Y; R² is the fraction of observed variance relative to that baseline explained by a model using at least one predictor.
- Three baseline classifiers. Uniform random predictions sample class labels with equal probability for each class. Proportional random predictions sample with probabilities matching the class label distribution in the training data — if 70% of training data belong to class A, a prediction for A has 70% probability. Most-frequent predictions always return the most frequently observed training class. Where true class-membership probabilities are known, use them instead of estimated training proportions. All three ignore predictor values entirely.
- Worked illustration on 40 cells (10 diseased, 30 normal). Uniform random misclassifies 3 diseased and 14 normal cells. Proportional random misclassifies 6 diseased and 7 normal. Most-frequent misclassifies all 10 diseased cells.
- Metric comparison on 100 observations across accuracy, sensitivity, specificity, precision, F1 and MCC. With balanced classes (50 normal, 50 diseased) the uniform and proportional baselines are essentially equivalent, since each class prediction has equal probability, while the most-frequent baseline departs substantially. With imbalanced classes (90 normal, 10 diseased) the differences among baselines are more pronounced.
- The uniform and proportional baselines rest on random sampling and therefore vary — accuracy is centered on 0.5. The most-frequent baseline has no variability at all, because the same class is always chosen.
- Sampling distribution from 10,000 baseline iterations on 100 observations (90 normal, 10 diseased). Sensitivity values are discrete: baseline sensitivity follows a binomial distribution with n = 10 (the number of positive cases) and success probability 0.5 for uniform allocation and 0.1 for proportional allocation.
- Uniform baseline moments. Median accuracy, sensitivity and specificity are all 0.50, but the standard deviation of sensitivity (0.158) far exceeds that of accuracy (0.050) and specificity (0.053). The 95th percentile of sensitivity is 0.800, against 0.580 for accuracy and 0.589 for specificity. A classifier's sensitivity must therefore clear a much higher bar than its accuracy to be statistically different from the uniform baseline.
- Proportional baseline moments on the same imbalanced data. Higher median accuracy (0.82) and specificity (0.90), with lower median sensitivity (0.1), precision (0.091) and F1 — the harmonic mean of precision and recall — at 0.118, reproduced as printed in the column even though a harmonic mean of 0.091 and 0.1 is 0.095 and an F1 cannot exceed both of its inputs.
- Multiclass worked example. The health of 2,126 fetuses was classified as normal, suspect or pathological from several measurable predictors, with ground truth set by a trained obstetrician and predictions by linear discriminant analysis, which incorporates the costs of misclassification and the prior probabilities of category membership and derives classification rules that minimize cost.
- Confusion matrix (ground-truth rows, LDA-predicted columns normal/suspect/pathological). Normal 1,584, 53, 18 (row total 1,655). Suspect 146, 139, 10 (295). Pathological 24, 53, 99 (176). Column totals 1,754, 245 and 127; grand total 2,126.
- Baseline changes the verdict. LDA sensitivity is 139/295 = 0.471 for suspect and 99/176 = 0.562 for pathological (0.96 for normal). Against a uniform three-class baseline of 0.33, LDA is significantly better but the gain looks lacking: 0.47 versus 0.33 and 0.56 versus 0.33. Against the correct proportional baselines of 0.14 (suspect), 0.08 (pathological) and 0.78 (normal), LDA performance appears much more favorable — indeed even a sensitivity of 0.33 in both minority classes would be significantly higher than the proportional baseline (empirical P ≈ 0).
- Choosing the comparison value and the baseline type. For robustness, take the baseline from a given percentile of its sampling distribution: in the 90/10 simulation, a sensitivity exceeding 0.3 — the 95th percentile of the proportional-allocation baseline — counts as statistically better than baseline. The proportional baseline is generally the most appropriate when sample class proportions represent the population; for rare diseases the most-frequent baseline may be used, and where testing is costly and individual disease probability is low, forgoing testing is itself an implementation of the most-frequent model (no disease).

**Decision rule**

- Report a baseline for every metric reported, computed on the same dataset, and compare per-class metrics against their own baselines rather than comparing aggregate accuracy.
- Default to the proportional baseline when sample class proportions are representative of the population; switch to most-frequent for rare disease.
- Test against a percentile of the baseline's sampling distribution — the column's example uses the 95th — not against its median.
- Never benchmark against a fixed reference value such as even chance or 1/k when classes are imbalanced.

**Failure modes**

- Fixed reference values mislead. The uniform 0.33 baseline made LDA sensitivity of 0.47 look marginal, when the correct proportional comparator was 0.14.
- Comparing to a baseline point estimate ignores sampling variability: on 10 positive cases, uniform baseline sensitivity has s.d. 0.158 and a 95th percentile of 0.800.
- Baselines built from estimated training proportions when the true class-membership probabilities are already known.
- Aggregate accuracy against imbalanced data conveys nothing — the proportional baseline alone reaches median accuracy 0.82 and specificity 0.90 while its median sensitivity is 0.1.

**Mitigations**

- Compute all three baselines and select on whether sample proportions represent the population; report the one used and why.
- Generate the baseline sampling distribution empirically — the column uses 10,000 iterations, and the authors host an R Markdown and a web app that produce it, though the app assumes equal proportions for the non-focal classes regardless of their number — and compare against a stated percentile.
- Substitute the known class-membership probabilities for training proportions whenever they exist.
- Report per-class sensitivity and precision with their own baselines beside them, so a 0.82 accuracy is read against a 0.82 baseline.

**What it kills in review**

- The manuscript that presents 82% accuracy on a 90/10 dataset as evidence of a working model, when the proportional baseline alone gives median accuracy 0.82 and specificity 0.90 with sensitivity 0.1.
- The "significantly better than chance" claim benchmarked against 0.5 or 1/k on imbalanced data, where the correct proportional comparators were 0.14 and 0.08.
- The comparison against a single baseline number with no sampling distribution, on a minority class of ten cases where baseline sensitivity is binomial with n = 10 and reaches 0.800 at its 95th percentile.
