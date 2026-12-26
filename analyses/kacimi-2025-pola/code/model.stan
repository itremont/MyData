// Piecewise-exponential proportional hazards model.
// h: log hazard in each of K time bands; b: covariate effects; t: log hazard ratio, PCV vs temozolomide.
data {
  int N;                 // patients
  int K;                 // time bands
  int P;                 // covariates
  matrix[N, P] X;
  vector[N] a;           // 1 = PCV, 0 = temozolomide
  array[N] int d;        // 1 = event
  matrix[N, K] ex;       // months at risk in each band
  array[N] int k;        // band in which follow-up ended
  real lr;               // log of the overall event rate (center of the prior on h)
  int np;                // components in the prior on t
  vector[np] w;
  vector[np] pm;
  vector[np] ps;
  int Q;                 // time points for predicted survival
  matrix[Q, K] te;
}
parameters {
  vector[K] h;
  vector[P] b;
  real t;
}
model {
  vector[N] eta = X * b + t * a;
  vector[np] l;
  h ~ normal(lr, 1.5);
  b ~ normal(0, 1);
  for (j in 1:np) l[j] = log(w[j]) + normal_lpdf(t | pm[j], ps[j]);
  target += log_sum_exp(l);
  for (i in 1:N) target += d[i] * (h[k[i]] + eta[i]) - exp(eta[i]) * dot_product(ex[i], exp(h));
}
generated quantities {
  // Survival averaged over all patients, as if everyone had temozolomide (column 1) or PCV (column 2).
  matrix[Q, 2] S;
  {
    vector[N] xb = X * b;
    for (q in 1:Q) {
      real H = dot_product(te[q], exp(h));
      S[q, 1] = mean(exp(-H * exp(xb)));
      S[q, 2] = mean(exp(-H * exp(xb + t)));
    }
  }
}
