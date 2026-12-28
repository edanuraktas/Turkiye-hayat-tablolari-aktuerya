
  # 08 - LIFE INSURANCE NET SINGLE PREMIUM

library(dplyr)
library(tidyr)
library(ggplot2)
library(readr)

# 1. Load TÜİK life table data

tuik_data <- read_csv(
  "data/processed/tuik_life_table_clean.csv",
  show_col_types = FALSE
)

# 2. Select 2022-2024 mortality data

life_table_long <- tuik_data %>%
  filter(
    Period == "2022-2024",
    Age_num <= 100
  ) %>%
  select(
    Age = Age_num,
    Male_l,
    Female_l
  ) %>%
  pivot_longer(
    cols = c(Male_l, Female_l),
    names_to = "Gender",
    values_to = "lx"
  ) %>%
  mutate(
    Gender = ifelse(
      Gender == "Male_l",
      "Male",
      "Female"
    )
  ) %>%
  arrange(Gender, Age)

# 3. Define assumptions

retirement_ages <- c(60, 65, 70, 75)
interest_rates <- c(0.02, 0.03, 0.04)
sum_assured <- 100000

# 4. Calculate net single premium

calculate_net_single_premium <- function(
    age,
    gender,
    interest_rate,
    sum_assured = 100000
) {
  
  lx_values <- life_table_long %>%
    filter(Gender == gender) %>%
    arrange(Age)
  
  lx_start <- lx_values$lx[
    lx_values$Age == age
  ]
  
  if (length(lx_start) != 1 || is.na(lx_start) || lx_start <= 0) {
    stop("Starting age or life table value is invalid.")
  }
  
  death_rows <- lx_values %>%
    filter(Age >= age, Age < 100)
  
  next_lx <- lx_values$lx[
    match(death_rows$Age + 1, lx_values$Age)
  ]
  
  death_probabilities <- (
    death_rows$lx - next_lx
  ) / lx_start
  
  payment_times <- death_rows$Age - age + 1
  
  discount_factors <- (
    1 + interest_rate
  )^(-payment_times)
  
  net_single_premium <- sum(
    sum_assured *
      death_probabilities *
      discount_factors
  )
  
  return(net_single_premium)
}

# 5. Calculate all scenarios

insurance_results <- expand.grid(
  Age = retirement_ages,
  Gender = c("Female", "Male"),
  Interest_Rate = interest_rates
) %>%
  as_tibble() %>%
  rowwise() %>%
  mutate(
    Sum_Assured = sum_assured,
    Net_Single_Premium = calculate_net_single_premium(
      Age,
      Gender,
      Interest_Rate,
      sum_assured
    ),
    Premium_per_1000 = Net_Single_Premium /
      sum_assured * 1000
  ) %>%
  ungroup() %>%
  arrange(Gender, Age, Interest_Rate)

# 6. Display results

print(insurance_results, n = 24)

# 7. Save results

write_csv(
  insurance_results,
  "outputs/tables/life_insurance_net_single_premiums.csv"
)

# 8. Create visualization

p_insurance <- ggplot(
  insurance_results,
  aes(
    x = Age,
    y = Net_Single_Premium,
    color = Gender,
    group = Gender
  )
) +
  geom_line(linewidth = 1) +
  geom_point(size = 2.5) +
  facet_wrap(~ Interest_Rate) +
  scale_x_continuous(
    breaks = c(60, 65, 70, 75)
  ) +
  labs(
    title = "Life Insurance Net Single Premiums",
    subtitle = "TÜİK 2022-2024 Life Table | Sum Assured: 100,000",
    x = "Entry Age",
    y = "Net Single Premium",
    color = "Gender"
  ) +
  theme_minimal()

print(p_insurance)

# 9. Save figure

ggsave(
  "outputs/figures/life_insurance_net_single_premiums.png",
  plot = p_insurance,
  width = 10,
  height = 6,
  dpi = 300
)

# 10. Basic checks

stopifnot(nrow(insurance_results) == 24)
stopifnot(all(is.finite(insurance_results$Net_Single_Premium)))
stopifnot(all(insurance_results$Net_Single_Premium > 0))

file.exists(
  "outputs/tables/life_insurance_net_single_premiums.csv"
)