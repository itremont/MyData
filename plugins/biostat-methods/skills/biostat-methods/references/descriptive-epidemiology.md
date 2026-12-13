# Descriptive epidemiology: rates, standardization, trends, and population survival

The measures that population data produce, and the specific ways each one lies. Standardized rates, cumulative risk, standardized incidence and mortality ratios, years of life lost, ecological correlation, age-period-cohort models, and relative survival. Written for the moment when someone offers a single summary number for a whole population and expects it to settle something.

**Provenance.** Written from the supplied PDF of IARC Scientific Publication No. 128 on 9 August 2026.⁴⁰¹ Read in full: Chapter 2 (measurement of cancer risk, standardization, cumulative risk, years of life lost, comparison methods, choosing between risk measures), the ecological-fallacy sections of Chapter 3, the age-period-cohort sections of Chapter 3, and the net-survival sections of Chapter 4. Read at skim depth: Chapter 1, the geographical-analysis and time-space clustering sections of Chapter 3, and the crude-survival and Cox sections of Chapter 4 (the last of which is held in `references/survival-and-causal-inference.md` and is not duplicated here).

**OCR warning, and it is not a formality.** The supplied file is a 1994 scanned volume processed with an Adobe Paper Capture plug-in. The prose recovers cleanly; mathematical notation, subscripts, and the interiors of numeric tables do not. Several formulas in the text layer are corrupt (h for lambda, m: for m squared, l o 5 for 10^5), and some table cells are missing entirely. Every number quoted below was legible in running prose or in a table row that survived intact. Formulas whose text layer was unreadable are described in words and flagged; do not reconstruct them from this file. Verify against the page image before putting any formula from this module into a manuscript, protocol, or report.

**Age of the source.** 1994. The apparatus for rates, standardization, cumulative risk, ecological inference, and age-period-cohort identifiability has not moved; the computing advice (GLIM) and the relative-survival estimator landscape have. Modern net-survival estimation has moved past Ederer II and Hakulinen toward Pohar Perme-type estimators, which postdate this volume and are not in it. Cite this volume for the concepts and the counterexamples, not for current best practice in net survival.

---

## Direct standardization: a weighted average whose weights you chose

**Citation stub:** ⁴⁰¹ Estève J, Benhamou E, Raymond L | IARC Sci Publ | 1994;(128):1-302 | PMID 7698823 | Chapter 2, pp 56-60

**One-line claim:** A directly standardized rate is the weighted mean of age-specific rates with weights equal to the standard population's age proportions, so the choice of standard is a choice about the answer, and where the compared age-specific differences do not all share a sign, any desired result can be obtained by manipulating the standard.

**Core mechanics**

- Construction: apply the study population's age-specific rates to the standard population's person-years, sum the expected cases, divide by total standard person-years. Equivalently, sum w_x·t_x with w_x the standard age proportions.
- Variance follows from the Poisson result E(K_x) = Var(K_x) = lambda_x·m_x, so Var(t_x) = lambda_x/m_x, and the variance of the standardized rate is the w-squared-weighted sum of those. Rates are reported per 100 000 person-years, so the computed variance carries a factor of 10^10.
- Worked example: stomach cancer, males, Côte-d'Or, France, 1976 to 1980, European standard. 237 cases in 1 146 371 person-years. Standardized rate 23.537 per 100 000, standard error 1.55, 95% confidence interval 20.49 to 26.58.
- The normal approximation behind that interval is not licensed by the case count alone. The numerator of a standardized rate is not Poisson; its variance depends on the weighting scheme and on the precision of each age-specific rate. A large total with most of the expected cases arising from an age group with few person-years gives a badly assessed variance.
- Standard populations tabulated in the volume: World, African, European, and World truncated (the truncated standard sums to 31 rather than 100). Guidance given: World for routine comparison, European where age structures resemble those of developed countries, African for developing countries, truncated to restrict to adult ages and to drop the oldest groups where under-registration concentrates.
- The comparative incidence figure is the ratio of two directly standardized rates on the same standard, expressed as a percentage. It is independent of the standard only when the age-specific rate ratio is constant, that is, when the two incidence curves are parallel on a log rate axis.

**Decision rule**

