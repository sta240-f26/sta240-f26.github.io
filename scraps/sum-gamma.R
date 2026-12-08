


n <- 1000

X <- numeric(n)
Y <- numeric(n)
many_sums = numeric(n)

for(i in 1:n){
  X[i] <- rgamma(1, 1, 1)
  Y[i] <- rgamma(1, 2, 1)
  many_sums[i] <- X[i] + Y[i]
}


par(mfrow = c(3, 1), mar = c(1, 1, 1, 1))

hist(X, freq = FALSE, breaks = "Scott",
     border = NA, col = rgb(0, 1, 0, 0.5))
hist(Y, freq = FALSE, breaks = "Scott",
     border = NA, col = rgb(0, 0, 1, 0.5))

hist(many_sums, freq = FALSE, breaks = "Scott",
     border = NA, col = rgb(1, 0, 0, 0.5))


