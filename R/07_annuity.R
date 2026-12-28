# ============================================================
# 07 - LONGEVITY RISK & ANNUITY PRICING
# ============================================================

library(dplyr)
library(ggplot2)
library(readr)
library(tidyr)

# 1. Load TÜİK life table

tuik_data <- read_csv(
  "data/processed/tuik_life_table_clean.csv",
  show_col_types = FALSE
)

# 2. Prepare 2022-2024 life table

life_table_long <- tuik_data %>%
  filter(
    Period == "2022-2024",
    Age_num >= 0,
    Age_num <= 100
  ) %>%
  transmute(
    Age = as.integer(Age_num),
    Male_l = as.numeric(Male_l),
    Female_l = as.numeric(Female_l)
  ) %>%
  pivot_longer(
    cols = c(Male_l, Female_l),
    names_to = "Gender",
    values_to = "lx"
  ) %>%
  mutate(
    Gender = recode(
      Gender,
      Male_l = "Male",
      Female_l = "Female"
    )
  ) %>%
  arrange(Gender, Age)

# 3. Define retirement ages and interest rates

retirement_ages <- c(60, 65, 70, 75)
interest_rates <- c(0.02, 0.03, 0.04)
genders <- c("Female", "Male")

# 4. Validate mortality data

stopifnot(
  nrow(life_table_long) == 202,
  !anyDuplicated(life_table_long[c("Age", "Gender")]),
  all(is.finite(life_table_long$lx)),
  all(life_table_long$lx > 0),
  all(retirement_ages %in% life_table_long$Age),
  all(genders %in% life_table_long$Gender)
)

# Check selected retirement ages

mortality_check <- life_table_long %>%
  filter(Age %in% retirement_ages) %>%
  select(Age, Gender, lx) %>%
  arrange(Age, Gender)

print(mortality_check)

# 5. Calculate annuity-immediate

# Payments are made at the end of each year,
# conditional on survival to the payment date.
# The calculation is capped at age 100.

calculate_annuity <- function(age, gender, interest_rate) {
  
  lx_values <- life_table_long %>%
    filter(Gender == gender) %>%
    arrange(Age)
  
  lx_start <- lx_values$lx[lx_values$Age == age]
  
  if (length(lx_start) != 1 ||
      !is.finite(lx_start) ||
      lx_start <= 0) {
    stop("Invalid starting lx value.")
  }
  
  future_ages <- seq(age + 1, 100)
  
  future_lx <- lx_values$lx[
    match(future_ages, lx_values$Age)
  ]
  
  if (anyNA(future_lx) ||
      any(!is.finite(future_lx)) ||
      any(future_lx <= 0)) {
    stop("Missing or invalid future lx values.")
  }
  
  survival_probabilities <- future_lx / lx_start
  
  discount_factors <- 1 /
    (1 + interest_rate)^(future_ages - age)
  
  sum(survival_probabilities * discount_factors)
}

# 6. Calculate all scenarios

annuity_results <- expand_grid(
  Age = retirement_ages,
  Gender = genders,
  Interest_Rate = interest_rates
) %>%
  rowwise() %>%
  mutate(
    Annuity_Value = calculate_annuity(
      Age,
      Gender,
      Interest_Rate
    )
  ) %>%
  ungroup() %>%
  arrange(Gender, Age, Interest_Rate)

# 7. Display results

print(annuity_results, n = Inf)

# 8. Save results

write.csv(
  annuity_results,
  "outputs/tables/annuity_pricing_results.csv",
  row.names = FALSE
)

# 9. Create figure

p_annuity <- ggplot(
  annuity_results,
  aes(
    x = Age,
    y = Annuity_Value,
    color = Gender,
    group = Gender
  )
) +
  geom_line(linewidth = 1) +
  geom_point(size = 2.5) +
  facet_wrap(
    ~ Interest_Rate,
    labeller = label_both
  ) +
  scale_x_continuous(
    breaks = retirement_ages
  ) +
  labs(
    title = "Annuity Values by Retirement Age",
    subtitle = "TÜİK 2022-2024 Life Table",
    x = "Retirement Age",
    y = "Annuity Value",
    color = "Gender",
    caption = "Annual payments in arrears; calculations capped at age 100."
  ) +
  theme_minimal()

print(p_annuity)

ggsave(
  "outputs/figures/annuity_pricing.png",
  plot = p_annuity,
  width = 10,
  height = 6,
  dpi = 300
)

# 10. Validation

stopifnot(
  nrow(annuity_results) == 24,
  all(is.finite(annuity_results$Annuity_Value)),
  all(annuity_results$Annuity_Value > 0)
)

interest_validation <- annuity_results %>%
  group_by(Age, Gender) %>%
  summarise(
    Annuity_Decreases_With_Interest =
      all(diff(Annuity_Value[order(Interest_Rate)]) < 0),
    .groups = "drop"
  )

print(interest_validation)

stopifnot(
  all(interest_validation$Annuity_Decreases_With_Interest)
)

cat(
  "07 - Annuity pricing completed successfully.\n"
)