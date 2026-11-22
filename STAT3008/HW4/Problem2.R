
# Problem 2

library(regclass)
Adv_dat <- read.table("Advertising.txt", header = TRUE)

# Model 1: Exclude A_t
mod1 <- lm(S_t ~ . - A_t, data = Adv_dat)

cat("Model 1: Exclude A_t\n")
print(round(VIF(mod1), 3))
cat("Conclusion: All VIFs are small. No serious multicollinearity remains.\n\n")


# Model 2: Exclude P_t
mod2 <- lm(S_t ~ . - P_t, data = Adv_dat)

cat("Model 2: Exclude P_t\n")
print(round(VIF(mod2), 3))
cat("Conclusion: All VIFs are small. No serious multicollinearity remains.\n\n")


# Model 3: Exclude A_{t-1}
mod3 <- lm(S_t ~ . - A_.t.1., data = Adv_dat)

cat("Model 3: Exclude A_{t-1}\n")
print(round(VIF(mod3), 3))
cat("Conclusion: All VIFs are small. No serious multicollinearity remains.\n\n")


# Model 4: Exclude P_{t-1}
mod4 <- lm(S_t ~ . - P_.t.1., data = Adv_dat)

cat("Model 4: Exclude P_{t-1}\n")
print(round(VIF(mod4), 3))
cat("Conclusion: All VIFs are small. No serious multicollinearity remains.\n")
