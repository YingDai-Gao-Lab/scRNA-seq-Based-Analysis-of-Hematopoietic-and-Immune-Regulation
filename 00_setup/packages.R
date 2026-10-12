# ==============================================================================
# packages.R — load (and optionally install) all R dependencies
# ==============================================================================

INSTALL_MISSING <- FALSE   # set TRUE once to install everything; keep FALSE in scripts

cran_packages <- c(
  "Seurat",            # >= 5.0
  "SingleCellExperiment",
  "dplyr",
  "ggplot2",
  "tidyr",
  "readr",
  "readxl",
  "tidyverse",
  "data.table",
  "Matrix",            
  "openxlsx",          
  "paletteer",
  "cowplot",
  "patchwork",
  "gridExtra",
  "grid",
  "ggalluvial",
  "ggpubr",
  "ggsignif",
  "ggstatsplot",
  "scales",
  "here",
  "readxl",
  "ktplots"            # CellPhoneDB plotting helpers (plot_cpdb / cpdb2 / cpdb3)
)

bioc_packages <- c(
  # currently none; add here if needed, e.g. "scater", "ComplexHeatmap"
)

# --- Install any missing packages ---------------------------------------------
check_and_install <- function(pkg, source = "cran") {
  if (requireNamespace(pkg, quietly = TRUE)) return(invisible(TRUE))
  if (!INSTALL_MISSING) {
    stop("Package '", pkg, "' is not installed. ",
         "Either install manually or set INSTALL_MISSING <- TRUE ",
         "before sourcing packages.R", call. = FALSE)
  }
  if (source == "cran") {
    message("Installing CRAN package: ", pkg)
    install.packages(pkg, repos = "https://cloud.r-project.org")
  } else if (source == "bioc") {
    message("Installing Bioc package: ", pkg)
    if (!requireNamespace("BiocManager", quietly = TRUE)) {
      install.packages("BiocManager", repos = "https://cloud.r-project.org")
    }
    BiocManager::install(pkg)
  }
  invisible(TRUE)
}

invisible(lapply(cran_packages, check_and_install, source = "cran"))
invisible(lapply(bioc_packages, check_and_install, source = "bioc"))

# --- Load packages in canonical order -----------------------------------------
suppressPackageStartupMessages({
  library(Seurat)
  library(SingleCellExperiment)
  library(dplyr)
  library(ggplot2)
  library(tidyr)
  library(readr)
  library(readxl)
  library(data.table)
  library(Matrix)
  library(openxlsx)
  library(paletteer)
  library(cowplot)
  library(patchwork)
  library(gridExtra)
  library(grid)
  library(ggalluvial)
  library(ggsignif)
  library(ggstatsplot)
  library(scales)
  library(here)
  library(ktplots)
  library(readxl)
})

# --- Reproducibility: fix the random seed for Seurat stochastic steps ---------
set.seed(42)
options(future.globals.maxSize = 1024 * 1024 * 1024)   
options(scipen = 999)

message("packages.R loaded. R ", R.version.string, " | Seurat ", as.character(packageVersion("Seurat")))
