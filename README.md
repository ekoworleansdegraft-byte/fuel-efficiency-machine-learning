# Predicting Vehicle Fuel Efficiency Using Machine Learning

## Project Overview
This project investigates the determinants of vehicle fuel
efficiency and compares eight regression-based machine
learning models using R.

## Research Objectives

1. Examine the relationship between vehicle characteristics and fuel efficiency.
2. Identify the most important predictors of fuel efficiency.
3. Develop and evaluate machine learning regression models.
4. Assess the contribution of regularization to predictive performance.

## Dataset

- Source: [UCI Auto MPG Dataset](https://archive.ics.uci.edu/dataset/9/auto+mpg)
- Original observations: 398
- Complete observations: 392
- Training observations: 313
- Testing observations: 79
- Dependent variable: Miles per gallon (MPG)
- Independent variables: 7

## Research Methodology

- Exploratory data analysis
- Pearson correlation analysis
- ANOVA and Kruskal-Wallis tests
- Multiple regression and diagnostic tests
- Heteroscedasticity-robust standard errors
- Partial R-squared and random forest importance
- 80:20 training and testing split
- 10-fold cross-validation for regularization
- Predictive model evaluation

## Correlation Analysis

![Correlation Heatmap](figures/correlation_heatmap.png)

## Predictor Importance

![Predictor Importance](figures/variable_importance.png)

Model year and vehicle weight were the two strongest
predictors based on partial R-squared.

## Machine Learning Models and Performance

| Model | MAE | RMSE | R-squared |
|---|---:|---:|---:|
| Support Vector Regression | 1.9781 | 2.7364 | 0.8551 |
| Random Forest | 2.0246 | 2.8205 | 0.8461 |
| Polynomial Regression | 2.0722 | 2.9226 | 0.8348 |
| Elastic Net | 2.0422 | 2.9273 | 0.8342 |
| Lasso Regression | 2.0937 | 2.9585 | 0.8307 |
| Ridge Regression | 2.0294 | 2.9775 | 0.8285 |
| Multiple Linear Regression | 2.1536 | 2.9956 | 0.8264 |
| Decision Tree | 2.7237 | 3.8600 | 0.7117 |

## Model Comparison

![Model Comparison](figures/model_comparison.png)

## Actual vs. Predicted Fuel Efficiency

![Predictions](figures/actual_vs_predicted.png)

## Regularization

### Ridge Regression
![Ridge](figures/ridge_cross_validation.png)

### Lasso Regression
![Lasso](figures/lasso_cross_validation.png)

### Elastic Net Regression
![Elastic Net](figures/elastic_net_cross_validation.png)

## Key Findings

- Support Vector Regression achieved the lowest testing RMSE.
- Model year and weight were consistently important predictors.
- All three regularized models modestly improved upon ordinary multiple linear regression.
- Lasso and elastic net performed automatic feature selection.
- Random forest outperformed individual decision tree regression.

## Reproducing the Analysis

Open the project root directory in RStudio.
Install the required packages and run the scripts in order:

```r
source("scripts/01_exploratory_analysis.R")
source("scripts/02_predictor_importance.R")
source("scripts/03_machine_learning.R")
source("scripts/04_regularization.R")
```

## Limitations

- The dataset contains historical vehicle observations.
- Performance is based on a single train-test split.
- Preliminary exploration used the full dataset.
- Most model hyperparameters were not extensively optimized.
- External validation is needed to establish generalizability.
- Statistical associations do not establish causality.

## Tools and Technologies

R, RStudio, ggplot2, car, lmtest, sandwich,
randomForest, e1071, rpart, rpart.plot and glmnet.

## Author

**Ekow Orleans de-Graft**

Graduate Student | Higher Education and Student Affairs

University of Connecticut (UConn)

Research Interests: Higher Education, Machine Learning,
Predictive Analytics and Evidence-Informed Decision-Making.
