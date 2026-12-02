library(dplyr)
library(ggplot2)
library(readr)

stellar_hosts <- read_csv("data/stellar_hosts.csv")

p <- stellar_hosts |>
  ggplot(aes(x=log(st_mass), y=log(st_rad), color=st_age)) +
  geom_point(size=.1,alpha=.6) +
  scale_color_viridis_c(option = "inferno", na.value = "grey") +
  labs(title = "Log-Log Plot of Stellar Radius vs Mass by Stellar Age",
       x = "Log(Stellar Mass) (Solar masses)",
       y = "Log(Stellar Radius (Solar radii)",
       color = "Age (Gyr)")

ggsave("figs/rad_age_1.png", plot = p)


# trying several regressions
s2 <- stellar_hosts |> mutate(log_rad = log(st_rad), log_mass = log(st_mass)) |> 
  select(log_rad, log_mass, st_age) |> tidyr::drop_na()
m2_1 <- lm(log_rad ~ log_mass, data = s2)
summary(m2_1)

m2_2 <- lm(log_rad ~ log_mass + I(exp(log_mass)), data = s2)
summary(m2_2)

m2_3 <- lm(log_rad ~ log_mass + I(exp(log_mass)) * st_age, data = s2)
summary(m2_3)

# predictions
ages <- c(0, 4, 8, 12, 16)

newdata <- expand.grid(
  log_mass = seq(min(s2$log_mass, na.rm = TRUE),
                 max(s2$log_mass, na.rm = TRUE),
                 length.out = 100),
  st_age = as.numeric(ages)
)

newdata$m2_1 <- predict(m2_1, newdata)
newdata$m2_2 <- predict(m2_2, newdata)
newdata$m2_3 <- predict(m2_3, newdata)

p <- ggplot(s2, aes(log_mass, log_rad, color=st_age)) +
  geom_point(size=.1, alpha=.2) +
  geom_line(
    data = newdata,
    aes(x = log_mass, y = m2_1),
    color = "blue",
    linewidth = .3
  ) +
  geom_line(
    data = newdata,
    aes(x = log_mass, y = m2_2),
    color = "green",
    linewidth = .3, linetype=5
  ) +
  scale_color_viridis_c(option = "inferno", na.value = "grey") + 
  theme_minimal() +
  labs(title = "Regressions for Stellar Radius vs Mass by Stellar Age",
       x = "Log(Stellar Mass) (Solar masses)",
       y = "Log(Stellar Radius (Solar radii)",
       color = "Age (Gyr") +
  ylim(-5, 5)

ggsave("figs/rad_age_2.png", plot = p)
  

p <- ggplot(s2, aes(log_mass, log_rad, color=st_age)) +
  geom_point(size=.1, alpha=.2)  +
  
  geom_line(
    data = newdata,
    aes(x = log_mass, y = m2_2),
    color = "green",
    linewidth = .1,
    linetype=5
  ) +
  
  geom_line(
    data = newdata,
    aes(x = log_mass, y = m2_3, group = st_age,
        color = st_age),
    linewidth = .2
  ) +
  scale_color_viridis_c(option = "inferno", na.value = "grey") + 
  
  theme_minimal() +
  labs(title = "Age Regressions for Stellar Radius vs Mass",
       x = "Log(Stellar Mass) (Solar masses)",
       y = "Log(Stellar Radius (Solar radii)",
       color = "Age (Gyr)") +
  ylim(-5, 5)


ggsave("figs/rad_age_3.png", plot = p)
