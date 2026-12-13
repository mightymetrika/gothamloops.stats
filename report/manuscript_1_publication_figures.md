# Manuscript 1 publication artwork

Baseline: 3648adb (confirmed pushed by the author's PowerShell transcript).

The original analysis scripts, numerical table CSVs and package code remain unchanged. The publication artwork script is a separate, analysis-only workflow. It uses the original full plotting CSVs if present, prefers its own archived copy on subsequent runs, and otherwise invokes the original builder with the canonical dataset (three groups, observations 1:9, target ICC 0.80), original default counts and original seeds. No values are reconstructed from images or rounded table entries. Checks include the rounded published IID and Markov table entries and selected deterministic quantities. These checks do not independently establish exact equality of every unreported value to historical runs; preserve the actual original plotting data whenever possible.

From the package root in RStudio:

```r
source("data-raw/manuscript_1_publication_figures.R")
build_manuscript_1_publication_figures()
rmarkdown::render("report/manuscript_1_full.Rmd", output_format = "word_document")
```

This generates Fig1 through Fig5 in PDF and EPS (vector), and PNG (300 dpi Word previews). Figure 1 combines panels a and b vertically, the others use single panels. All have a nominal width of 119 mm; final sizing is subject to the selected Springer class. The figures use monochrome base R graphics and Cairo devices, consistent lettering, contrasting symbols/line types, and no internal titles. The figure captions stay in the manuscript. EPS is the journal's preferred vector format; PDF is convenient for LaTeX. Verify actual vector content, font embedding, legibility, and final sizing before submission. See https://link.springer.com/journal/184/submission-guidelines (artwork and illustrations).

The manuscript uses the PNGs for Word and selects the corresponding PDF files for LaTeX via knitr's auto_pdf option. The six existing historical PNGs are retained for historical reports. The full CSVs and an MD5 manifest are saved in report/manuscript_1_assets/plot_data for the eventual archive. Do not commit if checks fail. If the stored plotting data are incomplete, the fallback recomputes the original results in a temporary directory; it does not overwrite historical intermediates or numerical manuscript tables. A check failure must be investigated, not bypassed.

Static verification only in the preparation environment: all 67 displayed mathematical blocks, table rows, theorem and proof content, and existing captions retained; no R runtime available here. The local R execution, data validation, graphics generation, font and visual inspection, and Word rendering remain pending. This patch does not contain generated figures or replace any existing numerical results. The new R script requires Cairo support and, only on the regeneration path, devtools and the original analysis scripts. The source was assembled using the original repository snapshot plus the accepted formatting repair patch, not a fresh 3648adb export.
