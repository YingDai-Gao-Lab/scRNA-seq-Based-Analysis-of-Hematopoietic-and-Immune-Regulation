# ==============================================================================
# 05_cluster_and_label.R — Step 5 of upstream pipeline
# ==============================================================================

source(here::here("00_setup", "paths.R"))
source(here::here("00_setup", "packages.R"))

if (!exists("seurat_integrated")) {
  stop("seurat_integrated not found. Run 04_sct_and_integrate.R first.")
}

# --- Neighbors + UMAP --------------------------------------------------------
seurat_integrated <- FindNeighbors(
  seurat_integrated,
  reduction = "integrated.dr",
  dims      = 1:30
)
seurat_integrated <- FindClusters(
  seurat_integrated,
  resolution = 0.06,
  verbose    = TRUE
)
seurat_integrated <- RunUMAP(seurat_integrated, dims = 1:30)

# --- Rename clusters C1..CN ---------------------------------------------------
n_clusters <- nlevels(seurat_integrated)
new.cluster.ids <- paste0("C", seq_len(n_clusters))
current.cluster.ids <- levels(seurat_integrated)
mapping <- new.cluster.ids
names(mapping) <- as.character(current.cluster.ids)

seurat_integrated$seuratcluster_label <- factor(
  unname(mapping[as.character(seurat_integrated$seurat_clusters)]),
  levels = new.cluster.ids
)

message("Cluster label distribution (seuratcluster_label):")
print(table(seurat_integrated$seuratcluster_label))

# --- Differential expression per cluster --------------------------------------
seurat_integrated <- PrepSCTFindMarkers(seurat_integrated)
all_markers <- FindAllMarkers(seurat_integrated, only.pos = TRUE, verbose = TRUE)

write.csv(all_markers, file.path(dir_output, "all_markers.csv"),
          row.names = FALSE)
message("Wrote all_markers.csv (", nrow(all_markers), " rows)")

message("\nStep 5 complete. Object is `seurat_integrated` with C1..C", n_clusters, " labels.")
