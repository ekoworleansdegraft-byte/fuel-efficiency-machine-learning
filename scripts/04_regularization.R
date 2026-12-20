# Objective 4: Regularization and final comparison. Run after script 03.
library(glmnet)
x_train <- model.matrix(mpg~.,data=training_set)[,-1]
x_test <- model.matrix(mpg~.,data=testing_set)[,-1]
y_train <- training_set$mpg
y_test <- testing_set$mpg
stopifnot(identical(colnames(x_train),colnames(x_test)))
set.seed(123)
foldid <- sample(rep(1:10,length.out=nrow(x_train)))
ridge_model <- cv.glmnet(x_train,y_train,alpha=0,foldid=foldid,standardize=TRUE,type.measure='mse')
lasso_model <- cv.glmnet(x_train,y_train,alpha=1,foldid=foldid,standardize=TRUE,type.measure='mse')
elastic_model <- cv.glmnet(x_train,y_train,alpha=.5,foldid=foldid,standardize=TRUE,type.measure='mse')
regularized_models <- list(ridge=ridge_model,lasso=lasso_model,elastic_net=elastic_model)
regularized_predictions <- lapply(regularized_models,function(m) as.numeric(predict(m,newx=x_test,s='lambda.min')))
names(regularized_predictions) <- c('Ridge Regression','Lasso Regression','Elastic Net Regression')
predictions <- c(predictions,regularized_predictions)
performance <- do.call(rbind,lapply(names(predictions),function(n) data.frame(Model=n,evaluate_model(y_test,predictions[[n]]))))
performance_ranked <- performance[order(performance$RMSE),]
print(performance_ranked)
write.csv(performance_ranked,'results/model_performance.csv',row.names=FALSE)
for (n in names(regularized_models)) {
 m <- regularized_models[[n]]
 print(c(lambda.min=m$lambda.min,lambda.1se=m$lambda.1se))
 write.csv(as.matrix(coef(m,s='lambda.min')),paste0('results/',n,'_coefficients.csv'))
 png(paste0('figures/',n,'_cross_validation.png'),width=2400,height=1800,res=300)
 plot(m); dev.off()
}
comparison_plot <- ggplot(performance_ranked,aes(reorder(Model,-RMSE),RMSE,fill=Model)) + geom_col() + geom_text(aes(label=round(RMSE,3)),hjust=-.2) + coord_flip() + labs(title='Machine Learning Model Comparison',x=NULL,y='Testing RMSE (MPG)') + scale_y_continuous(expand=expansion(mult=c(0,.15))) + theme_minimal() + theme(legend.position='none')
ggsave('figures/model_comparison.png',comparison_plot,width=12,height=7,dpi=300)
all_predictions <- do.call(rbind,lapply(names(predictions),function(n) data.frame(Actual=y_test,Predicted=predictions[[n]],Model=n)))
prediction_plot <- ggplot(all_predictions,aes(Actual,Predicted)) + geom_point(color='steelblue',alpha=.7) + geom_abline(intercept=0,slope=1,color='red',linetype='dashed') + facet_wrap(~Model,ncol=4) + coord_equal() + labs(title='Actual vs. Predicted Fuel Efficiency',x='Actual MPG',y='Predicted MPG') + theme_minimal()
ggsave('figures/actual_vs_predicted.png',prediction_plot,width=16,height=9,dpi=300)
capture.output(sessionInfo(),file='results/session_info.txt')
