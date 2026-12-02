library(dplyr)
library(ggplot2)
library(readr)

stellar_hosts <- read_csv("data/stellar_hosts.csv")

p <- stellar_hosts |> 
  ggplot(aes(x=st_met, y=st_teff)) +
  geom_point(size=.1,alpha=.6) + 
  labs(title = "Stellar Temperature vs Stellar Metallicity",
       x = "Stellar Metallicity (Fe/H)",
       y = "Stellar Effective Temperature (K)")

ggsave("figs/temp_met_1.png", plot = p)

p <- stellar_hosts |>
  ggplot(aes(x = st_met)) +
  geom_histogram(bins=1000) +
  labs(title = "Distribution of Stellar Metallicity",
       x = "Stellar Metallicity (Fe/H)",
       y = "Count")

ggsave("figs/temp_met_2.png", plot = p)


# regression
s3 <- stellar_hosts |> select(st_met, st_teff) |> tidyr::drop_na()
m3 <- lm(st_teff ~ st_met, data = s3)
summary(m3)


# preds 
newdata3 <- expand.grid(
  st_met = seq(min(s3$st_met), max(s3$st_met), length.out = 100))

newdata3$m3 <- predict(m3, newdata3)

p <- ggplot(s3, aes(st_met, st_teff)) +
  geom_point(size=.1,alpha=.6)  +
  geom_line(
    data = newdata3,
    aes(x = st_met, y = m3),
    color = "blue",
    linewidth = .3
  ) +
  theme_minimal() +
  labs(title = "Regression of Stellar Temperature vs Stellar Metallicity",
       x = "Stellar Metallicity (Fe/H)",
       y = "Stellar Effective Temperature (K)")

ggsave("figs/temp_met_3.png", plot = p)