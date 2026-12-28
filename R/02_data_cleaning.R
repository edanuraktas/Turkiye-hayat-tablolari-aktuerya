
# ============================================================
# 02 - DATA CLEANING
# TÜİK Single Age Life Tables
# ============================================================

library(dplyr)
library(readr)
library(tibble)

# Import raw data
life_table_raw <- read_csv(
  "data/processed/tuik_life_table_raw.csv",
  show_col_types = FALSE
)

# Extract one period
extract_period <- function(data, first_row, last_row, period) {
  
  selected_data <- data[first_row:last_row, ]
  
  age_values <- as.character(selected_data[[2]])
  
  tibble(
    Year = period,
    Age = as.integer(gsub("\\+", "", age_values)),
    
    Total_m = as.numeric(selected_data[[3]]),
    Total_q = as.numeric(selected_data[[4]]),
    Total_l = as.numeric(selected_data[[5]]),
    Total_e = as.numeric(selected_data[[6]]),
    
    Male_m = as.numeric(selected_data[[8]]),
    Male_q = as.numeric(selected_data[[9]]),
    Male_l = as.numeric(selected_data[[10]]),
    Male_e = as.numeric(selected_data[[11]]),
    
    Female_m = as.numeric(selected_data[[13]]),
    Female_q = as.numeric(selected_data[[14]]),
    Female_l = as.numeric(selected_data[[15]]),
    Female_e = as.numeric(selected_data[[16]]),
    
    Period = period
  )
}

# Extract periods
period_2022_2024 <- extract_period(
  life_table_raw, 5, 105, "2022-2024"
)

period_2021_2023 <- extract_period(
  life_table_raw, 106, 206, "2021-2023"
)

# Combine and sort
life_table_clean <- bind_rows(
  period_2021_2023,
  period_2022_2024
) %>%
  mutate(Age_num = Age) %>%
  arrange(Year, Age_num)

# Inspect
dim(life_table_clean)
names(life_table_clean)
print(life_table_clean, n = 5, width = Inf)

# Save
dir.create("data/processed", recursive = TRUE, showWarnings = FALSE)

write_csv(
  life_table_clean,
  "data/processed/tuik_life_table_clean.csv"
)

# Validation
stopifnot(
  nrow(life_table_clean) == 202,
  sum(life_table_clean$Period == "2021-2023") == 101,
  sum(life_table_clean$Period == "2022-2024") == 101,
  all(life_table_clean$Age_num == rep(0:100, 2))
)

print("02 - TÜİK data cleaning completed.")