- Report the standard by name with every standardized rate, and report the cumulative risk beside it. The second number is interpretable without epidemiological training and the first is not.

**Failure modes**

- Comparing standardized rates computed on different standards. This is common in cross-registry comparisons and it is not a comparison.
- A large weight multiplied by a very imprecise age-specific rate. The volume's constructed example: crude rate 2.05 per 1000, direct standardized rate 7.01 per 1000, with the oldest age group contributing 3.6 of the expected cases, more than all other age groups combined. Vary that group's observed count within its plausible range and the comparative incidence figure swings from 19% to 59%, while the standardized incidence ratio on the same data moves only from 65% to 66%.

**Mitigations**

- Where one age group dominates the weighted sum, report a truncated rate as well and say why.

**What it kills in review**

- A registry comparison whose direction reverses under a different standard, presented as if the direction were a property of the populations.

---

## Cumulative rate and cumulative risk: the measure that needs no arbitrary weights

**Citation stub:** ⁴⁰¹ IARC Sci Publ 1994;(128) | Chapter 2, pp 60-69 and 98-99

**One-line claim:** The cumulative rate is the age-specific rates summed over single years of age, and the cumulative risk is R_b = 1 − exp(−cumulative rate), the two agreeing closely up to a cumulative rate of about 10% and diverging visibly above it.

**Core mechanics**

- Estimation with five-year age groups: multiply the sum of the age-specific rates across the relevant groups by 5. Worked example: stomach cancer, Côte-d'Or males, ages 35 to 65, cumulative rate 0.68%, standard error 0.0009, 95% confidence interval 0.51% to 0.85%.
- The open top age group is the standing problem. Convention offered: treat the rate in an 80-and-over group as the rate for 80 to 85 and call the result a cumulative rate to 85. The volume's own preference is not to compute beyond the upper limit of the last closed group, and it notes that cumulative rates are rarely published above 75 because competing mortality dominates thereafter.
- Divergence in practice: for Côte-d'Or stomach cancer the lifetime cumulative rate is 3.90% and the lifetime cumulative risk 3.83%; over 35 to 65 both are 0.68%. For all sites combined the approximation is explicitly described as unsatisfactory. Cumulative rates for all sites in New York State 1969 to 1971 were 12.3% to age 65 and 28.8% to age 75 in males, 12.8% and 22.6% in females; lung 3.0% and 7.0%, breast 4.0% and 6.2%.
- The cumulative rate is proportional to the arithmetic mean of the age-specific rates, which is to say it is a rate standardized to a rectangular population with equal proportions in every age group. That is the sense in which it escapes the weighting problem: it has one weight, and it is stated.
- The probabilistic reading assumes a synthetic individual who experiences the cross-sectional incidence curve assembled from many birth cohorts. That individual does not exist.
- The current probability of developing cancer differs from cumulative risk by conditioning on general mortality rather than removing it, so cumulative risk is a net measure and current probability a crude one. The two track closely before 65 and separate after it, because mortality prevents incidence from expressing itself.

**Decision rule**

- Prefer cumulative risk for any statement to a lay audience, a court, or a policy document. It is on a probability scale and it is consistent, in that truncated risk is necessarily less than total risk; a truncated standardized rate has no such property.

**Failure modes**

- Quoting the cumulative rate as a probability for a common outcome. At all-sites incidence the gap between rate and risk is material.

**Mitigations**

- Where the audience needs both, give cumulative risk with the age range attached and the standardized rate in parentheses.

**What it kills in review**

- The same population described as high-risk or low-risk depending on which of the two indices the author selected, without either being defined.

---

## Standardized incidence ratios: precise, and often incomparable

**Citation stub:** ⁴⁰¹ IARC Sci Publ 1994;(128) | Chapter 2, pp 62-66 and 99-102

**One-line claim:** The standardized incidence ratio is a minimum-variance estimator of the relative rate whose variability depends only on the observed count, and two such ratios cannot be compared unless the compared populations have age-specific rates proportional to the standard.

**Core mechanics**

