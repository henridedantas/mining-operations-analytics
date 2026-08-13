library(tidyverse)

data <- read_csv("data/mining_operations.csv", show_col_types = FALSE)

p1 <- ggplot(data, aes(equipment_type, productivity_t_h)) +
  geom_boxplot() +
  labs(title = "Productivity by Equipment Type",
       x = "Equipment type", y = "Productivity (t/h)") +
  theme_minimal()
ggsave("plots/productivity_by_equipment.png", p1, width = 9, height = 5)

p2 <- data |>
  group_by(date) |>
  summarise(production_t = sum(production_tonnes), .groups = "drop") |>
  ggplot(aes(date, production_t)) +
  geom_line() +
  labs(title = "Daily Mine Production",
       x = "Date", y = "Production (tonnes)") +
  theme_minimal()
ggsave("plots/daily_production.png", p2, width = 10, height = 5)

p3 <- ggplot(data, aes(temperature_c, failure_risk)) +
  geom_point(alpha = 0.35) +
  geom_smooth(method = "lm", se = TRUE) +
  labs(title = "Temperature vs Failure Risk",
       x = "Temperature (°C)", y = "Failure risk") +
  theme_minimal()
ggsave("plots/temperature_failure_risk.png", p3, width = 9, height = 5)
