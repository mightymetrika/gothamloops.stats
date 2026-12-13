# Formatting for Metrika

Baseline: c3a0e0d, confirmed by the author's PowerShell transcript. Source reconstructed from the last accepted patch, rather than retrieved afresh from Git.

Guidelines: https://link.springer.com/journal/184/submission-guidelines (reviewed December 12, 2026).

## This patch

- Author name; remove working draft subtitle; five keywords; define ANOVA in the abstract.
- Decimal headings in the main text, retaining appendix identifiers. The abstract, declarations and references are unnumbered.
- Author-year citations and alphabetized reference formatting, with full journal names and the same eight DOIs. The separate BibTeX database remains unchanged.
- Editable Markdown tables constructed directly from the existing manuscript CSV assets, preserving their displayed values. Both tables are cited in the text.
- Figure caption syntax, lowercase panel designations and no duplicate automatic image captions in the intended R Markdown outputs.
- Word remains the default output; optional PDF output uses XeLaTeX and retains the LaTeX source. A small LaTeX-only needspace directive helps keep each table and its caption together. PDF generation requires a working LaTeX installation.
- Statements and Declarations with pending author confirmations. Existing research origins and AI disclosure are unchanged.

## Checks

All 67 display equations are unchanged; principal theorem, corollary and proposition opening lines preserved; eight DOI identities and six plot image paths preserved. No package, simulation, proof result or figure file changes. Preliminary compilation from the Rmd via Pandoc and XeLaTeX succeeded with the generic article template, not Springer's class. No final R Markdown render or publisher-format verification is claimed.

## Outstanding before submission

1. Confirm affiliation, city/state/country, corresponding email, ORCID if available, funding, competing interests and AI tool details. Complete submission-interface author contribution declaration. Add any other applicable declarations after author verification.
2. Regenerate the existing figures without internal titles, with lowercase panel lettering and suitable vector files, using the existing analysis workflow. Check unchanged underlying values. The current raster figures are retained for the first formatting pass. Resolve caption placement, table layout and page breaks in the final submission render. Prepare the preferred Springer LaTeX layout and all supporting source files.
3. Archive the reproducible version of the code, update the placeholder in Code availability with the version-specific DOI and identifier, and verify the computational results. CRAN release remains deferred until manuscript acceptance.
4. Final author review, references and mathematical notation/layout checks, and journal submission. Do not submit the current draft containing placeholders.

## Author confirmation (December 12, 2026)

The author supplied and confirmed the name, affiliation, corresponding email, ORCID, absence of external funding and absence of competing interests. The Rmd now includes these details. The author remains identified by name in YAML, with affiliation, email and ORCID in a portable block before the abstract pending publisher-template conversion. No changes to the agreed AI disclosure; final confirmation of the complete AI tool inventory and author accountability remains outstanding. The archival DOI and release identifier remain pending. This incremental patch was based on the applied formatting patch, not a fresh Git export. The Word and PDF outputs have not been regenerated for this author-details update.

### Word rendering repair

Replace the two trailing-space Markdown line breaks with explicit backslash line breaks. Restore the missing Pandoc Table and Compact styles in the existing Word reference document, retaining the other style settings. Local Pandoc/LibreOffice testing restores horizontal table layout; final pagination and Microsoft Word rendering remain to be checked. No mathematical or numerical content changed.
