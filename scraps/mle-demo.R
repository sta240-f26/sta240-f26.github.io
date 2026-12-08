library(tidyverse)
library(openintro)

hist(births14$weeks, freq = FALSE, breaks = "Scott")

theta = mean(births14$weight)

curve(dnorm(x, mean = theta, sd = sd(births14$weight)), 
      from = min(births14$weight), to = max(births14$weight),
      add = TRUE, col = "red", lwd = 3)