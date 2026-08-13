# Mining Operations Analytics
library(tidyverse)

data <- read_csv("data/mining_operations.csv", show_col_types = FALSE)

# KPI summary
kpis <- data |>
  summarise(
    total_production_t = sum(production_tonnes),
    avg_productivity_t_h = mean(productivity_t_h),
    avg_fuel_efficiency_l_t = mean(fuel_efficiency_l_per_t),
    total_failures = sum(failures),
    avg_failure_risk = mean(failure_risk)
  )

print(kpis)

# Performance by equipment type
equipment_summary <- data |>
  group_by(equipment_type) |>
  summarise(
    production_t = sum(production_tonnes),
    productivity_t_h = mean(productivity_t_h),
    fuel_efficiency_l_t = mean(fuel_efficiency_l_per_t),
    failures = sum(failures),
    .groups = "drop"
  ) |>
  arrange(desc(production_t))

print(equipment_summary)

# Correlations
numeric_data <- data |>
  select(production_tonnes, operating_hours, fuel_liters, temperature_c,
         vibration_mm_s, productivity_t_h, failures, failure_risk)

print(cor(numeric_data))