- Construction: expected cases E = sum over age of (standard rate × study person-years); SIR = 100 × O/E. A value of 150 means 50% more cases than the standard incidence predicts.
- Only the numerator carries the variability, and it is Poisson, so exact intervals come from the chi-squared relation to the Poisson distribution. The volume tabulates exact 95% intervals for the expectation given the observed count. For O = 0 the interval is [0, 3.00], since −log(0.05) = 3.00.
- Three approximations compared on the same data, O = 50 and E = 45.6. Log-normal approximation (valid above about O = 50): interval for the SIR 83.1 to 144.7. Exact table: interval for the expectation 37.1 to 65.9, giving an SIR interval of 81.4 to 144.5. Square-root approximation, treating sqrt(O) as normal with variance 1/4: 37.1 to 66.0 for the expectation. The three agree to about two SIR points here, which is the point of showing them.
- Worked example: colon cancer, males, Dijon, 1976 to 1980, standard being the whole Côte-d'Or. 95% confidence interval for the SIR 104.5 to 148.9, from the log-normal approximation.
- The indirectly standardized rate is the SIR multiplied by the crude rate in the standard population.
- Weighting difference that drives everything: written as a weighted average of the age-specific rate ratios t_x/lambda_x, the SIR weights are proportional to m_x·lambda_x, the inverse of the variance of that ratio, which makes the SIR minimum-variance. The comparative incidence figure weights the same ratios by the expected cases in the standard population, which can put large weight on badly estimated ratios.
- Non-comparability, demonstrated: two populations with identical age-specific incidence (5 and 20 per 1000) but inverted person-year distributions have identical direct standardized rates on any standard, and identical indirect rates if the marginal incidence is the standard. Choose a standard not proportional to the common rates and the two SIRs diverge, because the standard produces an excess of expected cases in one population and a deficit in the other. The direction of the divergence is a property of the standard, not of the populations.
- Where proportionality does hold, two SIRs can be tested for equality: conditional on K1 + K2, K1 is binomial with the ratio of expected counts as the parameter.

**Decision rule**

- Before comparing two SIRs, test the homogeneity of age-specific relative rates. If it fails, the comparison is void and no amount of precision rescues it.

**Failure modes**

- Ranking occupational cohorts by SIR against a national standard when the cohorts differ in age structure and the rate ratio is age-dependent.

**Mitigations**

- Use internal comparisons within a cohort where possible, which sidesteps both the standard and the healthy worker problem.

**What it kills in review**

- A league table of SIRs across registries with different age distributions, presented as a risk ranking.

---

## Years of life lost: two definitions, and they differ by a factor of two

**Citation stub:** ⁴⁰¹ IARC Sci Publ 1994;(128) | Chapter 2, pp 69-73, Tables 2.6 and 2.7

**One-line claim:** Potential years of life lost against a fixed age limit and against remaining life expectancy answer different questions, and on the same data they gave 1228.5 and 2395.0 per 100 000, a doubling produced entirely by the definition.

**Core mechanics**

- Fixed-limit method: years lost per death is h − a_x, the limit minus the midpoint of the age group; total PYLL is that summed over deaths; years lost per death overall is h minus the mean age at death from the cause. The rate form, 10^5 × PYLL/M, factorizes into the crude mortality rate times the mean years lost per death.
- Life-expectancy method: years lost per death is the remaining life expectancy at the age of death from the life table, so competing mortality is embedded rather than excluded. The two definitions stand in the same relation as net and crude probabilities of dying from a cause.
- Worked comparison: lung cancer, males, canton of Neuchâtel, Switzerland, 1974 to 1976. Fixed limit at 70 years with deaths counted from age 40, standardized rate 1228.5 potential years lost per 100 000. Life-expectancy method with the Swiss 1978 to 1983 life table, 2395.0 per 100 000.
- The volume decomposes the gap: partly deaths after the fixed limit now count, partly because below 70 the remaining life expectancy exceeds the years to the fixed limit. A higher fixed limit could reverse the comparison.
- Standardized rates of years lost are additive across causes, and that additivity is a real advantage. Recomputing life expectancy from a table that deletes the cause under study is more principled but destroys the additivity, so the combined-cause estimate can fall below the sum of the parts.

**Decision rule**

- State which definition, which limit or which life table, and which lower age cut. Without all three the number is uninterpretable.

**Failure modes**

- Comparing PYLL across countries by the life-expectancy method when the life expectancies differ. The volume notes the justification is not obvious.

**Mitigations**

