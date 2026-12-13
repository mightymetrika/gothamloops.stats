# Publication artwork for Manuscript 1. Run from the package root.
# The original analysis and its seeds remain in manuscript_1_figures.R.
# No package-facing code is changed. Only regenerate simulation data if the
# complete original plotting CSVs cannot be found.
build_manuscript_1_publication_figures <- function() {
  if (!file.exists("DESCRIPTION") || !dir.exists("report/manuscript_1_assets")) {
    stop("Run from the gothamloops.stats package root.", call. = FALSE)
  }
  if (!capabilities("cairo")) {
    stop("This workflow requires R with Cairo graphics support.", call. = FALSE)
  }

  assets <- "report/manuscript_1_assets"
  archive <- file.path(assets, "plot_data")
  original <- "report/manuscript_1_artifacts"
  filenames <- c(
    "figure_1a_frontier_data.csv",
    "figure_1b_profile_data.csv",
    "figure_2_sequence_data.csv",
    "figure_3_drift_data.csv",
    "display_4_same_mean_table.csv",
    "display_5_neutral_markov_table.csv"
  )
  complete <- function(path) all(file.exists(file.path(path, filenames)))
  staging <- tempfile("manuscript-publication-")
  dir.create(staging)
  on.exit(unlink(staging, recursive = TRUE), add = TRUE)

  if (complete(archive)) {
    input <- archive
    message("Using archived plotting data; no simulations rerun.")
  } else if (complete(original)) {
    input <- original
    message("Using existing manuscript plotting data; no simulations rerun.")
  } else {
    message("Complete plotting CSVs not found. Recreating original displays with fixed seeds.")
    devtools::load_all(".", quiet = TRUE)
    source("data-raw/stochastic_alignment_exploration.R", local = TRUE)
    source("data-raw/manuscript_1_figures.R", local = TRUE)
    # Match the standard R RNG used by the original seeded simulations.
    RNGkind("Mersenne-Twister", "Inversion", "Rejection")
    dat <- data.frame(group = rep(c("A", "B", "C"), each = 3), y = 1:9)
    state <- gotham_state(dat, outcome = "y", group = "group")
    input <- file.path(staging, "original")
    invisible(build_manuscript_1_displays(state, tau = 0.80, output_dir = input))
  }
  d <- lapply(file.path(input, filenames), utils::read.csv,
              stringsAsFactors = FALSE, check.names = FALSE)
  names(d) <- c("frontier", "profiles", "sequence", "drift", "iid", "markov")
  require_columns <- function(x, cols) {
    if (!all(cols %in% names(x))) stop("Missing plotting data columns.", call. = FALSE)
  }
  require_columns(d$frontier, c("alignment", "frontier_radius"))
  require_columns(d$profiles, c("group", "alignment", "current_group_mean", "proposed_observation"))
  require_columns(d$sequence, c("group_size", "group_offset_ratio", "label"))
  require_columns(d$drift, c("alignment", "drift"))
  require_columns(d$iid, c("scenario", "mean_alignment", "asymptotic_drift",
    "empirical_mean_exponent", "q025_exponent", "q975_exponent", "median_final_A_ratio"))
  require_columns(d$markov, c("rho", "theoretical_sd_log_ratio", "empirical_sd_log_ratio",
    "median_final_A_ratio", "q025_final_A_ratio", "q975_final_A_ratio"))

  # Reject data that do not correspond to the frozen manuscript summaries.
  equal <- function(x, y, tol = 1e-9) {
    isTRUE(all.equal(as.numeric(x), as.numeric(y), tolerance = tol))
  }
  four <- function(x) sprintf("%.4f", as.numeric(x))
  t1 <- utils::read.csv(file.path(assets, "table_1_iid_comparison.csv"), check.names = FALSE)
  t2 <- utils::read.csv(file.path(assets, "table_2_markov_variability.csv"), check.names = FALSE,
                        fileEncoding = "UTF-8")
  stopifnot(
    nrow(d$frontier) == 401L, nrow(d$profiles) == 9L,
    nrow(d$sequence) == 204L, nrow(d$drift) == 801L,
    equal(d$frontier$alignment, seq(-1, 1, length.out = 401L)),
    equal(d$drift$alignment, seq(-1, 1, length.out = 801L)),
    identical(sort(unique(d$profiles$group)), c("A", "B", "C")),
    equal(sort(unique(d$profiles$alignment)), c(-1, 0, 1)),
    all(is.finite(d$frontier$frontier_radius)), all(d$frontier$frontier_radius > 0),
    all(is.finite(d$profiles$proposed_observation)),
    all(is.finite(d$profiles$current_group_mean)),
    all(is.finite(d$sequence$group_offset_ratio)), all(d$sequence$group_offset_ratio > 0),
    all(is.finite(d$drift$drift)),
    identical(d$iid$scenario, c("narrow_negative", "moderate_mixed", "wide_mixed")),
    equal(d$markov$rho, c(-0.5, 0, 0.5, 0.8)),
    identical(four(d$iid$mean_alignment), four(t1[[2L]])),
    identical(four(d$iid$asymptotic_drift), four(t1[[3L]])),
    identical(four(d$iid$empirical_mean_exponent), four(t1[[4L]])),
    identical(four(d$iid$median_final_A_ratio), four(t1[[5L]])),
    identical(four(d$markov$theoretical_sd_log_ratio), four(t2[[2L]])),
    identical(four(d$markov$empirical_sd_log_ratio), four(t2[[3L]])),
    identical(four(d$markov$median_final_A_ratio), four(t2[[4L]])),
    identical(paste0(four(d$markov$q025_final_A_ratio), "\u2013",
                     four(d$markov$q975_final_A_ratio)), t2[[5L]]),
    all(is.finite(d$iid$q025_exponent)), all(is.finite(d$iid$q975_exponent)),
    all(d$iid$q025_exponent <= d$iid$q975_exponent),
    all(d$markov$q025_final_A_ratio > 0),
    all(d$markov$q025_final_A_ratio <= d$markov$median_final_A_ratio),
    all(d$markov$median_final_A_ratio <= d$markov$q975_final_A_ratio)
  )
  labels2 <- c("c = -0.5", "c = 0", "exact finite-n neutral", "c = +0.5")
  stopifnot(setequal(unique(d$sequence$label), labels2))
  for (label in labels2) {
    path <- d$sequence[d$sequence$label == label, ]
    stopifnot(equal(path$group_size, 4:54), equal(path$group_offset_ratio[1L], 1))
  }
  # Printed checks on deterministic inputs and exact neutral curve.
  stopifnot(identical(sprintf("%.3f", d$frontier$frontier_radius[c(1L, 401L)]),
                      c("3.026", "6.311")),
            equal(d$sequence$group_offset_ratio[d$sequence$label == labels2[3L]], rep(1, 51)))
  message("PASS: plotting data agree with the frozen manuscript numerical summaries.")

  style <- function() {
    graphics::par(mar = c(3.5, 4.0, 1.4, 0.8), mgp = c(2.25, 0.65, 0),
                  tcl = -0.25, las = 1, bty = "l", cex = 1,
                  cex.axis = 0.92, cex.lab = 1, lwd = 1.1)
  }
  plot1 <- function() {
    graphics::par(mfrow = c(2, 1))
    style()
    f <- d$frontier
    graphics::plot(f$alignment, f$frontier_radius, type = "l", lwd = 2,
                   xlab = expression(paste("Alignment, ", c)), ylab = "Frontier radius")
    pick <- match(c(-1, 0, 1), f$alignment)
    graphics::points(f$alignment[pick], f$frontier_radius[pick], pch = 16)
    graphics::text(f$alignment[pick], f$frontier_radius[pick],
                   labels = c("Opposing", "Orthogonal", "Reinforcing"),
                   pos = c(4, 4, 2), offset = 0.45, cex = 0.85)
    graphics::mtext("(a)", side = 3, adj = 0, line = 0.25, font = 2)

    p <- d$profiles
    groups <- c("A", "B", "C")
    current <- p[p$alignment == -1, ]
    current <- current[match(groups, current$group), ]
    yr <- range(c(p$current_group_mean, p$proposed_observation))
    graphics::plot(1:3, current$current_group_mean, type = "b", pch = 16,
                   lwd = 1.8, xaxt = "n", ylim = yr, xlab = "Group",
                   ylab = "Observation value")
    graphics::axis(1, at = 1:3, labels = groups)
    for (i in seq_along(c(-1, 0, 1))) {
      z <- p[p$alignment == c(-1, 0, 1)[i], ]
      z <- z[match(groups, z$group), ]
      graphics::lines(1:3, z$proposed_observation, type = "b", lwd = 1.8,
                      lty = i + 1, pch = c(1, 17, 15)[i])
    }
    graphics::legend("topleft", c("Current group means", "c = -1 (opposing)",
                     "c = 0 (orthogonal)", "c = +1 (reinforcing)"),
                     lty = 1:4, pch = c(16, 1, 17, 15), lwd = 1.8,
                     bty = "n", cex = 0.85)
    graphics::mtext("(b)", side = 3, adj = 0, line = 0.25, font = 2)
  }
  plot2 <- function() {
    style()
    z <- d$sequence
    graphics::plot(NA_real_, NA_real_, xlim = range(z$group_size),
                   ylim = range(z$group_offset_ratio), log = "y",
                   xlab = "Group size", ylab = expression(A[n]/A[n[0]]))
    graphics::abline(h = 1, lty = 3, lwd = 1)
    for (i in seq_along(labels2)) {
      path <- z[z$label == labels2[i], ]
      graphics::lines(path$group_size, path$group_offset_ratio, lty = i, lwd = 1.8)
    }
    graphics::legend("topleft", c("c = -0.5", "c = 0", "Exact neutrality", "c = +0.5"),
                     lty = 1:4, lwd = 1.8, bty = "n", cex = 0.85)
  }
  plot3 <- function() {
    style()
    z <- d$drift
    pair <- c(-0.5, 0.5)
    h <- z$drift[match(pair, z$alignment)]
    p <- -h[1L] / diff(h)
    graphics::plot(z$alignment, z$drift, type = "l", lwd = 2,
                   xlab = expression(paste("Alignment, ", c)),
                   ylab = expression(paste("Asymptotic drift, ", h(c))))
    graphics::abline(h = 0, v = 0, lty = 3, lwd = 1)
    graphics::lines(pair, h, lty = 2, lwd = 1.8)
    graphics::points(pair, h, pch = 16)
    graphics::points(0, mean(h), pch = 17)
    graphics::points(sum(c(1 - p, p) * pair), 0, pch = 18, cex = 1.15)
    graphics::legend("topleft", c("h(c)", "Mixture chord", "Equal weights", "Neutral weights"),
                     lty = c(1, 2, NA, NA), pch = c(NA, NA, 17, 18),
                     lwd = 1.8, bty = "n", cex = 0.85)
  }
  plot4 <- function() {
    style()
    graphics::par(mar = c(5.1, 4.5, 1.4, 0.8), mgp = c(2.25, 0.65, 0))
    z <- d$iid
    x <- seq_len(nrow(z))
    graphics::plot(x, z$asymptotic_drift, type = "n", xaxt = "n", xlim = c(0.7, 3.3),
                   ylim = range(c(0, z$q025_exponent, z$q975_exponent,
                                  z$asymptotic_drift, z$empirical_mean_exponent)),
                   xlab = "", ylab = "Log growth exponent")
    # Give the two-line category labels more clearance below the axis.
    graphics::par(mgp = c(2.25, 1.35, 0))
    graphics::axis(1, at = x, labels = c("Narrow\nnegative", "Moderate\nmixed", "Wide\nmixed"))
    graphics::par(mgp = c(2.25, 0.65, 0))
    graphics::mtext("IID alignment distribution", side = 1, line = 3.6)
    graphics::abline(h = 0, lty = 3, lwd = 1)
    graphics::segments(x, z$q025_exponent, x, z$q975_exponent, lwd = 1.5)
    graphics::points(x, z$empirical_mean_exponent, pch = 17, cex = 0.95)
    graphics::points(x, z$asymptotic_drift, pch = 1, cex = 1.25, lwd = 1.4)
    graphics::legend("topleft", c("E[h(C)]", "Mean simulated exponent", "Central 95% range"),
                     pch = c(1, 17, NA), lty = c(NA, NA, 1), lwd = 1.5,
                     bty = "n", cex = 0.85)
  }
  plot5 <- function() {
    style()
    z <- d$markov
    graphics::plot(z$rho, z$median_final_A_ratio, type = "n", log = "y", xaxt = "n",
                   xlim = range(z$rho) + c(-0.08, 0.08),
                   ylim = range(c(z$q025_final_A_ratio, z$q975_final_A_ratio)),
                   xlab = expression(paste("Markov persistence, ", rho)),
                   ylab = expression(A[N]/A[n[0]]))
    graphics::axis(1, at = z$rho, labels = z$rho)
    graphics::abline(h = 1, lty = 3, lwd = 1)
    graphics::segments(z$rho, z$q025_final_A_ratio, z$rho, z$q975_final_A_ratio, lwd = 1.5)
    graphics::lines(z$rho, z$median_final_A_ratio, lwd = 1.3)
    graphics::points(z$rho, z$median_final_A_ratio, pch = 16)
  }

  # 119 mm width is suitable for the small journal format; check the final
  # size against the chosen Springer class. PDF/EPS are vector artwork;
  # the 300 dpi PNGs are for Word review only, not raster submission art.
  draw <- function(i, fmt, fun) {
    path <- file.path(staging, paste0("Fig", i, ".", fmt))
    width <- 119 / 25.4
    height <- (if (i == 1L) 174 else 94) / 25.4
    switch(fmt,
      pdf = grDevices::cairo_pdf(path, width = width, height = height,
                                family = "sans", pointsize = 10, bg = "white"),
      eps = grDevices::cairo_ps(path, width = width, height = height,
                               family = "sans", pointsize = 10, bg = "white", onefile = FALSE),
      png = grDevices::png(path, width = width, height = height, units = "in",
                           res = 300, type = "cairo", family = "sans", pointsize = 10, bg = "white")
    )
    on.exit(grDevices::dev.off(), add = TRUE)
    fun()
    invisible(path)
  }
  plots <- list(plot1, plot2, plot3, plot4, plot5)
  outputs <- character()
  for (i in seq_along(plots)) {
    for (fmt in c("pdf", "eps", "png")) {
      outputs <- c(outputs, draw(i, fmt, plots[[i]]))
    }
  }
  stopifnot(all(file.info(outputs)$size > 0))
  if (!identical(input, archive)) {
    dir.create(archive, recursive = TRUE, showWarnings = FALSE)
    stopifnot(all(file.copy(file.path(input, filenames), archive, overwrite = TRUE)))
  }
  stopifnot(all(file.copy(outputs, assets, overwrite = TRUE)))
  hashes <- tools::md5sum(file.path(archive, filenames))
  manifest <- data.frame(file = filenames, md5 = unname(hashes))
  utils::write.csv(manifest, file.path(archive, "manifest.csv"), row.names = FALSE)
  message("PASS: five figures created in PDF, EPS and PNG; full plotting CSVs archived.")
  invisible(file.path(assets, basename(outputs)))
}
