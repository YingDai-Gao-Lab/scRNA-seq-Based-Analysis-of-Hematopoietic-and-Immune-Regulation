# ==============================================================================
# 01_load_expression_matrices.R — Step 1 of upstream pipeline
# ==============================================================================

source(here::here("00_setup", "paths.R"))
source(here::here("00_setup", "packages.R"))

# --- Sanity check: every sample directory must exist & contain 3 files ---------
required_files <- c("barcodes.tsv.gz", "features.tsv.gz", "matrix.mtx.gz")
for (sample_name in names(sample_paths)) {
  d <- sample_paths[[sample_name]]
  if (!dir.exists(d)) {
    stop("Expression matrix directory not found for sample '",
         sample_name, "': ", d)
  }
  missing <- setdiff(required_files, list.files(d))
  if (length(missing) > 0) {
    stop("Sample '", sample_name, "' is missing files: ",
         paste(missing, collapse = ", "), "\n  in directory: ", d)
  }
}

# --- Read each sample into a Seurat object ------------------------------------
seurat_list <- list()
for (sample_name in names(sample_paths)) {
  message("Reading expression matrix for sample: ", sample_name,
          " (", sample_paths[[sample_name]], ")")
  mtx <- Read10X(data.dir = sample_paths[[sample_name]])
  obj <- CreateSeuratObject(
    counts = mtx,
    project = sample_ids[[sample_name]],    
    min.cells = 3,
    min.features = 200
  )
  obj$sample_raw <- sample_name
  seurat_list[[sample_name]] <- obj
  message("  -> ", ncol(obj), " cells, ", nrow(obj), " genes")
}

message("Step 1 complete. Created ", length(seurat_list), " Seurat objects.")
message("  Use seurat_list in subsequent steps.")
