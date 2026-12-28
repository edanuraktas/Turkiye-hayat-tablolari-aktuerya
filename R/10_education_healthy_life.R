# ============================================================
# 10 - EDUCATION AND HEALTHY LIFE EXPECTANCY
# Türkiye, 2022-2024
# ============================================================

library(readxl)
library(dplyr)
library(tidyr)
library(ggplot2)
library(readr)
library(tibble)

# ============================================================
# 0. OUTPUT FOLDERS
# ============================================================

dir.create("outputs/tables", recursive = TRUE, showWarnings = FALSE)
dir.create("outputs/figures", recursive = TRUE, showWarnings = FALSE)

# ============================================================
# 1. EDUCATION AND LIFE EXPECTANCY
# ============================================================

life_expectancy_excel <- read_excel(
  "data/raw/Yaş, cinsiyet ve eğitim durumuna göre beklenen yaşam süresi.xls",
  sheet = 1,
  col_names = FALSE
)

# Extract the 12 age observations for each education level
education_data <- bind_rows(
  
  tibble(
    Age = as.integer(life_expectancy_excel[[1]][6:17]),
    Education = "Less than upper secondary",
    Total = as.numeric(life_expectancy_excel[[2]][6:17]),
    Male = as.numeric(life_expectancy_excel[[3]][6:17]),
    Female = as.numeric(life_expectancy_excel[[4]][6:17])
  ),
  
  tibble(
    Age = as.integer(life_expectancy_excel[[1]][6:17]),
    Education = "Upper secondary",
    Total = as.numeric(life_expectancy_excel[[6]][6:17]),
    Male = as.numeric(life_expectancy_excel[[7]][6:17]),
    Female = as.numeric(life_expectancy_excel[[8]][6:17])
  ),
  
  tibble(
    Age = as.integer(life_expectancy_excel[[1]][6:17]),
    Education = "Tertiary",
    Total = as.numeric(life_expectancy_excel[[10]][6:17]),
    Male = as.numeric(life_expectancy_excel[[11]][6:17]),
    Female = as.numeric(life_expectancy_excel[[12]][6:17])
  )
)

# Reshape education data
education_long <- education_data %>%
  pivot_longer(
    cols = c(Total, Male, Female),
    names_to = "Gender",
    values_to = "Life_Expectancy"
  )

# Compare education levels
education_comparison <- education_long %>%
  select(Age, Education, Gender, Life_Expectancy) %>%
  pivot_wider(
    names_from = Education,
    values_from = Life_Expectancy
  ) %>%
  mutate(
    Tertiary_Difference =
      Tertiary - `Less than upper secondary`,
    Upper_Secondary_Difference =
      `Upper secondary` - `Less than upper secondary`
  )

# Selected retirement and older ages
education_selected <- education_comparison %>%
  filter(Age %in% c(60, 65, 70, 75)) %>%
  select(
    Age,
    Gender,
    Tertiary_Difference,
    Upper_Secondary_Difference
  )

# Calculate gender-specific education gaps
education_gap <- education_data %>%
  select(Age, Education, Male, Female) %>%
  pivot_longer(
    cols = c(Male, Female),
    names_to = "Gender",
    values_to = "Life_Expectancy"
  ) %>%
  pivot_wider(
    names_from = Education,
    values_from = Life_Expectancy
  ) %>%
  mutate(
    Education_Gap = Tertiary - `Less than upper secondary`
  )

# Education life expectancy plot
education_plot <- education_long %>%
  filter(Gender != "Total") %>%
  ggplot(
    aes(
      x = Age,
      y = Life_Expectancy,
      color = Education,
      group = Education
    )
  ) +
  geom_line(linewidth = 1) +
  geom_point(size = 2) +
  facet_wrap(~Gender) +
  scale_x_continuous(breaks = seq(30, 85, 5)) +
  labs(
    title = "Life Expectancy by Educational Attainment",
    subtitle = "Türkiye, 2022-2024",
    x = "Age",
    y = "Remaining Life Expectancy (Years)",
    color = "Education Level"
  ) +
  theme_minimal()

# Save education tables
write_csv(
  education_data,
  "outputs/tables/education_life_expectancy.csv"
)

write_csv(
  education_comparison,
  "outputs/tables/education_life_expectancy_comparison.csv"
)

