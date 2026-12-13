# check_apps.R: headless check of the biostat-methods Shiny app.
#   Rscript check_apps.R        Exit 0 = all PASS, 1 = any FAIL.
suppressPackageStartupMessages(library(shiny))
self <- sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1])
here <- dirname(normalizePath(gsub("~+~", " ", self, fixed = TRUE)))
app_dir <- file.path(here, "evidence_and_design")
source(file.path(app_dir, "design_core.R"))
res <- list()
ok <- function(id, cond, what) { res[[length(res) + 1]] <<- data.frame(id = id, result = if (isTRUE(cond)) "PASS" else "FAIL", what = what); invisible(cond) }

ok("B1", abs(bf_bound_sbb(0.05) - (-exp(1) * 0.05 * log(0.05))) < 1e-12 && abs(bf_bound_sbb(0.05) - 0.40716) < 1e-4,
   sprintf("Sellke-Bayarri-Berger bound at P = 0.05 is %.5f (hand value 0.40716)", bf_bound_sbb(0.05)))
ok("B2", abs(bf_bound_goodman(0.05) - exp(-qnorm(0.975)^2 / 2)) < 1e-12 && abs(bf_bound_goodman(0.05) - 0.14653) < 1e-4,
   sprintf("Goodman minimum Bayes factor at P = 0.05 (z = 1.96) is %.5f (hand value 0.14653)", bf_bound_goodman(0.05)))
ok("B3", abs(post_null(bf_bound_sbb(0.05), 0.5) - 0.2893) < 1e-3,
   sprintf("50:50 prior, P = 0.05: P(null | data) at least %.4f (published 0.289)", post_null(bf_bound_sbb(0.05), 0.5)))
set.seed(7); x <- rbeta(1e6, 13, 9); y <- rbeta(1e6, 8, 14)
ok("B4", abs(prob_superior(13, 9, 8, 14) - mean(x > y)) < 0.002,
   sprintf("P(X > Y) for two beta distributions: quadrature %.4f vs 1e6 draws %.4f", prob_superior(13, 9, 8, 14), mean(x > y)))
s1 <- summarise_oc(simulate_design(0.3, 0.3, 200, 1, 0.975, NA, 1, 1, 4000, 11), 200)
ok("B5", abs(s1$p_efficacy - 0.025) < 3 * sqrt(0.025 * 0.975 / 4000) + 0.004,
   sprintf("one analysis, flat priors, threshold 0.975: simulated type I error %.4f, close to one-sided 0.025", s1$p_efficacy))
s3 <- summarise_oc(simulate_design(0.3, 0.3, 200, 5, 0.975, NA, 1, 1, 4000, 12), 200)
ok("B6", s3$p_efficacy > s1$p_efficacy + 0.01,
   sprintf("five analyses at the same threshold inflate type I error: %.4f vs %.4f", s3$p_efficacy, s1$p_efficacy))
nc <- simulate_design(0.2, 0.2, 60, 3, 0.9999999, NA, 1, 1, 4000, 101)
th <- calibrate_thr(nc, 0.025)
fresh <- summarise_oc(simulate_design(0.2, 0.2, 60, 3, th, NA, 1, 1, 4000, 202), 60)
ok("B7", fresh$p_efficacy <= 0.025 + 2 * fresh$mcse,
   sprintf("calibrated threshold %.4f gives fresh-set type I error %.4f (target 0.025, MC SE %.4f)", th, fresh$p_efficacy, fresh$mcse))

testServer(shinyAppDir(app_dir), {
  session$setInputs(p = 0.05, pi0 = 0.5, pc = 0.2, pt = 0.35, n = 60, looks = 3, thr = 0.975, fut = 0.1,
                    a = 1, b = 1, alpha = 0.025, nsim = 400, seed = 1)
  ok("B8", grepl("28.9%", output$calib_text$html, fixed = TRUE) && !is.null(output$calib_plot),
     "calibrator renders and states at least 28.9% for P = 0.05 with a 50:50 prior")
  session$setInputs(go = 1)
  ok("B9", nzchar(output$oc_table) && !is.null(output$oc_plot), "design simulator renders its table and histogram")
  session$setInputs(cal = 1)
  ok("B10", grepl("Calibrated threshold", output$cal_text$html), "calibration renders with a fresh-set check")
})
out <- do.call(rbind, res); print(out, row.names = FALSE)
cat(sprintf("\n%d PASS, %d FAIL\n", sum(out$result == "PASS"), sum(out$result == "FAIL")))
quit(status = if (any(out$result == "FAIL")) 1 else 0)
