# ==============================================================================
# 01_load_cpdb_results.R — load CellPhoneDB v4 statistical_analysis outputs
# ==============================================================================

source(here::here("00_setup", "paths.R"))
source(here::here("00_setup", "packages.R"))

# Sanity check
for (f in c(cpdb_pvalues, cpdb_means, cpdb_decon)) {
  if (!file.exists(f)) {
    stop("CellPhoneDB output file not found: ", f, "\n",
         "Copy the three .txt files from the upstream project into\n",
         "  ", dir_cpdb_in, "\n",
         "and rename them to drop the timestamp suffix.", call. = FALSE)
  }
}

cpdb_pvalues <- read.delim(cpdb_pvalues, header = TRUE, sep = "\t",
                           stringsAsFactors = FALSE, check.names = FALSE)
cpdb_means   <- read.delim(cpdb_means,   header = TRUE, sep = "\t",
                           stringsAsFactors = FALSE, check.names = FALSE)
cpdb_decon   <- read.delim(cpdb_decon,   header = TRUE, sep = "\t",
                           stringsAsFactors = FALSE, check.names = FALSE)

# Force cell-type columns to character (ktplots expects strings, not factors)
to_char_cols <- function(df, n_first_cols) {
  for (i in seq_len(min(n_first_cols, ncol(df)))) {
    df[[i]] <- as.character(df[[i]])
  }
  df
}
cpdb_pvalues <- to_char_cols(cpdb_pvalues, 13)
cpdb_means   <- to_char_cols(cpdb_means,   13)

message("Loaded CellPhoneDB outputs:")
message("  pvalues:    ", nrow(cpdb_pvalues), " interactions")
message("  means:      ", nrow(cpdb_means),   " interactions")
message("  decon:      ", nrow(cpdb_decon),   " interactions")
