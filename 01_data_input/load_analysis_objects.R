# ==============================================================================
# load_analysis_objects.R — shared data loader for all Fig5 figure scripts
# ==============================================================================

source(here::here("00_setup", "paths.R"))
source(here::here("00_setup", "packages.R"))
source(here::here("00_setup", "theme.R"))
source(here::here("00_setup", "helpers.R"))

# --- Run upstream pipeline if objects not already in memory ------------------
if (!exists("seurat_integrated") || !is.list(seurat_integrated)) {
  message("seurat_integrated not in memory; running upstream pipeline...")
  source(here::here("01_data_input", "01_load_expression_matrices.R"))
  source(here::here("01_data_input", "02_qc_filter.R"))
  source(here::here("01_data_input", "03_merge_samples.R"))
  source(here::here("01_data_input", "04_sct_and_integrate.R"))
  source(here::here("01_data_input", "05_cluster_and_label.R"))
  source(here::here("01_data_input", "06_subset_C6_vs_Else.R"))
} else {
  message("seurat_integrated already in memory; skipping upstream pipeline.")
  # Still ensure cluster6 exists
  if (!exists("cluster6")) {
    cluster6 <- subset(seurat_integrated, seuratcluster_label == "C6")
  }
}

message("========================================================")
message("Analysis objects ready:")
message("  seurat_integrated : ", ncol(seurat_integrated), " cells x ",
        nrow(seurat_integrated), " genes")
message("  cluster6          : ", ncol(cluster6), " cells")
message("  orig.ident levels : ", paste(levels(seurat_integrated$orig.ident),
                                        collapse = ", "))
message("  n clusters (C1..CN): ", nlevels(seurat_integrated$seuratcluster_label))
message("  commpare counts   : Else=", sum(seurat_integrated$commpare == "Else"),
        ", C6=", sum(seurat_integrated$commpare == "C6"))
message("========================================================")
