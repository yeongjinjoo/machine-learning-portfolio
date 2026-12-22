# Portfolio | ensemble
set.seed(6110)
house <- read.csv("house_price_prediction.csv")

house$price <- ifelse(house$price <= 450000, "L", "H")
house$price <- factor(house$price)

set.seed(6110)
house_rand <- house[order(runif(4553)),]
house_train <- house_rand[1:3553,]
house_test <- house_rand[3554:4553,]

library(gmodels)
library(C50)
house_model <- C5.0(house_train[-1], house_train$price)
house_model

house_pred_c <- predict(house_model, house_test)

CrossTable(house_test$price, house_pred_c,
           prop.chisq = F, prop.c = F, prop.r = F,
           dnn = c("actual price", "predict price"))

library(ipred)
set.seed(6110)
mybag <- ipred::bagging(price~., data = house_train, nbagg = 25)
house_pred_i <- predict(mybag, house_test)

CrossTable(house_test$price, house_pred_i,
           prop.chisq = F, prop.c = F, prop.r = F,
           dnn = c("actual price", "predict price"))

library(adabag)
set.seed(6110)
m_adaboost <- boosting(price~., data = house_train)
p_adaboost <- predict(m_adaboost, house_test)
CrossTable(house_test$price, p_adaboost$class,
           prop.chisq = F, prop.c = F, prop.r = F,
           dnn = c("actual price", "predict price"))

library(randomForest)
set.seed(6110)
rf <- randomForest(price~., data=house_train)
house_pred_r <- predict(rf, house_test)

CrossTable(house_test$price, house_pred_r,
           prop.chisq = F, prop.c = F, prop.r = F,
           dnn = c("actual price", "predict price"))

print(table(actual=house_test$price, predicted=house_pred_r))
