# ==============================================================================
# inspect_xlsx_signatures.R — diagnostic for the two cleaned .xlsx files
# ==============================================================================
# Run this once after cleanup_xlsx_signatures.R to verify the files are
# intact and contain the expected rows / columns.
#
# Usage:
#   setwd("E:/biotech/Hermes/Fig5_reproduction")
#   source("00_setup/paths.R")
#   source("data/signatures/inspect_xlsx_signatures.R")
# ==============================================================================

source(here::here("00_setup", "paths.R"))
suppressPackageStartupMessages({
  library(readxl)
  library(tidyverse)
})

cat("\n========================================\n")
cat("FILE 1: T_cytokines_pathways.xlsx\n")
cat("========================================\n\n")

if (!file.exists(sig_cytokine_xlsx)) {
  stop("MISSING: ", sig_cytokine_xlsx)
}

sheets <- excel_sheets(sig_cytokine_xlsx)
cat("Sheets (", length(sheets), "):", paste(sheets, collapse = ", "), "\n\n")

# Try reading sheet 1 (the cleaned "pathways" sheet)
df <- read_xlsx(sig_cytokine_xlsx, sheet = 1, col_names = FALSE)
cat("Dimensions: ", nrow(df), " rows x ", ncol(df), " columns\n\n")

cat("Column names (row 1):\n")
print(unlist(df[1, ]))

cat("\nFirst 5 rows:\n")
print(df[1:min(5, nrow(df)), ])

cat("\n--- Row indices referenced by downstream scripts ---\n")
cat("Fig5D Th1:        rows 2-4,  col 3\n")
cat("Fig5E cytokines:  rows 2-16, col 3  (then appends IL12A, EBI3)\n")
cat("Fig5G SMAD:       rows 46-48, col 3\n")
cat("Fig5G ERK:        rows 49-58, col 3\n")
cat("Fig5G p38:        rows 59-67, col 3\n")
cat("Fig5G JNK:        rows 68-76, col 3 (+ TAK1/TRAF4/TRAF6)\n")
cat("Fig5G NFKB:       rows 77-83, col 3 (+ TAK1/TRAF4/TRAF6)\n")
cat("Fig5G PI3K:       row  86,    col 3 (+ PIK3CA/B/C/D, MTOR, RPS6KB1/2)\n")
cat("Largest row referenced: 86\n")
cat("Rows in file:           ", nrow(df), "\n")

if (nrow(df) < 90) {
  warning("File has fewer rows than the largest referenced (86). ",
          "Some Fig5G panels may break!")
} else {
  cat("OK: file has at least 90 rows; all referenced rows available.\n")
}

cat("\n========================================\n")
cat("FILE 2: Treg_signature.xlsx\n")
cat("========================================\n\n")

if (!file.exists(sig_treg_xlsx)) {
  stop("MISSING: ", sig_treg_xlsx)
}

sheets <- excel_sheets(sig_treg_xlsx)
cat("Sheets (", length(sheets), "):", paste(sheets, collapse = ", "), "\n\n")

df2 <- read_xlsx(sig_treg_xlsx, sheet = 1, col_names = FALSE)
cat("Dimensions: ", nrow(df2), " rows x ", ncol(df2), " columns\n\n")

cat("Column names (row 1):\n")
print(unlist(df2[1, ]))

cat("\nFirst 5 rows:\n")
print(df2[1:min(5, nrow(df2)), ])

cat("\n--- Row indices referenced by downstream scripts ---\n")
cat("Fig5D Treg: rows 2-23, col 3\n")
cat("Rows in file: ", nrow(df2), "\n")

if (nrow(df2) < 25) {
  warning("File has fewer than 25 rows; Fig5D Treg will break!")
} else {
  cat("OK: file has at least 25 rows.\n")
}

cat("\n========================================\n")
cat("FILE 3 (reference only): 41467_2021_23324_MOESM4_ESM.xlsx\n")
cat("========================================\n\n")
panel_file <- file.path(dir_signatures, "41467_2021_23324_MOESM4_ESM.xlsx")
if (file.exists(panel_file)) {
  cat("Present (", file.size(panel_file), "bytes).\n",
      "NOT used by Fig5 pipeline. Safe to delete if you confirm.\n",
      sep = "")
} else {
  cat("Not present (already deleted).\n")
}

cat("\n=== Inspection complete ===\n")
