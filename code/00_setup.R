# Shared setup for the KRAS / smoking-history commentary analyses.
# Sourced by the other scripts. Adjust the two paths below, or set the
# environment variables LUAD_RDATA_DIR and LUAD_OUT_DIR.

suppressPackageStartupMessages({
  library(cancereffectsizeR)
  library(data.table)
  library(ggplot2)
})

# Folder holding cesa_smoking.rds and cesa_nonsmoking.rds from the integrated
# LUAD repository (Townsend-Lab-Yale/Integrated_LUAD_Data_and_Code, code/R_data/)
rdata_dir <- Sys.getenv("LUAD_RDATA_DIR", "~/Integrated_LUAD_Data_and_Code/code/R_data/")

# Folder where tables and figures are written
out_dir <- Sys.getenv("LUAD_OUT_DIR", "output/")
dir.create(out_dir, showWarnings = FALSE, recursive = TRUE)

# Saved cancer effect size results for each smoking group
smo <- load_cesa(file.path(rdata_dir, "cesa_smoking.rds"))     # ever-smokers (n = 1,066)
non <- load_cesa(file.path(rdata_dir, "cesa_nonsmoking.rds"))  # never-smokers (n = 656)

# Keep variants observed in at least two tumors in each group
smo_eff <- smo$selection$recurrents[included_with_variant >= 2]
non_eff <- non$selection$recurrents[included_with_variant >= 2]

# Drop variants labeled by genomic coordinate (no gene annotation) and
# synonymous variants (reference and alternate amino acid identical, e.g. S41S).
# Used only for the top-25 figures.
keep_annotated_nonsynonymous <- function(dt) {
  dt[!grepl("^[0-9XYM]+:", variant_name) &
     !grepl("_([A-Z])[0-9]+\\1$", variant_name)]
}

# Figure theme following the journal figure rules: no box, ticks outside,
# one sans-serif font, no grid lines.
pi_theme <- theme_classic(base_size = 14, base_family = "sans") +
  theme(
    panel.border      = element_blank(),
    axis.line         = element_line(color = "black", linewidth = 0.5),
    axis.ticks        = element_line(color = "black"),
    axis.ticks.length = unit(0.25, "cm"),
    axis.title        = element_text(size = 14),
    axis.text         = element_text(size = 12),
    legend.text       = element_text(size = 12),
    legend.title      = element_text(size = 12),
    panel.grid        = element_blank()
  )

# Color-blind-safe palette
col_ever  <- "#D55E00"  # Vermilion
col_never <- "#56B4E9"  # Sky Blue
