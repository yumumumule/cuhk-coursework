# Homework 4 - Autocorrelation, Multicollinearity, and Model Selection

**STAT3008A | The Chinese University of Hong Kong**

This assignment uses R to diagnose autocorrelated errors, assess
multicollinearity, fit ridge regression, and compare candidate regression models.

## Problem 1 - Autocorrelation in Crude Oil Production

Fit a linear trend to log crude oil production and check whether errors are
serially correlated.

**Tasks:**
- Plot standardized residuals in observation order.
- Calculate the Durbin–Watson statistic and the runs test quantities.
- Estimate lag-one autocorrelation, fit a quasi-differenced model, and recompute the Durbin–Watson statistic.

**Code:** `Problem1.R`

## Problem 2 - Variance Inflation Factors for Advertising Data

Check how removing one current or lagged advertising predictor at a time
affects multicollinearity in the sales regression.

**Tasks:**
- Fit four reduced regression models.
- Calculate variance inflation factors for the predictors in each model.

**Code:** `Problem2.R`

## Problem 3 - Ridge Regression for Advertising Data

Use standardized advertising data to examine how ridge regression changes the
estimated coefficients.

**Tasks:**
- Plot a ridge trace over a grid of penalty values.
- Compute successive penalty estimates using the iterative method.
- Compare ridge and ordinary least squares coefficients on the original scale.

**Code:** `Problem3.R`

The displayed penalty estimates increase across the four updates. The
coefficient comparison uses the initial estimate, `k0`.

## Problem 4 - Gasoline Consumption Model Selection

Compare six proposed models for gasoline consumption and explore forward
selection.

**Tasks:**
- Compare adjusted R-squared, Mallows' Cp, AIC, and BIC across the six models.
- Plot gasoline consumption against selected predictors.
- Screen predictors using correlations and test the candidate addition at the 5% level.

**Code:** `Problem4.R`

## Files

| File | Description |
| --- | --- |
| `Problem1.R` | Residual diagnostics and a first-order autocorrelation correction |
| `Problem2.R` | Variance inflation factors for four reduced advertising models |
| `Problem3.R` | Ridge trace, penalty iteration, and coefficient comparison |
| `Problem4.R` | Model comparison, scatterplots, and forward selection |
| `Crude-Oil-Production.txt` | Year and crude oil production in barrels |
| `Advertising.txt` | Sales and current and lagged advertising predictors |
| `Gasoline-Consumption.txt` | Gasoline consumption and 11 predictors |

## Running the Code

Run the scripts from this HW4 folder in R or RStudio. Problem 2 requires the
`regclass` package. Problems 1, 3, and 4 use base R.

```r
# Install once if needed for Problem 2.
install.packages("regclass")

source("Problem1.R")
source("Problem2.R")
source("Problem3.R")
source("Problem4.R")
```

You can also run a script with `Rscript Problem1.R`, substituting the file
name as needed. Numerical results print to the console. In noninteractive
sessions, R normally writes plots to `Rplots.pdf` in the working directory.
