curve(x / (1 - x), from = 0, to = 1, n = 1000, 
      ylim = c(0, 25), 
      xaxs = "i", yaxs = "i", 
      bty = "n", col = "red", lwd = 3, 
      ylab = "g(x) = x / (1 - x)")
abline(v = 1, lty = 2)



plot(0, col = "white", xlim = c(-1, 1), ylim = c(-1, 1), xaxt = "n", yaxt = "n", bty = "n",
     xlab = "R", ylab = "S")
polygon(c(0, 2, 2, 0), c(-2, -2, 2, 2), col = "salmon")
abline(v = 0, lwd = 3)
abline(h = 0, lwd = 3)
