# ==============================================================================
# 02_qc_filter.R — Step 2 of upstream pipeline
# ==============================================================================

source(here::here("00_setup", "paths.R"))
source(here::here("00_setup", "packages.R"))

# 01_load_expression_matrices.R first.
if (!exists("seurat_list") || !is.list(seurat_list)) {
  stop("seurat_list not found. Run 01_load_expression_matrices.R first.")
}

# QC thresholds
NFEAT_MAX <- 6000
PCT_MT_MAX <- 15

for (sample_name in names(seurat_list)) {
  obj <- seurat_list[[sample_name]]

  # Compute mitochondrial percentage
  obj[["percent.mt"]] <- PercentageFeatureSet(obj, pattern = "^MT-")

  # Pre-filter stats
  n_before <- ncol(obj)

  # Apply filters
  obj <- subset(
    obj,
    subset = nFeature_RNA > 200 &
             nFeature_RNA < NFEAT_MAX &
             percent.mt    < PCT_MT_MAX
  )

  seurat_list[[sample_name]] <- obj
  message(sprintf(
    "QC [%s]: kept %d / %d cells (%.1f%%)",
    sample_name, ncol(obj), n_before, 100 * ncol(obj) / n_before
  ))
}

# print a small QC summary table
qc_summary <- do.call(rbind, lapply(names(seurat_list), function(s) {
  obj <- seurat_list[[s]]
  data.frame(
    sample          = s,
    orig.ident      = sample_ids[[s]],
    n_cells         = ncol(obj),
    median_features = median(obj$nFeature_RNA),
    median_counts   = median(obj$nCount_RNA),
    median_pct_mt   = round(median(obj$percent.mt), 2)
  )
}))
message("\nQC summary:")
print(qc_summary)

message("\nStep 2 complete. seurat_list contains filtered per-sample Seurat objects.")
