# Springer LaTeX build for Manuscript 1

Baseline: `a345049`. This is a layout-only build; `manuscript_1_full.Rmd` remains the authoritative manuscript. No R execution or simulation is required.

## Build

From the repository root in Windows PowerShell 5.1:

```powershell
& .\report\build_manuscript_1_springer.ps1
```

The script uses the Pandoc bundled with RStudio if it is not on PATH, plus pdfLaTeX. If pdfLaTeX is missing, install a TeX distribution (e.g. TinyTeX in RStudio with `tinytex::install_tinytex()` after installing the tinytex R package), restart the shell, and rerun. If the publisher ZIP cannot be downloaded automatically, download it from [Springer Nature LaTeX Author Support](https://www.springernature.com/gp/authors/campaigns/latex-author-support) and pass `-TemplateZip` with the full path to the downloaded ZIP. `-Pandoc` and `-PdfLatex` can specify executable paths if autodetection fails. The script expects a template containing `sn-jnl.cls` and `sn-mathphys-ay.bst`.

Successful outputs are under `report/manuscript_1_springer/`. The source file is `manuscript.tex`, and the compiled review draft is `manuscript.pdf`. The folder also contains the class, bibliography style, five vector PDFs, and `build_info.txt` with source/template SHA256 hashes. Temporary LaTeX files are not copied. A failed build retains its temporary workspace and log. A font report is printed if `pdffonts.exe` is installed.

## Design and limits

- Official Springer `sn-jnl` template, `pdflatex,sn-mathphys-ay` options. The approved author details are moved to native front matter; ORCID is a link immediately following the title block. Five keywords and the abstract are extracted from the Rmd.
- Numbered section and subsection headings; formal theorem/proposition environments, plus explicit Corollary 3A and Remark. Equation labels are typeset using `\tag` and the three rows of Equation (2) have separate tags. The original 67 mathematical blocks and 17 equation identifiers are checked during conversion. All mathematical content and prose remain in the Rmd; the filter does not rewrite it.
- Five PDF figures with captions, two editable tables using existing cell values, eight bibliography entries with author-year citation keys. The bibliography is inlined rather than depending on external BibTeX formatting. The ORCID and repository URLs remain visible. Table headers are wrapped for legibility.
- The official class ZIP could not be downloaded in the preparation environment. The conversion was tested with Pandoc and pdfLaTeX against an article-class substitute using raster previews extracted from the accepted Word manuscript, not the actual official Springer class or R-generated PDF artwork. The author-side build is necessary for genuine Springer layout and font checks.
- Before acceptance: inspect title page, equations, theorem numbering, tables, figures, appendices, citation style, all URLs, and any overfull box warnings. Confirm actual PDF/EPS fonts are embedded. The archival DOI placeholder remains intentionally present; replace it in the Rmd after the reproducibility archive is assigned, then regenerate. Do not submit the review draft as final.
- `.gitattributes` marks the generated EPS files binary to prevent Git line-ending normalization and whitespace diagnostics. Do not rewrite already committed figure bytes. If there is an existing local `.gitattributes`, merge the specific EPS rule into it instead of replacing unrelated rules.

## Final submission revision (2026-12-13)

The author successfully compiled the official Springer class, reviewed the 25-page PDF, and committed the build at `aaa9e66`. The PDF had 36 embedded font entries and no unembedded fonts. The computational reproducibility release was verified and tagged at `1c566a2` (`manuscript-1-v1.0`), with all six plotting datasets reproduced, 285 package tests passed, and zero R CMD check errors, warnings, and notes. The version DOI is `10.5281/zenodo.25159251`. The archive metadata and uploaded file checksum were confirmed by the author. Confirm public DOI resolution before submission. The final revision inserts the archival reference, keeps the two short mathematical statements with their displays, and places Code availability inline with its paragraph. Rebuild both formats and inspect the new PDF; no simulations or package changes are required.
