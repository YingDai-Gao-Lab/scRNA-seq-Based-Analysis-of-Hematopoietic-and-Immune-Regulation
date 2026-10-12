# `data/cellphoneDB/` — CellPhoneDB v4 statistical_analysis outputs

Three tab-delimited `.txt` files produced by `cellphonedb statistical_analysis`.
Place them in this directory with the following stable names (drop any
`<timestamp>` suffix):

| Required filename                       | Original CPDB filename pattern                              |
|-----------------------------------------|-------------------------------------------------------------|
| `statistical_analysis_pvalues.txt`      | `statistical_analysis_pvalues_<timestamp>.txt`              |
| `statistical_analysis_means.txt`        | `statistical_analysis_means_<timestamp>.txt`                |
| `statistical_analysis_deconvoluted.txt` | `statistical_analysis_deconvoluted_<timestamp>.txt`         |

Fig5C (`02_cellphoneDB/02_plot_heatmap.R`) and Fig5F (`04_figures/Fig5F_chord.R`)
read these three files via the variables `cpdb_pvalues`, `cpdb_means`,
`cpdb_decon` defined in `00_setup/paths.R`.

If you want to re-run CellPhoneDB from scratch, see the official v4
documentation: https://github.com/Teichlab/cellphonedb (v4 release).
