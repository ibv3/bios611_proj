library(tidyverse)
library(randomForest)

rf_model <- readRDS("models/rf_model.rds")
model_data <- read_csv("models/model_data.csv")

# important features
importance_df <- data.frame(
  Variable = rownames(importance(rf_model, type = 1)),
  Importance = importance(rf_model, type = 1)[, 1]
) |>
  arrange(desc(Importance))

print(importance_df)

p <- ggplot(importance_df,
            aes(x = reorder(Variable, Importance),
                y = Importance)) +
  
  geom_col(fill = "steelblue") +
  
  coord_flip() +
  
  labs(
    title = "Predictors of Exoplanetary System Multiplicity",
    x = "Stellar Property",
    y = "Permutation Importance"
  ) +
  
  theme_minimal()

ggsave("figs/feat_imp_1.png", plot = p)

var_order <- importance_df$Variable

cor_matrix <- cor(
  model_data[, var_order],
  use = "complete.obs"
)

cor_long <- as.data.frame(cor_matrix) %>%
  rownames_to_column("Variable1") %>%
  pivot_longer(
    cols = -Variable1,
    names_to = "Variable2",
    values_to = "Correlation"
  ) %>%
  mutate(
    Variable1 = factor(Variable1, levels = var_order),
    Variable2 = factor(Variable2, levels = var_order)
  )

p <- ggplot(cor_long, aes(x = Variable1, y = Variable2, fill = Correlation)) +
  geom_tile(color = "white") +
  geom_text(aes(label = round(Correlation, 2)), size = 3) +
  scale_fill_gradient2(
    low = "blue",
    mid = "white",
    high = "red",
    midpoint = 0,
    limits = c(-1, 1),
    name = "Correlation"
  ) +
  scale_x_discrete(limits = var_order) +
  scale_y_discrete(limits = rev(var_order)) +
  coord_fixed() +
  theme_minimal() +
  theme(
    axis.title = element_blank(),
    axis.text.x = element_text(angle = 45, hjust = 1),
    panel.grid = element_blank()
  ) +
  labs(title = "Correlation Heatmap")

ggsave("figs/feat_imp_2.png", plot = p)