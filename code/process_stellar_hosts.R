library(dplyr)
library(readr)

input_file <- commandArgs(trailingOnly = TRUE)[1]

stellar_hosts <- read_csv(
  input_file,
  skip = 0,
  comment = "#"
  ) |> group_by(hostname) |>
    summarise(
      across(everything(), ~ first(na.omit(.x))),
      .groups = "drop"
    )

write_csv(stellar_hosts, "data/stellar_hosts.csv")