# ============================================================
# 06 - TRH-2010 vs TÜİK Life Table Comparison
# ============================================================

library(dplyr)
library(ggplot2)
library(readr)

# 1. Load data ------------------------------------------------

tuik_data <- read_csv(
  "data/processed/tuik_life_table_clean.csv",
  show_col_types = FALSE
)

trh_data <- read_csv(
  "data/processed/trh_2010_life_table.csv",
  show_col_types = FALSE
)

# 2. Prepare TÜİK 2022-2024 data ------------------------------

tuik_2022_2024 <- tuik_data %>%
  filter(Period == "2022-2024", Age_num <= 99)

tuik_female <- tuik_2022_2024 %>%
  transmute(
    Age = Age_num,
    qx = Female_q,
    ex = Female_e,
    Gender = "Female"
  )

tuik_male <- tuik_2022_2024 %>%
  transmute(
    Age = Age_num,
    qx = Male_q,
    ex = Male_e,
    Gender = "Male"
  )

tuik_comparison <- bind_rows(tuik_female, tuik_male)

# 3. Prepare TRH-2010 data ------------------------------------

trh_comparison <- trh_data %>%
  select(Age, qx, ex, Gender)

# 4. Match datasets -------------------------------------------

comparison_data <- tuik_comparison %>%
  inner_join(
    trh_comparison,
    by = c("Age", "Gender"),
    suffix = c("_Tuik", "_TRH")
  ) %>%
  mutate(
    qx_difference = qx_Tuik - qx_TRH,
    ex_difference = ex_Tuik - ex_TRH
  )

# 5. Selected ages --------------------------------------------

selected_comparison <- comparison_data %>%
  filter(Age %in% c(0, 60, 65, 70, 75, 80)) %>%
  arrange(Gender, Age)

# 6. Summary --------------------------------------------------

comparison_summary <- comparison_data %>%
  group_by(Gender) %>%
  summarise(
    e0_Tuik = ex_Tuik[Age == 0],
    e0_TRH = ex_TRH[Age == 0],
    e0_difference = ex_difference[Age == 0],
    mean_qx_difference = mean(qx_difference),
    mean_ex_difference = mean(ex_difference),
    .groups = "drop"
  )

# 7. qx comparison plot ---------------------------------------

p_trh_qx <- ggplot(
  comparison_data,
  aes(x = Age)
) +
  geom_line(aes(y = qx_Tuik), linewidth = 0.9) +
  geom_line(
    aes(y = qx_TRH),
    linewidth = 0.9,
    linetype = "dashed"
  ) +
  facet_wrap(~Gender) +
  labs(
    title = "Age-Specific Mortality: TÜİK vs TRH-2010",
    subtitle = "Solid: TÜİK 2022-2024 | Dashed: TRH-2010",
    x = "Age",
    y = "Mortality Probability (qx)"
  ) +
  theme_minimal()

# 8. Remaining life expectancy plot ---------------------------

p_trh_ex <- ggplot(
  comparison_data,
  aes(x = Age)
) +
  geom_line(aes(y = ex_Tuik), linewidth = 0.9) +
  geom_line(
    aes(y = ex_TRH),
    linewidth = 0.9,
    linetype = "dashed"
  ) +
  facet_wrap(~Gender) +
  labs(
    title = "Remaining Life Expectancy: TÜİK vs TRH-2010",
    subtitle = "Solid: TÜİK 2022-2024 | Dashed: TRH-2010",
    x = "Age",
    y = "Remaining Life Expectancy (Years)"
  ) +
  theme_minimal()

# 9. Save outputs ---------------------------------------------

dir.create("outputs/figures", recursive = TRUE, showWarnings = FALSE)
dir.create("outputs/tables", recursive = TRUE, showWarnings = FALSE)

ggsave(
  "outputs/figures/trh_tuik_qx_comparison.png",
  p_trh_qx,
  width = 10,
  height = 6,
  dpi = 300
)

ggsave(
  "outputs/figures/trh_tuik_ex_comparison.png",
  p_trh_ex,
  width = 10,
  height = 6,
  dpi = 300
)

write_csv(comparison_data, "outputs/tables/trh_tuik_comparison.csv")
write_csv(selected_comparison, "outputs/tables/trh_tuik_selected_ages.csv")
write_csv(comparison_summary, "outputs/tables/trh_tuik_summary.csv")

# 10. Validation ----------------------------------------------

stopifnot(nrow(comparison_data) == 200)
stopifnot(all(comparison_data$Age %in% 0:99))

print(comparison_summary)
message("TRH-2010 comparison completed successfully.")