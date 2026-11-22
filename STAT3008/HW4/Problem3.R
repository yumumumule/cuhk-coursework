
# Problem 3

adv <- read.table("Advertising.txt", header = TRUE)
z <- as.data.frame(scale(adv))

X <- as.matrix(z[, -1])
Y <- as.matrix(z[, 1])
n <- nrow(z)
p <- ncol(X)

XX <- t(X) %*% X / (n - 1)
XY <- t(X) %*% Y / (n - 1)


# (a) Ridge trace

k <- seq(0, 0.3, by = 0.005)
ridge <- matrix(0, length(k), p)

for (i in 1:length(k)) {
  ridge[i, ] <- solve(XX + k[i] * diag(p)) %*% XY
}

matplot(k, ridge, type = "l", lty = 1, col = 1:p,
        xlab = "k", ylab = "Standardized Ridge Coefficients",
        main = "Ridge Trace")
legend("topright", legend = colnames(X),
       col = 1:p, lty = 1, cex = 0.8)
abline(v = 0.05, lty = 2)

cat("(a) From the ridge trace, k = 0.05 is a reasonable choice.\n\n")


# (b) Iterative method

ols <- lm(S_t ~ . - 1, data = z)
s2 <- summary(ols)$sigma^2

k0 <- p * s2 / sum(coef(ols)^2)

theta <- solve(XX + k0 * diag(p)) %*% XY
k1 <- p * s2 / sum(theta^2)

theta <- solve(XX + k1 * diag(p)) %*% XY
k2 <- p * s2 / sum(theta^2)

theta <- solve(XX + k2 * diag(p)) %*% XY
k3 <- p * s2 / sum(theta^2)

theta <- solve(XX + k3 * diag(p)) %*% XY
k4 <- p * s2 / sum(theta^2)

cat("(b) Iteration values:\n")
print(round(c(k0, k1, k2, k3, k4), 3))
cat("The iterative method does not converge.\n")
cat("Using fixed-point k =", round(k0, 3), "\n\n")


# Compare Ridge with OLS on the original scale

theta <- solve(XX + k0 * diag(p)) %*% XY

ridge_slope <- as.vector(theta) * sd(adv$S_t) /
  sapply(adv[-1], sd)

ridge_intercept <- mean(adv$S_t) -
  sum(ridge_slope * sapply(adv[-1], mean))

ols_original <- lm(S_t ~ ., data = adv)

comparison <- data.frame(
  OLS = coef(ols_original),
  Ridge = c(ridge_intercept, ridge_slope)
)

cat("OLS versus Ridge coefficients:\n")
print(round(comparison, 3))
cat("Conclusion: Ridge reduces the magnitude of unstable coefficients.\n")
