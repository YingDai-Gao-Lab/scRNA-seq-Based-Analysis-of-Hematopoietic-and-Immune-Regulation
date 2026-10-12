# ==============================================================================
# 03_tgfb_pathway_modules.R — Fig.5G: 6 TGFB-pathway module scores (Else vs C6)
# ==============================================================================

source(here::here("01_data_input", "load_analysis_objects.R"))

fig_dir <- file.path(dir_figures)

# --- 1) Load cytokine xlsx (rows 2..86) --------------------------------------
cytokine_tbl <- read_xlsx(sig_cytokine_xlsx, sheet = 1, col_names = FALSE)
col3         <- cytokine_tbl[[3]]

# Helper: safe fetch of col3 rows with NA-tolerant slicing
fetch_block <- function(rows) {
  vals <- col3[rows]
  vals <- vals[!is.na(vals) & nzchar(vals)]
  setdiff(vals, c("~", "NA", "NaN", ""))
}

# --- 2) Define the 6 pathway gene sets ---------------------------------------
pathway_modules <- list(
  list(name = "SMAD", genes = fetch_block(46:48)),
  list(name = "ERK",  genes = fetch_block(49:58)),
  list(name = "p38",  genes = fetch_block(59:67)),
  list(name = "JNK",  genes = c(fetch_block(68:76), "TAK1", "TRAF4", "TRAF6")),
  list(name = "NFKB", genes = c(fetch_block(77:83), "TAK1", "TRAF4", "TRAF6")),
  list(name = "PI3K", genes = c(
    fetch_block(86) |> (\(v) unlist(strsplit(v[1], "、")))(),
    "PIK3CA", "PIK3CB", "PIK3CD",
    "MTOR", "RPS6KB1", "RPS6KB2"
  ))
)

# Trim all gene lists to those present in the Seurat object
for (m in pathway_modules) {
  m$genes_present <- intersect(m$genes, rownames(seurat_integrated))
  m$genes_missing <- setdiff(m$genes, rownames(seurat_integrated))
  if (length(m$genes_missing) > 0) {
    message("  [", m$name, "] missing genes (skipped): ",
            paste(m$genes_missing, collapse = ", "))
  }
  message("  [", m$name, "] using ", length(m$genes_present),
          " genes: ", paste(head(m$genes_present, 5), collapse = ", "),
          if (length(m$genes_present) > 5) ", ..." else "")
}

# --- 3) Compute module scores (full object + C6 subset) ----------------------

for (m in pathway_modules) {
  genes_use <- intersect(m$genes, rownames(score_obj))
  if (length(genes_use) == 0) {
    warning("Modle ", m$name, "skip")
    next
  }
  score_obj <- AddModuleScore(score_obj,
                              features = as.list(as.data.frame(genes_use)),
                              name = "tmp_score")
  seurat_integrated[[paste0("score_", m$name)]] <-
    score_obj$tmp_score1[colnames(seurat_integrated)]
}

grep("^score_", colnames(seurat_integrated[[]]), value = TRUE)


cluster6 <- subset(seurat_integrated, subset = seuratcluster_label == "C6")

for (m in pathway_modules) {
  sc_name <- paste0("score_", m$name)
  
  # 4a) FeaturePlot
  p_feat <- FeaturePlot(seurat_integrated, features = sc_name, pt.size = 1) &
    scale_color_gradient2(mid = "lightgrey", high = "#7301A8FF", low = "#F0F921FF")
  ggsave(file.path(fig_dir, paste0("Fig5G_", m$name, "_feature.pdf")),
         p_feat, width = 6, height = 6)
  
  # 4b) Else vs C6
  ymax <- safe_y_max(seurat_integrated, sc_name)
  p_vln_full <- VlnPlot(seurat_integrated, features = sc_name,
                        group.by = "compare", pt.size = 0) +
    stat_summary(fun = mean, geom = "point", size = 10, colour = "black", shape = 95) +
    ggsignif::geom_signif(comparisons = list(c("Else", "C6")),
                          map_signif_level = TRUE, y_position = ymax) +
    coord_cartesian(ylim = c(NA, ymax * 1.1)) +
    scale_fill_manual(values = compare_colors)
  ggsave(file.path(fig_dir, paste0("Fig5G_", m$name, "_vln.pdf")),
         p_vln_full, width = 5, height = 4)
  
  ymax_c6 <- safe_y_max(cluster6, sc_name)
  p_vln_c6 <- VlnPlot(cluster6, features = sc_name,
                      group.by = "orig.ident", pt.size = 0) +
    stat_summary(fun = mean, geom = "point", size = 10, colour = "black", shape = 95) +
    ggsignif::geom_signif(comparisons = list(c("CON_T", "Fresh_T"),
                                             c("CON_T", "Microniche_T"),
                                             c("Fresh_T", "Microniche_T")),
                          map_signif_level = TRUE, y_position = ymax_c6) +
    coord_cartesian(ylim = c(NA, ymax_c6 * 1.1)) +
    scale_fill_manual(values = sample_colors)
  ggsave(file.path(fig_dir, paste0("Fig5G_", m$name, "_C6vln.pdf")),
         p_vln_c6, width = 5, height = 4)
}

message("Fig5G done. 18 PDFs (6 pathways × 3 charts) written to ", fig_dir)
