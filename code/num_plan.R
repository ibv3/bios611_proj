library(readr)
library(ggplot2)

stellar_hosts <- read_csv("data/stellar_hosts.csv")

p <- ggplot(stellar_hosts, aes(x=sy_pnum)) +
  geom_histogram(bins=16) +
  labs(title = "Distribution of Number of Planets per System", 
       x = "Number of Planets", 
       y = "Count")

ggsave("figs/num_plan.png", p)
