# ==============================================================================
# run_upstream_pipeline.R — single entry point for steps 01..06
# ==============================================================================

setwd(here::here())

message("=== Upstream pipeline starting at ", Sys.time(), " ===")

source("01_data_input/01_load_expression_matrices.R")
source("01_data_input/02_qc_filter.R")
source("01_data_input/03_merge_samples.R")
source("01_data_input/04_sct_and_integrate.R")
source("01_data_input/05_cluster_and_label.R")
source("01_data_input/06_subset_C6_vs_Else.R")

message("=== Upstream pipeline finished at ", Sys.time(), " ===")
message("Ready to run figure scripts in 02_cellphoneDB/, 03_subset_C6_modules/, 04_figures/")
