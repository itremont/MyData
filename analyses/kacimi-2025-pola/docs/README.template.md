# PCV or temozolomide for grade 3 oligodendroglioma: a Bayesian reanalysis of Kacimi et al (2025)

**Question.** In adults with IDH-mutant, 1p/19q-codeleted grade 3 oligodendroglioma treated with radiotherapy (RT), does PCV (procarbazine, lomustine, vincristine) give better survival and progression-free survival than temozolomide?

**Answer.** PCV very likely delays progression. A survival benefit is probable but less certain, because it weakens under a skeptical prior and after 2 years. PCV also causes many more severe side effects. Treatment was not randomized, so hidden differences between the groups could explain part of the benefit.

## Results at 5 years (patient-level)

Expected outcomes per 1000 similar patients, with 95% credible intervals (CrI). Survival and progression: primary prior, adjusted for age, sex, surgery, performance status, and *CDKN2A* status, n = {{int(F.loc[("OS","Paper model, complete case")].n)}} with complete data.

| | Temozolomide + RT | PCV + RT | Difference with PCV | Relative risk | NNT or NNH |
|---|---|---|---|---|---|
| Deaths, 5 y | {{per(B["os"]["primary"]["y5"]["tmz"])}} | {{per(B["os"]["primary"]["y5"]["pcv"])}} | {{per(B["os"]["primary"]["y5"]["rd"])}} fewer | {{hr(B["os"]["primary"]["y5"]["rr"])}} | NNT {{nnt(B["os"]["primary"]["y5"]["rd"])}} |
| Progression, 5 y | {{per(B["pfs"]["primary"]["y5"]["tmz"])}} | {{per(B["pfs"]["primary"]["y5"]["pcv"])}} | {{per(B["pfs"]["primary"]["y5"]["rd"])}} fewer | {{hr(B["pfs"]["primary"]["y5"]["rr"])}} | NNT {{nnt(B["pfs"]["primary"]["y5"]["rd"])}} |
| Severe (grade 3 or higher) side effects, during treatment\* | {{per(T["primary"]["tmz"])}} | {{per(T["primary"]["pcv"])}} | {{per(T["primary"]["rd"])}} more | {{hr(T["primary"]["rr"])}} | NNH {{nnt(T["primary"]["rd"])}} |

NNT, number needed to treat; NNH, number needed to harm.

