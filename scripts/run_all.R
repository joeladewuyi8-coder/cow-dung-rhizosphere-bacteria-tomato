# run_all.R - run the whole analysis in order. Run from the repository root:
#   Rscript scripts/run_all.R
for (s in c("scripts/01_microbial_counts.R", "scripts/02_diversity.R", "scripts/03_figures.R")) {
  message("\n>>> ", s); source(s, echo = FALSE)
}
writeLines(capture.output(sessionInfo()), "results/sessionInfo.txt")
