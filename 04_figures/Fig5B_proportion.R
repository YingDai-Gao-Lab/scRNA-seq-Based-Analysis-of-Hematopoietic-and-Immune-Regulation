# ==============================================================================
# Fig5B_proportion.R — Fig.5B: ggbarstats stacked bar of cluster proportions
# ==============================================================================

source(here::here("01_data_input", "load_analysis_objects.R"))

# ggstatsplot is required for ggbarstats
if (!requireNamespace("ggstatsplot", quietly = TRUE)) {
  stop("Package 'ggstatsplot' is required. Install with: ",
       "install.packages('ggstatsplot')")
}
library(ggstatsplot)

outfile <- file.path(dir_figures, "Fig5B_proportion.pdf")

# --- 1) Build the same data frame 1112-TEST.R used (lines 60-66) -------------
count_table <- table(seurat_integrated$seuratcluster_label,
                     seurat_integrated$orig.ident)

test <- as.data.frame(count_table)
colnames(test) <- c("celltype", "identity", "Freq")

new.cluster.ids <- levels(seurat_integrated$seuratcluster_label)
test$celltype <- factor(test$celltype, levels = rev(new.cluster.ids))

# --- 2) ggbarstats (verbatim from 1112-TEST.R lines 68-73) -------------------
p <- ggbarstats(
  data    = test,
  x       = celltype,
  y       = identity,
  counts  = Freq,
  perc.k  = 1,
  package = "Polychrome",
  palette = "dark",
  label.args = list(alpha = 0.5, fill = "white",
                    label.size = NA, size = 6)
)

ggsave(outfile, p, width = 8, height = 6)
message("Wrote ", outfile)
