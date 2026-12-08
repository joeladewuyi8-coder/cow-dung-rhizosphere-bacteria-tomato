# 03_figures.R
# Figures for the microbial results (thesis Figures 3.1-3.2 plus two extra plots).
# Run from the repository root:  Rscript scripts/03_figures.R
# Needs: ggplot2

library(ggplot2)
stopifnot(file.exists("data/cleaned/rhizosphere_colony_counts_weekly.csv"))
dir.create("results/figures", showWarnings = FALSE, recursive = TRUE)

counts <- read.csv("data/cleaned/rhizosphere_colony_counts_weekly.csv")
counts$morphotype <- factor(counts$morphotype, levels = LETTERS[1:11])
shannon <- function(x) { x <- x[x > 0]; p <- x / sum(x); -sum(p * log(p)) }
base <- theme_classic(base_size = 12)

# Figure 1: weekly counts of the two most abundant morphotypes (D and A) -------
f1 <- ggplot(subset(counts, morphotype %in% c("D", "A")),
             aes(week, colony_count, colour = morphotype, shape = morphotype)) +
  geom_line(linewidth = 0.9) + geom_point(size = 2.5) +
  scale_x_continuous(breaks = 1:10) +
  labs(x = "Weeks after cow dung application", y = "Colony count (dilution-specific)",
       colour = "Morphotype", shape = "Morphotype",
       title = "Weekly colony counts of morphotypes D and A") + base
ggsave("results/figures/fig1_weekly_counts_D_and_A.png", f1, width = 7, height = 4, dpi = 300)

# Figure 2: weekly Shannon diversity and richness ------------------------------
div <- do.call(rbind, lapply(split(counts, counts$week), function(d)
  data.frame(week = d$week[1], H = shannon(d$colony_count), S = sum(d$colony_count > 0))))
f2 <- ggplot(div, aes(week, H)) + geom_line(linewidth = 0.9) + geom_point(size = 2.5) +
  geom_text(aes(label = S), vjust = -1, size = 3) +
  scale_x_continuous(breaks = 1:10) + expand_limits(y = c(0, 1.6)) +
  labs(x = "Weeks after cow dung application", y = "Shannon diversity (H')",
       title = "Weekly Shannon diversity of culturable rhizosphere bacteria",
       subtitle = "Numbers above points = morphotype richness (S)") + base
ggsave("results/figures/fig2_weekly_shannon.png", f2, width = 7, height = 4, dpi = 300)

# Figure 3: composition of each weekly sample (share of colonies) ---------------
tot <- ave(counts$colony_count, counts$week, FUN = sum)
counts$share <- 100 * counts$colony_count / tot
f3 <- ggplot(counts, aes(factor(week), share, fill = morphotype)) +
  geom_col(width = 0.8, colour = "white", linewidth = 0.2) +
  labs(x = "Weeks after cow dung application", y = "Share of colonies (%)", fill = "Morphotype",
       title = "Composition of culturable rhizosphere bacteria by week",
       caption = "Shares are of counts taken at morphotype-specific dilutions; see README.") + base
ggsave("results/figures/fig3_weekly_composition.png", f3, width = 7.5, height = 4.5, dpi = 300)

# Figure 4: mean count per morphotype (mean +/- SE, log10 axis) ------------------
se <- function(x) sd(x) / sqrt(length(x))
m <- do.call(rbind, lapply(split(counts, counts$morphotype), function(d)
  data.frame(morphotype = d$morphotype[1], mean = mean(d$colony_count), se = se(d$colony_count))))
f4 <- ggplot(m, aes(morphotype, mean)) + geom_col(fill = "grey60", width = 0.7) +
  geom_errorbar(aes(ymin = pmax(mean - se, 0.05), ymax = mean + se), width = 0.2) +
  scale_y_log10() +
  labs(x = "Morphotype", y = "Mean colony count over 10 weeks (log10 scale)",
       title = "Mean weekly colony count per morphotype (mean \u00B1 SE, n = 10 weeks)") + base
ggsave("results/figures/fig4_mean_counts_by_morphotype.png", f4, width = 7, height = 4, dpi = 300)
message("Figures written to results/figures/")
