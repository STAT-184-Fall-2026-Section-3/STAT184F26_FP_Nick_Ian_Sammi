# STAT 184 Final Project
# Exploratory Data Analysis
# UFO Sightings Across the United States

library(tidyverse)
library(lubridate)

# Import cleaned combined dataset
ufo_combined <- read_csv("data/processed/ufo_combined.csv")

# Create United States subset
ufo_us <- ufo_combined %>%
  filter(country_code_ufo == "US") %>%
  mutate(state_ufo = str_to_upper(str_trim(state_ufo)))

# ---------------------------------
# 1. Geographic Analysis
# ---------------------------------

state_summary <- ufo_us %>%
  count(state_ufo, sort = TRUE, name = "reports")

state_plot <- ggplot(
  state_summary,
  aes(x = reorder(state_ufo, reports), y = reports)
) +
  geom_col(fill = "steelblue") +
  coord_flip() +
  labs(
    title = "Reported UFO Sightings by State",
    x = "State",
    y = "Number of Reports",
    caption = "Source: NUFORC via TidyTuesday (2023)"
  ) +
  theme_minimal()

ggsave(
  "figures/state_reports_by_state.png",
  plot = state_plot,
  width = 12,
  height = 7,
  dpi = 300
)

# ---------------------------------
# 2. Shape Analysis
# ---------------------------------

shape_summary <- ufo_us %>%
  filter(!is.na(shape), shape != "") %>%
  count(shape, sort = TRUE, name = "reports") %>%
  slice_max(order_by = reports, n = 10)

shape_plot <- ggplot(
  shape_summary,
  aes(x = reorder(shape, reports), y = reports)
) +
  geom_col(fill = "steelblue", width = 0.7) +
  geom_text(
    aes(label = scales::comma(reports)),
    hjust = -0.2,
    size = 4
  ) +
  coord_flip() +
  scale_y_continuous(
    labels = scales::comma,
    expand = expansion(mult = c(0, 0.15))
  ) +
  labs(
    title = "Top 10 Most Reported UFO Shapes",
    subtitle = "United States reports",
    x = NULL,
    y = "Number of Reports",
    caption = "Source: NUFORC via TidyTuesday (2023)"
  ) +
  theme_minimal(base_size = 14)

ggsave(
  "figures/top_10_ufo_shapes.png",
  plot = shape_plot,
  width = 12,
  height = 7,
  dpi = 300
)

# ---------------------------------
# 3. Annual Analysis
# ---------------------------------

year_summary <- ufo_us %>%
  mutate(year = year(reported_date_time)) %>%
  count(year, name = "reports") %>%
  arrange(year)

year_plot <- ggplot(
  year_summary,
  aes(x = year, y = reports)
) +
  geom_line(color = "steelblue", linewidth = 1.2) +
  geom_point(color = "steelblue", size = 2) +
  labs(
    title = "UFO Reports Over Time",
    subtitle = "Annual reports across the United States",
    x = "Year",
    y = "Number of Reports",
    caption = "Source: NUFORC via TidyTuesday (2023). 2023 data ends May 18."
  ) +
  scale_y_continuous(labels = scales::comma) +
  theme_minimal(base_size = 14)

ggsave(
  "figures/ufo_reports_over_time.png",
  plot = year_plot,
  width = 12,
  height = 7,
  dpi = 300
)

# ---------------------------------
# 4. Monthly Analysis
# ---------------------------------

month_summary <- ufo_us %>%
  mutate(month = month(
    reported_date_time,
    label = TRUE,
    abbr = FALSE
  )) %>%
  count(month, name = "reports")

month_plot <- ggplot(
  month_summary,
  aes(x = month, y = reports)
) +
  geom_col(fill = "steelblue", width = 0.7) +
  geom_text(
    aes(label = scales::comma(reports)),
    vjust = -0.4,
    size = 3.5
  ) +
  labs(
    title = "UFO Reports by Month",
    subtitle = "Total reports across the United States",
    x = "Month",
    y = "Number of Reports",
    caption = "Source: NUFORC via TidyTuesday (2023)"
  ) +
  scale_y_continuous(
    labels = scales::comma,
    expand = expansion(mult = c(0, 0.12))
  ) +
  theme_minimal(base_size = 14)

ggsave(
  "figures/ufo_reports_by_month.png",
  plot = month_plot,
  width = 12,
  height = 7,
  dpi = 300
)

#-----------------------------------
# 6. Daypart Plot
#-----------------------------------
daypart_plot <- ggplot(
  daypart_summary,
  aes(x = reorder(day_part, reports), y = reports)
) +
  geom_col(fill = "darkslateblue") +
  coord_flip() +
  labs(
    title = "Reported UFO Sightings by Time of Day",
    x = "Time of Day",
    y = "Number of Reports"
  ) +
  theme_minimal()

daypart_plot

ggsave(
  "figures/ufo_reports_by_daypart.png",
  plot = daypart_plot,
  width = 9,
  height = 6,
  dpi = 300
)

# ---------------------------------
# 6. Sighting Duration
# ---------------------------------

# Analyze reported sighting durations
duration_summary <- ufo_us %>%
  summarise(
    median_seconds = median(duration_seconds, na.rm = TRUE),
    mean_seconds = mean(duration_seconds, na.rm = TRUE),
    over_one_hour = sum(duration_seconds > 3600, na.rm = TRUE),
    over_one_day = sum(duration_seconds > 86400, na.rm = TRUE)
  )

# Create duration distribution histogram
duration_plot <- ufo_us %>%
  filter(duration_seconds > 0, duration_seconds <= 3600) %>%
  mutate(duration_minutes = duration_seconds / 60) %>%
  ggplot(aes(x = duration_minutes)) +
  geom_histogram(
    binwidth = 1,
    fill = "steelblue",
    color = "white"
  ) +
  labs(
    title = "Distribution of Reported UFO Sighting Durations",
    subtitle = "Reports lasting longer than one hour and zero-duration reports excluded",
    x = "Reported Duration (Minutes)",
    y = "Number of Reports"
  ) +
  theme_minimal()

# Save duration visualization
ggsave(
  "figures/ufo_sighting_duration_distribution.png",
  plot = duration_plot,
  width = 10,
  height = 6,
  dpi = 300
)

print(duration_summary)

# ---------------------------------
# 5. Print Summary Results
# ---------------------------------

print(state_summary)
print(shape_summary)
print(year_summary)
print(month_summary)