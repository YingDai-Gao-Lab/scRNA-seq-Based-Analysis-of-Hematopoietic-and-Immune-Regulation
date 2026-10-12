# ==============================================================================
# 02_plot_heatmap.R — Fig.5C: CellPhoneDB cluster × interaction heatmap
# ==============================================================================

source(here::here("01_data_input", "load_analysis_objects.R"))
source(here::here("02_cellphoneDB", "01_load_cpdb_results.R"))

fig_dir <- file.path(dir_figures)

# to render a clustered heatmap of the means matrix.
p <- plot_cpdb_heatmap(
  pvals     = cpdb_pvalues,
  cellheight = 10,
  cellwidth  = 10
)

ggsave(file.path(fig_dir, "Fig5C_cpdb_heatmap.pdf"),
           p, width = 14, height = 14)
message("Fig5C done: ", file.path(fig_dir, "Fig5C_cpdb_heatmap.pdf"))
