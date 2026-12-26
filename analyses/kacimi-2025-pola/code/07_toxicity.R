# Repeats the primary toxicity analysis of 07_toxicity.py in R.
set.seed(1)
n <- 1e6
f <- function(a) qbeta(c(.5, .025, .975), a[1], a[2])
p <- c(.5 + .5 * 11 + 28, .5 + .5 * 5 + 32)
t <- c(.5 + .5 * 5 + 5, .5 + .5 * 25 + 53)
d <- rbeta(n, p[1], p[2]) - rbeta(n, t[1], t[2])
cat("R primary PCV", round(f(p), 3), " TMZ", round(f(t), 3), " RD", round(quantile(d, c(.5, .025, .975)), 3), " P>0", mean(d > 0), "\n")
cat("Frequentist POLA: ")
x <- prop.test(c(28, 5), c(60, 58))
cat("RD", round(28 / 60 - 5 / 58, 3), "CI", round(x$conf.int, 3), " Fisher P", format(fisher.test(matrix(c(28, 32, 5, 53), 2))$p.value, digits = 2), "\n")
cat("Trial Fisher P", format(fisher.test(matrix(c(11, 5, 5, 25), 2))$p.value, digits = 2), "\n")
