library(tidyverse)

data <- read_csv(
  "data/mining_operations.csv",
  show_col_types = FALSE
)

# ------------------------------------------------------------
# Production by mine
# ------------------------------------------------------------

production_mine <- data |>
  group_by(mine) |>
  summarise(
    production = sum(production_tonnes),
    .groups = "drop"
  )

ggplot(production_mine,
       aes(x = reorder(mine, production),
           y = production)) +
  geom_col() +
  coord_flip() +
  labs(
    title = "Total Production by Mine",
    x = "Mine",
    y = "Production (tonnes)"
  ) +
  theme_minimal()

ggsave(
  "plots/production_by_mine.png",
  width = 9,
  height = 5
)

# ------------------------------------------------------------
# Productivity by equipment
# ------------------------------------------------------------

ggplot(
  data,
  aes(
    x = equipment_type,
    y = productivity_t_h
  )
) +
  geom_boxplot() +
  labs(
    title = "Productivity by Equipment Type",
    x = "Equipment Type",
    y = "Productivity (t/h)"
  ) +
  theme_minimal()

ggsave(
  "plots/productivity_by_equipment.png",
  width = 9,
  height = 5
)

# ------------------------------------------------------------
# Fuel efficiency
# ------------------------------------------------------------

fuel <- data |>
  group_by(equipment_type) |>
  summarise(
    efficiency = mean(fuel_efficiency_l_per_t),
    .groups = "drop"
  )

ggplot(
  fuel,
  aes(
    x = reorder(equipment_type, efficiency),
    y = efficiency
  )
) +
  geom_col() +
  coord_flip() +
  labs(
    title = "Fuel Efficiency by Equipment Type",
    x = "Equipment Type",
    y = "Fuel (L/tonne)"
  ) +
  theme_minimal()

ggsave(
  "plots/fuel_efficiency.png",
  width = 9,
  height = 5
)

# ------------------------------------------------------------
# Temperature vs failure risk
# ------------------------------------------------------------

ggplot(
  data,
  aes(
    x = temperature_c,
    y = failure_risk
  )
) +
  geom_point(alpha = 0.4) +
  geom_smooth(method = "lm") +
  labs(
    title = "Temperature vs Failure Risk",
    x = "Temperature (°C)",
    y = "Failure Risk"
  ) +
  theme_minimal()

ggsave(
  "plots/temperature_vs_failure_risk.png",
  width = 9,
  height = 5
)

# ------------------------------------------------------------
# Daily production
# ------------------------------------------------------------

daily <- data |>
  group_by(date) |>
  summarise(
    production = sum(production_tonnes),
    .groups = "drop"
  )

ggplot(
  daily,
  aes(
    x = date,
    y = production
  )
) +
  geom_line() +
  labs(
    title = "Daily Mining Production",
    x = "Date",
    y = "Production (tonnes)"
  ) +
  theme_minimal()

ggsave(
  "plots/daily_production.png",
  width = 10,
  height = 5
)

# ------------------------------------------------------------
# Production vs operating hours
# ------------------------------------------------------------

ggplot(
  data,
  aes(
    x = operating_hours,
    y = production_tonnes
  )
) +
  geom_point(alpha = 0.4) +
  geom_smooth(method = "lm") +
  labs(
    title = "Production vs Operating Hours",
    x = "Operating Hours",
    y = "Production (tonnes)"
  ) +
  theme_minimal()

ggsave(
  "plots/production_vs_hours.png",
  width = 9,
  height = 5
)