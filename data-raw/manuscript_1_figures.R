# Manuscript 1 display builder
#
# Analysis-only workflow for the theory-frozen ICC manuscript.
# This file intentionally lives under data-raw/ and is excluded from the built
# package. It creates the five manuscript-facing displays described in
# report/manuscript_1_scope.md and report/manuscript_1_theorem_map.md.
#
# Required before calling build_manuscript_1_displays():
#   devtools::load_all()
#   source("data-raw/stochastic_alignment_exploration.R")

.manuscript_exact_neutral_alignment <- function(
    n,
    g,
    tau) {
  numerator <-
    g *
    (1 - tau) *
    (
      tau * (n - 1) + 2
    )

  denominator <-
    4 *
    (n + 1) *
    (g - 1) *
    (1 + n * tau) *
    (
      tau * (n - 1) + 1
    )

  -sqrt(
    numerator /
      denominator
  )
}

.manuscript_run_recurrence <- function(
    initial_A,
    initial_n,
    steps,
    alignment,
    g,
    tau,
    label) {
  if (is.function(alignment)) {
    alignment_values <- vapply(
      seq_len(steps),
      function(i) {
        alignment(
          initial_n + i - 1L
        )
      },
      numeric(1)
    )
  } else if (
    is.numeric(alignment) &&
      length(alignment) == 1L
  ) {
    alignment_values <- rep(
      alignment,
      steps
    )
  } else if (
    is.numeric(alignment) &&
      length(alignment) == steps
  ) {
    alignment_values <- alignment
  } else {
    stop(
      "alignment must be a scalar, a step-length vector, or a function of n.",
      call. = FALSE
    )
  }

  out <- data.frame(
    step = 0:steps,
    group_size = initial_n + 0:steps,
    alignment = c(
      NA_real_,
      alignment_values
    ),
    group_offset_ratio = NA_real_,
    label = label,
    stringsAsFactors = FALSE
  )

  out$group_offset_ratio[[1L]] <- 1

  if (steps == 0L) {
    return(out)
  }

  for (i in seq_len(steps)) {
    n_i <- initial_n + i - 1L
    c_i <- alignment_values[[i]]

    multiplier_i <- gotham_normalized_multiplier(
      n = n_i,
      g = g,
      tau = tau,
      alignment = c_i
    )

    out$group_offset_ratio[[i + 1L]] <-
      out$group_offset_ratio[[i]] *
      multiplier_i
  }

  out
}

.manuscript_open_png <- function(
    filename,
    width = 1800,
    height = 1200,
    res = 220) {
  grDevices::png(
    filename = filename,
    width = width,
    height = height,
    res = res
  )
}

.manuscript_close_png <- function() {
  grDevices::dev.off()
}

