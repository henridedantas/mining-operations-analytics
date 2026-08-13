# ============================================================
# MINING OPERATIONS ANALYTICS
# Operational data analysis for mining operations
# ============================================================

library(tidyverse)

# ============================================================
# 1. LOAD DATA
# ============================================================

data <- read_csv(
  "data/mining_operations.csv",
  show_col_types = FALSE
)

# ============================================================
# 2. DATA OVERVIEW
# ============================================================

cat("\n===== DATASET OVERVIEW =====\n")
print(dim(data))
print(str(data))
print(summary(data))

cat("\n===== MISSING VALUES =====\n")
print(colSums(is.na(data)))

# ============================================================
# 3. GENERAL KPIs
# ============================================================

kpis <- data |>
  summarise(
    total_production = sum(production_tonnes),
    average_productivity = mean(productivity_t_h),
    average_fuel_consumption = mean(fuel_liters),
    total_failures = sum(failures),
    average_temperature = mean(temperature_c),
    average_vibration = mean(vibration_mm_s),
    average_fuel_efficiency = mean(fuel_efficiency_l_per_t)
  )

cat("\n===== GENERAL KPIs =====\n")
print(kpis)

# ============================================================
# 4. ANALYSIS BY MINE
# ============================================================

mine_analysis <- data |>
  group_by(mine) |>
  summarise(
    production_tonnes = sum(production_tonnes),
    operating_hours = sum(operating_hours),
    productivity_t_h = mean(productivity_t_h),
    fuel_efficiency_l_t = mean(fuel_efficiency_l_per_t),
    failures = sum(failures),
    failure_risk = mean(failure_risk),
    .groups = "drop"
  ) |>
  arrange(desc(production_tonnes))

cat("\n===== ANALYSIS BY MINE =====\n")
print(mine_analysis)

# ============================================================
# 5. ANALYSIS BY EQUIPMENT TYPE
# ============================================================

equipment_analysis <- data |>
  group_by(equipment_type) |>
  summarise(
    production_tonnes = sum(production_tonnes),
    operating_hours = sum(operating_hours),
    productivity_t_h = mean(productivity_t_h),
    fuel_efficiency_l_t = mean(fuel_efficiency_l_per_t),
    failures = sum(failures),
    failure_risk = mean(failure_risk),
    .groups = "drop"
  ) |>
  arrange(desc(productivity_t_h))

cat("\n===== ANALYSIS BY EQUIPMENT =====\n")
print(equipment_analysis)

# ============================================================
# 6. EQUIPMENT PERFORMANCE
# ============================================================

equipment_performance <- data |>
  group_by(equipment_id, equipment_type) |>
  summarise(
    production_tonnes = sum(production_tonnes),
    productivity_t_h = mean(productivity_t_h),
    fuel_efficiency_l_t = mean(fuel_efficiency_l_per_t),
    failures = sum(failures),
    failure_risk = mean(failure_risk),
    .groups = "drop"
  ) |>
  arrange(desc(productivity_t_h))

cat("\n===== TOP EQUIPMENT BY PRODUCTIVITY =====\n")
print(head(equipment_performance, 10))

# ============================================================
# 7. FUEL EFFICIENCY
# ============================================================

fuel_analysis <- data |>
  group_by(equipment_type) |>
  summarise(
    avg_fuel = mean(fuel_liters),
    avg_production = mean(production_tonnes),
    fuel_efficiency = mean(fuel_efficiency_l_per_t),
    .groups = "drop"
  ) |>
  arrange(fuel_efficiency)

cat("\n===== FUEL EFFICIENCY =====\n")
print(fuel_analysis)

# ============================================================
# 8. FAILURE ANALYSIS
# ============================================================

failure_analysis <- data |>
  group_by(equipment_type) |>
  summarise(
    total_failures = sum(failures),
    failure_rate = mean(failures > 0),
    avg_temperature = mean(temperature_c),
    avg_vibration = mean(vibration_mm_s),
    avg_failure_risk = mean(failure_risk),
    .groups = "drop"
  ) |>
  arrange(desc(total_failures))

cat("\n===== FAILURE ANALYSIS =====\n")
print(failure_analysis)

# ============================================================
# 9. DAILY PRODUCTION
# ============================================================

daily_production <- data |>
  group_by(date) |>
  summarise(
    production_tonnes = sum(production_tonnes),
    operating_hours = sum(operating_hours),
    .groups = "drop"
  )

cat("\n===== DAILY PRODUCTION =====\n")
print(head(daily_production))

# ============================================================
# 10. CORRELATION ANALYSIS
# ============================================================

correlation_data <- data |>
  select(
    operating_hours,
    production_tonnes,
    fuel_liters,
    failures,
    temperature_c,
    vibration_mm_s,
    productivity_t_h,
    failure_risk,
    fuel_efficiency_l_per_t
  )

correlation_matrix <- cor(correlation_data)

cat("\n===== CORRELATION MATRIX =====\n")
print(round(correlation_matrix, 2))

# ============================================================
# 11. OUTLIER DETECTION
# ============================================================

Q1 <- quantile(data$production_tonnes, 0.25)
Q3 <- quantile(data$production_tonnes, 0.75)

IQR_value <- Q3 - Q1

lower_limit <- Q1 - 1.5 * IQR_value
upper_limit <- Q3 + 1.5 * IQR_value

production_outliers <- data |>
  filter(
    production_tonnes < lower_limit |
    production_tonnes > upper_limit
  )

cat("\n===== PRODUCTION OUTLIERS =====\n")
print(production_outliers)

# ============================================================
# 12. SUMMARY
# ============================================================

cat("\n========================================\n")
cat("MINING OPERATIONS ANALYTICS COMPLETED\n")
cat("========================================\n")