# 01_microbial_counts.R
# Summarise weekly colony counts of culturable rhizosphere bacterial morphotypes
# (cow dung-amended, tomato-planted soil; 10 weekly samplings) and test whether
# morphotypes differ in mean abundance. Mirrors thesis Sections 3.3.1-3.3.2.
# Run from the repository root:  Rscript scripts/01_microbial_counts.R

stopifnot(file.exists("data/cleaned/rhizosphere_colony_counts_weekly.csv"))
dir.create("results/tables", showWarnings = FALSE, recursive = TRUE)

counts <- read.csv("data/cleaned/rhizosphere_colony_counts_weekly.csv")
counts$morphotype <- factor(counts$morphotype, levels = LETTERS[1:11])

# ---- per-morphotype summary (raw colony counts, n = 10 weeks) -------------
se <- function(x) sd(x) / sqrt(length(x))
summ <- do.call(rbind, lapply(split(counts, counts$morphotype), function(d) {
  data.frame(morphotype    = d$morphotype[1],
             mean_count    = mean(d$colony_count),
             se            = se(d$colony_count),
             weeks_present = sum(d$colony_count > 0),
             max_count     = max(d$colony_count))
}))

# ---- one-way ANOVA on log10(count + 1) -------------------------------------
counts$log_count <- log10(counts$colony_count + 1)
fit <- aov(log_count ~ morphotype, data = counts)
print(summary(fit))

# ---- Duncan's multiple range test (as in the thesis) -----------------------
# Needs the 'agricolae' package: install.packages("agricolae")
if (requireNamespace("agricolae", quietly = TRUE)) {
  dun <- agricolae::duncan.test(fit, "morphotype", group = TRUE)
  grp <- dun$groups
  summ$duncan_group <- grp[as.character(summ$morphotype), "groups"]
} else {
  message("Package 'agricolae' not installed: skipping Duncan's test. ",
          "Install it with install.packages('agricolae') to reproduce the letters.")
  summ$duncan_group <- NA_character_
}

# ---- compare with values reported in the thesis (Table 3.8) ----------------
rep38 <- read.csv("data/cleaned/rhizosphere_mean_counts_reported.csv")
chk <- merge(summ, rep38, by = "morphotype")
chk$mean_diff <- round(chk$mean_count - chk$mean_reported, 2)
chk$se_diff   <- round(chk$se - chk$se_reported, 2)
write.csv(summ, "results/tables/rhizosphere_mean_counts_recomputed.csv", row.names = FALSE)
write.csv(chk[, c("morphotype", "mean_count", "mean_reported", "mean_diff",
                  "se", "se_reported", "se_diff", "duncan_group", "duncan_group_reported")],
          "results/tables/check_table_3_8.csv", row.names = FALSE)
print(chk[, c("morphotype", "mean_count", "mean_reported", "mean_diff",
              "se", "se_reported", "se_diff")], row.names = FALSE)

# ---- which morphotype dominates each week, and how much of the colonies --------
wk <- do.call(rbind, lapply(split(counts, counts$week), function(d) {
  top <- d[which.max(d$colony_count), ]
  data.frame(week = d$week[1],
             total_colonies = sum(d$colony_count),
             dominant = as.character(top$morphotype),
             dominant_share_pct = round(100 * top$colony_count / sum(d$colony_count), 1))
}))
write.csv(wk, "results/tables/weekly_dominance.csv", row.names = FALSE)
print(wk, row.names = FALSE)
