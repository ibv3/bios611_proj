library(tidyverse)
library(randomForest)

stellar_hosts <- read_csv("data/stellar_hosts.csv")

features <- c("st_teff", "st_rad", "st_mass", "st_met", "st_lum", "st_logg", 
              "st_age", "st_dens", "st_vsin", "st_rotp", "st_radv")

# data prep
model_data <- stellar_hosts |>
  select(all_of(c("hostname", features, "sy_pnum"))) |>
  filter(!is.na(sy_pnum), sy_pnum >= 1)

for (col in features) {
  model_data[[col]][!is.finite(model_data[[col]])] <- NA
  med <- median(model_data[[col]], na.rm = TRUE) # median imputation
  if (!is.finite(med)) {
    model_data[[col]] <- NULL
  } else {
    model_data[[col]][is.na(model_data[[col]])] <- med
  }
}

write_csv(model_data, "models/model_data.csv")


# training
set.seed(123)

train_rows <- sample(
  seq_len(nrow(model_data)),
  size = floor(0.8 * nrow(model_data))
)

train <- model_data[train_rows, ]
test <- model_data[-train_rows, ]

rf_model <- randomForest(
  x = train[, features],
  y = train$sy_pnum,
  ntree = 1000,
  importance = TRUE
)

print(rf_model)

saveRDS(rf_model, "models/rf_model.rds")

# evaluation
predictions <- predict(
  rf_model,
  newdata = test[, features]
)
RMSE <- sqrt(mean((test$sy_pnum - predictions)^2))

MAE <- mean(abs(test$sy_pnum - predictions))

R2 <- 1 - sum((test$sy_pnum - predictions)^2) /
  sum((test$sy_pnum - mean(test$sy_pnum))^2)

cat("RMSE:", RMSE, "\n")
cat("MAE:", MAE, "\n")
cat("R-squared:", R2, "\n")