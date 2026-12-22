# Portfolio | recommend
set.seed(6110)
library(recommenderlab)
data("Jester5k")

Jester5k50 <- Jester5k[rowCounts(Jester5k) > 50,]

train <- Jester5k50[1:700,]
test <- Jester5k50[701:1000,]

rec_j <- Recommender(train,
                   method = "UBCF",
                   parameter = list(method = "Cosine"))

rec_j1 <- Recommender(train,
                    method = "IBCF",
                    parameter = list(method = "Cosine"))

pred_j <- predict(rec_j,
                test,
                n = 100)

pred_j1 <- predict(rec_j1,
                 test,
                 n = 100)

scheme_j <- evaluationScheme(train,
                           method = "split",
                           given = 3,
                           goodRating = 4)

evUBCF_j <- list("user-based CF_Cosine" = list(name = "UBCF",
                                             param = list(method = "Cosine")))

evIBCF_j <- list("item-based CF_Cosine" = list(name = "IBCF",
                                             param = list(method = "Cosine")))

result_j <- evaluate(scheme_j,
                   evUBCF_j,
                   n = c(1,50,100))

result_j1 <- evaluate(scheme_j,
                    evIBCF_j,
                    n = c(1,50, 100))

print(avg(result_j))
print(avg(result_j1))
