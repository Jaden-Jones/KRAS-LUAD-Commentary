# Smoking history and selection of individual KRAS variants in lung adenocarcinoma

Code for the commentary responding to the *Signal Transduction and Targeted Therapy*
Research Highlight on KRAS G12C and G12D in lung adenocarcinoma (LUAD). The analysis
reads cancer effect sizes already estimated with cancereffectsizeR for 1,066
ever-smokers and 656 never-smokers from the integrated LUAD dataset, and
produces the numbers and Figures 1 to 3 in the manuscript. No effect sizes are
re-estimated here.

## Input data

The scripts need the saved results from the integrated LUAD repository
(<https://github.com/Townsend-Lab-Yale/Integrated_LUAD_Data_and_Code>):

- `code/R_data/cesa_smoking.rds` (ever-smokers)
- `code/R_data/cesa_nonsmoking.rds` (never-smokers)

These files are not copied into this repository. Clone the integrated repository
and point the scripts to it with environment variables, or edit the defaults in
`code/00_setup.R`:

```
export LUAD_RDATA_DIR=/path/to/Integrated_LUAD_Data_and_Code/code/R_data/
export LUAD_OUT_DIR=output/
```

## Requirements

- R (see `output/sessionInfo.txt` after running `01_kras_estimates_table.R`)
- cancereffectsizeR v2.10.1 and ces.refset.hg19, as in the integrated repository
- R packages: data.table, ggplot2, scales

```r
install.packages(c("data.table", "ggplot2", "scales"))
remotes::install_github("Townsend-Lab-Yale/cancereffectsizeR@v2.10.1", dependencies = TRUE)
remotes::install_github("Townsend-Lab-Yale/ces.refset.hg19@*release", dependencies = TRUE)
```

## Running

Run each script from the repository root:

```
Rscript code/01_kras_estimates_table.R   # KRAS G12 table, top-25 tables, sessionInfo
Rscript code/02_figures.R                # Figures 1 to 3
```

Outputs are written to `output/`.

## Analysis choices

- Variants are kept when observed in at least two tumors in the group.
- Figures 1 and 2 show the 25 highest effect sizes after removing synonymous
  variants and variants without gene annotation (labeled by genomic coordinate).
- Two effect sizes are treated as distinguishable only when their 95% confidence
  intervals do not overlap. No *P* values are computed.
- Smoking groups follow the integrated LUAD analysis: exome and genome samples
  with more than 50 single-nucleotide variants are classified by SBS4 weight
  (MutationalPatterns signature fitting in cancereffectsizeR), and targeted panel
  samples by clinical annotation. Unclassified samples are not in either group.
- Reference genome: hg19.

## License

Add a license before publishing. The integrated LUAD repository uses GPL-3.0.
