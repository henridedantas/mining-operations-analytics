# Data cleaning
library(tidyverse)

data <- read_csv("data/mining_operations.csv", show_col_types = FALSE) |>
  mutate(
    date = as.Date(date),
    mine = as.factor(mine),
    equipment_id = as.factor(equipment_id),
    equipment_type = as.factor(equipment_type)
  ) |>
  drop_na()

glimpse(data)
summary(data)