- Report both definitions when the audience is a policy body, and let the divergence be visible rather than chosen.

**What it kills in review**

- A burden-of-disease claim resting on a single PYLL figure whose definition is not stated.

---

## The ecological fallacy, with the arithmetic that produces it

**Citation stub:** ⁴⁰¹ IARC Sci Publ 1994;(128) | Chapter 3, pp 148-154, Tables 3.5 and 3.6

**One-line claim:** In constructed data where the true relative risk is exactly 2 and constant in every group, the standard ecological regression returns a negative baseline risk and, forced to a plausible baseline, an estimated relative risk of 4.43.

**Core mechanics**

- The generating model: if baseline risk and relative risk do not vary by group, the group rate is linear in the proportion exposed, rate_i = lambda_0 + (lambda_1 − lambda_0)·p_i, and the relative risk is recoverable from the slope and intercept.
- The demonstration: five groups of 100 000 person-years each, one factor with a constant relative risk of 2, and a second factor acting multiplicatively with relative risk 5, present in 10%, 10%, 30%, 50%, and 50% of the groups and distributed independently of the first factor within every group. Marginal relative risk in the pooled data 1.96, overall rate 3.34 per 1000.
- Regression of rate on proportion exposed gives an intercept of −0.1367 and a slope of 7.56. A negative baseline risk is not a small technical problem; it makes the relative risk estimate meaningless. Fixing the baseline at its true generating value of 1 gives an estimated relative risk of 4.43 against a true value of 2.
- The structural result: two factors that are independent at the individual level, with no interaction at the individual level, still require the second factor's group prevalence in the regression, and still require the product term. Only fitting p1, p2, and p1·p2 recovers the correct coefficients. In general the product term carries p12·[R12 − (R1 + R2 − 1)], which vanishes only when the two effects are additive.
- The consequence stated plainly: the ecological approach converts other risk factors into confounders even when they are independent of the exposure at the individual level, because their group prevalences covary. Illustration given: proportion of wood workers and lung cancer across 25 Swiss cantons, confounded by smoking if smoking prevalence tracks the wood-worker proportion across cantons, whatever the individual-level relation.
- Durkheim's suicide analysis is the classic case, and the volume's treatment is the useful one: the ecological inference was not logically forced (a rising Catholic suicide rate under minority pressure would fit the same aggregate data), and Durkheim eventually showed the alternative false. The aggregate correlation did not do that work.
- Exposure heterogeneity within group is the norm, not the exception, because groups are defined by whatever data exist. When group A is called more exposed than group B, group B contains individuals more exposed than some in group A. The interpretability of the study turns on within-group variance relative to between-group variance, and where average consumption varies little between districts while individual consumption varies greatly, the study cannot be interpreted at all.
- Weighting trap: weighting group observations by case count assumes the only randomness is Poisson. Extra-Poisson variation from unmodeled geographic risk factors is usually larger, which makes the case-count weights inadequate rather than optimal. The same argument applies to time-trend regressions.

**Decision rule**

- Treat an ecological relative risk as a hypothesis-generating slope, never as an effect estimate, and never convert it into an individual-level risk statement.

**Failure modes**

- The direction can reverse. An exposure positively associated with group rates can be negatively associated with individual risk within every group.

**Mitigations**

- Where group-level analysis is unavoidable, fit the prevalences of the other factors and their products, and state that the parameters are unidentified without them.

**What it kills in review**

- A correlation between national per-capita consumption and national cancer rates offered as evidence of individual causation, and any risk estimate derived from such a slope.

---

## Age-period-cohort models and the identifiability problem

**Citation stub:** ⁴⁰¹ IARC Sci Publ 1994;(128) | Chapter 3, pp 189-198, Tables 3.22 to 3.25

**One-line claim:** Because period equals cohort plus age, the full model log(lambda) = a0 + alpha·x + a(x) + beta·t + p(t) + gamma·u + c(u) is not identifiable, and only the drift, beta + gamma, and the departures from linearity can be estimated.

**Core mechanics**

