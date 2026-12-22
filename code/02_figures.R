# Figures 1-3 of the commentary
source("code/00_setup.R")

# ---- Figures 1 and 2: top 25 variants in ever-smokers and never-smokers -----
top_plot <- function(effects, color, annotation) {
  g <- plot_effects(effects = keep_annotated_nonsynonymous(effects),
                    topn = 25, color_by = color)
  # remove the dotted segment layers drawn by plot_effects
  g$layers <- g$layers[!sapply(g$layers, function(l) inherits(l$geom, "GeomSegment"))]
  g + labs(x = "Cancer effect size (logarithmic scale)", y = "Variant") +
    annotate("text", x = Inf, y = -Inf, label = annotation, parse = TRUE,
             hjust = 1.1, vjust = -0.8, size = 4.5, family = "sans") +
    pi_theme
}

fig1 <- top_plot(smo_eff, col_ever,  "'Ever-smokers'~(italic(n)~'='~'1,066')")
fig2 <- top_plot(non_eff, col_never, "'Never-smokers'~(italic(n)~'='~656)")

ggsave(file.path(out_dir, "Figure1_top_variants_ever_smokers.png"),
       fig1, width = 9, height = 7, dpi = 300)
ggsave(file.path(out_dir, "Figure2_top_variants_never_smokers.png"),
       fig2, width = 9, height = 7, dpi = 300)

# ---- Figure 3: KRAS G12 variants by smoking history -------------------------
alleles <- c("G12A", "G12C", "G12D", "G12V")
kras <- rbind(
  smo_eff[variant_name %in% paste0("KRAS_", alleles)][, group := "Ever-smoker"],
  non_eff[variant_name %in% paste0("KRAS_", alleles)][, group := "Never-smoker"]
)
kras[, allele := sub("^KRAS_", "", variant_name)]
kras[, group := factor(group, levels = c("Ever-smoker", "Never-smoker"))]

dodge <- position_dodge(width = 0.5)
fig3 <- ggplot(kras, aes(x = allele, y = selection_intensity, color = group)) +
  geom_errorbar(aes(ymin = ci_low_95, ymax = ci_high_95),
                width = 0.15, linewidth = 0.8, position = dodge) +
  geom_point(size = 4, position = dodge) +
  scale_color_manual(values = c("Ever-smoker" = col_ever, "Never-smoker" = col_never)) +
  scale_y_continuous(labels = scales::comma, limits = c(0, NA),
                     expand = expansion(mult = c(0, 0.05))) +
  labs(x = "KRAS allele", y = "Cancer effect size", color = "Smoking status") +
  pi_theme

ggsave(file.path(out_dir, "Figure3_kras_by_smoking.png"),
       fig3, width = 7, height = 5, dpi = 300)
