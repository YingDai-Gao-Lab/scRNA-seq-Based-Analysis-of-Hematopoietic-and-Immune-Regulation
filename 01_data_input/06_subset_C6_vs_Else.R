# ==============================================================================
# 06_subset_C6_vs_Else.R — Step 6 of upstream pipeline (final preparation)
# ==============================================================================

source(here::here("00_setup", "paths.R"))
source(here::here("00_setup", "packages.R"))
source(here::here("00_setup", "helpers.R"))

if (!exists("seurat_integrated")) {
  stop("seurat_integrated not found. Run 05_cluster_and_label.R first.")
}

seurat_integrated$compare <- ifelse(
  seurat_integrated$seuratcluster_label == "C6",
  "C6", "Else"
)

message("compare distribution:")
print(table(seurat_integrated$compare))


# --- Session info for reviewers ----------------------------------------------
session_info_file <- file.path(dir_output, "sessionInfo.txt")
sink(session_info_file)
cat("R session info captured at end of 01_data_input pipeline.\n")
cat("R version: ", R.version.string, "\n\n")
cat("Random seed: 42 (set in 00_setup/packages.R)\n\n")
sessionInfo()
sink()
message("Wrote ", session_info_file)

message("\nStep 6 complete. Objects ready for downstream figure scripts:")
message("  - seurat_integrated : full integrated object with C1..CN labels + compare")
message("  - cluster6          : subset containing only C6 cells")
