# Conventional (frequentist) survival analyses: reproduces the paper, then tests confounding,
# immortal time, missing data, and proportional hazards. Run from the package folder.
suppressMessages({
  library(survival)
  library(mice)
})
km <- list()
zph <- list()
logrank <- list()
d <- read.csv("data/pola.csv", na.strings = c("", "NA"))
d$pcv <- as.integer(d$treatment == "RT-PCV")
d$age10 <- (d$age - 50) / 10
d$male <- as.integer(d$sex == "Male")
d$eor <- factor(d$eor, c("GTR", "STR", "Biopsy"))
d$ecog <- factor(d$ecog, c("ECOG0", "ECOG1", "ECOG2-4"))
d$del <- as.integer(d$cdkn2a == "Deletion")
d$enh <- as.integer(d$contrast == "Present")
d$yr <- (d$year - 2014) / 5
adj <- "pcv+age10+male+eor+ecog+del"
res <- list()
add <- function(o, n, f, lab, row = "pcv") {
  s <- summary(f)$coefficients
  se <- if ("robust se" %in% colnames(s)) s[row, "robust se"] else s[row, "se(coef)"]
  b <- s[row, "coef"]
  res[[length(res) + 1]] <<- data.frame(outcome = o, analysis = lab, n = n, events = f$nevent, b = b, se = se, hr = exp(b), lo = exp(b - 1.96 * se), hi = exp(b + 1.96 * se), p = 2 * pnorm(-abs(b / se)), mcse = 0)
}
S <- function(o) paste0("Surv(", o, "_time,", o, "_status)~")
for (o in c("os", "pfs")) {
  k <- summary(survfit(as.formula(paste0(S(o), "treatment")), d), times = c(60, 120))
  km[[o]] <- data.frame(outcome = toupper(o), arm = sub("treatment=", "", k$strata), month = k$time, at_risk = k$n.risk, surv = k$surv, lo = k$lower, hi = k$upper)
  chi <- survdiff(as.formula(paste0(S(o), "treatment")), d)$chisq
  logrank[[o]] <- data.frame(outcome = toupper(o), chisq = chi, p = pchisq(chi, 1, lower.tail = FALSE))
  fx <- function(dd, r, lab, w = NULL) {
    fm <- as.formula(paste0(S(o), r))
    environment(fm) <- environment()
    f <- if (is.null(w)) coxph(fm, dd) else coxph(fm, dd, weights = dd[[w]], robust = TRUE)
    add(toupper(o), f$n, f, lab)
    f
  }
  fx(d, "pcv", "Unadjusted")
  f <- fx(d, adj, "Paper model, complete case")
  print(summary(f)$coefficients[, c(2, 5)])
  z <- cox.zph(f)$table
  zph[[o]] <- data.frame(outcome = toupper(o), term = rownames(z), z, row.names = NULL)
  fx(d, paste0(adj, "+yr"), "+ enrollment year")
  fx(d, paste0(adj, "+enh"), "+ enhancement")
  fx(d, paste0(adj, "+rt_dose"), "+ RT dose")
  cc <- d[complete.cases(d[, c("age10", "male", "eor", "ecog", "del", "enh", "yr")]), ]
  ps <- fitted(glm(pcv ~ age10 + I(age10^2) + male + eor + ecog + del + enh + yr, binomial, cc))
  cc$ow <- ifelse(cc$pcv == 1, 1 - ps, ps)
  cc$aw <- ifelse(cc$pcv == 1, mean(cc$pcv) / ps, (1 - mean(cc$pcv)) / (1 - ps))
  if (o == "os") {
    cat("PS range by arm\n")
    print(tapply(ps, cc$pcv, summary))
    X <- model.matrix(~ age10 + male + eor + ecog + del + enh + yr, cc)[, -1]
    smd <- function(w) {
      apply(X, 2, function(x) {
        m <- tapply(seq_along(x), cc$pcv, function(i) weighted.mean(x[i], w[i]))
        v <- tapply(x, cc$pcv, var)
        (m[2] - m[1]) / sqrt(mean(v))
      })
    }
    bal <- cbind(raw = smd(rep(1, nrow(cc))), overlap = smd(cc$ow), ate = smd(cc$aw))
    write.csv(data.frame(covariate = rownames(bal), bal, row.names = NULL), "results/balance.csv", row.names = FALSE)
  }
  fx(cc, "pcv", "Overlap weights", w = "ow")
  fx(cc, "pcv", "ATE weights", w = "aw")
  for (L in c(6, 12, 24)) fx(d[d[[paste0(o, "_time")]] > L, ], adj, paste0("Landmark ", L, " mo"))
  e <- d[d$treatment_detailed == "PCV-RT" | d$pcv == 0, ]
  fx(e, "pcv", "PCV first vs TMZ, unadjusted")
  fx(e, adj, "PCV first vs TMZ, adjusted")
  r <- d[d$treatment_detailed != "PCV-RT", ]
  fx(r, adj, "RT first then PCV vs TMZ, adjusted")
  g <- d[d$pcv == 1, ]
  g$pcv <- as.integer(g$treatment_detailed == "PCV-RT")
  fx(g, "pcv", "PCV first vs RT first, within PCV")
  if (o == "pfs") {
    d2 <- d
    k <- d2$os_status == 1 & d2$pfs_status == 0
    d2$pfs_status[k] <- 1
    d2$pfs_time[k] <- d2$os_time[k]
    fx(d2, adj, "5 uncounted deaths added")
  }
  v <- d[, c("pcv", "age10", "male", "eor", "ecog", "del", "enh", "yr", "rt_dose", paste0(o, "_time"), paste0(o, "_status"))]
  sf <- survfit(as.formula(paste0(S(o), "1")), d)
  v$na <- approx(c(0, sf$time), c(0, cumsum(sf$n.event / sf$n.risk)), v[[paste0(o, "_time")]], rule = 2)$y
  for (z in c("male", "del", "enh")) v[[z]] <- factor(v[[z]])
  pm <- make.predictorMatrix(v)
  pm[, paste0(o, "_time")] <- 0
  im <- mice(v, m = 50, maxit = 10, predictorMatrix = pm, seed = 20261226, printFlag = FALSE)
  fm <- as.formula(paste0(S(o), adj))
  environment(fm) <- globalenv()
  for (q in list(c(adj, "Multiple imputation, n=305"), c(paste0(adj, "+enh+yr"), "MI + enhancement + year"), c(paste0(adj, "+enh+yr+rt_dose"), "MI + enhancement + year + dose"))) {
    fs <- lapply(1:50, function(i) {
      x <- complete(im, i)
      fq <- as.formula(paste0(S(o), q[1]))
      environment(fq) <- environment()
      summary(coxph(fq, x))$coefficients["pcv", ]
    })
    b <- sapply(fs, `[`, "coef")
    s2 <- sapply(fs, `[`, "se(coef)")^2
    B <- mean(b)
    se <- sqrt(mean(s2) + (1 + 1 / 50) * var(b))
    res[[length(res) + 1]] <- data.frame(outcome = toupper(o), analysis = q[2], n = 305, events = sum(v[[paste0(o, "_status")]]), b = B, se = se, hr = exp(B), lo = exp(B - 1.96 * se), hi = exp(B + 1.96 * se), p = 2 * pnorm(-abs(B / se)), mcse = sd(b) / sqrt(50))
  }
  sp <- survSplit(as.formula(paste0(S(o), ".")), d, cut = 24, episode = "ep")
  tt <- paste0(o, "_time")
  f2 <- coxph(as.formula(paste0("Surv(tstart,", tt, ",", o, "_status)~I(pcv*(ep==1))+I(pcv*(ep==2))+age10+male+eor+ecog+del")), sp)
  add(toupper(o), f2$n, f2, "HR, first 24 mo", "I(pcv * (ep == 1))")
  add(toupper(o), f2$n, f2, "HR, after 24 mo", "I(pcv * (ep == 2))")
}
r <- do.call(rbind, res)
write.csv(r, "results/freq_R.csv", row.names = FALSE)
r[, 5:10] <- round(r[, 5:10], 3)
print(r)
write.csv(do.call(rbind, km), "results/km.csv", row.names = FALSE)
write.csv(do.call(rbind, zph), "results/ph_test.csv", row.names = FALSE)
write.csv(do.call(rbind, logrank), "results/logrank.csv", row.names = FALSE)
yr <- tapply(d$year, d$treatment, median)
age <- tapply(d$age, d$treatment, median)
write.csv(data.frame(arm = names(yr), n = as.vector(table(d$treatment)), median_year = as.vector(yr), median_age = as.vector(age), pcv_first = c(sum(d$treatment_detailed == "PCV-RT"), 0), deaths = as.vector(tapply(d$os_status, d$treatment, sum)), progressions = as.vector(tapply(d$pfs_status, d$treatment, sum))), "results/arms.csv", row.names = FALSE)