build_manuscript_1_displays <- function(
    state,
    tau = 0.80,
    output_dir = file.path(
      "report",
      "manuscript_1_artifacts"
    ),
    sequence_steps = 50L,
    stochastic_steps = 5000L,
    iid_reps = 400L,
    markov_reps = 800L) {
  required_functions <- c(
    "gotham_frontier",
    "gotham_profile_set",
    "gotham_sequence",
    "gotham_asymptotic_drift",
    "gotham_normalized_multiplier",
    "run_gotham_iid_alignment_review",
    "run_gotham_neutral_markov_boundary_review"
  )

  # Search the same lexical scope used by the actual analysis calls,
  # including helpers sourced into a local verification environment.
  lookup_env <- environment()
  missing_functions <- required_functions[
    !vapply(
      required_functions,
      function(name) {
        exists(
          name,
          envir = lookup_env,
          mode = "function",
          inherits = TRUE
        )
      },
      logical(1)
    )
  ]

  if (length(missing_functions) > 0L) {
    stop(
      paste0(
        "Required functions are not loaded: ",
        paste(
          missing_functions,
          collapse = ", "
        ),
        "."
      ),
      call. = FALSE
    )
  }

  dir.create(
    output_dir,
    recursive = TRUE,
    showWarnings = FALSE
  )

  g <- state$n_groups

  threshold_state <- gotham_sequence(
    state = state,
    steps = 1L,
    threshold = tau,
    alignment = 0
  )$final_state

  # ------------------------------------------------------------------
  # Display 1A: Static frontier anisotropy
  # ------------------------------------------------------------------

  frontier_alignment <- seq(
    -1,
    1,
    length.out = 401L
  )

  frontier <- gotham_frontier(
    state = state,
    threshold = tau,
    alignment = frontier_alignment
  )$frontier

  frontier_data <- frontier[
    is.finite(
      frontier$radius_1
    ),
    c(
      "alignment",
      "radius_1"
    ),
    drop = FALSE
  ]

  names(frontier_data)[[2L]] <-
    "frontier_radius"

  profile_alignments <- c(
    -1,
    0,
    1
  )

  profile_summary <- gotham_profile_set(
    state = state,
    threshold = tau,
    epsilon = 0,
    alignment = profile_alignments
  )

  profiles <- profile_summary$profiles

  figure_1a <- file.path(
    output_dir,
    "figure_1a_frontier_anisotropy.png"
  )

  .manuscript_open_png(
    figure_1a
  )

  graphics::plot(
    frontier_data$alignment,
    frontier_data$frontier_radius,
    type = "l",
    lwd = 2,
    xlab = "Alignment with current between-group structure, c",
    ylab = "Frontier radius",
    main = "Same ICC threshold, different admissible heterogeneity"
  )

  representative_radius <- vapply(
    profile_alignments,
    function(c_value) {
      frontier_data$frontier_radius[
        which.min(
          abs(
            frontier_data$alignment -
              c_value
          )
        )
      ]
    },
    numeric(1)
  )

  graphics::points(
    profile_alignments,
    representative_radius,
    pch = 19,
    cex = 1.1
  )

  graphics::text(
    profile_alignments,
    representative_radius,
    labels = c(
      "opposing",
      "orthogonal",
      "reinforcing"
    ),
    pos = c(
      4,
      4,
      2
    ),
    offset = 0.45,
    cex = 0.82
  )

  .manuscript_close_png()

  utils::write.csv(
    frontier_data,
    file.path(
      output_dir,
      "figure_1a_frontier_data.csv"
    ),
    row.names = FALSE
  )

  # ------------------------------------------------------------------
  # Display 1B: Representative profiles on the same ICC frontier
  # ------------------------------------------------------------------

  profile_groups <- unique(
    as.character(
      profiles$group
    )
  )

  figure_1b <- file.path(
    output_dir,
    "figure_1b_representative_profiles.png"
  )

  .manuscript_open_png(
    figure_1b
  )

  y_range <- range(
    c(
      profiles$current_group_mean,
      profiles$proposed_observation
    ),
    finite = TRUE
  )

  graphics::plot(
    seq_along(
      profile_groups
    ),
    state$group_means,
    type = "b",
    pch = 16,
    lwd = 2,
    xaxt = "n",
    xlab = "Group",
    ylab = "Observation value",
    ylim = y_range,
    main = "Representative observations on the same ICC frontier"
  )

  graphics::axis(
    1,
    at = seq_along(
      profile_groups
    ),
    labels = profile_groups
  )

  line_types <- c(
    2,
    3,
    4
  )

  for (i in seq_along(
    profile_alignments
  )) {
    c_value <- profile_alignments[[i]]

    current <- profiles[
      profiles$alignment == c_value,
      ,
      drop = FALSE
    ]

    current <- current[
      match(
        profile_groups,
        current$group
      ),
      ,
      drop = FALSE
    ]

    graphics::lines(
      seq_along(
        profile_groups
      ),
      current$proposed_observation,
      type = "b",
      pch = 15 + i,
      lty = line_types[[i]],
      lwd = 2
    )
  }

  graphics::legend(
    "topleft",
    legend = c(
      "Current group means",
      "c = -1 (opposing)",
      "c = 0 (orthogonal)",
      "c = +1 (reinforcing)"
    ),
    lty = c(
      1,
      line_types
    ),
    pch = c(
      16,
      16:18
    ),
    bty = "n",
    cex = 0.82
  )

  .manuscript_close_png()

  utils::write.csv(
    profiles,
    file.path(
      output_dir,
      "figure_1b_profile_data.csv"
    ),
    row.names = FALSE
  )

  # ------------------------------------------------------------------
  # Display 2: Sequential contraction / neutrality / expansion
  # ------------------------------------------------------------------

  sequence_paths <- rbind(
    .manuscript_run_recurrence(
      initial_A =
        threshold_state$group_offset_ss,
      initial_n =
        threshold_state$group_size,
      steps = sequence_steps,
      alignment = -0.5,
      g = g,
      tau = tau,
      label = "c = -0.5"
    ),
    .manuscript_run_recurrence(
      initial_A =
        threshold_state$group_offset_ss,
      initial_n =
        threshold_state$group_size,
      steps = sequence_steps,
      alignment = 0,
      g = g,
      tau = tau,
      label = "c = 0"
    ),
    .manuscript_run_recurrence(
      initial_A =
        threshold_state$group_offset_ss,
      initial_n =
        threshold_state$group_size,
      steps = sequence_steps,
      alignment = function(
        n_value
      ) {
        .manuscript_exact_neutral_alignment(
          n = n_value,
          g = g,
          tau = tau
        )
      },
      g = g,
      tau = tau,
      label = "exact finite-n neutral"
    ),
    .manuscript_run_recurrence(
      initial_A =
        threshold_state$group_offset_ss,
      initial_n =
        threshold_state$group_size,
      steps = sequence_steps,
      alignment = 0.5,
      g = g,
      tau = tau,
      label = "c = +0.5"
    )
  )

  figure_2 <- file.path(
    output_dir,
    "figure_2_sequential_regimes.png"
  )

  .manuscript_open_png(
    figure_2
  )

  labels_2 <- unique(
    sequence_paths$label
  )

  graphics::plot(
    NA,
    xlim = range(
      sequence_paths$group_size
    ),
    ylim = range(
      sequence_paths$group_offset_ratio,
      finite = TRUE
    ),
    log = "y",
    xlab = "Group size",
    ylab = "Group-offset SS / threshold-state value",
    main = "Threshold-hugging dynamics separate into distinct regimes"
  )

  graphics::abline(
    h = 1,
    lty = 3
  )

  for (i in seq_along(
    labels_2
  )) {
    current <- sequence_paths[
      sequence_paths$label ==
        labels_2[[i]],
      ,
      drop = FALSE
    ]

    graphics::lines(
      current$group_size,
      current$group_offset_ratio,
      lty = i,
      lwd = 2
    )
  }

  graphics::legend(
    "topleft",
    legend = labels_2,
    lty = seq_along(
      labels_2
    ),
    lwd = 2,
    bty = "n",
    cex = 0.82
  )

  .manuscript_close_png()

  utils::write.csv(
    sequence_paths,
    file.path(
      output_dir,
      "figure_2_sequence_data.csv"
    ),
    row.names = FALSE
  )

  # ------------------------------------------------------------------
  # Display 3: Nonlinear drift and neutral mixture
  # ------------------------------------------------------------------

  drift_alignment <- seq(
    -1,
    1,
    length.out = 801L
  )

  drift <- gotham_asymptotic_drift(
    g = g,
    tau = tau,
    alignment = drift_alignment
  )

  drift_data <- data.frame(
    alignment = drift_alignment,
    drift = drift,
    stringsAsFactors = FALSE
  )

  pair_alignment <- c(
    -0.5,
    0.5
  )

  pair_drift <- gotham_asymptotic_drift(
    g = g,
    tau = tau,
    alignment = pair_alignment
  )

  p_positive <- -pair_drift[[1L]] /
    (
      pair_drift[[2L]] -
        pair_drift[[1L]]
    )

  neutral_mean_alignment <-
    (1 - p_positive) *
      pair_alignment[[1L]] +
    p_positive *
      pair_alignment[[2L]]

  raw_balanced_drift <-
    mean(
      pair_drift
    )

  figure_3 <- file.path(
    output_dir,
    "figure_3_nonlinear_drift.png"
  )

  .manuscript_open_png(
    figure_3
  )

  graphics::plot(
    drift_data$alignment,
    drift_data$drift,
    type = "l",
    lwd = 2,
    xlab = "Alignment, c",
    ylab = "Asymptotic drift, h(c)",
    main = "Nonlinear drift makes directional balance structurally expansive"
  )

  graphics::abline(
    h = 0,
    lty = 3
  )

  graphics::abline(
    v = 0,
    lty = 3
  )

  graphics::segments(
    x0 = pair_alignment[[1L]],
    y0 = pair_drift[[1L]],
    x1 = pair_alignment[[2L]],
    y1 = pair_drift[[2L]],
    lty = 2,
    lwd = 2
  )

  graphics::points(
    pair_alignment,
    pair_drift,
    pch = 16,
    cex = 1.05
  )

  graphics::points(
    0,
    raw_balanced_drift,
    pch = 17,
    cex = 1.10
  )

  graphics::points(
    neutral_mean_alignment,
    0,
    pch = 18,
    cex = 1.15
  )

  graphics::legend(
    "topleft",
    legend = c(
      "h(c)",
      "Chord joining c = -0.5 and +0.5",
      "Equal-frequency average",
      "Neutral weighted average"
    ),
    lty = c(
      1,
      2,
      NA,
      NA
    ),
    pch = c(
      NA,
      NA,
      17,
      18
    ),
    bty = "n",
    cex = 0.72
  )

  .manuscript_close_png()

  utils::write.csv(
    drift_data,
    file.path(
      output_dir,
      "figure_3_drift_data.csv"
    ),
    row.names = FALSE
  )

  # ------------------------------------------------------------------
  # Display 4: Same E[C], different E[h(C)] and regimes
  # ------------------------------------------------------------------

  iid_distributions <- list(
    narrow_negative = list(
      values = c(
        -0.15,
        -0.05
      ),
      prob = c(
        0.50,
        0.50
      )
    ),
    moderate_mixed = list(
      values = c(
        -0.50,
        0.50
      ),
      prob = c(
        0.60,
        0.40
      )
    ),
    wide_mixed = list(
      values = c(
        -1.00,
        1.00
      ),
      prob = c(
        0.55,
        0.45
      )
    )
  )

  iid_review <- run_gotham_iid_alignment_review(
    distributions =
      iid_distributions,
    initial_n =
      threshold_state$group_size,
    steps = stochastic_steps,
    reps = iid_reps,
    g = g,
    tau = tau,
    seed = 20261005L
  )

  support_text <- vapply(
    iid_distributions,
    function(x) {
      paste(
        format(
          x$values,
          trim = TRUE
        ),
        collapse = ", "
      )
    },
    character(1)
  )

  probability_text <- vapply(
    iid_distributions,
    function(x) {
      paste(
        format(
          x$prob,
          trim = TRUE
        ),
        collapse = ", "
      )
    },
    character(1)
  )

  iid_table <- iid_review
  iid_table$support <-
    unname(
      support_text[
        iid_table$scenario
      ]
    )
  iid_table$probabilities <-
    unname(
      probability_text[
        iid_table$scenario
      ]
    )

  iid_table$regime <- ifelse(
    iid_table$asymptotic_drift < 0,
    "contraction",
    ifelse(
      iid_table$asymptotic_drift > 0,
      "expansion",
      "neutral"
    )
  )

  iid_table <- iid_table[
    ,
    c(
      "scenario",
      "support",
      "probabilities",
      "mean_alignment",
      "asymptotic_drift",
      "finite_expected_exponent",
      "empirical_mean_exponent",
      "q025_exponent",
      "q975_exponent",
      "median_final_A_ratio",
      "regime"
    ),
    drop = FALSE
  ]

  figure_4 <- file.path(
    output_dir,
    "figure_4_same_mean_different_regimes.png"
  )

  .manuscript_open_png(
    figure_4
  )

  x4 <- seq_len(
    nrow(
      iid_review
    )
  )

  y4_range <- range(
    c(
      iid_review$q025_exponent,
      iid_review$q975_exponent,
      iid_review$asymptotic_drift
    ),
    finite = TRUE
  )

  graphics::plot(
    x4,
    iid_review$asymptotic_drift,
    pch = 16,
    xaxt = "n",
    xlab = "IID alignment distribution",
    ylab = "Log-growth exponent",
    ylim = y4_range,
    main = "Same mean alignment, different stochastic regimes"
  )

  graphics::axis(
    1,
    at = x4,
    labels = gsub(
      "_",
      "\n",
      iid_review$scenario,
      fixed = TRUE
    )
  )

  graphics::abline(
    h = 0,
    lty = 3
  )

  graphics::segments(
    x0 = x4,
    y0 = iid_review$q025_exponent,
    x1 = x4,
    y1 = iid_review$q975_exponent,
    lwd = 2
  )

  graphics::points(
    x4,
    iid_review$empirical_mean_exponent,
    pch = 17,
    cex = 1.05
  )

  graphics::legend(
    "topleft",
    legend = c(
      "E[h(C)]",
      "Empirical mean exponent",
      "Empirical 95% range"
    ),
    pch = c(
      16,
      17,
      NA
    ),
    lty = c(
      NA,
      NA,
      1
    ),
    bty = "n",
    cex = 0.80
  )

  .manuscript_close_png()

  utils::write.csv(
    iid_table,
    file.path(
      output_dir,
      "display_4_same_mean_table.csv"
    ),
    row.names = FALSE
  )

  # ------------------------------------------------------------------
  # Display 5: Neutral Markov persistence and limiting variability
  # ------------------------------------------------------------------

  markov_review <-
    run_gotham_neutral_markov_boundary_review(
      negative_alignment = -0.5,
      positive_alignment = 0.5,
      rho = c(
        -0.5,
        0,
        0.5,
        0.8
      ),
      initial_n =
        threshold_state$group_size,
      steps = stochastic_steps,
      reps = markov_reps,
      g = g,
      tau = tau,
      seed = 20261009L
    )

  figure_5 <- file.path(
    output_dir,
    "figure_5_neutral_markov_variability.png"
  )

  .manuscript_open_png(
    figure_5
  )

  graphics::plot(
    markov_review$rho,
    markov_review$median_final_A_ratio,
    type = "b",
    pch = 16,
    log = "y",
    ylim = range(
      c(
        markov_review$q025_final_A_ratio,
        markov_review$q975_final_A_ratio
      ),
      finite = TRUE
    ),
    xlab = "Markov persistence, rho",
    ylab = "Final group-offset SS / starting value",
    main = "Neutral marginal drift, persistence-dependent variability"
  )

  graphics::abline(
    h = 1,
    lty = 3
  )

  graphics::segments(
    x0 = markov_review$rho,
    y0 = markov_review$q025_final_A_ratio,
    x1 = markov_review$rho,
    y1 = markov_review$q975_final_A_ratio,
    lwd = 2
  )

  graphics::points(
    markov_review$rho,
    markov_review$median_final_A_ratio,
    pch = 16
  )

  .manuscript_close_png()

  utils::write.csv(
    markov_review,
    file.path(
      output_dir,
      "display_5_neutral_markov_table.csv"
    ),
    row.names = FALSE
  )

  manifest <- data.frame(
    display = c(
      "1A",
      "1B",
      "2",
      "3",
      "4",
      "5"
    ),
    file = c(
      figure_1a,
      figure_1b,
      figure_2,
      figure_3,
      figure_4,
      figure_5
    ),
    manuscript_role = c(
      "Static ICC frontier anisotropy",
      "Representative profiles on the same frontier",
      "Sequential contraction / neutrality / expansion",
      "Nonlinear drift and asymmetric neutrality",
      "Same E[C], different E[h(C)] and regimes",
      "Neutral Markov persistence and limiting variability"
    ),
    stringsAsFactors = FALSE
  )

  utils::write.csv(
    manifest,
    file.path(
      output_dir,
      "display_manifest.csv"
    ),
    row.names = FALSE
  )

  list(
    output_dir =
      normalizePath(
        output_dir,
        winslash = "/",
        mustWork = TRUE
      ),
    manifest = manifest,
    frontier_data = frontier_data,
    profiles = profiles,
    sequence_paths = sequence_paths,
    drift_data = drift_data,
    iid_table = iid_table,
    markov_table = markov_review,
    neutral_positive_share =
      p_positive,
    neutral_mean_alignment =
      neutral_mean_alignment
  )
}
