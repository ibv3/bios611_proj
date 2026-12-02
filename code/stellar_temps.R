library(dplyr)
library(ggplot2)
library(readr)

stellar_hosts <- read_csv("data/stellar_hosts.csv")

# temps
p <- stellar_hosts |>
  ggplot(aes(x = st_teff)) +
  geom_histogram(bins=500) +
  geom_vline(xintercept=mean(stellar_hosts$st_teff, na.rm = TRUE)) +
  labs(title="Distribution of Stellar Temperatures", 
       x="Temperature (K)", y="Count")

ggsave("figs/stellar_temps.png", plot = p)


# spectrals
spectral_order <- as.factor(c('O', 'B', 'A', 'F', 'G', 'K', 'M', 'L', 'T', 'Y'))

p <- stellar_hosts |> select(st_spectype) |> 
  mutate(st_specclass = factor(
    toupper(substr(st_spectype, 1, 1)),
    levels = spectral_order
    )
  ) |>
  ggplot(aes(x = st_specclass)) +
  geom_bar() +
  labs(title="Distribution of Spectral Types", 
       x="Spectral Type", y="Count")

ggsave("figs/spectral_types.png", plot = p)