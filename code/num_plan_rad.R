library(dplyr)
library(ggplot2)
library(readr)

stellar_hosts <- read_csv("data/stellar_hosts.csv")
p <- stellar_hosts |>
  ggplot(aes(x = factor(sy_pnum), y = log(st_rad))) +
  geom_violin(
    fill = "steelblue",
    alpha = 0.5,
    trim = FALSE
  ) +
  geom_boxplot(
    width = 0.15,
    fill = "white",
    outlier.shape = NA
  ) +
  labs(
    x = "Number of planets",
    y = "Log(Stellar Radius) (Solar Radii)",
    title = "Log(Solar Radius) vs Number of Planets"
  ) +
  theme_minimal()

ggsave("figs/num_plan_rad.png", plot = p)