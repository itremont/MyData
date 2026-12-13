# design_core.R: arithmetic for the biostat-methods evidence and design app.
# Pure functions, no Shiny. Sourced by app.R and by ../check_apps.R.

# ---- 1. What a P value can and cannot say about the null --------------------
# Sellke, Bayarri, Berger 2001 (Am Stat 55:62-71): for p < 1/e, the Bayes factor
# for H0 over H1 is at least -e p ln(p), whatever prior is put on the alternative
# within a broad class. Goodman 1999 (Ann Intern Med 130:1005-1013): for a normal
# test statistic z, the smallest Bayes factor any alternative can give is
# exp(-z^2 / 2). Both are lower bounds: the evidence against H0 is at most this strong.
bf_bound_sbb <- function(p) ifelse(p < exp(-1), -exp(1) * p * log(p), 1)
bf_bound_goodman <- function(p) exp(-qnorm(p / 2)^2 / 2)  # two-sided p to |z|

# Lower bound on P(H0 | data) given prior P(H0) = pi0 and a Bayes factor B for H0.
post_null <- function(B, pi0) 1 / (1 + (1 - pi0) / pi0 / B)

# ---- 2. Operating characteristics of a Bayesian two-arm binary design --------
# Decision rule: declare efficacy at a look when P(p_T > p_C | data) >= thr, with
# independent beta(a, b) priors per arm. Optional futility: stop when that
# probability falls below fut. Looks are equally spaced in patients per arm.

# P(X > Y), X ~ beta(a1, b1), Y ~ beta(a2, b2), by quadrature on a fine grid.
prob_superior <- function(a1, b1, a2, b2, grid = 4000) {
  x <- (seq_len(grid) - 0.5) / grid
  sum(dbeta(x, a1, b1) * pbeta(x, a2, b2)) / grid
}

look_sizes <- function(n_per_arm, looks) unique(round(n_per_arm * seq_len(looks) / looks))

simulate_design <- function(p_c, p_t, n_per_arm, looks = 1, thr = 0.975, fut = NA,
                            a = 1, b = 1, nsim = 2000, seed = 1) {
  set.seed(seed)
  ns <- look_sizes(n_per_arm, looks)
  cache <- new.env(hash = TRUE)
  ps <- function(xt, nt, xc, nc) {
    k <- paste(xt, nt, xc, nc)
    v <- cache[[k]]
    if (is.null(v)) { v <- prob_superior(a + xt, b + nt - xt, a + xc, b + nc - xc); assign(k, v, envir = cache) }
    v
  }
  yt <- matrix(rbinom(nsim * n_per_arm, 1, p_t), nsim)
  yc <- matrix(rbinom(nsim * n_per_arm, 1, p_c), nsim)
  out <- data.frame(efficacy = logical(nsim), futility = logical(nsim), n_used = n_per_arm,
                    stop_look = NA_integer_, max_prob = NA_real_)
  for (i in seq_len(nsim)) {
    mx <- 0
    for (j in seq_along(ns)) {
      n <- ns[j]
      pr <- ps(sum(yt[i, 1:n]), n, sum(yc[i, 1:n]), n)
      mx <- max(mx, pr)
      if (pr >= thr) { out$efficacy[i] <- TRUE; out$n_used[i] <- n; out$stop_look[i] <- j; break }
      if (is.finite(fut) && j < length(ns) && pr < fut) { out$futility[i] <- TRUE; out$n_used[i] <- n; out$stop_look[i] <- j; break }
    }
    out$max_prob[i] <- mx
  }
  out
}

summarise_oc <- function(sim, n_per_arm) {
  pe <- mean(sim$efficacy)
  list(p_efficacy = pe, mcse = sqrt(pe * (1 - pe) / nrow(sim)),
       p_stop_early = mean(!is.na(sim$stop_look) & sim$n_used < n_per_arm),
       p_futility = mean(sim$futility), expected_n_per_arm = mean(sim$n_used))
}

# Threshold that holds the simulated type I error at or below alpha under the
# null, ignoring futility (futility can only lower type I error, so this is
# conservative). Rejection at any look happens iff the running maximum of the
# posterior probability reaches thr, so the answer is a quantile of max_prob.
calibrate_thr <- function(null_sim, alpha) {
  m <- sort(null_sim$max_prob, decreasing = TRUE)
  k <- floor(alpha * length(m))
  if (k < 1) return(min(1, m[1] + 1e-9))
  # smallest threshold rejecting at most k of the simulated null trials
  min(1, m[k + 1] + 1e-9)
}
