# Objective 3: Five baseline regression models. Run after script 02.
library(e1071)
library(rpart)
library(rpart.plot)
set.seed(123)
train_index <- sample(1:nrow(rf_data),size=floor(.8*nrow(rf_data)))
training_set <- rf_data[train_index,]
testing_set <- rf_data[-train_index,]
evaluate_model <- function(actual,predicted) {
 errors <- actual-predicted
 data.frame(MAE=mean(abs(errors)),MSE=mean(errors^2),RMSE=sqrt(mean(errors^2)),R2=1-sum(errors^2)/sum((actual-mean(actual))^2))
}
mlr_model <- lm(mpg~.,data=training_set)
poly_model <- lm(mpg~. + I(weight^2) + I(model_year^2),data=training_set)
svr_model <- svm(mpg~.,data=training_set,type='eps-regression',kernel='radial',cost=1,epsilon=.1,scale=TRUE)
set.seed(123)
tree_model <- rpart(mpg~.,data=training_set,method='anova')
rpart.plot(tree_model)
set.seed(123)
forest_model <- randomForest(mpg~.,data=training_set,ntree=500,mtry=2,importance=TRUE)
mlr_predictions <- predict(mlr_model,newdata=testing_set)
poly_predictions <- predict(poly_model,newdata=testing_set)
svr_predictions <- predict(svr_model,newdata=testing_set)
tree_predictions <- predict(tree_model,newdata=testing_set)
forest_predictions <- predict(forest_model,newdata=testing_set)
predictions <- list('Multiple Linear Regression'=mlr_predictions,'Polynomial Regression'=poly_predictions,'Support Vector Regression'=svr_predictions,'Decision Tree Regression'=tree_predictions,'Random Forest Regression'=forest_predictions)
performance <- do.call(rbind,lapply(names(predictions),function(n) data.frame(Model=n,evaluate_model(testing_set$mpg,predictions[[n]]))))
print(performance)
