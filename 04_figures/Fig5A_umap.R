# ==============================================================================
# Fig5A_umap.R — Fig.5A: UMAP of all 24 clusters (C1–C24)
# ==============================================================================

source(here::here("01_data_input", "load_analysis_objects.R"))

# --- Parameters ---------------------------------------------------------------
outfile <- file.path(dir_figures, "Fig5A_umap.pdf")

# --- DimPlot ------------------------------------------------------------------
new.cluster.ids <- levels(seurat_integrated$seuratcluster_label)

p <- DimPlot(
  object        = seurat_integrated,
  group.by      = "seuratcluster_label",
  pt.size       = 0.75,
  cols          = cluster_colors_24[seq_along(new.cluster.ids)],
  label         = TRUE,
  label.size    = 5,
  order         = rev(new.cluster.ids)
)

ggsave(outfile, p, width = 7, height = 6)
message("Wrote ", outfile)
