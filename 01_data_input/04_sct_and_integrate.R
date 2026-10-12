# ==============================================================================
# 04_sct_and_integrate.R — Step 4 of upstream pipeline
# ==============================================================================

source(here::here("00_setup", "paths.R"))
source(here::here("00_setup", "packages.R"))

if (!exists("seurat_merged")) {
  stop("seurat_merged not found. Run 03_merge_samples.R first.")
}

# --- Normalize via SCTransform ------------------------------------------------
seurat_integrated <- SCTransform(seurat_merged, verbose = TRUE)

# --- PCA ----------------------------------------------------------------------
seurat_integrated <- RunPCA(seurat_integrated, npcs = 30, verbose = TRUE)

# --- CCA integration across the three samples ---------------------------------
seurat_integrated <- IntegrateLayers(
  object            = seurat_integrated,
  method            = CCAIntegration,
  normalization.method = "SCT",
  verbose           = TRUE
)

message("Integration complete. Object: ", ncol(seurat_integrated), " cells.")
message("Step 4 complete. Object is `seurat_integrated`.")
