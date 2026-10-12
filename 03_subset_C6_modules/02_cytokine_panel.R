# ==============================================================================
# 02_cytokine_panel.R — Fig.5E: single-cytokine Else vs C6 violins
# ==============================================================================

source(here::here("01_data_input", "load_analysis_objects.R"))

fig_dir <- file.path(dir_figures)

# --- 1) Load signature
cytokine_tbl   <- read_xlsx(sig_cytokine_xlsx, sheet = 1, col_names = FALSE)
cytokine_genes <- cytokine_tbl[2:16, 3][[1]]
cytokine_genes <- cytokine_genes[!is.na(cytokine_genes) & nzchar(cytokine_genes)]
cytokine_genes <- c(cytokine_genes, "IL12A", "EBI3")

# Order matches the paper Fig.5E layout 
paper_order <- c("IFNG", "TNF", "IL2", "IL4", "IL5", "IL10",
                 "IL13", "TGFB1", "IL12A", "EBI3")
cytokine_genes <- intersect(paper_order, cytokine_genes)
message("Fig5E genes (n=", length(cytokine_genes), "): ",
        paste(cytokine_genes, collapse = ", "))

# --- 2) Build the 10-panel plot ---------------------------------------------
plot_list <- list()
missing_idx <- c()

safe_y_max <- function(obj, gene, margin = 1.15, fallback = 1) {
  expr <- tryCatch(
    FetchData(obj, vars = gene, layer = "data")[, 1],   
    error = function(e) FetchData(obj, vars = gene)[, 1] 
  )
  m <- suppressWarnings(max(expr, na.rm = TRUE))
  if (!is.finite(m) || m <= 0) m <- fallback
  m * margin
}

for (i in seq_along(cytokine_genes)) {
  gene <- cytokine_genes[i]
  if (!gene %in% rownames(seurat_integrated)) {
    message("  [skip] gene not in Seurat: ", gene)
    missing_idx <- c(missing_idx, i)
    next
  }

  y_max <- safe_y_max(seurat_integrated, gene)

  plot_list[[i]] <- VlnPlot(
    seurat_integrated, features = gene, group.by = "compare", pt.size = 0
  ) +
    stat_summary(fun = mean, geom = "point",
                 size = 10, colour = "black", shape = 95) +
    ggsignif::geom_signif(
      comparisons = list(c("Else", "C6")),
      map_signif_level = TRUE,
      y_position = y_max
    ) +
    scale_y_continuous(limits = c(0, y_max * 1.1)) +
    scale_fill_manual(values = compare_colors) +
    theme(legend.position = "none",
          axis.text.x = element_text(angle = 0, hjust = 0.5)) +
    xlab(NULL) + ylab("Expression Level") +
    ggtitle(gene)
}

# Replace any missing-gene slots with a blank white panel so layout is fixed
if (length(missing_idx) > 0) {
  for (i in missing_idx) {
    plot_list[[i]] <- ggplot() + theme(panel.background =
                                                          element_rect(fill = "white"))
  }
}

# --- 3) Compose into one PDF -------------------------------------------------
combined <- patchwork::wrap_plots(plot_list, ncol = 2)
ggsave(file.path(fig_dir, "Fig5E_cytokines.pdf"),
           combined, width = 6, height = 14)
message("Fig5E done: ", file.path(fig_dir, "Fig5E_cytokines.pdf"))
