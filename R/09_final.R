
# ============================================================
# 09 - FINAL ACTUARIAL PRICING COMPARISON
# ============================================================

library(dplyr)
library(ggplot2)
library(readr)

# 1. Load previous results

annuity_results <- read_csv(
  "outputs/tables/annuity_pricing_results.csv",
  show_col_types = FALSE
)

insurance_results <- read_csv(
  "outputs/tables/life_insurance_net_single_premiums.csv",
  show_col_types = FALSE
)

# 2. Combine pricing results

pricing_comparison <- annuity_results %>%
  rename(
    Annuity_Factor = Annuity_Value
  ) %>%
  inner_join(
    insurance_results,
    by = c("Age", "Gender", "Interest_Rate")
  ) %>%
  select(
    Age,
    Gender,
    Interest_Rate,
    Annuity_Factor,
    Sum_Assured,
    Net_Single_Premium,
    Premium_per_1000
  ) %>%
  arrange(Gender, Age, Interest_Rate)

# 3. Display comparison

print(pricing_comparison, n = 24)

# 4. Save comparison table

write_csv(
  pricing_comparison,
  "outputs/tables/final_pricing_comparison.csv"
)

# 5. Summarise annuity results

annuity_summary <- annuity_results %>%
  group_by(Gender, Interest_Rate) %>%
  summarise(
    Mean_Annuity_Factor = mean(Annuity_Value),
    .groups = "drop"
  )

write_csv(
  annuity_summary,
  "outputs/tables/annuity_summary.csv"
)

# 6. Summarise insurance results

insurance_summary <- insurance_results %>%
  group_by(Gender, Interest_Rate) %>%
  summarise(
    Mean_Net_Single_Premium = mean(Net_Single_Premium),
    Mean_Premium_per_1000 = mean(Premium_per_1000),
    .groups = "drop"
  )

write_csv(
  insurance_summary,
  "outputs/tables/life_insurance_summary.csv"
)

# 7. Validate interest rate sensitivity

interest_rate_check <- insurance_results %>%
  group_by(Age, Gender) %>%
  arrange(Interest_Rate, .by_group = TRUE) %>%
  summarise(
    Premium_Decreases_With_Interest = all(
      diff(Net_Single_Premium) < 0
    ),
    .groups = "drop"
  )

print(interest_rate_check)

write_csv(
  interest_rate_check,
  "outputs/tables/interest_rate_validation.csv"
)

# 8. Validate annuity results

annuity_check <- annuity_results %>%
  group_by(Age, Gender) %>%
  arrange(Interest_Rate, .by_group = TRUE) %>%
  summarise(
    Annuity_Decreases_With_Interest = all(
      diff(Annuity_Value) < 0
    ),
    .groups = "drop"
  )

print(annuity_check)

write_csv(
  annuity_check,
  "outputs/tables/annuity_validation.csv"
)

# 9. Final validation

stopifnot(nrow(pricing_comparison) == 24)

stopifnot(
  all(interest_rate_check$Premium_Decreases_With_Interest)
)

stopifnot(
  all(annuity_check$Annuity_Decreases_With_Interest)
)

# 10. List generated outputs

list.files(
  "outputs",
  recursive = TRUE
)
