
# ============================================================
# 01 - DATA IMPORT
# TÜİK Single Age Life Tables, Türkiye
# ============================================================

library(readxl)
library(dplyr)
library(tidyr)
library(readr)

# Read original TÜİK Excel file
excel_file <- "data/raw/Cinsiyete göre Türkiye tek yaş hayat tablosu.xls"

life_table_raw <- read_excel(
  excel_file,
  sheet = 1,
  col_names = FALSE
)

# Inspect imported data
dim(life_table_raw)
head(life_table_raw, 10)
print(life_table_raw, n = 15, width = Inf)

# Save imported raw data
dir.create("data/processed", recursive = TRUE, showWarnings = FALSE)

write_csv(
  life_table_raw,
  "data/processed/tuik_life_table_raw.csv"
)

# Validation
stopifnot(nrow(life_table_raw) > 0)

print("01 - TÜİK data import completed.")
