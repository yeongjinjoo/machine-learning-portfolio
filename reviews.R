library(tm)
library(gmodels)
# Portfolio | reviews
set.seed(6110)
a <- read.csv("tripadvisor_hotel_reviews.csv", stringsAsFactors = F,
              encoding = "UTF-8")

a$type <- ifelse(a$Rating >= 3, "Positive", "Negative")

a$type <- factor(a$type)

prop.table(table(a$type))

library(SnowballC)
a_corpus <- VCorpus(VectorSource(a$Review))

a_corpus_clean <- tm_map(a_corpus,
                         content_transformer(tolower))
a_corpus_clean <- tm_map(a_corpus_clean, removeNumbers)
a_corpus_clean <- tm_map(a_corpus_clean, removePunctuation)
a_corpus_clean <- tm_map(a_corpus_clean, removeWords, stopwords("en"))
a_corpus_clean <- tm_map(a_corpus_clean, stemDocument)
a_corpus_clean <- tm_map(a_corpus_clean, stripWhitespace)

a_dtm <- DocumentTermMatrix(a_corpus_clean)

a_train <- a[1:6999,]
a_test <- a[7000:10000,]

a_dtm_train <- a_dtm[1:6999,]
a_dtm_test <- a_dtm[7000:10000,]

a_corpus_train <- a_corpus_clean[1:6999]
a_corpus_test <- a_corpus_clean[7000:10000]

a_dict <- findFreqTerms(a_dtm_train, 40)

a1_train <- a_dtm_train[, a_dict]
a1_test <- a_dtm_test[, a_dict]

convert_counts <- function(x) {
  x <- ifelse(x>3, "Positive", "No")
  return(x)
}

a1_train <- apply(as.matrix(a1_train), MARGIN = 2, convert_counts)
a1_test <- apply(as.matrix(a1_test), MARGIN = 2, convert_counts)

library(e1071)

a_classifier <- naiveBayes(a1_train, a_train$type)

a_test_pred <- predict(a_classifier, a1_test)

print(table(predicted=a_test_pred,actual=a_test$type))
a_classifier2 <- naiveBayes(a1_train, a_train$type,
                            laplace = 1)

a_test_pred2 <- predict(a_classifier2,a1_test)

CrossTable(a_test_pred2, a_test$type,
           prop.chisq = F, prop.r = F, prop.t = F,
           dnn = c("predicted", "actual"))

print(table(actual=a_test$type, predicted=a_test_pred2))
