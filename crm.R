# Portfolio | crm
set.seed(6110)
bank <- read.csv("bank.csv")

bank_df <- bank[, c("y", "age", "duration", "campaign", "emp.var.rate",
                    "cons.price.idx", "cons.conf.idx", "euribor3m", "nr.employed")]

bank_df$y <- factor(bank_df$y)

bank_train <- bank_df[1:3000, ]
bank_test <- bank_df[3001:4000, ]

library(kernlab)
model_SVM_v <- ksvm(y~., data = bank_train,
                    kernel = "vanilladot")

model_SVM_v

test_pred <- predict(model_SVM_v, bank_test)

table(test_pred, bank_test$y, dnn = c("predict", "actual"))

agr <- test_pred==bank_test$y
table(agr)

prop.table(table(agr))

model_SVM_r <- ksvm(y~., data = bank_train,
                    kernel = "rbfdot")

model_SVM_r

test_pred_r <- predict(model_SVM_r, bank_test)

table(test_pred_r, bank_test$y, dnn = c("predict", "actual"))

agr_r <- test_pred_r==bank_test$y
table(agr_r)

prop.table(table(agr_r))

print(table(actual=bank_test$y, predicted=test_pred_r))
