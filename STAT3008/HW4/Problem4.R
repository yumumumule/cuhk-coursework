# STAT3008 HW4 - Problem 4

gas <- read.table("Gasoline-Consumption.txt", header = TRUE)
names(gas) <- c("Y", paste0("X", 1:11))
n <- nrow(gas)

# (a)
cat("(a) I would not include all 11 predictors because some are highly\n")
cat("correlated, which may cause multicollinearity and overfitting.\n\n")

# (b) Compare the six suggested models
m1 <- lm(Y ~ X1, data = gas)
m2 <- lm(Y ~ X10, data = gas)
m3 <- lm(Y ~ X1 + X10, data = gas)
m4 <- lm(Y ~ X2 + X10, data = gas)
m5 <- lm(Y ~ X8 + X10, data = gas)
m6 <- lm(Y ~ X8 + X5 + X10, data = gas)

# Common full model: X1, X2, X5, X8 and X10
full <- lm(Y ~ X1 + X2 + X5 + X8 + X10, data = gas)
s2 <- sum(residuals(full)^2) / df.residual(full)

adjR2 <- c(summary(m1)$adj.r.squared, summary(m2)$adj.r.squared,
           summary(m3)$adj.r.squared, summary(m4)$adj.r.squared,
           summary(m5)$adj.r.squared, summary(m6)$adj.r.squared)

SSE <- c(deviance(m1), deviance(m2), deviance(m3),
         deviance(m4), deviance(m5), deviance(m6))
p <- c(2, 2, 3, 3, 3, 4)   # Number of coefficients including intercept
Cp <- SSE / s2 + 2*p - n

# AIC and BIC formulas from the lecture slides
AIC_values <- n * log(SSE / n) + 2*p
BIC_values <- n * log(SSE / n) + p*log(n)

results <- data.frame(Adj_R2 = adjR2, Cp = Cp,
                      AIC = AIC_values, BIC = BIC_values)
rownames(results) <- paste0("Model ", 1:6)

cat("(b) Full-model error variance =", round(s2, 3), "\n")
print(round(results, 3))
cat("Conclusion: Model 6 has the highest adjusted R-squared,\n")
cat("the lowest Cp and AIC. BIC favors Model 1.\n")
cat("Model 5 has a Cp value closest to its number of parameters.\n")
cat("I prefer Model 6 overall.\n\n")

# (c) Scatterplots
par(mfrow = c(2, 2))
plot(gas$X1, gas$Y, xlab = "X1", ylab = "Y", main = "Y vs X1")
plot(gas$X2, gas$Y, xlab = "X2", ylab = "Y", main = "Y vs X2")
plot(gas$X8, gas$Y, xlab = "X8", ylab = "Y", main = "Y vs X8")
plot(gas$X10, gas$Y, xlab = "X10", ylab = "Y", main = "Y vs X10")
par(mfrow = c(1, 1))

cat("(c) The scatterplots suggest a negative relationship, with possible\n")
cat("curvature, so a linear relationship may not fully describe the data.\n\n")

# (d) Forward selection using t-tests at 5% level
cat("(d) Correlations with Y:\n")
print(round(cor(gas$Y, gas[, c("X1", "X2", "X5", "X8", "X10")]), 3))

fs1 <- lm(Y ~ X1, data = gas)
cat("Step 1: X1 is selected; p-value =",
    signif(coef(summary(fs1))["X1", "Pr(>|t|)"], 3), "\n")

cat("Correlations with residuals after Step 1:\n")
print(round(cor(residuals(fs1),
                gas[, c("X2", "X5", "X8", "X10")]), 3))

fs2 <- lm(Y ~ X1 + X5, data = gas)
cat("Step 2: Try adding X5; p-value =",
    round(coef(summary(fs2))["X5", "Pr(>|t|)"], 3), "\n")
cat("Conclusion: X5 is not significant at the 5% level.\n")
cat("Forward selection stops with Y ~ X1.\n")
