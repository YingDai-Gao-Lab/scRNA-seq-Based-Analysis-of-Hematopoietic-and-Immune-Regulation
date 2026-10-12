# ==============================================================================
# cleanup_xlsx_signatures.R — ONE-TIME data preparation step
# ==============================================================================
# Purpose:
#   The original upstream xlsx files contain many sheets and columns that
#   this Fig5 pipeline does not need. Trim each file to ONLY the sheets
#   actually read by 03_subset_C6_modules/ scripts, then rename to short,
#   descriptive filenames.
#
#   THIS SCRIPT IS IDEMPOTENT — re-running it on already-cleaned files is
#   safe (it will just overwrite the cleaned copies).
#
# What it does:
#   1) 250223- T_cytokines and pathways_for WW.xlsx
#      -> keep sheet 4 only -> save as T_cytokines_pathways.xlsx
#   2) marker.xlsx
#      -> keep sheet 5 only -> save as Treg_signature.xlsx
#   3) 41467_2021_23324_MOESM4_ESM.xlsx is NOT touched here.
#      (The Fig5 pipeline does not use it; remove it manually if you confirm.)
#
# Usage:
#   setwd("E:/biotech/Hermes/Fig5_reproduction")
#   source("data/signatures/cleanup_xlsx_signatures.R")
#
# After running, inspect the new files in data/signatures/, and if happy,
# manually delete the originals (they are NOT deleted by this script).
# ==============================================================================

source(here::here("00_setup", "paths.R"))

# ---- Sanity check -----------------------------------------------------------
needed_pkgs <- c("readxl", "openxlsx", "tidyverse")
for (p in needed_pkgs) {
  if (!requireNamespace(p, quietly = TRUE)) {
    stop("Required package '", p, "' is not installed. ",
         "Run: install.packages('", p, "')", call. = FALSE)
  }
}

suppressPackageStartupMessages({
  library(readxl)
  library(openxlsx)
  library(tidyverse)
})

# =============================================================================
# 1) Trim the cytokine / pathway file
# =============================================================================
src_cytokine <- file.path(dir_signatures,
                          "250223- T_cytokines and pathways_for WW.xlsx")
dst_cytokine <- file.path(dir_signatures, "T_cytokines_pathways.xlsx")

if (!file.exists(src_cytokine)) {
  stop("Source not found: ", src_cytokine)
}

# Read sheet 4 fully (preserves all cells, incl. column name '...3')
sheet4 <- read_xlsx(src_cytokine, sheet = 4, col_names = FALSE)
message("Read sheet 4 of cytokine file: ", nrow(sheet4), " rows x ",
        ncol(sheet4), " cols")

# Write a single-sheet workbook named "pathways"
wb1 <- createWorkbook()
addWorksheet(wb1, sheetName = "pathways")
writeData(wb1, sheet = "pathways", x = sheet4, colNames = FALSE)
saveWorkbook(wb1, dst_cytokine, overwrite = TRUE)
message("Wrote cleaned file: ", dst_cytokine)

# =============================================================================
# 2) Trim the Treg marker file
# =============================================================================
src_treg <- file.path(dir_signatures, "marker.xlsx")
dst_treg <- file.path(dir_signatures, "Treg_signature.xlsx")

if (!file.exists(src_treg)) {
  stop("Source not found: ", src_treg)
}

# Read sheet 5 fully
sheet5 <- read_xlsx(src_treg, sheet = 5, col_names = FALSE)
message("Read sheet 5 of marker file: ", nrow(sheet5), " rows x ",
        ncol(sheet5), " cols")

wb2 <- createWorkbook()
addWorksheet(wb2, sheetName = "Treg")
writeData(wb2, sheet = "Treg", x = sheet5, colNames = FALSE)
saveWorkbook(wb2, dst_treg, overwrite = TRUE)
message("Wrote cleaned file: ", dst_treg)

# =============================================================================
# 3) Report on the 3rd file (no change)
# =============================================================================
panel_file <- file.path(dir_signatures, "41467_2021_23324_MOESM4_ESM.xlsx")
if (file.exists(panel_file)) {
  message("\nNOTE: ", basename(panel_file), " is NOT used by the Fig5 ",
          "pipeline (only by the original 1118 exploratory script). ",
          "You can safely delete it from data/signatures/ if you want.")
}

message("\nCleanup complete. Originals preserved. ",
        "Inspect the new files, then delete originals if satisfied:")
message("  ", src_cytokine)
message("  ", src_treg)