write_csv(
  education_selected,
  "outputs/tables/education_life_expectancy_selected_ages.csv"
)

write_csv(
  education_gap,
  "outputs/tables/education_life_expectancy_gap.csv"
)

# Save education figure
ggsave(
  "outputs/figures/education_life_expectancy.png",
  plot = education_plot,
  width = 11,
  height = 6,
  dpi = 300
)

# ============================================================
# 2. HEALTHY LIFE YEARS
# ============================================================

healthy_excel <- read_excel(
  "data/raw/Sağlıklı yaşam süresi.xls",
  sheet = 1,
  col_names = FALSE
)

# Extract 18 actual age groups; exclude source-note row
healthy_data <- tibble(
  Age_Group = as.character(healthy_excel[[1]][4:21]),
  Total = as.numeric(healthy_excel[[2]][4:21]),
  Male = as.numeric(healthy_excel[[3]][4:21]),
  Female = as.numeric(healthy_excel[[4]][4:21])
)

# Reshape healthy life years data
healthy_long <- healthy_data %>%
  pivot_longer(
    cols = c(Total, Male, Female),
    names_to = "Gender",
    values_to = "Healthy_Life_Years"
  )

# Healthy life years plot
healthy_plot <- ggplot(
  healthy_long,
  aes(
    x = Age_Group,
    y = Healthy_Life_Years,
    color = Gender,
    group = Gender
  )
) +
  geom_line(linewidth = 1) +
  geom_point(size = 2) +
  labs(
    title = "Healthy Life Years by Age Group",
    subtitle = "Türkiye, 2022-2024",
    x = "Age Group",
    y = "Healthy Life Years",
    color = "Gender"
  ) +
  theme_minimal() +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1)
  )

# Save healthy life tables
write_csv(
  healthy_data,
  "outputs/tables/healthy_life_years.csv"
)

write_csv(
  healthy_long,
  "outputs/tables/healthy_life_years_long.csv"
)

# Save healthy life figure
ggsave(
  "outputs/figures/healthy_life_years.png",
  plot = healthy_plot,
  width = 11,
  height = 6,
  dpi = 300
)

# ============================================================
# 3. VALIDATION
# ============================================================

# Education data validation
stopifnot(nrow(education_data) == 36)
stopifnot(nrow(education_long) == 108)
stopifnot(nrow(education_comparison) == 36)
stopifnot(nrow(education_selected) == 12)
stopifnot(nrow(education_gap) == 24)

stopifnot(sum(is.na(education_data)) == 0)
stopifnot(sum(is.na(education_long)) == 0)

stopifnot(
  identical(
    sort(unique(education_data$Age)),
    as.integer(seq(30, 85, 5))
  )
)
stopifnot(
  setequal(
    unique(education_data$Education),
    c("Less than upper secondary", "Upper secondary", "Tertiary")
  )
)

# Healthy life years validation
stopifnot(nrow(healthy_data) == 18)
stopifnot(nrow(healthy_long) == 54)

stopifnot(sum(is.na(healthy_data)) == 0)
stopifnot(sum(is.na(healthy_long)) == 0)

stopifnot(
  all(is.finite(healthy_long$Healthy_Life_Years))
)

# Check output files
expected_files <- c(
  "outputs/tables/education_life_expectancy.csv",
  "outputs/tables/education_life_expectancy_comparison.csv",
  "outputs/tables/education_life_expectancy_selected_ages.csv",
  "outputs/tables/education_life_expectancy_gap.csv",
  "outputs/tables/healthy_life_years.csv",
  "outputs/tables/healthy_life_years_long.csv",
  "outputs/figures/education_life_expectancy.png",
  "outputs/figures/healthy_life_years.png"
)

stopifnot(all(file.exists(expected_files)))

cat("\n========================================\n")
cat("EDUCATION AND HEALTHY LIFE ANALYSIS\n")
cat("COMPLETED SUCCESSFULLY\n")
cat("========================================\n")

cat("\nEducation observations:", nrow(education_data), "\n")
cat("Education long observations:", nrow(education_long), "\n")
cat("Healthy life age groups:", nrow(healthy_data), "\n")
cat("Healthy life long observations:", nrow(healthy_long), "\n")

cat("\nAll validation checks passed.\n")

print(expected_files)