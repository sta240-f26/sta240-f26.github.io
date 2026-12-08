
# ==============================================================================
# Ideal version
# ==============================================================================

truth <- 2

set.seed(8675309)

n = 750
reps = 5000
estimates = numeric(reps)

MASTER_DATA = rexp(n, truth)

for(m in 1:reps){
  #X = rexp(n, rate = truth)
  X = sample(MASTER_DATA, n, replace = TRUE)
  estimates[m] = 1 / mean(X)
}

hist(estimates, freq = FALSE, breaks = "Scott", 
     border = "white", 
     col = "lightblue",
     xlim = c(0, 5)
     )

curve(dgamma(1 / x, shape = n, rate = n * truth) / x^2, 
      from = 0, 
      to = 1.2*max(estimates),
      n = 1000, 
      col = "red",
      add = TRUE,
      lwd = 3)

abline(v = truth, lty = 2, lwd = 4)

# ==============================================================================
# Bootstrap version
# ==============================================================================
