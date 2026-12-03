# Homework 5 - Logistic Regression and Model Selection

**STAT3008A | The Chinese University of Hong Kong**

This assignment uses binary logistic regression in R to model whether a
breast tumor is benign or malignant from nine cell characteristics.

## Problem 1 - Breast Cancer Classification

**Tasks**

- Fit the full nine-predictor model, report odds ratios, and test overall model significance.
- Construct a 95% Wald confidence interval for `Cl.thickness` and test the coefficient of `Cell.shape`.
- Fit the specified five-predictor model and compare it with the full model using a likelihood-ratio test and AIC.
- Estimate the probability of a benign tumor for the predictor values given in the assignment.
- Compare the five-predictor model with all of its subsets using AIC, including the intercept-only model.

**Code** `Problem1.R`

## Files

| File | Description |
| --- | --- |
| `Problem1.R` | Logistic regression, inference, prediction, and subset selection |
| `BreastCancer.txt` | Comma-separated assignment data with 683 observations and a benign or malignant class label |

## Running the Code

Run the script from this HW5 folder. It uses base R and prints the results to
the console.

```sh
Rscript Problem1.R
```
