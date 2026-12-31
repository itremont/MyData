# Plan, fixed 26 Dec 2026 before any Table S1 outcome analysis (priors carried over unchanged; all post hoc to the paper)
1 Reproduce: KM 5/10 y, log-rank, complete-case Cox (age, sex, surgery, ECOG, CDKN2A), n=259.
2 Primary Bayesian: piecewise-exponential PH model, same covariates, complete case. Cuts 24,48,72,96 mo. Primary, skeptical, vague priors on log HR; covariates normal(0,1). Standardized survival at 5 and 10 y. R/Stan and Python/PyMC.
3 Confounding: overlap weights and ATE weights (age, sex, surgery, ECOG, CDKN2A, enhancement, year), robust SE; multiple imputation; + year; + enhancement; + dose.
4 Immortal time: landmarks 6, 12, 24 mo (OS alive, PFS progression-free); PCV-first (n=55) vs TMZ; PCV-first vs RT-first.
5 PH test; HR before and after 24 mo.
Headline stays item 2; items 3-5 are sensitivity analyses, all reported.