- Two identified reparameterizations. The age-cohort model corrected for non-linear period effects, in which the linear coefficients of age and cohort are each biased by beta. The age-period model corrected for non-linear cohort effects, in which the linear age coefficient is biased by −gamma. The period coefficient in the second, beta + gamma, equals the cohort coefficient in the first. That common quantity is the drift.
- What the drift is and is not: it is the linear approximation to the trend near the reference year of observation and the reference year of birth, and it depends on the model chosen. The volume says explicitly that although identifiable, the drift must be interpreted with care.
- The trap worth memorizing: a perfectly linear cohort effect combined with a purely quadratic period effect produces an age-period model that fits perfectly. Goodness of fit therefore tells you about the size of the non-linear contributions, not about the absolute contribution of period against cohort. Partitioning the linear term by relative goodness of fit does not work for this reason.
- Worked example: cervical cancer in women, Birmingham, United Kingdom, 1960 to 1982, five registration periods. Age-specific trends diverge sharply by age group, so an age-period model is inappropriate on inspection. Age-cohort model deviance 51.9 on 30 degrees of freedom; adding period gives 38.0 on 27 degrees of freedom, a significant reduction, p = 0.003. Drift beta + gamma = 0.0107, small because falls in some age groups offset rises in others. Worked recomposition: the age effect at 65 years in the age-cohort model corrected for non-linear period effects is 0.1152 × 3 − 0.111 = 0.235.
- Estimated cohort relative risks for Birmingham cervical cancer, normalized so that the log relative risks sum to zero, run 1.20, 1.00, 0.89, 0.77, 0.79, 0.92, 0.97, 0.96, 0.72, 0.57, 0.63, 0.87, 1.46 across successive birth years, with corresponding cumulative risks over ages 25 to 79 of 1.99%, 1.66%, 1.47%, 1.28%, 1.31%, 1.52%, 1.59%, 1.58%, 1.19%, 0.94%, 1.03%, 1.44%, 2.41%. A U-shaped cohort pattern is the substantive finding and it is visible in either parameterization.
- Contrasting simple case: lung cancer in Scottish men, age-cohort model, cohort relative risks (1925 as reference) 0.93, 0.97, 1.00, 1.02, 1.00, 0.93, 0.81, 0.68, 0.59 for birth years 1905 to 1945, with cumulative risks over ages 30 to 74 of 10.50%, 11.00%, 11.30%, 11.50%, 11.30%, 10.40%, 9.10%, 7.60%, 6.70%. The absence of non-linear period effects licenses the age-cohort form as an a priori hypothesis; the volume immediately adds that goodness of fit says little about the validity of that model.
- Cumulative risk by cohort requires extrapolating each cohort beyond its observed age range. The volume shows this graphically and expects the reader to see how much of the number is extrapolation.

**Decision rule**

- Report the drift and the non-linear departures. Never report a decomposition into "period effect" and "cohort effect" as if both were estimated, and never build a causal story on which of the two the software happened to assign the linear trend to.

**Failure modes**

- Publishing cohort cumulative risks without marking which age intervals were observed and which were extrapolated.

**Mitigations**

- Fit both identified reparameterizations and show that the substantive conclusion survives both, as the Birmingham example does.

**What it kills in review**

- A claim that an observed trend is a cohort effect rather than a period effect, defended by model fit. The fit cannot distinguish them.

---

## Net survival: cause-specific, relative, and the estimators that disagree

**Citation stub:** ⁴⁰¹ IARC Sci Publ 1994;(128) | Chapter 4, pp 231-245

**One-line claim:** Relative survival estimates net survival only if the cancer under study contributes negligibly to the general-population life table, and where it does not, as with breast cancer at ages 50 to 54 where it causes roughly one death in six, net survival is markedly overestimated.

**Core mechanics**

