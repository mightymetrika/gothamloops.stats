# Verify the research snapshot without overwriting archived numerical inputs.
# Run from the root of an extracted reproducibility archive.
verify_manuscript_1_reproducibility <- function() {
  stopifnot(file.exists("DESCRIPTION"), capabilities("cairo"))
  if (!requireNamespace("devtools", quietly = TRUE) ||
      !requireNamespace("testthat", quietly = TRUE)) {
    stop("Install devtools and testthat before verification.", call. = FALSE)
  }
  archive <- "report/manuscript_1_assets/plot_data"
  filenames <- c(
    "figure_1a_frontier_data.csv",
    "figure_1b_profile_data.csv",
    "figure_2_sequence_data.csv",
    "figure_3_drift_data.csv",
    "display_4_same_mean_table.csv",
    "display_5_neutral_markov_table.csv"
  )
  paths <- file.path(archive, filenames)
  stopifnot(all(file.exists(paths)))
  manifest <- utils::read.csv(file.path(archive, "manifest.csv"),
                              stringsAsFactors = FALSE)
  stopifnot(!anyDuplicated(manifest$file), setequal(manifest$file, filenames))
  expected <- manifest$md5[match(filenames, manifest$file)]
  actual <- unname(tools::md5sum(paths))
  bad <- filenames[is.na(actual) | actual != expected]
  if (length(bad)) {
    warning("Archived byte checksums differ: ", paste(bad, collapse = ", "),
            ". Investigate before deposit; numerical comparisons follow.",
            call. = FALSE, immediate. = TRUE)
  } else {
    message("PASS: all six archived CSV checksums match.")
  }

  devtools::load_all(".", quiet = TRUE)
  devtools::test(stop_on_failure = TRUE)
  message("PASS: package tests completed.")

  source("data-raw/stochastic_alignment_exploration.R", local = TRUE)
  source("data-raw/manuscript_1_figures.R", local = TRUE)
  old_rng <- RNGkind()
  had_seed <- exists(".Random.seed", envir = .GlobalEnv, inherits = FALSE)
  if (had_seed) old_seed <- get(".Random.seed", envir = .GlobalEnv)
  on.exit({
    do.call(RNGkind, as.list(old_rng))
    if (had_seed) {
      assign(".Random.seed", old_seed, envir = .GlobalEnv)
    } else if (exists(".Random.seed", envir = .GlobalEnv, inherits = FALSE)) {
      rm(".Random.seed", envir = .GlobalEnv)
    }
  }, add = TRUE)
  RNGkind("Mersenne-Twister", "Inversion", "Rejection")
  dat <- data.frame(group = rep(c("A", "B", "C"), each = 3), y = 1:9)
  state <- gotham_state(dat, outcome = "y", group = "group")
  fresh <- tempfile("gothamloops-reproduction-")
  dir.create(fresh)
  on.exit(unlink(fresh, recursive = TRUE), add = TRUE)
  invisible(build_manuscript_1_displays(
    state, tau = 0.80, output_dir = fresh,
    sequence_steps = 50L, stochastic_steps = 5000L,
    iid_reps = 400L, markov_reps = 800L
  ))
  read <- function(path) utils::read.csv(path, stringsAsFactors = FALSE,
                                        check.names = FALSE)
  for (f in filenames) {
    a <- read(file.path(archive, f))
    b <- read(file.path(fresh, f))
    result <- all.equal(a, b, tolerance = 1e-10, check.attributes = FALSE)
    if (!isTRUE(result)) {
      stop("Reproduction mismatch in ", f, ": ",
           paste(result, collapse = "; "), call. = FALSE)
    }
    message("PASS: reproduced ", f)
  }
  print(utils::sessionInfo())
  message("PASS: all six plotting CSVs reproduced from the original analysis.")
  invisible(list(numerical_match = TRUE, checksum_mismatches = bad))
}
