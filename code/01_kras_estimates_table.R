# KRAS G12 cancer effect sizes by smoking group (numbers reported in the text)
source("code/00_setup.R")

cols <- c("variant_name", "selection_intensity", "ci_low_95", "ci_high_95",
          "included_with_variant")

kras_g12 <- function(dt, group) {
  out <- dt[grepl("^KRAS_G12", variant_name), ..cols][order(-selection_intensity)]
  out[, group := group]
  out[]
}

kras <- rbind(kras_g12(smo_eff, "Ever-smoker"), kras_g12(non_eff, "Never-smoker"))
print(kras)
fwrite(kras, file.path(out_dir, "kras_g12_effect_sizes_by_smoking.csv"))

# Top 25 variants after filtering (the variants shown in Figures 1 and 2)
top25 <- function(dt, group) {
  keep_annotated_nonsynonymous(dt)[order(-selection_intensity)][1:25, ..cols][, group := group][]
}
fwrite(rbind(top25(smo_eff, "Ever-smoker"), top25(non_eff, "Never-smoker")),
       file.path(out_dir, "top25_variants_by_smoking.csv"))

# Cohort sizes and software versions
cat("Ever-smoker samples:",  length(unique(smo$mutational_signatures$biological_weights$Unique_Patient_Identifier)), "\n")
cat("Never-smoker samples:", length(unique(non$mutational_signatures$biological_weights$Unique_Patient_Identifier)), "\n")
writeLines(capture.output(sessionInfo()), file.path(out_dir, "sessionInfo.txt"))