\* **These side effects come from other patients, mostly with astrocytoma.** Kacimi et al did not report toxicity. See [Side effects](#side-effects).

| Outcome | Prior | Hazard ratio (95% CrI) | Probability of any benefit | Probability of an important benefit† |
|---|---|---|---|---|
| Survival | Primary | {{hr(B["os"]["primary"]["hr"])}} | {{prob(B["os"]["primary"]["p"])}} | {{prob(B["os"]["primary"]["pimp"])}} |
| Survival | Skeptical | {{hr(B["os"]["skeptical"]["hr"])}} | {{prob(B["os"]["skeptical"]["p"])}} | {{prob(B["os"]["skeptical"]["pimp"])}} |
| Survival | Vague | {{hr(B["os"]["vague"]["hr"])}} | {{prob(B["os"]["vague"]["p"])}} | {{prob(B["os"]["vague"]["pimp"])}} |
| Progression | Primary | {{hr(B["pfs"]["primary"]["hr"])}} | {{prob(B["pfs"]["primary"]["p"])}} | {{prob(B["pfs"]["primary"]["pimp"])}} |
| Progression | Skeptical | {{hr(B["pfs"]["skeptical"]["hr"])}} | {{prob(B["pfs"]["skeptical"]["p"])}} | {{prob(B["pfs"]["skeptical"]["pimp"])}} |
| Progression | Vague | {{hr(B["pfs"]["vague"]["hr"])}} | {{prob(B["pfs"]["vague"]["p"])}} | {{prob(B["pfs"]["vague"]["pimp"])}} |

† Hazard ratio of 0.80 or lower for survival and 0.65 or lower for progression, benchmarks adapted from ASCO<sup>1</sup> and ESMO<sup>2</sup> guidance. ESMO applies its cutoff to the lower confidence limit; here it is applied to the hazard ratio itself.

With the skeptical prior, the 5-year survival difference is {{n(B["os"]["skeptical"]["y5"]["rd"][0])}} fewer deaths per 1000 (95% CrI, {{n(-B["os"]["skeptical"]["y5"]["rd"][1])}} more to {{n(B["os"]["skeptical"]["y5"]["rd"][2])}} fewer).

![Survival curves and sensitivity analyses](figures/patient_level.png)

**Figure 1.** A and B, Unadjusted Kaplan-Meier curves with 95% bootstrap bands; hazard ratios come from the adjusted model with the primary prior. C and D, Hazard ratios under two priors across the sensitivity analyses. The gray band marks hazard ratios of 0.90 to 1.11 (little or no difference); the dashed line marks an important benefit.

![Icon array of benefits and harms](figures/icon_array.png)

**Figure 2.** Expected outcomes for 100 similar patients per treatment. Panel C shows grade 3 or higher side effects and comes from other glioma patients.

## Data source

Table S1 of Kacimi et al<sup>3</sup> (French POLA cohort): {{ARMS.n.sum()}} patients, {{ARMS.n["RT-PCV"]}} given PCV and {{ARMS.n["RT-TMZ"]}} given temozolomide, one row per patient.

**Table S1 is not in this repository, and neither is any patient-level file made from it.** Download `ds_jco.24.00049_tables1.xlsx` from the Data Supplement of the [article page](https://doi.org/10.1200/JCO.24.00049). `.gitignore` blocks the file and the `data/` folder.

## How to run it

```bash
conda env create -f environment.yml
conda activate kacimi
bash run_all.sh /path/to/ds_jco.24.00049_tables1.xlsx
```

The run takes about 5 minutes on 4 cores. It was tested on Linux; for an exact rebuild there, use `conda create -n kacimi --file conda-linux-64.lock`. It has not been tested on a Mac.

| Step | Script | Writes |
|---|---|---|
| 1 | `code/01_clean.py` | `data/pola.csv` (never committed) |
| 2 | `code/02_conventional.R` | `freq_R.csv`, `km.csv`, `balance.csv`, `ph_test.csv`, `logrank.csv`, `arms.csv` |
| 3 | `code/03_bayes_stan.R` with `model.stan` | `bayes_R.json` (main results) |
| 4 | `code/04_bayes_pymc.py` | `bayes_py.json` (same model, second engine) |
| 5 | `code/05_superseded_10y.py` | `superseded_10y.json` |
| 6 | `code/06_sensitivity.py` | `sensitivity.csv`, `checks.json` |
| 7 | `code/07_toxicity.py`, `07_toxicity.R` | `tox.json` |
| 8, 9 | `code/08_figure_patient_level.py`, `09_figure_icons.py` | `figures/` (EPS and PDF; PNG is a preview) |
| 10 | `code/10_compare.py` | `comparison.csv` |
| 11 | `code/11_write_docs.py` | `README.md`, `TEACHING-NOTES.md` |

**Reproduction check.** This run compared {{len(CMP)}} numbers with those saved on 26 December 2026 (`results/saved-2026-12-26/`). {{(~CMP.ok).sum() or "None"}} fell outside simulation error. The only visible changes were in the multiple-imputation models, by at most {{f"{CMP[CMP.quantity.str.contains('mputation|MI ') & CMP.quantity.str.endswith('/ b')].difference.max():.3f}"}} on the log hazard ratio.

## Methods

**Main model.** A piecewise-exponential proportional hazards model: the baseline risk may change at 24, 48, 72, and 96 months, and treatment multiplies it by one hazard ratio. It uses the paper's covariates and patients with complete data. Predicted 5-year risks are averaged over all patients, first as if everyone had temozolomide, then as if everyone had PCV. Stan and PyMC were coded separately; their means differed by at most {{f"{CHK['engine_worst_ratio']:.2f}"}} of the allowed simulation error, with no divergent transitions.

**The paper is reproduced first.**

| | Published | This rerun |
|---|---|---|
| Survival, adjusted hazard ratio (95% CI) | 0.53 (0.30-0.92) | {{cox("OS","Paper model, complete case")}} |
| Progression-free survival, adjusted hazard ratio (95% CI) | 0.38 (0.25-0.58) | {{cox("PFS","Paper model, complete case")}} |
| 5-year survival, PCV | 89% (85-94) | {{km("OS","RT-PCV",60)}} |
| 5-year survival, temozolomide | 75% (66-84) | {{km("OS","RT-TMZ",60)}} |
| 10-year survival, PCV | 72% (61-85) | {{km("OS","RT-PCV",120)}} |
| 10-year survival, temozolomide | 60% (49-73) | {{km("OS","RT-TMZ",120)}} |

**The plan** ([PLAN.md](PLAN.md)) was written after the paper was read but before any Table S1 outcome was analyzed. It named both 5 and 10 years. The choice to lead with 5 years came later, after seeing how few patients remained at 10 years.

## Priors

**All priors were set after reading the paper, so they are post hoc.** That is why the skeptical results sit beside the primary ones. Each prior describes the log hazard ratio (PCV vs temozolomide).

| Prior | Survival | Progression |
|---|---|---|
| Primary (80% weight) | Centered on 0.81, from a US registry (95% CI, 0.59-1.11).<sup>4</sup> Its variance is doubled, plus SD 0.15 for bias, because it was not randomized. | Centered on 0.39, from the codeleted subgroup of the randomized NOA-04 trial (95% CI, 0.17-0.92).<sup>5</sup> SD 0.20 is added because those patients had chemotherapy without RT. |
| Primary (20% weight) | Centered on no effect, SD 1, in case the earlier study misleads. | Same |
| Skeptical | Centered on no effect, with a 5% chance of a hazard ratio of 0.61 or lower. | Same |
| Vague | Centered on no effect, SD 10. | Same |

Covariate effects have normal priors (mean 0, SD 1). Baseline log hazards have normal priors (SD 1.5) centered on the overall event rate in these data.

## Sensitivity analyses

Conventional hazard ratios (95% CI). `results/sensitivity.csv` has every analysis under both priors.

| Threat | Analysis | Survival | Progression |
|---|---|---|---|
| Confounding | Overlap weights<sup>6</sup> balancing 7 factors, including enrollment year | {{cox("OS","Overlap weights")}} | {{cox("PFS","Overlap weights")}} |
| Missing data | Multiple imputation,<sup>7</sup> all {{ARMS.n.sum()}} patients | {{cox("OS","Multiple imputation, n=305")}} | {{cox("PFS","Multiple imputation, n=305")}} |
| RT dose | Added to the paper's model, n = {{int(F.loc[("OS","+ RT dose")].n)}} | {{cox("OS","+ RT dose")}} | {{cox("PFS","+ RT dose")}} |
| Immortal time<sup>8</sup> | Only patients event-free at 12 months | {{cox("OS","Landmark 12 mo")}} | {{cox("PFS","Landmark 12 mo")}} |
| Immortal time | Only patients event-free at 24 months | {{cox("OS","Landmark 24 mo")}} | {{cox("PFS","Landmark 24 mo")}} |
| Immortal time | PCV given before RT vs temozolomide | {{cox("OS","PCV first vs TMZ, adjusted")}} | {{cox("PFS","PCV first vs TMZ, adjusted")}} |
| Changing effect | First 24 months | {{cox("OS","HR, first 24 mo")}} | {{cox("PFS","HR, first 24 mo")}} |
| Changing effect | After 24 months | {{cox("OS","HR, after 24 mo")}} | {{cox("PFS","HR, after 24 mo")}} |

The survival benefit looks concentrated in the first 2 years, but the early and late estimates could differ by chance (*P* = {{f"{CHK['OS_early_vs_late']['p']:.2f}"}}).

## Side effects

- **Data:** the POLA network's grade 3 IDH-mutant **astrocytoma** cohort.<sup>9</sup> Severe toxicity affected 28 of 60 PCV patients and 5 of 58 temozolomide patients with records.
- **Definition:** severe means grade 3 or higher on the Common Terminology Criteria for Adverse Events, version 4.0.<sup>10</sup> "Serious" is a separate regulatory term, defined by outcomes such as death or hospitalization.<sup>11</sup> The cohort did not report serious events.
- **Type:** blood toxicity affected 16 of 60 PCV and 3 of 58 temozolomide patients. Liver toxicity affected 11 of 56 PCV and 0 of 56 temozolomide patients. The paper does not say how many events caused symptoms.
- **Prior, at half weight:** early results of a randomized trial in high-risk grade 2 and grade 3 gliomas:<sup>12</sup> 11 of 16 with PCV and 5 of 30 with temozolomide.
- **Missing records:** 14 temozolomide and 7 PCV patients. If all 14 had severe toxicity and none of the 7 did, the excess with PCV falls to {{per(T["missing: worst case for the PCV excess"]["rd"])}} per 1000.
- **Outside check:** 65% of patients given PCV plus RT in RTOG 9402 had grade 3 or 4 toxicity.<sup>13</sup>

A low blood count is not equivalent to a death. Do not subtract one row of the table from another.

## Limits, and what would fix them

1. **Confounding by indication.** Physicians and patients chose the regimen. PCV patients enrolled later (median {{int(ARMS.median_year["RT-PCV"])}} vs {{int(ARMS.median_year["RT-TMZ"])}}; standardized difference {{f"{BAL.raw['yr']:.2f}"}} before weighting). Weighting cannot balance frailty, tumor size, or center, which Table S1 lacks. *Fix:* randomized data. CODEL compares these regimens; its registry record listed it as active and not recruiting, last verified in January 2026, with completion of the primary endpoint expected in October 2029.<sup>14</sup>
2. **Immortal time.** Patients who had RT first had to stay well enough to start PCV. Table S1 has no treatment start dates, so the landmark analyses are only a partial test. *Fix:* request the dates from the authors.
3. **Post hoc priors.** *Fix:* weigh the skeptical results, or change the priors in the code.
4. **Borrowed toxicity data.** Harm in codeleted oligodendroglioma may differ. *Fix:* request toxicity records for these patients.
5. **One hazard ratio may hide a changing effect.**<sup>15</sup> The 5-year risks assume a constant ratio. *Fix:* a model that lets the ratio vary over time.
6. **Uncounted deaths.** Five patients died without a recorded progression. Counting them moves the progression hazard ratio from {{f"{F.loc[('PFS','Paper model, complete case')].hr:.2f}"}} to {{f"{F.loc[('PFS','5 uncounted deaths added')].hr:.2f}"}}.
7. **Few patients at 10 years.** Only {{KM.loc[("OS","RT-PCV",120)].at_risk.astype(int)}} PCV and {{KM.loc[("OS","RT-TMZ",120)].at_risk.astype(int)}} temozolomide patients were still followed for survival.

## Superseded: 10-year table from the published hazard ratios

**Do not cite this table.** It was the first pass, made before Table S1 was available. It applies an adjusted hazard ratio to an unadjusted temozolomide curve and relies on the few patients followed to 10 years. The 5-year patient-level results replace it. Every cell is a posterior median, so a difference may not equal one column minus the other.

| Superseded, per 1000 at 10 years | Temozolomide + RT | PCV + RT | Fewer events with PCV |
|---|---|---|---|
| Deaths | {{n(1-OLD["OS 10 y"]["primary"]["control"][0])}} | {{n(1-OLD["OS 10 y"]["primary"]["treated"][0])}} | {{per(OLD["OS 10 y"]["primary"]["diff"])}} |
| Progression or death | {{n(1-OLD["PFS 10 y"]["primary"]["control"][0])}} | {{n(1-OLD["PFS 10 y"]["primary"]["treated"][0])}} | {{per(OLD["PFS 10 y"]["primary"]["diff"])}} |

## References

1. Ellis LM, Bernstein DS, Voest EE, et al. American Society of Clinical Oncology perspective: raising the bar for clinical trials by defining clinically meaningful outcomes. *J Clin Oncol*. 2014;32(12):1277-1280. [doi:10.1200/JCO.2013.53.8009](https://doi.org/10.1200/JCO.2013.53.8009)
2. Cherny NI, Dafni U, Bogaerts J, et al. ESMO-Magnitude of Clinical Benefit Scale version 1.1. *Ann Oncol*. 2017;28(10):2340-2366. [doi:10.1093/annonc/mdx310](https://doi.org/10.1093/annonc/mdx310)
3. Kacimi SEO, Dehais C, Feuvret L, et al. Survival outcomes associated with first-line procarbazine, CCNU, and vincristine or temozolomide in combination with radiotherapy in IDH-mutant 1p/19q-codeleted grade 3 oligodendroglioma. *J Clin Oncol*. 2025;43(3):329-338. [doi:10.1200/JCO.24.00049](https://doi.org/10.1200/JCO.24.00049)
4. Lamba N, McAvoy M, Kavouridis VK, et al. Short-term outcomes associated with temozolomide or PCV chemotherapy for 1p/19q-codeleted WHO grade 3 oligodendrogliomas: a national evaluation. *Neurooncol Pract*. 2022;9(3):201-207. [doi:10.1093/nop/npac004](https://doi.org/10.1093/nop/npac004)
5. Wick W, Roth P, Hartmann C, et al. Long-term analysis of the NOA-04 randomized phase III trial of sequential radiochemotherapy of anaplastic glioma with PCV or temozolomide. *Neuro Oncol*. 2016;18(11):1529-1537. [doi:10.1093/neuonc/now133](https://doi.org/10.1093/neuonc/now133)
6. Li F, Morgan KL, Zaslavsky AM. Balancing covariates via propensity score weighting. *J Am Stat Assoc*. 2018;113(521):390-400. [doi:10.1080/01621459.2016.1260466](https://doi.org/10.1080/01621459.2016.1260466)
7. van Buuren S, Groothuis-Oudshoorn K. mice: multivariate imputation by chained equations in R. *J Stat Softw*. 2011;45(3):1-67. [doi:10.18637/jss.v045.i03](https://doi.org/10.18637/jss.v045.i03)
8. Suissa S. Immortal time bias in pharmacoepidemiology. *Am J Epidemiol*. 2008;167(4):492-499. [doi:10.1093/aje/kwm324](https://doi.org/10.1093/aje/kwm324)
9. Esteyrie V, Dehais C, Martin E, et al. Radiotherapy plus procarbazine, lomustine, and vincristine versus radiotherapy plus temozolomide for IDH-mutant anaplastic astrocytoma: a retrospective multicenter analysis of the French POLA cohort. *Oncologist*. 2021;26(5):e838-e846. [doi:10.1002/onco.13701](https://doi.org/10.1002/onco.13701)
10. National Cancer Institute. Common Terminology Criteria for Adverse Events (CTCAE), version 4. Accessed December 28, 2026. <https://dctd.cancer.gov/research/ctep-trials/for-sites/adverse-events/ctcae-v4.pdf>
11. US Food and Drug Administration. What is a serious adverse event? Accessed December 28, 2026. <https://www.fda.gov/safety/reporting-serious-problems-fda/what-serious-adverse-event>
12. Menon N, Chatterjee A, Gupta T, et al. CTNI-34. Toxicity profile and compliance of patients with high risk grade 2 or grade 3 gliomas receiving adjuvant PCV versus adjuvant temozolomide. *Neuro Oncol*. 2021;23(suppl 6):vi67. Conference abstract. [doi:10.1093/neuonc/noab196.259](https://doi.org/10.1093/neuonc/noab196.259)
13. Intergroup Radiation Therapy Oncology Group Trial 9402; Cairncross G, Berkey B, Shaw E, et al. Phase III trial of chemotherapy plus radiotherapy compared with radiotherapy alone for pure and mixed anaplastic oligodendroglioma. *J Clin Oncol*. 2006;24(18):2707-2714. [doi:10.1200/JCO.2005.04.3414](https://doi.org/10.1200/JCO.2005.04.3414)
14. Radiation therapy with concomitant and adjuvant temozolomide versus radiation therapy with adjuvant PCV chemotherapy in patients with anaplastic glioma or low grade glioma (CODEL). ClinicalTrials.gov identifier: NCT00887146. Accessed December 26, 2026. <https://clinicaltrials.gov/study/NCT00887146>
15. Hernán MA. The hazards of hazard ratios. *Epidemiology*. 2010;21(1):13-15. [doi:10.1097/EDE.0b013e3181c1ea43](https://doi.org/10.1097/EDE.0b013e3181c1ea43)
