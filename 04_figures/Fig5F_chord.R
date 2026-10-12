# ==============================================================================
# Fig5F_chord.R — Fig.5F: CellPhoneDB chord diagram (C1 ↔ C6, TGFB1 highlighted)
# ==============================================================================

source(here::here("01_data_input", "load_analysis_objects.R"))
source(here::here("02_cellphoneDB", "01_load_cpdb_results.R"))

fig_dir <- file.path(dir_figures)

# Convert the full Seurat object to SingleCellExperiment (ktplots requires SCE)
sce <- as.SingleCellExperiment(seurat_integrated, assay = "SCT")

# --- Restrict interaction ligands --------------------
grepl_TGFB <- grepl("TGFB|LTBR", cpdb_means$interacting_pair, ignore.case = TRUE)
testm <- cpdb_means[grepl_TGFB, ]
testp <- cpdb_pvalues[grepl_TGFB, ]
message("Interactions: ", nrow(testm))

# --- Plot chord restricted to C1 <-> C6 and C6 <-> C1 ------------------------
p <- plot_cpdb3(
  scdata = sce,
  cell_type1 = "C6",
  cell_type2 = ".", 
  celltype_key = "seuratcluster_label",
  means = testm,
  pvals = testp,
  deconvoluted = cpdb_decon
)

pdf(file.path(fig_dir, "Fig5F_chord.pdf"), width = 8, height = 8)
replayPlot(p)  
dev.off()
message("Fig5F done: ", file.path(fig_dir, "Fig5F_chord.pdf"))
