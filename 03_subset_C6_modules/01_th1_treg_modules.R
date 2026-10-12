# ==============================================================================
# 01_th1_treg_modules.R — Fig.5D: Th1 & Tregs module scoring
# ==============================================================================

source(here::here("01_data_input", "load_analysis_objects.R"))

# --- Parameters ---------------------------------------------------------------
fig_dir <- file.path(dir_figures)

# --- 1) Load the two signature tables ----------------------------------------
cytokine_tbl <- read_xlsx(sig_cytokine_xlsx, sheet = 1, col_names = FALSE)
th1_genes    <- cytokine_tbl[2:4, 3][[1]]
th1_genes    <- th1_genes[!is.na(th1_genes) & nzchar(th1_genes)]
th1_genes    <- setdiff(th1_genes, c("", "NA", "NaN"))
message("Th1 candidate genes: ", paste(th1_genes, collapse = ", "))

treg_tbl    <- read_xlsx(sig_treg_xlsx, sheet = 1, col_names = FALSE)
treg_genes  <- treg_tbl[2:23, 3][[1]]
treg_genes  <- treg_genes[!is.na(treg_genes) & nzchar(treg_genes)]
treg_genes  <- setdiff(treg_genes, c("", "NA", "NaN"))
message("Treg candidate genes (n=", length(treg_genes), "): ",
        paste(head(treg_genes, 8), collapse = ", "), ", ...")

# --- 2) Remove missing genes (same logic as original) ------------------------
missing_th1 <- setdiff(th1_genes, rownames(seurat_integrated))
if (length(missing_th1) > 0) {
  warning("missing gene", paste(missing_th1, collapse = ", "))
}
th1_genes <- setdiff(th1_genes, missing_th1)

missing_treg <- setdiff(treg_genes, rownames(seurat_integrated))
if (length(missing_treg) > 0) {
  warning("missing gene", paste(missing_treg, collapse = ", "))
}
treg_genes <- setdiff(treg_genes, missing_treg)

# --- 3) Build a clean RNA object for scoring ---------------------------------
rna_counts <- GetAssayData(seurat_integrated, assay = "RNA", layer = "counts")
score_obj  <- CreateSeuratObject(counts = rna_counts, meta.data = seurat_integrated[[]])
score_obj  <- NormalizeData(score_obj, verbose = FALSE)

# --- 4) Score both modules (same AddModuleScore usage as original) -----------
score_obj <- AddModuleScore(score_obj, features = as.list(as.data.frame(th1_genes)),
                            name = "Th1")
score_obj <- AddModuleScore(score_obj, features = as.list(as.data.frame(treg_genes)),
                            name = "Treg")

# --- 5) Copy scores back to the integrated object & plot ---------------------
seurat_integrated$score_Th1  <- score_obj$Th11[colnames(seurat_integrated)]
seurat_integrated$score_Treg <- score_obj$Treg1[colnames(seurat_integrated)]

# --- 3) Plot Th1 module (Feature + Vln) --------------------------------------
th1_feature <- FeaturePlot(
  seurat_integrated, features = "score_Th1", pt.size = 1
) &
  scale_color_gradient2( mid = "lightgrey",high = "#7301A8FF",
                         low = "#F0F921FF")

th1_vln <- VlnPlot(
  seurat_integrated, features = "score_Th1",
  group.by = "seuratcluster_label", pt.size = 0,
  cols     = cluster_colors_24[seq_len(nlevels(seurat_integrated$seuratcluster_label))],
  fill.by  = "ident"
) +
  stat_summary(fun = mean, 
               geom = 'point', 
               size = 10, 
               colour = "black", 
               shape = 95) 

ggsave(file.path(fig_dir, "Fig5D_th1_feature.pdf"),
           th1_feature, width = 6, height = 6)
ggsave(file.path(fig_dir, "Fig5D_th1_vln.pdf"),
           th1_vln, width = 10, height = 5)

# --- 4) Plot Treg module (Feature + Vln) -------------------------------------
treg_feature <- FeaturePlot(
  seurat_integrated, features = "score_Treg", pt.size = 1
) &
  scale_color_gradient2( mid = "lightgrey",high = "#7301A8FF",
                         low = "#F0F921FF")

treg_vln <- VlnPlot(
  seurat_integrated, features = "score_Treg",
  group.by = "seuratcluster_label", pt.size = 0,
  cols     = cluster_colors_24[seq_len(nlevels(seurat_integrated$seuratcluster_label))],
  fill.by  = "ident"
) +
  stat_summary(fun = mean, 
               geom = 'point', 
               size = 10, 
               colour = "black", 
               shape = 95) 

ggsave(file.path(fig_dir, "Fig5D_treg_feature.pdf"),
           treg_feature, width = 6, height = 6)
ggsave(file.path(fig_dir, "Fig5D_treg_vln.pdf"),
           treg_vln, width = 10, height = 5)

message("Fig5D done. 4 PDFs written to ", fig_dir)
