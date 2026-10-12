# `data/signatures/` — Gene signature tables (.xlsx)

The downstream scripts that produce **Fig5D / E / G** read three Excel files
from this directory.

## Files after cleanup

| Filename                            | Used by                                  | How it was created                                            |
|-------------------------------------|------------------------------------------|---------------------------------------------------------------|
| `T_cytokines_pathways.xlsx`         | Fig5D (Th1), Fig5E (cytokines), Fig5G (pathways) | Run `cleanup_xlsx_signatures.R` once; preserves sheet 4 only |
| `Treg_signature.xlsx`               | Fig5D (Tregs)                            | Run `cleanup_xlsx_signatures.R` once; preserves sheet 5 only |
| `41467_2021_23324_MOESM4_ESM.xlsx`  | **NOT used by Fig5** — kept for reference only | Original exploratory file from 1118-test.R (not required for Fig5 reproduction) |

## How the cleanup works

The original upstream files are:

* `250223- T_cytokines and pathways_for WW.xlsx` — has multiple sheets; Fig5 only needs sheet 4
* `marker.xlsx` — has multiple sheets; Fig5 only needs sheet 5

Both files are kept under their original names so this directory remains
the single source of truth. To produce the cleaned copies:

```r
setwd("E:/biotech/Hermes/Fig5_reproduction")
source("data/signatures/cleanup_xlsx_signatures.R")
```

This script:
1. Reads each sheet that Fig5 needs (sheet 4 / sheet 5)
2. Writes a **new, single-sheet workbook** with a descriptive filename
3. Leaves the originals untouched (you can delete them manually after verifying)

## How downstream scripts read these files

All file paths are defined in `00_setup/paths.R`:

```r
sig_cytokine_xlsx <- file.path(dir_signatures, "T_cytokines_pathways.xlsx")
sig_treg_xlsx     <- file.path(dir_signatures, "Treg_signature.xlsx")
```

Downstream scripts then use:

```r
# Fig5D Th1 module: first 3 rows of column "...3" in sig_cytokine_xlsx
markerlist <- read_xlsx(sig_cytokine_xlsx, sheet = 1, col_names = FALSE)
th1_genes  <- markerlist[2:4, 3]    # rows 2..4, column 3

# Fig5D Treg module: column 3 rows 2..23 in sig_treg_xlsx
treg <- read_xlsx(sig_treg_xlsx, sheet = 1, col_names = FALSE)
treg_genes <- treg[2:23, 3]
```

Column 3 is the unnamed gene-name column (Excel exports from the upstream
project produce column names like `...1`, `...2`, `...3`).

## What if the sheet structure ever changes?

All sheet numbers, row indices, and column indices are **hard-coded** in the
downstream scripts. If the upstream authors ever re-shuffle, the
corresponding script in `03_subset_C6_modules/` or `04_figures/` must be
updated. Keeping the upstream originals under their original names makes
auditing easier.
