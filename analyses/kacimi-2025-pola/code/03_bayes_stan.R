# Primary analysis, engine 1: patient-level Bayesian model in Stan. Run from the package folder.
suppressMessages({
  library(rstan)
  library(jsonlite)
})
options(mc.cores = min(4, parallel::detectCores()))
d <- read.csv("data/pola.csv", na.strings = c("", "NA"))
ok <- complete.cases(d[, c("eor", "ecog", "cdkn2a")])
d <- d[ok, ]
X <- with(d, cbind((age - 50) / 10, sex == "Male", eor == "STR", eor == "Biopsy", ecog == "ECOG1", ecog == "ECOG2-4", cdkn2a == "Deletion")) * 1
cut <- c(0, 24, 48, 72, 96, Inf)
K <- 5
expo <- function(t) sapply(1:K, function(j) pmax(0, pmin(t, cut[j + 1]) - cut[j]))
# Priors on the log hazard ratio (post hoc: set after the paper was read; see README)
sk <- -log(.61) / 1.644854
lam <- sqrt((log(1.11 / .59) / 3.919928)^2 / .5 + .15^2)
noa <- sqrt((log(.92 / .17) / 3.919928)^2 + .2^2)
pr <- list(primary = list(os = list(c(.8, .2), c(log(.81), 0), c(lam, 1)), pfs = list(c(.8, .2), c(log(.39), 0), c(noa, 1))), skeptical = list(os = list(1, 0, sk), pfs = list(1, 0, sk)), vague = list(os = list(1, 0, 10), pfs = list(1, 0, 10)))
sm <- stan_model("code/model.stan")
out <- list()
dr <- list()
for (o in c("os", "pfs")) {
  for (p in names(pr)) {
    t <- d[[paste0(o, "_time")]]
    s <- d[[paste0(o, "_status")]]
    q <- pr[[p]][[o]]
    dat <- list(N = nrow(d), K = K, P = 7, X = X, a = 1 * (d$treatment == "RT-PCV"), d = s, ex = expo(t), k = findInterval(t, cut, left.open = TRUE), lr = log(sum(s) / sum(t)), np = length(q[[1]]), w = array(q[[1]]), pm = array(q[[2]]), ps = array(q[[3]]), Q = 3, te = expo(c(24, 60, 120)))
    f <- sampling(sm, dat, chains = 4, iter = 5000, warmup = 1000, seed = 20261226, refresh = 0, control = list(adapt_delta = .95))
    m <- monitor(as.array(f, pars = c("t", "h", "b", "S")), warmup = 0, print = FALSE)
    e <- extract(f)
    qq <- function(x) unname(quantile(x, c(.5, .025, .975)))
    S <- e$S
    r <- list(hr = qq(exp(e$t)), p = mean(e$t < 0), pimp = mean(e$t < log(if (o == "os") .8 else .65)), rhat = max(m[, "Rhat"]), ess = min(m[, "Bulk_ESS"], m[, "Tail_ESS"]), div = get_num_divergent(f), ess_t = m["t", "Bulk_ESS"], sd = sd(e$t), mean = mean(e$t))
    for (j in 1:3) {
      y <- c(24, 60, 120)[j]
      r[[paste0("y", y / 12)]] <- list(tmz = qq(1 - S[, j, 1]), pcv = qq(1 - S[, j, 2]), rd = qq(S[, j, 2] - S[, j, 1]), rr = qq((1 - S[, j, 2]) / (1 - S[, j, 1])), p = mean(S[, j, 2] > S[, j, 1]))
    }
    out[[o]][[p]] <- r
    if (p != "vague") dr[[paste(o, p)]] <- e$t
  }
}
write_json(out, "results/bayes_R.json", digits = 6, auto_unbox = TRUE, pretty = TRUE)
write.csv(as.data.frame(dr), "data/draws_R.csv", row.names = FALSE)
