# Manuscript 1 — Assembly review notes

## Status

**Integrated working manuscript assembled from previously accepted or audited source documents.** No new mathematical hypothesis, model, proof, or simulation was introduced. The central story is still “Same ICC, Different Geometry,” limited to the realized balanced one-way ANOVA sample ICC and centered threshold-following proposals.

## Source priority

1. **Introduction:** accepted revision v2 (`manuscript_1_introduction.Rmd`). Its eight reference entries were consolidated into one References section.
2. **Methods:** accepted formatting revision v2 Word (`manuscript_1_methods.docx`). Its original v2 R Markdown source was not in the files available to the assembler; the mathematics and wording were recovered using the Word document's embedded equations. The standalone integrated Rmd preserves those formulae. This does not replace the existing separate Methods source in the repository.
3. **Results Part I:** updated Rmd from the December 10 internal proof-audit patch (`manuscript_1_results_part1.Rmd`). Theorem 1–2 statements and Appendix A were preserved.
4. **Results Part II:** updated Rmd from the same proof-audit patch (`manuscript_1_results_part2.Rmd`). Theorems 3–5, Proposition 2, and Appendix B were preserved.
5. **Figures:** six PNG plots embedded in the reviewed **v2** display report (`manuscript_1_figures(1).docx`), mapped as Figure 1A/1B and Figures 2–5. The two numerical tables were transcribed from that reviewed display report, with editable values preserved as CSV. Images are duplicated as static assets to keep the assembled Rmd renderable without re-running 5,000-step simulation workflows.

## Assembly-only edits

- Removed repeated Part II top-level Results heading; retained its transitional paragraph.
- Changed Part I section headings from redundant “Theorem 1/2” headers to topical headings while preserving the formally labeled theorem statements and proofs.
- Inserted the approved figures and the two compact simulation tables in theorem order. The tables are rendered as high-resolution images in this integrated review copy because the original Word-template table layout rendered incorrectly; all cell values are preserved in CSV files under `manuscript_1_assets/` and can be converted to native Word tables during journal typesetting.
- Consolidated references and placed Appendices A and B after the body.
- Added a short **working Discussion** that restates already established findings and scope limitations without expanding the theory. This discussion has not yet been separately reviewed.
- Retained provisional Equation (1)–(15), Theorem 1–5, Appendix A–B, and Figure 1–5 numbering; no equation was renumbered during assembly.

## Checks before submission

- Read and review the integrated Discussion and all figure captions.
- Verify that the assembled Methods matches the local accepted v2 source (the available accepted Word v2 was the basis for extraction).
- Confirm that “Proposition 2” is the intended proposition label; the Methods identifies Proposition 1's geometry informally through Equations (2a)–(2c), but does not formally number it.
- Perform full Word-level layout and mathematical delimiter review; equation numbering remains provisional.
- Review journal-specific abstract, authorship, title page, data/code availability, declarations, and references before submission. The integrated working manuscript intentionally does not invent these elements.
- Have an independent mathematical reader check the stochastic martingale and variance argument as planned in the proof audit.
- Do not add H13 or broaden beyond ICC as part of assembly.

## Reproducibility

To render the integrated source in RStudio from the repository root:

```r
rmarkdown::render("report/manuscript_1_full.Rmd")
```

The `report/manuscript_1_assets/` PNG files and `report/manuscript_1_word_reference.docx` must remain alongside the full Rmd. Existing figure-producing code is in `data-raw/manuscript_1_figures.R`.
