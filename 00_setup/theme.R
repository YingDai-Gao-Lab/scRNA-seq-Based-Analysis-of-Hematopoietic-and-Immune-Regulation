# ==============================================================================
# theme.R — unified visual theme for all figures (Fig5 A–G)
# ==============================================================================

# --- Color palette for 24 clusters (C1–C24) -----------------------------------
# (paletteer_d("Polychrome::dark", 24)).
cluster_colors_24 <- c(
  "#007A33FF", "#69B3E7FF", "#BA0C2FFF", "#79102EFF", "#7C8486FF", "#5A479CFF",
  "#9D493AFF", "#5C2A4DFF", "#C76B26FF", "#7AB540FF", "#1B8CB2FF", "#A85C32FF",
  "#3F4A56FF", "#6A9A4BFF", "#B05775FF", "#395D9CFF", "#A07528FF", "#3D7A52FF",
  "#8F378BFF", "#2C6E49FF", "#BC8F4DFF", "#44627CFF", "#A03050FF", "#5B7A1CFF"
)
names(cluster_colors_24) <- paste0("C", 1:24)

# --- Sample group colors (CON / Fresh / Microniche) ---------------------------
sample_colors <- c(
  "CON_T"       = "#007A33FF",
  "Fresh_T"     = "#69B3E7FF",
  "Microniche_T"= "#BA0C2FFF"
)

# --- Else vs C6 comparison colors --------------------------------------------
compare_colors <- c(
  "Else" = "#69B3E7FF",
  "C6"   = "#BA0C2FFF"
)

# --- Diverging gradient for FeaturePlot / module scores ----------------------
module_score_colors <- c(
  low  = "#F0F921FF",
  mid  = "lightgrey",
  high = "#7301A8FF"
)


message("theme.R loaded.")
