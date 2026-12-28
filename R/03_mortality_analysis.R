# ============================================================
# 03 - MORTALITY ANALYSIS
# ============================================================

# Load packages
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
# 2. SELECT MORTALITY PROBABILITIES
# ============================================================

mortality_data <- life_table_clean %>%
  filter(Age_num <= 99) %>%
  select(
    Period,
    Age_num,
    Total_q,
    Male_q,
    Female_q
  )

# ============================================================
# 3. CONVERT DATA TO LONG FORMAT
# ============================================================

qx_long <- mortality_data %>%
  pivot_longer(
    cols = c(Total_q, Male_q, Female_q),
    names_to = "Gender",
    values_to = "qx"
  ) %>%
  mutate(
    Gender = recode(
      Gender,
      Total_q = "Total",
      Male_q = "Male",
      Female_q = "Female"
    )
  )

# ============================================================
# 4. PLOT MORTALITY PROBABILITIES
# ============================================================

p_qx_gender <- ggplot(
  qx_long,
  aes(
    x = Age_num,
    y = qx,
    color = Period
  )
) +
  geom_line(linewidth = 0.8) +
  facet_wrap(~ Gender, scales = "free_y") +
  labs(
    title = "Mortality Probabilities by Age and Gender",
    subtitle = "Türkiye: 2021-2023 and 2022-2024",
    x = "Age",
    y = "Mortality probability (qx)",
    color = "Period"
  ) +
  theme_minimal()

# Save figure
dir.create(
  "outputs/figures",
  recursive = TRUE,
  showWarnings = FALSE
)

ggsave(
  "outputs/figures/qx_gender.png",
  p_qx_gender,
  width = 10,
  height = 6,
  dpi = 300
)

# ============================================================
# 5. CALCULATE MORTALITY CHANGES
# ============================================================

# Rename periods to avoid problematic column names
qx_change_test <- mortality_data %>%
  mutate(
    Period = recode(
      Period,
      "2021-2023" = "P2021",
      "2022-2024" = "P2022"
    )
  ) %>%
  pivot_wider(
    names_from = Period,
    values_from = c(
      Total_q,
      Male_q,
      Female_q
    )
  )

# Calculate differences between periods
qx_change_final <- qx_change_test %>%
  mutate(
    Total_Change = Total_q_P2022 - Total_q_P2021,
    Male_Change = Male_q_P2022 - Male_q_P2021,
    Female_Change = Female_q_P2022 - Female_q_P2021
  )

# ============================================================
# 6. SAVE RESULTS
# ============================================================

dir.create(
  "outputs/tables",
  recursive = TRUE,
  showWarnings = FALSE
)

write_csv(
  qx_change_final,
  "outputs/tables/mortality_change.csv"
)

# ============================================================
# 7. SELECTED AGES
# ============================================================

selected_ages <- qx_change_final %>%
  filter(
    Age_num %in% c(0, 60, 65, 70, 75, 80, 90, 99)
  )

print(selected_ages)

# ============================================================
# 8. VALIDATION
# ============================================================

stopifnot(
  nrow(mortality_data) == 200,
  n_distinct(mortality_data$Age_num) == 100,
  nrow(qx_change_final) == 100,
  min(qx_change_final$Age_num) == 0,
  max(qx_change_final$Age_num) == 99,
  all(!is.na(qx_change_final$Total_Change)),
  all(!is.na(qx_change_final$Male_Change)),
  all(!is.na(qx_change_final$Female_Change))
)

print(dim(qx_change_final))

print(
  "03 - Mortality analysis completed successfully."
)
