# Data dictionary

All files are in `data/cleaned/`. Missing values are `NA`.

## rhizosphere_colony_counts_weekly.csv  (thesis Table 3.7)
Long format, 10 weeks x 11 morphotypes = 110 rows.

| Column | Meaning |
|---|---|
| week | Week of sampling, counted from cow dung application (1-10). |
| morphotype | Colony morphotype, A to K (grouped by consistent colony morphology; not identified to species). |
| colony_count | Colony count at the dilution used for that morphotype (average of pour-plate and spread-plate readings). Not converted to CFU per gram. A morphotype may be counted at a different dilution from another, so compare each morphotype over time, not absolute sizes between morphotypes. 0 = not recorded that week. |

## rhizosphere_diversity_reported.csv  (Table 3.9)
Values as reported in the thesis, kept for checking against recomputed values.

| Column | Meaning |
|---|---|
| week | Week after cow dung application |
| shannon_H_reported | Shannon index H' (natural log) as reported |
| richness_S_reported | Number of morphotypes recorded that week, as reported |

## rhizosphere_mean_counts_reported.csv  (Table 3.8)
Mean +/- SE of the ten weekly counts per morphotype, as reported, with the Duncan letters.

| Column | Meaning |
|---|---|
| morphotype | A-K |
| mean_reported, se_reported | Mean and standard error of the 10 weekly counts |
| duncan_group_reported | Duncan's multiple range test group letter (p < 0.05) |

## unplanted_soil_morphotype_means.csv  (Table 3.11)
Summary only; the five sub-sample counts are not in the thesis.

| Column | Meaning |
|---|---|
| morphotype | A-H (I, J and K were not recorded) |
| mean_count, se | Mean and SE over 5 sub-samples (three pour-plate, two spread-plate), one sampling time |
| n_subsamples | 5 |
| duncan_group_reported | Group letter as reported |

## morphotype_colony_characteristics.csv  (Table 3.10)
Margin, elevation, form, size, texture, colour and opacity for each morphotype (method of Cappuccino and Welsh, 2020). Colour `NA` for morphotype B (not recorded).