- Definitions in play: crude (observed) survival, cause-specific survival, relative survival as observed divided by expected, and net survival as the target both of the latter two are trying to estimate.
- Cause-specific survival was more optimistic than relative survival for most sites in the Geneva registry data, and the volume gives the reason: relative survival attributes to the cancer any death from treatment complications or from diseases sharing risk factors with the cancer, and cause-specific survival does not.
- Which life table matters less than expected: the difference between annual and five-yearly Swiss tables was negligible, and the difference between the Geneva 1976 to 1980 and Swiss 1978 to 1983 tables moved relative survival by no more than 2%, smaller than the differences between estimation methods.
- Standard error of relative survival is proportional to that of observed survival when random variation in expected survival can be neglected.
- The core assumption and its failure: relative survival requires that the life table's mortality adequately covers everything except the cause under study. Subtracting the cause from the population rates is possible where cause-specific population rates exist but is rarely done, and it has been argued to be an over-correction since survivors remain at risk of a second primary at the same site. Working the other way, patients may have worse other-cause mortality than the general population through shared exposures (tobacco-related disease in lung cancer patients), which depresses relative survival for reasons unrelated to the tumor.
- Heterogeneity and the drift of the risk set: the group under follow-up is heterogeneous in factors affecting both net survival and competing mortality, so the force of mortality acting on the survivors approaches that of the longest-lived subgroup. Expected survival computed from the initial age distribution ignores this, and relative survival therefore overestimates net survival over long horizons.
- The formal condition: if net survival and potential follow-up time are both independent of age, the weights reduce to the expected-survivor proportions, the net rate factors out of the sum, and relative survival estimates net survival correctly. When either depends on age, it does not.
- Three estimators. Ederer I uses the initial age distribution. Ederer II conditions on subjects alive at each time point, so expected survival depends on net survival and hence on the cancer being studied. Hakulinen replaces the weights with ones corrected for the distortion of age structure caused by censoring but from which net survival has been removed, giving an expected survival that is unaffected by the cancer under study. Where net survival does not depend on age all three coincide.
- Reading a plateau: the time at which relative survival becomes constant is taken as the point of cure, and on a log scale observed and expected curves become parallel there. The volume warns that plateaus appear even when excess deaths continue, and that relative survival curves that rise are usually a methodological artefact of the drifting risk set rather than evidence that patients outlive the general population.
- Life-table construction from local mortality rates is given for cases where no official table applies, with the first year of life separated out and Reed and Merrell's formula recommended above age 70 to 74. The text layer of both formulas is corrupt in the supplied scan; read them from the page image, not from this module.

**Decision rule**

- State the estimator by name. Ederer I, Ederer II, and Hakulinen are not interchangeable, and a registry comparison that mixes them is comparing methods.

**Failure modes**

- Applying relative survival to a cancer that is a major contributor to mortality in the relevant age band.
- Comparing cause-specific survival across registries. National differences in death-certificate coding make the measure unsuited to it.

**Mitigations**

- Report both cause-specific and relative survival where cause of death is verified, and treat the gap as an estimate of the treatment-complication and shared-risk-factor contribution.

**What it kills in review**

- A rising relative survival curve narrated as evidence that treated patients enjoy better-than-population mortality.

---

## Cross-examination and peer-review material

- **"The age-standardized rate is higher in population A."** Which standard? If the age-specific differences do not all point the same way, the volume's own statement is that any desired result can be obtained by manipulating the standard population.
- **"These two standardized incidence ratios differ."** Only interpretable if the age-specific rates in both populations are proportional to the standard. Ask for the test of homogeneity of age-specific relative rates. The volume's constructed counterexample has identical age-specific incidence in both populations and different SIRs.
- **"The cumulative risk is essentially the cumulative rate."** True up to about 10%. For all sites combined it is not, and the volume says so.
- **"The standardized rate is precise; the confidence interval is narrow."** Ask which age group supplies the expected cases. In the volume's example one imprecise top age group contributed 3.6 of the expected cases and swung the comparative incidence figure from 19% to 59%.
- **"Country-level consumption correlates with country-level incidence."** That is the ecological fallacy in its original form. In the volume's constructed data a true relative risk of 2 came back as 4.43, with a negative baseline risk, and the two factors were independent at the individual level.
- **"The rise is a cohort effect."** Not estimable. Only the drift and the non-linear departures are identified, and a linear cohort effect with a quadratic period effect fits an age-period model perfectly.
- **"Five-year relative survival improved."** Ask which expected-survival estimator, which life table, and which years of diagnosis. Ederer I, Ederer II, and Hakulinen differ, and Ederer II makes expected survival depend on the cancer being studied.
- **"Survival improved after the screening program."** Nothing in this volume's survival chapter separates a true survival gain from lead time and length bias; those definitions sit in `references/epidemiology-definitions.md`, and the design-level answer is mortality, not survival.
