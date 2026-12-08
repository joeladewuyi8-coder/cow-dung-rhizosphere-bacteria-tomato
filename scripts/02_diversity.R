# 02_diversity.R
# Shannon diversity (H', natural log) and richness for each weekly rhizosphere
# sample, and for the unplanted soil (from its mean counts). Mirrors thesis
# Sections 3.3.3 and 3.3.5. Compares recomputed values with those reported in
# Tables 3.9 and 3.11 so that any discrepancy is visible.
# Run from the repository root:  Rscript scripts/02_diversity.R

stopifnot(file.exists("data/cleaned/rhizosphere_colony_counts_weekly.csv"))
dir.create("results/tables", showWarnings = FALSE, recursive = TRUE)

shannon  <- function(x) { x <- x[x > 0]; p <- x / sum(x); -sum(p * log(p)) }
richness <- function(x) sum(x > 0)
pielou   <- function(x) { s <- richness(x); if (s > 1) shannon(x) / log(s) else NA_real_ }

counts <- read.csv("data/cleaned/rhizosphere_colony_counts_weekly.csv")
div <- do.call(rbind, lapply(split(counts, counts$week), function(d) {
  data.frame(week = d$week[1],
             H = shannon(d$colony_count),
             S = richness(d$colony_count),
             evenness_J = pielou(d$colony_count))   # extra: not reported in the thesis
}))

rep39 <- read.csv("data/cleaned/rhizosphere_diversity_reported.csv")
chk <- merge(div, rep39, by = "week")
chk$H_diff <- round(chk$H - chk$shannon_H_reported, 3)
chk$S_diff <- chk$S - chk$richness_S_reported
chk$flag   <- ifelse(abs(chk$H_diff) > 0.0015 | chk$S_diff != 0, "CHECK", "ok")
chk$H <- round(chk$H, 3); chk$evenness_J <- round(chk$evenness_J, 3)
write.csv(chk, "results/tables/check_table_3_9.csv", row.names = FALSE)
print(chk, row.names = FALSE)

# ---- unplanted soil: H' from the mean counts in Table 3.11 -----------------
unp <- read.csv("data/cleaned/unplanted_soil_morphotype_means.csv")
cat("\nUnplanted soil (from mean counts): H' =", round(shannon(unp$mean_count), 3),
    " S =", richness(unp$mean_count), " (thesis reports 1.434, 8 morphotypes)\n")
cat("Range of weekly rhizosphere H':", round(min(div$H), 3), "to", round(max(div$H), 3), "\n")
cat("Note: H' for the unplanted soil comes from mean counts of 5 sub-samples at one time point,\n",
    "while the rhizosphere values are single weekly samples, so they are not directly comparable.\n")
