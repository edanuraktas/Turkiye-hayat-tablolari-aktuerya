
# ============================================================
# 05 - ANNUAL DEATH ANALYSIS
# ============================================================

library(dplyr)
library(ggplot2)
library(readr)
library(readxl)

# ============================================================
# 1. LOAD ANNUAL DEATH DATA
# ============================================================

death_data_raw <- read_excel(
  "data/raw/Ölüm Sayısı.xlsx",
  sheet = 1
)

print(dim(death_data_raw))
print(head(death_data_raw))

# ============================================================
# 2. CLEAN DATA
# ============================================================

death_data <- death_data_raw %>%
  slice(-1) %>%
  select(1:3)

names(death_data) <- c(
  "Year",
  "Level",
  "Deaths"
)

death_data <- death_data %>%
  mutate(
    Year = as.integer(Year),
    Deaths = as.numeric(Deaths)
  ) %>%
  filter(
    !is.na(Year),
    !is.na(Deaths)
  ) %>%
  arrange(Year)

print(death_data)

# ============================================================
# 3. CALCULATE ANNUAL CHANGES
# ============================================================

death_data <- death_data %>%
  mutate(
    Annual_Change = Deaths - lag(Deaths),
    Annual_Change_Percent =
      (Deaths / lag(Deaths) - 1) * 100
  )

print(death_data)

# ============================================================
# 4. PLOT ANNUAL DEATH COUNTS
# ============================================================

p_annual_deaths <- ggplot(
  death_data,
  aes(
    x = Year,
    y = Deaths
  )
) +
  geom_line(linewidth = 0.9) +
  geom_point(size = 2) +
  labs(
    title = "Annual Number of Deaths in Türkiye",
    subtitle = "2009-2025",
    x = "Year",
    y = "Number of deaths"
  ) +
  theme_minimal()

# ============================================================
# 5. PLOT ANNUAL PERCENTAGE CHANGES
# ============================================================

p_death_changes <- ggplot(
  death_data %>%
    filter(!is.na(Annual_Change_Percent)),
  aes(
    x = Year,
    y = Annual_Change_Percent
  )
) +
  geom_col() +
  labs(
    title = "Annual Percentage Change in Death Counts",
    x = "Year",
    y = "Annual change (%)"
  ) +
  theme_minimal()

# ============================================================
# 6. SAVE FIGURES AND TABLE
# ============================================================

dir.create(
  "outputs/figures",
  recursive = TRUE,
  showWarnings = FALSE
)

dir.create(
  "outputs/tables",
  recursive = TRUE,
  showWarnings = FALSE
)

ggsave(
  "outputs/figures/annual_deaths.png",
  p_annual_deaths,
  width = 10,
  height = 6,
  dpi = 300
)

ggsave(
  "outputs/figures/annual_death_changes.png",
  p_death_changes,
  width = 10,
  height = 6,
  dpi = 300
)

write_csv(
  death_data,
  "outputs/tables/annual_deaths_2009_2025.csv"
)

# ============================================================
# 7. VALIDATION
# ============================================================

stopifnot(
  nrow(death_data) == 17,
  min(death_data$Year) == 2009,
  max(death_data$Year) == 2025,
  all(death_data$Deaths > 0)
)

print(
  "05 - Annual death analysis completed successfully."
)
