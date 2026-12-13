# Manuscript 1 reproducibility materials

**Directional Geometry and Stochastic Dynamics of an Intraclass Correlation Frontier**

Mackson Ncube, mightymetrika, LLC, Berkeley, California, USA.
ORCID: https://orcid.org/0009-0001-2826-7490

These materials support the initial manuscript prepared for submission to Metrika.
They are a research snapshot, not a stable CRAN release. The R package remains at
version 0.0.0.9000. The repository is https://github.com/mightymetrika/gothamloops.stats.
The software is distributed under the MIT license (see LICENSE and LICENSE.md).

The materials contain constructed data and simulated alignment summaries only;
no gameplay or participant records are required. The six archived CSVs contain
plotting inputs and summary statistics, not individual simulated trajectories.
The original scripts generate the results using fixed seeds. The original R
package check used R 4.6.0 on Windows 11 x64. The validation command prints the
actual session information for the environment in which it is run.

## Contents and execution

Extract the archive and set the R working directory to the directory containing
DESCRIPTION. Install devtools and testthat if needed. R with Cairo graphics
support is required for the artwork. No database, web service or API key is needed.

```r
if (!requireNamespace("devtools", quietly = TRUE)) install.packages("devtools")
if (!requireNamespace("testthat", quietly = TRUE)) install.packages("testthat")
source("data-raw/verify_manuscript_1_reproducibility.R")
verify_manuscript_1_reproducibility()
```

The verification uses the original simulation settings and seeds and compares all
six original plotting CSVs against the archived numerical values. It generates
fresh analysis outputs in a temporary directory, without overwriting the archived
CSVs or figures. It also runs the package test suite. It reports checksum
mismatches separately, since Git line ending conversion may alter CSV bytes even
when numeric contents are identical. Investigate mismatches before publication.

To rebuild the publication artwork from the archived plotting data, without
repeating simulations, run:

```r
source("data-raw/manuscript_1_publication_figures.R")
build_manuscript_1_publication_figures()
```

The five figures are written to report/manuscript_1_assets as PDF, EPS and PNG.
Device-specific font metrics and file metadata may differ across systems.
The two manuscript table CSVs are in the same directory. The archived inputs
are in its plot_data subdirectory, alongside a checksum manifest.

The software archive is distinct from the journal manuscript. Historical drafts,
local history, compilation logs and third-party Springer template files are not
required to reproduce the numerical illustrations. The full repository source
and the associated release tag identify the manuscript and typesetting workflow.
