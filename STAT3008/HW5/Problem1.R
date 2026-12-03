# Problem 1(a)

BC_dat <- read.csv("BreastCancer.txt", header = TRUE)

BC_dat$Class <- ifelse(BC_dat$Class == "malignant", 1, 0)

mod1 <- glm(Class ~ ., data = BC_dat, family = "binomial")

summary(mod1)

# Odds ratios
exp(coef(mod1))

# R-squared
1 - mod1$deviance / mod1$null.deviance

# G-statistic
G <- mod1$null.deviance - mod1$deviance
G

# Critical value and p-value
qchisq(0.95, df = 9)
pchisq(G, df = 9, lower.tail = FALSE)


# Problem 1(b)

# 95% confidence interval
beta <- coef(mod1)["Cl.thickness"]
se <- summary(mod1)$coefficients["Cl.thickness", 2]

beta + c(-1, 1) * qnorm(0.975) * se

# Wald statistic for Cell.shape
beta <- coef(mod1)["Cell.shape"]
se <- summary(mod1)$coefficients["Cell.shape", 2]

Z <- beta / se
Z

qnorm(0.95)
2 * pnorm(-abs(Z))


# Problem 1(c)

mod2 <- glm(
  Class ~ Cl.thickness + Cell.shape +
    Marg.adhesion + Bare.nuclei + Bl.cromatin,
  data = BC_dat,
  family = "binomial"
)

summary(mod2)

# R-squared
1 - mod2$deviance / mod2$null.deviance

# Log-likelihood
L9 <- as.numeric(logLik(mod1))
L5 <- as.numeric(logLik(mod2))

L9
L5

# Compare the two models
G <- 2 * (L9 - L5)
G

qchisq(0.95, df = 4)
pchisq(G, df = 4, lower.tail = FALSE)

AIC(mod1, mod2)


# Problem 1(d)

x <- c(1, 6, 3, 8, 2, 5)

eta <- sum(coef(mod2) * x)

eta

# Probability of being benign
1 / (1 + exp(eta))


# Problem 1(e)

vars <- c(
  "Cl.thickness",
  "Cell.shape",
  "Marg.adhesion",
  "Bare.nuclei",
  "Bl.cromatin"
)

mod0 <- glm(Class ~ 1, data = BC_dat,
            family = "binomial")

results <- data.frame(
  Model = "Intercept only",
  p = 0,
  AIC = AIC(mod0)
)

for (p in 1:5) {
  subsets <- combn(vars, p, simplify = FALSE)

  for (v in subsets) {
    mod <- glm(
      reformulate(v, response = "Class"),
      data = BC_dat,
      family = "binomial"
    )

    results <- rbind(
      results,
      data.frame(
        Model = paste(v, collapse = " + "),
        p = p,
        AIC = -2 * as.numeric(logLik(mod)) + 2 * (p + 1)
      )
    )
  }
}

# Compare all possible models
results$AIC <- round(results$AIC, 3)
results

# Best model
results[which.min(results$AIC), ]

# Best model for each number of predictors
do.call(
  rbind,
  lapply(split(results, results$p),
         function(x) x[which.min(x$AIC), ])
)
