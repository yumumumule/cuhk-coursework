
# Problem 1

oil <- read.csv("Crude-Oil-Production.txt")
model <- lm(log(Barrels) ~ Year, data = oil)
e <- residuals(model)
n <- length(e)

# (a)
plot(rstandard(model),
     xlab = "Index", ylab = "Standardized Residual")
abline(h = 0, col = "red")

cat("(a) The residuals show long runs of the same sign,\n")
cat("suggesting positive autocorrelation.\n\n")


# (b)
d <- sum(diff(e)^2) / sum(e^2)

cat("(b) DW =", round(d, 3), "\n")
cat("Since d < dL = 1.34, there is significant positive autocorrelation.\n\n")


# (c)
n1 <- sum(e > 0)
n2 <- sum(e < 0)
runs <- length(rle(e > 0)$lengths)

mu <- 2*n1*n2/(n1+n2) + 1
sd_runs <- sqrt(2*n1*n2*(2*n1*n2-n1-n2) /
                  ((n1+n2)^2*(n1+n2-1)))

cat("(c) Runs =", runs, "Expected =", round(mu, 3),
    "SD =", round(sd_runs, 3), "\n")
cat("There are far fewer runs than expected,\n")
cat("indicating positive autocorrelation.\n\n")


# (d)
rho <- sum(e[-1] * e[-n]) / sum(e^2)

y <- log(oil$Barrels)
x <- oil$Year

ys <- y[-1] - rho*y[-n]
xs <- x[-1] - rho*x[-n]

model2 <- lm(ys ~ xs)

b0 <- coef(model2)[1] / (1-rho)
b1 <- coef(model2)[2]

e2 <- residuals(model2)
d2 <- sum(diff(e2)^2) / sum(e2^2)

cat("(d) rho =", round(rho, 3), "\n")
cat("Corrected intercept =", round(b0, 3),
    "Slope =", round(b1, 3), "\n")
cat("DW after correction =", round(d2, 3), "\n")
cat("Positive autocorrelation is reduced but still remains\n")
cat("after one iteration.\n")
