library(tidyverse)
library(randomForest)

stellar_hosts <- read_csv("data/stellar_hosts.csv")

features <- c("st_teff", "st_rad", "st_mass", "st_met", "st_lum", "st_logg", 
              "st_age", "st_dens", "st_vsin", "st_rotp", "st_radv")

# data prep
model_data <- stellar_hosts |>
  select(all_of(c("hostname", features, "sy_pnum"))) |>
  filter(!is.na(sy_pnum), sy_pnum >= 1) |>
  mutate(
    planet_class = factor(
      if_else(sy_pnum == 1, "1", "2+"),
      levels = c("1", "2+")
    )
  )

# median imputation
for (col in features) {
  model_data[[col]][!is.finite(model_data[[col]])] <- NA
  med <- median(model_data[[col]], na.rm = TRUE)
  
  if (!is.finite(med)) {
    model_data[[col]] <- NULL
    features <- setdiff(features, col)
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
  y = train$planet_class,
  ntree = 1000,
  importance = TRUE
)

print(rf_model)

saveRDS(rf_model, "models/rf_model_2.rds")


# evaluation
predictions <- predict(
  rf_model,
  newdata = test[, features]
)

# Confusion matrix
conf_matrix <- table(
  Actual = test$planet_class,
  Predicted = predictions
)

print(conf_matrix)

# Classification metrics
TP <- conf_matrix["2+", "2+"]
TN <- conf_matrix["1", "1"]
FP <- conf_matrix["1", "2+"]
FN <- conf_matrix["2+", "1"]

accuracy <- (TP + TN) / sum(conf_matrix)
precision <- TP / (TP + FP)
recall <- TP / (TP + FN)
specificity <- TN / (TN + FP)
F1 <- 2 * (precision * recall) / (precision + recall)

cat("Accuracy:", accuracy, "\n")
cat("Precision:", precision, "\n")
cat("Recall:", recall, "\n")
cat("Specificity:", specificity, "\n")
cat("F1-score:", F1, "\n")

# Feature importance
importance(rf_model)
varImpPlot(rf_model)

importance_df <- as.data.frame(importance(rf_model)) |> rownames_to_column(var = "Variable")

p <- ggplot(importance_df,
            aes(x = reorder(Variable, MeanDecreaseGini),
                y = MeanDecreaseGini)) +
  
  geom_col(fill = "steelblue") +
  
  coord_flip() +
  
  labs(
    title = "Predictors of Exoplanetary System Multiplicity for Binary Classification",
    x = "Stellar Property",
    y = "Mean Decrease in Impurity"
  ) +
  
  theme_minimal()

ggsave("figs/feat_imp_class_1.png", plot = p)
