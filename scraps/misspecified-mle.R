n <- 10000
reps <- 1000
estimates <- numeric(reps)

for(m in 1:reps){
  X <- rlnorm(n)
  estimates[m] <- sqrt(mean (X^2))
}

hist(estimates, freq = FALSE, breaks = "Scott", 
     border = "white", 
     col = "lightblue",
     xlim = c(0, 5))

abline(v = exp(1))