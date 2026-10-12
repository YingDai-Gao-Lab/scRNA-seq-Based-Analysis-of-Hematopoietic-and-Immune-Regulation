# ==============================================================================
# paths.R — single source of truth for all file/directory paths
# ==============================================================================

if (!requireNamespace("here", quietly = TRUE)) {
  stop("Package 'here' is required. Install with install.packages('here').")
}

# --- Project root -------------------------------------------------------------
proj_root <- here::here()

# --- Directory layout ---------------------------------------------------------
dir_setup   <- file.path(proj_root, "00_setup")
dir_data    <- file.path(proj_root, "data")
dir_output  <- file.path(proj_root, "output")
dir_figures <- file.path(proj_root, "figures")

# Subdirectories under data/
dir_expr_matrices <- file.path(dir_data, "expression_matrices")  # raw expression matrices (3 files per sample)
dir_signatures    <- file.path(dir_data, "signatures")   # gene signature .xlsx files
dir_cpdb_in       <- file.path(dir_data, "cellphoneDB")  # CPDB v4 stat_analysis_*.txt

# -----------------------------------------------------------------------------
# Raw expression matrix paths — CHANGE THESE if running on a different machine.
# -----------------------------------------------------------------------------
expr_root <- "./"

sample_paths <- list(
  CON   = file.path(expr_root, "CON",    "raw_feature_bc_matrix"),
  FRESH = file.path(expr_root, "FreshT", "raw_feature_bc_matrix"),
  WZT   = file.path(expr_root, "WZT",    "raw_feature_bc_matrix")
)

# sample IDs
sample_ids <- c(CON = "CON_T", FRESH = "Fresh_T", WZT = "Microniche_T")

# -----------------------------------------------------------------------------
# Gene signature tables (.xlsx)
# -----------------------------------------------------------------------------
sig_cytokine_xlsx <- file.path(dir_signatures, "T_cytokines_pathways.xlsx")  # from upstream "250223- T_cytokines and pathways_for WW.xlsx" sheet 4
sig_treg_xlsx     <- file.path(dir_signatures, "Treg_signature.xlsx")          # from upstream "marker.xlsx" sheet 5
sig_panel_xlsx    <- file.path(dir_signatures, "41467_2021_23324_MOESM4_ESM.xlsx")  # NOT used by Fig5 — kept only for reference

# -----------------------------------------------------------------------------
# CellPhoneDB v4 outputs
# -----------------------------------------------------------------------------
cpdb_pvalues <- file.path(dir_cpdb_in, "statistical_analysis_pvalues.txt")
cpdb_means   <- file.path(dir_cpdb_in, "statistical_analysis_means.txt")
cpdb_decon   <- file.path(dir_cpdb_in, "statistical_analysis_deconvoluted.txt")

# -----------------------------------------------------------------------------
# Create output directories if they don't exist
# -----------------------------------------------------------------------------
for (d in c(dir_output, dir_figures)) {
  if (!dir.exists(d)) dir.create(d, recursive = TRUE)
}

message("paths.R loaded. Project root: ", proj_root)
message("  Expression matrix root: ", expr_root)
message("  Samples:                ", paste(names(sample_paths), collapse = ", "))
