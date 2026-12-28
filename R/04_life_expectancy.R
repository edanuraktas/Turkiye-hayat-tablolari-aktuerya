
# ============================================================
# 04 - LIFE EXPECTANCY ANALYSIS
# ============================================================

library(dplyr)
library(ggplot2)
library(readr)
library(tidyr)

# ============================================================
# 1. LOAD CLEANED DATA
# ============================================================

life_table_clean <- read_csv(
  "data/processed/tuik_life_table_clean.csv",
  show_col_types = FALSE
)

# ============================================================
# 2. LIFE EXPECTANCY AT BIRTH
# ============================================================

life_expectancy_at_birth <- life_table_clean %>%
  filter(Age_num == 0) %>%
  select(
    Period,
    Total_e,
    Male_e,
    Female_e
  ) %>%
  pivot_longer(
    cols = c(Total_e, Male_e, Female_e),
    names_to = "Gender",
    values_to = "Life_Expectancy"
  ) %>%
  mutate(
    Gender = recode(
      Gender,
      Total_e = "Total",
      Male_e = "Male",
      Female_e = "Female"
    )
  )

print(life_expectancy_at_birth)

# ============================================================
# 3. LIFE EXPECTANCY CHANGES BETWEEN PERIODS
# ============================================================

life_expectancy_change <- life_expectancy_at_birth %>%
  mutate(
    Period = recode(
      Period,
      "2021-2023" = "P2021",
      "2022-2024" = "P2022"
    )
  ) %>%
  pivot_wider(
    names_from = Period,
    values_from = Life_Expectancy
  ) %>%
  mutate(
    Change = P2022 - P2021
  )

print(life_expectancy_change)

# ============================================================
# 4. LIFE EXPECTANCY BY AGE AND GENDER
# ============================================================

life_expectancy_long <- life_table_clean %>%
  filter(Age_num <= 99) %>%
  select(
    Period,
    Age_num,
    Total_e,
    Male_e,
    Female_e
  ) %>%
  pivot_longer(
    cols = c(Total_e, Male_e, Female_e),
    names_to = "Gender",
    values_to = "Life_Expectancy"
  ) %>%
  mutate(
    Gender = recode(
      Gender,
      Total_e = "Total",
      Male_e = "Male",
      Female_e = "Female"
    )
  )

# ============================================================
# 5. PLOT LIFE EXPECTANCY BY AGE
# ============================================================

p_life_expectancy <- ggplot(
  life_expectancy_long,
  aes(
    x = Age_num,
    y = Life_Expectancy,
    color = Period
  )
) +
  geom_line(linewidth = 0.8) +
  facet_wrap(~ Gender, scales = "free_y") +
  labs(
    title = "Remaining Life Expectancy by Age and Gender",
    subtitle = "Türkiye: 2021-2023 and 2022-2024",
    x = "Age",
    y = "Remaining life expectancy (years)",
    color = "Period"
  ) +
  theme_minimal()

# ============================================================
# 6. SAVE FIGURE AND TABLES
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
  "outputs/figures/life_expectancy_by_age.png",
  p_life_expectancy,
  width = 10,
  height = 6,
  dpi = 300
)

write_csv(
  life_expectancy_at_birth,
  "outputs/tables/life_expectancy_at_birth.csv"
)

write_csv(
  life_expectancy_change,
  "outputs/tables/life_expectancy_change.csv"
)

# ============================================================
# 7. SELECTED AGES
# ============================================================

selected_ages <- life_expectancy_long %>%
  filter(
    Age_num %in% c(0, 60, 65, 70, 75, 80, 90)
  )

print(selected_ages)

# ============================================================
# 8. VALIDATION
# ============================================================

stopifnot(
  nrow(life_expectancy_at_birth) == 6,
  nrow(life_expectancy_change) == 3,
  nrow(life_expectancy_long) == 600,
  all(!is.na(life_expectancy_long$Life_Expectancy)),
  all(!is.na(life_expectancy_change$Change))
)

print(
  "04 - Life expectancy analysis completed successfully."
)
