# ==============================================================================
# 03_merge_samples.R — Step 3 of upstream pipeline
# ==============================================================================

source(here::here("00_setup", "paths.R"))
source(here::here("00_setup", "packages.R"))

if (!exists("seurat_list") || !is.list(seurat_list)) {
  stop("seurat_list not found. Run 01_load_expression_matrices.R and 02_qc_filter.R first.")
}

# merge() preserves orig.ident from each sample (set during CreateSeuratObject)
seurat_merged <- merge(
  x           = seurat_list[[1]],
  y           = seurat_list[-1],
  add.cell.ids = names(seurat_list),
  project     = "CD3_Tcell"
)

# Ensure orig.ident is a factor with the canonical order
seurat_merged$orig.ident <- factor(
  seurat_merged$orig.ident,
  levels = unname(sample_ids)   
)

message("Merged object: ", ncol(seurat_merged), " cells, ", nrow(seurat_merged), " genes")
message("orig.ident distribution:")
print(table(seurat_merged$orig.ident))

message("\nStep 3 complete. Object is `seurat_merged`.")
