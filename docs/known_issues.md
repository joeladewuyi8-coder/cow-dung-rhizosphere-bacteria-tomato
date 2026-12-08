# Known issues and open questions

Found while rebuilding the thesis tables from the data. Data are kept exactly as printed in the thesis; items below should be checked against lab notebooks and resolved before any publication.

1. **Isolate K at Week 8 (Table 3.7).** The table shows 1 colony of K at Week 8, but the text says K was recorded in one week only (Week 7). With K = 0 at Week 8, the mean of K (0.5), the Week 8 richness (7) and the Week 8 Shannon index (1.275) all match the thesis; with K = 1 they become 0.6, 8 and 1.303. This is probably a typo in the table. `scripts/02_diversity.R` flags the Week 8 mismatch.
2. **Unplanted soil: with or without cow dung?** Section 2.5 describes unplanted bags "amended with cow dung", whereas Section 3.3, Table 3.11 and Section 4.3.3 describe unplanted soil without cow dung. This decides whether the comparison tests roots alone or roots plus cow dung.
3. **Standard error of Isolate B in the text of Section 3.3.2** is given as 1.42; Table 3.8 and the data give 14.2.
4. **Cow dung culture.** The abstract mentions bacteria and fungi cultured from the cow dung itself, but the results chapter has no table or counts for them, so they are not in this repository.
5. **Figure numbering.** Figure references in the text (for example Figures 3.6, 3.7 and 3.9) do not match the figure list.
