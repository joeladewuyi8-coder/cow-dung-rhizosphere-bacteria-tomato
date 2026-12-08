# Culturable rhizosphere bacteria of tomato in cow dung-amended soil

Data and R analysis for the **microbial study** in my B.Sc. dissertation (Department of Botany, Obafemi Awolowo University, Ile-Ife, Nigeria, 2026):

> *Effects of cow dung amendment on soil microbial population, physicochemical properties, and growth of tomato (Solanum lycopersicum L.) in Ile-Ife, Nigeria.*

**Status:** completed undergraduate dissertation; the manuscript is unpublished. This repository contains only the microbial data and scripts. Tomato growth and soil chemistry, which were also part of the dissertation, are not included, and neither is the full thesis text.

## What was done

A screen-house experiment in the Department of Botany, OAU: tomato (cultivar NIHORT 0355) grown in planting bags, one plant per bag, with 150 g of dry, crushed cow dung applied to each cow dung bag two weeks after transplanting.

**Microbial sampling.** Rhizosphere soil was taken weekly for ten weeks from cow dung-amended bags (one bag per week). Soil was serially diluted and plated on nutrient agar by pour-plate and spread-plate methods (counts averaged), incubated at 37 °C for 24 h, and colonies were grouped into **11 morphotypes (A-K)** by colony morphology. Unplanted soil was sampled once (five sub-samples) for comparison.

## Main microbial results (from the thesis)

- Isolate D had the highest counts from Week 1 to Week 8 (mean 181.1 colonies over 10 weeks). Isolate B dominated at Week 9 and Isolate A at Week 10.
- Shannon diversity of the culturable bacteria ranged from H' = 0.506 (Week 10) to 1.348 (Week 5); richness ranged from 5 to 10 morphotypes per week.
- Isolates I, J and K were recorded only in the planted soil, and were rare. Isolate K showed a clear zone of inhibition on a plate, which is an observation and not a demonstration of antibiotic activity (no inhibition assay was done).

## What this study can and cannot show

- **No control rhizosphere was sampled**, so the data describe how the culturable community in cow dung-amended soil changed over ten weeks. They cannot show that cow dung caused these patterns.
- Counts are **colony counts at morphotype-specific dilutions, not CFU per gram**, so morphotypes can be compared over time but absolute population sizes cannot.
- Only culturable bacteria that grow quickly at 37 °C on nutrient agar were counted. Morphotypes are not species; no isolate was identified.
- One bag was sampled per week, so there is no replication within a week.
- The unplanted soil was sampled once and differs from the rhizosphere samples in more than one way, so it is not a clean comparison (see `docs/known_issues.md`).

## Repository layout

```
data/cleaned/        cleaned CSV files (see docs/data_dictionary.md)
scripts/             R scripts, run in numerical order (or run_all.R)
results/tables/      tables produced by the scripts, including checks against the thesis
results/figures/     figures produced by the scripts
docs/                data dictionary and known issues
```

## How to run

Requires R (4.x) with `ggplot2`; `agricolae` is optional (Duncan's test).

```r
install.packages(c("ggplot2", "agricolae"))
```

From the repository root:

```
Rscript scripts/run_all.R
```

## Reproducibility checks

The scripts recompute thesis values from the cleaned data and write comparison tables to `results/tables/`:

- Mean colony counts (Table 3.8) and weekly Shannon index and richness (Table 3.9) are recomputed and compared with the reported values. All match except one entry, described in `docs/known_issues.md`.
- The Shannon index of the unplanted soil (1.434) is recomputed from the mean counts in Table 3.11.

## Data provenance

- Weekly colony counts, diversity values, unplanted-soil means and colony characteristics were **transcribed from the thesis tables**. Plate-level counts (individual pour and spread plates) and dilution factors are not included.

## Acknowledgements

Dr (Mrs) E. R. Ogbimi (project supervisor); Dr Bamigbade, Department of Microbiology (microbial analysis); Quazeem Oluwadamilare (project partner).

## Licence

Code: MIT (see `LICENSE`). Data and figures: CC BY 4.0.

## Contact

Adewuyi Joel-Leonard Adeyemi, B.Sc. Botany (OAU). ORCID: https://orcid.org/0009-0005-8091-9029
