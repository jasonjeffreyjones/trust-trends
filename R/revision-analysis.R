# Round 3 reproducible analyses requested by the Publish.fun editor.
#
# This script writes machine-readable results to results/round-03/. It does not
# edit manuscript prose. The frozen inputs are checked before any model runs.

suppressPackageStartupMessages({
  library(dplyr)
  library(ggplot2)
  library(patchwork)
  library(sandwich)
  library(scales)
  library(splines)
  library(tidyr)
})

options(scipen = 999)

data_path <- "data/jjjp-ai-support-daily-2026-12-17.csv"
census_target_path <- "data/acs-2025-national-adult-targets.csv"
output_dir <- "results/round-03"
dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)

# The authoritative SHA-256 is checked before R starts by the reproduction script.
stopifnot(file.exists(data_path), file.exists(census_target_path))

trusting_response <- "Most people can be trusted."
cautious_response <- "You can't be too careful in dealing with people."
series_start <- as.Date("2024-02-16")
daily_start <- as.Date("2024-04-18")
series_end <- as.Date("2026-12-17")
election_date <- as.Date("2026-11-03")

raw_data <- read.csv(
  data_path,
  colClasses = "character",
  check.names = FALSE,
  stringsAsFactors = FALSE
)

unavailable_labels <- c("DATA_EXPIRED", "CONSENT_REVOKED", "", NA_character_)

analysis_data <- raw_data |>
  mutate(
    row_id = row_number(),
    Obs_Date = as.Date(Obs_Date),
    valid_trust = Generalized_Trust %in% c(trusting_response, cautious_response),
    trust = if_else(valid_trust, as.integer(Generalized_Trust == trusting_response), NA_integer_),
    day = as.integer(Obs_Date - series_start),
    age_numeric = suppressWarnings(as.numeric(Age)),
    age_group = cut(
      age_numeric,
      breaks = c(18, 25, 35, 45, 55, 65, Inf),
      right = FALSE,
      include.lowest = TRUE,
      labels = c("18–24", "25–34", "35–44", "45–54", "55–64", "65+")
    ),
    sex = if_else(Sex %in% c("Female", "Male"), Sex, NA_character_),
    ethnicity5 = if_else(
      Ethnicity %in% c("White", "Black", "Asian", "Mixed", "Other"),
      Ethnicity,
      NA_character_
    ),
    birth_region = case_when(
      BirthCountry == "United States" ~ "United States",
      BirthCountry %in% unavailable_labels ~ NA_character_,
      TRUE ~ "Outside United States"
    ),
    nationality_region = case_when(
      Nationality == "United States" ~ "United States",
      Nationality %in% unavailable_labels ~ NA_character_,
      TRUE ~ "Outside United States"
    ),
    language_group = case_when(
      Language == "English" ~ "English",
      Language %in% unavailable_labels ~ NA_character_,
      TRUE ~ "Other language"
    ),
    student2 = if_else(Student %in% c("Yes", "No"), Student, NA_character_),
    employment4 = case_when(
      Employment %in% c("Full-Time", "Part-Time") ~ "Employed",
      Employment == "Unemployed (and job seeking)" ~ "Unemployed",
      grepl("^Not in paid work", Employment) ~ "Not in paid work",
      Employment %in% unavailable_labels ~ NA_character_,
      TRUE ~ "Other"
    ),
    party5 = case_when(
      Party_1 == "Democrat" ~ "Democratic identifier",
      Party_1 == "Republican" ~ "Republican identifier",
      Party_2 == "Lean Democratic" ~ "Democratic leaner",
      Party_2 == "Lean Republican" ~ "Republican leaner",
      Party_1 %in% c("independent", "something else") ~ "Other/nonleaner",
      TRUE ~ NA_character_
    ),
    democrat_type = case_when(
      Party_1 == "Democrat" ~ "Identifier",
      Party_2 == "Lean Democratic" ~ "Leaner",
      TRUE ~ NA_character_
    ),
    party_combined = case_when(
      party5 %in% c("Democratic identifier", "Democratic leaner") ~ "Democrat",
      party5 %in% c("Republican identifier", "Republican leaner") ~ "Republican",
      TRUE ~ party5
    ),
    age_sex = if_else(!is.na(age_group) & !is.na(sex), paste(age_group, sex, sep = "|"), NA_character_)
  ) |>
  filter(valid_trust) |>
  select(-valid_trust)

stopifnot(
  min(analysis_data$Obs_Date) == series_start,
  max(analysis_data$Obs_Date) == series_end,
  nrow(raw_data) == 11315L,
  nrow(analysis_data) == 11313L
)

# General helpers ---------------------------------------------------------

cluster_vcov <- function(model, data) {
  sandwich::vcovCL(model, cluster = data$Obs_Date, type = "HC1")
}

new_model_matrix <- function(model, newdata) {
  model.matrix(
    delete.response(terms(model)),
    newdata,
    contrasts.arg = model$contrasts,
    xlev = model$xlevels
  )
}

predict_probability <- function(model, vcov_matrix, newdata, level = 0.95) {
  x <- new_model_matrix(model, newdata)
  eta <- drop(x %*% coef(model))
  se_eta <- sqrt(pmax(0, rowSums((x %*% vcov_matrix) * x)))
  z <- qnorm(1 - (1 - level) / 2)

  bind_cols(
    newdata,
    tibble(
      estimate = plogis(eta),
      std_error_link = se_eta,
      conf_low = plogis(eta - z * se_eta),
      conf_high = plogis(eta + z * se_eta)
    )
  )
}

probability_linear_contrast <- function(
  model,
  vcov_matrix,
  newdata,
  contrast,
  level = 0.95
) {
  stopifnot(nrow(newdata) == length(contrast))
  x <- new_model_matrix(model, newdata)
  eta <- drop(x %*% coef(model))
  p <- plogis(eta)
  gradient <- colSums((contrast * p * (1 - p)) * x)
  estimate <- sum(contrast * p)
  std_error <- sqrt(drop(t(gradient) %*% vcov_matrix %*% gradient))
  zcrit <- qnorm(1 - (1 - level) / 2)
  zstat <- estimate / std_error

  tibble(
    estimate = estimate,
    std_error = std_error,
    conf_low = estimate - zcrit * std_error,
    conf_high = estimate + zcrit * std_error,
    statistic = zstat,
    p_value = 2 * pnorm(-abs(zstat))
  )
}

joint_interaction_test <- function(model, vcov_matrix) {
  interaction_terms <- grep(":", names(coef(model)), fixed = TRUE)
  beta <- coef(model)[interaction_terms]
  interaction_vcov <- vcov_matrix[interaction_terms, interaction_terms, drop = FALSE]
  statistic <- drop(t(beta) %*% solve(interaction_vcov, beta))
  degrees_freedom <- length(interaction_terms)

  tibble(
    statistic = statistic,
    degrees_freedom = degrees_freedom,
    p_value = pchisq(statistic, degrees_freedom, lower.tail = FALSE)
  )
}

weighted_period_contrast <- function(data, weights = rep(1, nrow(data))) {
  data <- data |>
    mutate(
      window = factor(window, levels = c("Beginning", "End")),
      analysis_weight = weights
    )
  model <- glm(
    trust ~ window,
    family = quasibinomial(),
    data = data,
    weights = analysis_weight
  )
  vcov_matrix <- cluster_vcov(model, data)
  newdata <- tibble(window = factor(c("Beginning", "End"), levels = levels(data$window)))
  estimates <- predict_probability(model, vcov_matrix, newdata) |>
    mutate(
      n = c(sum(data$window == "Beginning"), sum(data$window == "End")),
      weighted_n = c(
        sum(data$analysis_weight[data$window == "Beginning"]),
        sum(data$analysis_weight[data$window == "End"])
      )
    )
  contrast <- probability_linear_contrast(model, vcov_matrix, newdata, c(-1, 1))
  list(estimates = estimates, contrast = contrast, model = model, vcov = vcov_matrix)
}

date_equal_weights <- function(data) {
  date_n <- ave(data$trust, data$window, data$Obs_Date, FUN = length)
  weights <- 1 / date_n
  ave(weights, data$window, FUN = function(x) x / mean(x))
}

make_window_data <- function(data, width, phase = c("original", "daily")) {
  phase <- match.arg(phase)
  first_date <- if (phase == "original") series_start else daily_start
  beginning_end <- first_date + width - 1
  ending_start <- series_end - width + 1

  data |>
    filter(
      (Obs_Date >= first_date & Obs_Date <= beginning_end) |
        (Obs_Date >= ending_start & Obs_Date <= series_end)
    ) |>
    mutate(
      window = if_else(Obs_Date <= beginning_end, "Beginning", "End"),
      window = factor(window, levels = c("Beginning", "End"))
    )
}

ipf_weights <- function(data, variables, targets, max_iter = 1000, tol = 1e-10) {
  stopifnot(length(variables) == length(targets), all(complete.cases(data[, variables, drop = FALSE])))
  weights <- rep(1, nrow(data))
  converged <- FALSE
  max_error <- Inf

  for (iteration in seq_len(max_iter)) {
    for (j in seq_along(variables)) {
      variable <- variables[[j]]
      target <- targets[[j]]
      values <- as.character(data[[variable]])
      present <- sort(unique(values))
      if (!all(names(target) %in% present)) {
        stop("A target category has no sample support for ", variable)
      }
      current_totals <- tapply(weights, values, sum)
      current_props <- current_totals / sum(weights)
      factors <- target / current_props[names(target)]
      weights <- weights * unname(factors[values])
      weights <- weights / mean(weights)
    }

    errors <- unlist(lapply(seq_along(variables), function(j) {
      values <- as.character(data[[variables[[j]]]])
      current <- tapply(weights, values, sum)
      current <- current / sum(current)
      abs(current[names(targets[[j]])] - targets[[j]])
    }))
    max_error <- max(errors)
    if (max_error < tol) {
      converged <- TRUE
      break
    }
  }

  list(
    weights = weights,
    converged = converged,
    iterations = iteration,
    max_error = max_error
  )
}

winsorize_weights <- function(weights, probs = c(0.01, 0.99)) {
  bounds <- quantile(weights, probs = probs, names = FALSE, type = 8)
  pmin(pmax(weights, bounds[1]), bounds[2])
}

effective_sample_size <- function(weights) {
  sum(weights)^2 / sum(weights^2)
}

margin_targets <- function(data, variables) {
  lapply(variables, function(variable) {
    props <- prop.table(table(data[[variable]]))
    setNames(as.numeric(props), names(props))
  })
}

supported_margin_variables <- function(data, variables) {
  retained <- variables
  repeat {
    complete <- data[complete.cases(data[, retained, drop = FALSE]), , drop = FALSE]
    supported <- vapply(retained, function(variable) {
      pooled_categories <- unique(as.character(complete[[variable]]))
      all(vapply(levels(complete$window), function(period) {
        period_categories <- unique(as.character(complete[[variable]][complete$window == period]))
        all(pooled_categories %in% period_categories)
      }, logical(1)))
    }, logical(1))
    new_retained <- retained[supported]
    if (identical(new_retained, retained) || length(new_retained) == 0) break
    retained <- new_retained
  }
  retained
}

balance_table <- function(data, weights, variables, target_name, period) {
  bind_rows(lapply(variables, function(variable) {
    observed <- prop.table(table(data[[variable]]))
    weighted <- tapply(weights, data[[variable]], sum)
    weighted <- weighted / sum(weighted)
    categories <- union(names(observed), names(weighted))
    tibble(
      target = target_name,
      window = period,
      variable = variable,
      category = categories,
      observed = as.numeric(observed[categories]),
      weighted = as.numeric(weighted[categories])
    )
  }))
}

fit_raked_contrast <- function(data, variables, targets, label, winsorized = FALSE) {
  weighted_parts <- lapply(levels(data$window), function(period) {
    part <- data |>
      filter(window == period) |>
      filter(complete.cases(across(all_of(variables))))
    fit <- ipf_weights(part, variables, targets)
    weights <- fit$weights
    if (winsorized) weights <- winsorize_weights(weights)
    part$analysis_weight <- weights
    attr(part, "rake_fit") <- fit
    part
  })
  weighted_data <- bind_rows(weighted_parts)
  fit <- weighted_period_contrast(weighted_data, weighted_data$analysis_weight)
  diagnostics <- bind_rows(lapply(weighted_parts, function(part) {
    rake_fit <- attr(part, "rake_fit")
    tibble(
      adjustment = label,
      window = as.character(unique(part$window)),
      n = nrow(part),
      effective_n = effective_sample_size(part$analysis_weight),
      weight_min = min(part$analysis_weight),
      weight_p01 = quantile(part$analysis_weight, 0.01, names = FALSE),
      weight_median = median(part$analysis_weight),
      weight_p99 = quantile(part$analysis_weight, 0.99, names = FALSE),
      weight_max = max(part$analysis_weight),
      converged = rake_fit$converged,
      iterations = rake_fit$iterations,
      max_margin_error = rake_fit$max_error,
      winsorized = winsorized
    )
  }))
  balance <- bind_rows(lapply(weighted_parts, function(part) {
    balance_table(
      part,
      part$analysis_weight,
      variables,
      label,
      as.character(unique(part$window))
    )
  }))
  list(fit = fit, diagnostics = diagnostics, balance = balance, data = weighted_data)
}

write_result <- function(data, filename) {
  write.csv(data, file.path(output_dir, filename), row.names = FALSE, na = "")
}

# Input and missing-label audit ------------------------------------------

input_summary <- tibble(
  metric = c(
    "source_rows", "valid_trust_rows", "first_date", "last_date",
    "observed_dates", "exact_duplicate_rows"
  ),
  value = c(
    nrow(raw_data), nrow(analysis_data), as.character(min(analysis_data$Obs_Date)),
    as.character(max(analysis_data$Obs_Date)), n_distinct(analysis_data$Obs_Date),
    sum(duplicated(raw_data))
  )
)
write_result(input_summary, "input-summary.csv")

unavailable_audit <- bind_rows(lapply(
  c("Age", "Sex", "Ethnicity", "BirthCountry", "Nationality", "Language", "Student", "Employment"),
  function(variable) {
    raw_data |>
      mutate(
        year = format(as.Date(Obs_Date), "%Y"),
        status = case_when(
          .data[[variable]] == "DATA_EXPIRED" ~ "DATA_EXPIRED",
          .data[[variable]] == "CONSENT_REVOKED" ~ "CONSENT_REVOKED",
          is.na(.data[[variable]]) | .data[[variable]] == "" ~ "Blank/NA",
          TRUE ~ "Available"
        )
      ) |>
      count(year, status, name = "n") |>
      mutate(variable = variable, .before = 1)
  }
))
write_result(unavailable_audit, "unavailable-labels-by-year.csv")

# Proposition 1: endpoint and specification sensitivities ----------------

endpoint_grid <- bind_rows(lapply(c(60, 90, 120, 180), function(width) {
  bind_rows(lapply(c("original", "daily"), function(phase) {
    window_data <- make_window_data(analysis_data, width, phase)
    bind_rows(lapply(c("respondent", "equal_date"), function(weighting) {
      weights <- if (weighting == "respondent") rep(1, nrow(window_data)) else date_equal_weights(window_data)
      fit <- weighted_period_contrast(window_data, weights)
      bind_cols(
        tibble(width = width, phase = phase, weighting = weighting),
        fit$contrast
      ) |>
        mutate(
          beginning_n = sum(window_data$window == "Beginning"),
          end_n = sum(window_data$window == "End"),
          beginning_dates = n_distinct(window_data$Obs_Date[window_data$window == "Beginning"]),
          end_dates = n_distinct(window_data$Obs_Date[window_data$window == "End"])
        )
    }))
  }))
}))
write_result(endpoint_grid, "proposition1-endpoint-sensitivity.csv")

primary_window <- make_window_data(analysis_data, 90, "original")
daily_window <- make_window_data(analysis_data, 90, "daily")

core_variables <- c("age_group", "sex", "party5")
expanded_variables <- c(
  "age_group", "sex", "party5", "ethnicity5", "birth_region",
  "nationality_region", "language_group", "student2", "employment4"
)

composition_results <- list()
composition_diagnostics <- list()
composition_balance <- list()
composition_variable_selection <- list()
same_row_comparisons <- list()
adjustment_decompositions <- list()

for (scope in c("original", "daily")) {
  scope_data <- if (scope == "original") primary_window else daily_window

  unweighted <- weighted_period_contrast(scope_data)
  composition_results[[length(composition_results) + 1]] <- bind_cols(
    tibble(scope = scope, adjustment = "Unweighted", winsorized = FALSE),
    unweighted$contrast
  )

  for (definition in c("core", "expanded")) {
    requested_variables <- if (definition == "core") core_variables else expanded_variables
    variables <- supported_margin_variables(scope_data, requested_variables)
    composition_variable_selection[[length(composition_variable_selection) + 1]] <- tibble(
      scope = scope,
      definition = definition,
      variable = requested_variables,
      retained = requested_variables %in% variables,
      reason = if_else(
        requested_variables %in% variables,
        "Retained",
        "At least one pooled category lacked support in an endpoint complete-case sample"
      )
    )
    target_data <- scope_data |>
      filter(complete.cases(across(all_of(variables))))
    targets <- margin_targets(target_data, variables)
    for (win in c(FALSE, TRUE)) {
      label <- paste0("Internal ", definition)
      fit <- fit_raked_contrast(scope_data, variables, targets, label, winsorized = win)
      same_rows_unweighted <- weighted_period_contrast(fit$data)
      composition_results[[length(composition_results) + 1]] <- bind_cols(
        tibble(scope = scope, adjustment = label, winsorized = win),
        fit$fit$contrast
      )
      composition_diagnostics[[length(composition_diagnostics) + 1]] <- fit$diagnostics |>
        mutate(scope = scope, .before = 1)
      composition_balance[[length(composition_balance) + 1]] <- fit$balance |>
        mutate(scope = scope, winsorized = win, .before = 1)
      same_row_comparisons[[length(same_row_comparisons) + 1]] <- bind_rows(
        bind_cols(
          tibble(scope = scope, adjustment = label, winsorized = win, estimate_type = "Full-sample unweighted"),
          unweighted$contrast
        ) |>
          mutate(
            beginning_n = sum(scope_data$window == "Beginning"),
            end_n = sum(scope_data$window == "End"),
            row_id_sum = sum(scope_data$row_id),
            row_id_sum_squares = sum(scope_data$row_id^2)
          ),
        bind_cols(
          tibble(scope = scope, adjustment = label, winsorized = win, estimate_type = "Same-row unweighted"),
          same_rows_unweighted$contrast
        ) |>
          mutate(
            beginning_n = sum(fit$data$window == "Beginning"),
            end_n = sum(fit$data$window == "End"),
            row_id_sum = sum(fit$data$row_id),
            row_id_sum_squares = sum(fit$data$row_id^2)
          ),
        bind_cols(
          tibble(scope = scope, adjustment = label, winsorized = win, estimate_type = "Adjusted"),
          fit$fit$contrast
        ) |>
          mutate(
            beginning_n = sum(fit$data$window == "Beginning"),
            end_n = sum(fit$data$window == "End"),
            row_id_sum = sum(fit$data$row_id),
            row_id_sum_squares = sum(fit$data$row_id^2)
          )
      )
      adjustment_decompositions[[length(adjustment_decompositions) + 1]] <- tibble(
        scope = scope,
        adjustment = label,
        winsorized = win,
        full_sample_unweighted = unweighted$contrast$estimate,
        same_row_unweighted = same_rows_unweighted$contrast$estimate,
        adjusted = fit$fit$contrast$estimate,
        row_restriction_component = same_rows_unweighted$contrast$estimate - unweighted$contrast$estimate,
        reweighting_component = fit$fit$contrast$estimate - same_rows_unweighted$contrast$estimate,
        total_change_from_reference = fit$fit$contrast$estimate - unweighted$contrast$estimate,
        beginning_full_n = sum(scope_data$window == "Beginning"),
        end_full_n = sum(scope_data$window == "End"),
        beginning_same_row_n = sum(fit$data$window == "Beginning"),
        end_same_row_n = sum(fit$data$window == "End"),
        same_row_id_sum = sum(fit$data$row_id),
        same_row_id_sum_squares = sum(fit$data$row_id^2)
      )
    }
  }
}

census_targets_raw <- read.csv(census_target_path, stringsAsFactors = FALSE, check.names = FALSE)
census_variables <- c("age_sex", "ethnicity5", "birth_region")
census_targets <- list(
  setNames(
    census_targets_raw$proportion[census_targets_raw$dimension == "age_sex"],
    census_targets_raw$category[census_targets_raw$dimension == "age_sex"]
  ),
  setNames(
    census_targets_raw$proportion[census_targets_raw$dimension == "race_ethnicity"],
    census_targets_raw$category[census_targets_raw$dimension == "race_ethnicity"]
  ),
  setNames(
    census_targets_raw$proportion[census_targets_raw$dimension == "nativity"],
    census_targets_raw$category[census_targets_raw$dimension == "nativity"]
  )
)

for (scope in c("original", "daily")) {
  scope_data <- if (scope == "original") primary_window else daily_window
  for (win in c(FALSE, TRUE)) {
    fit <- fit_raked_contrast(
      scope_data,
      census_variables,
      census_targets,
      "Census calibrated",
      winsorized = win
    )
    full_unweighted <- weighted_period_contrast(scope_data)
    same_rows_unweighted <- weighted_period_contrast(fit$data)
    composition_results[[length(composition_results) + 1]] <- bind_cols(
      tibble(scope = scope, adjustment = "Census calibrated", winsorized = win),
      fit$fit$contrast
    )
    composition_diagnostics[[length(composition_diagnostics) + 1]] <- fit$diagnostics |>
      mutate(scope = scope, .before = 1)
    composition_balance[[length(composition_balance) + 1]] <- fit$balance |>
      mutate(scope = scope, winsorized = win, .before = 1)
    same_row_comparisons[[length(same_row_comparisons) + 1]] <- bind_rows(
      bind_cols(
        tibble(scope = scope, adjustment = "Census calibrated", winsorized = win, estimate_type = "Full-sample unweighted"),
        full_unweighted$contrast
      ) |>
        mutate(
          beginning_n = sum(scope_data$window == "Beginning"),
          end_n = sum(scope_data$window == "End"),
          row_id_sum = sum(scope_data$row_id),
          row_id_sum_squares = sum(scope_data$row_id^2)
        ),
      bind_cols(
        tibble(scope = scope, adjustment = "Census calibrated", winsorized = win, estimate_type = "Same-row unweighted"),
        same_rows_unweighted$contrast
      ) |>
        mutate(
          beginning_n = sum(fit$data$window == "Beginning"),
          end_n = sum(fit$data$window == "End"),
          row_id_sum = sum(fit$data$row_id),
          row_id_sum_squares = sum(fit$data$row_id^2)
        ),
      bind_cols(
        tibble(scope = scope, adjustment = "Census calibrated", winsorized = win, estimate_type = "Adjusted"),
        fit$fit$contrast
      ) |>
        mutate(
          beginning_n = sum(fit$data$window == "Beginning"),
          end_n = sum(fit$data$window == "End"),
          row_id_sum = sum(fit$data$row_id),
          row_id_sum_squares = sum(fit$data$row_id^2)
        )
    )
    adjustment_decompositions[[length(adjustment_decompositions) + 1]] <- tibble(
      scope = scope,
      adjustment = "Census calibrated",
      winsorized = win,
      full_sample_unweighted = full_unweighted$contrast$estimate,
      same_row_unweighted = same_rows_unweighted$contrast$estimate,
      adjusted = fit$fit$contrast$estimate,
      row_restriction_component = same_rows_unweighted$contrast$estimate - full_unweighted$contrast$estimate,
      reweighting_component = fit$fit$contrast$estimate - same_rows_unweighted$contrast$estimate,
      total_change_from_reference = fit$fit$contrast$estimate - full_unweighted$contrast$estimate,
      beginning_full_n = sum(scope_data$window == "Beginning"),
      end_full_n = sum(scope_data$window == "End"),
      beginning_same_row_n = sum(fit$data$window == "Beginning"),
      end_same_row_n = sum(fit$data$window == "End"),
      same_row_id_sum = sum(fit$data$row_id),
      same_row_id_sum_squares = sum(fit$data$row_id^2)
    )
  }
}

composition_results <- bind_rows(composition_results)
composition_diagnostics <- bind_rows(composition_diagnostics)
composition_balance <- bind_rows(composition_balance)
composition_variable_selection <- bind_rows(composition_variable_selection)
write_result(composition_results, "proposition1-composition-adjustment.csv")
write_result(composition_diagnostics, "composition-weight-diagnostics.csv")
write_result(composition_balance, "composition-balance.csv")
write_result(composition_variable_selection, "composition-variable-selection.csv")
same_row_comparisons <- bind_rows(same_row_comparisons)
adjustment_decompositions <- bind_rows(adjustment_decompositions)
write_result(same_row_comparisons, "proposition1-same-row-comparisons.csv")
write_result(adjustment_decompositions, "proposition1-adjustment-decomposition.csv")

spline_sensitivity <- bind_rows(lapply(3:6, function(df_value) {
  model <- glm(trust ~ ns(day, df = df_value), family = binomial(), data = analysis_data)
  vcov_matrix <- cluster_vcov(model, analysis_data)
  newdata <- tibble(day = c(0, as.integer(series_end - series_start)))
  contrast <- probability_linear_contrast(model, vcov_matrix, newdata, c(-1, 1))
  bind_cols(tibble(df = df_value), contrast)
}))
write_result(spline_sensitivity, "proposition1-spline-sensitivity.csv")

# Probability-scale age and sex gap changes ------------------------------

gap_change <- function(data, group_variable, low_group, high_group, width, phase = "original") {
  window_data <- make_window_data(data, width, phase) |>
    filter(.data[[group_variable]] %in% c(low_group, high_group)) |>
    mutate(group = factor(.data[[group_variable]], levels = c(low_group, high_group)))
  model <- glm(trust ~ window * group, family = binomial(), data = window_data)
  vcov_matrix <- cluster_vcov(model, window_data)
  newdata <- expand.grid(
    window = factor(c("Beginning", "End"), levels = c("Beginning", "End")),
    group = factor(c(low_group, high_group), levels = c(low_group, high_group))
  ) |>
    as_tibble()
  # expand.grid order: Beginning-low, End-low, Beginning-high, End-high.
  contrast <- probability_linear_contrast(model, vcov_matrix, newdata, c(1, -1, -1, 1))
  contrast90 <- probability_linear_contrast(model, vcov_matrix, newdata, c(1, -1, -1, 1), level = 0.90)
  bind_cols(
    contrast,
    tibble(conf90_low = contrast90$conf_low, conf90_high = contrast90$conf_high),
    tibble(
      width = width,
      phase = phase,
      group_variable = group_variable,
      low_group = low_group,
      high_group = high_group,
      n = nrow(window_data)
    )
  )
}

gap_sensitivity <- bind_rows(lapply(c(60, 90, 120, 180), function(width) {
  bind_rows(
    gap_change(analysis_data, "age_group", "18–24", "65+", width),
    gap_change(analysis_data, "sex", "Male", "Female", width)
  )
})) |>
  mutate(
    equivalent_3pp = conf90_low > -0.03 & conf90_high < 0.03,
    equivalent_5pp = conf90_low > -0.05 & conf90_high < 0.05,
    equivalent_10pp = conf90_low > -0.10 & conf90_high < 0.10
  )
write_result(gap_sensitivity, "age-sex-gap-change.csv")

group_spline_sensitivity <- bind_rows(lapply(3:6, function(df_value) {
  bind_rows(lapply(list(
    list(variable = "age_group", data = analysis_data |> filter(!is.na(age_group))),
    list(variable = "sex", data = analysis_data |> filter(!is.na(sex)))
  ), function(spec) {
    formula <- as.formula(paste0("trust ~ ", spec$variable, " * ns(day, df = ", df_value, ")"))
    model <- glm(formula, family = binomial(), data = spec$data)
    vcov_matrix <- cluster_vcov(model, spec$data)
    test <- joint_interaction_test(model, vcov_matrix)
    bind_cols(tibble(group_variable = spec$variable, df = df_value), test)
  }))
}))
write_result(group_spline_sensitivity, "age-sex-spline-sensitivity.csv")

# Proposition 4: election-window and partisan-definition sensitivities ----

fit_election_spec <- function(data, width, partisan_group) {
  selected <- switch(
    partisan_group,
    Combined = data |> filter(democrat_type %in% c("Identifier", "Leaner")),
    Identifier = data |> filter(democrat_type == "Identifier"),
    Leaner = data |> filter(democrat_type == "Leaner")
  )
  selected <- selected |>
    filter(
      Obs_Date >= election_date - width,
      Obs_Date <= election_date + width,
      Obs_Date != election_date
    ) |>
    mutate(
      event_day = as.integer(Obs_Date - election_date),
      period = factor(if_else(event_day > 0, "After", "Before"), levels = c("Before", "After"))
    )

  direct_model <- glm(trust ~ period, family = binomial(), data = selected)
  direct_vcov <- cluster_vcov(direct_model, selected)
  direct_newdata <- tibble(period = factor(c("Before", "After"), levels = c("Before", "After")))
  direct <- probability_linear_contrast(direct_model, direct_vcov, direct_newdata, c(-1, 1))
  direct_levels <- predict_probability(direct_model, direct_vcov, direct_newdata) |>
    mutate(n = c(sum(selected$period == "Before"), sum(selected$period == "After")))

  segmented_model <- glm(trust ~ event_day * period, family = binomial(), data = selected)
  segmented_vcov <- cluster_vcov(segmented_model, selected)
  jump_newdata <- tibble(
    event_day = c(0, 0),
    period = factor(c("Before", "After"), levels = c("Before", "After"))
  )
  jump <- probability_linear_contrast(segmented_model, segmented_vcov, jump_newdata, c(-1, 1))
  slope_term <- grep("event_day:period", names(coef(segmented_model)), fixed = TRUE)
  slope_se <- sqrt(diag(segmented_vcov)[slope_term])
  slope_change <- coef(segmented_model)[slope_term]

  list(
    summary = bind_cols(
      tibble(
        width = width,
        partisan_group = partisan_group,
        before_n = sum(selected$period == "Before"),
        after_n = sum(selected$period == "After"),
        before_dates = n_distinct(selected$Obs_Date[selected$period == "Before"]),
        after_dates = n_distinct(selected$Obs_Date[selected$period == "After"]),
        before_estimate = direct_levels$estimate[1],
        after_estimate = direct_levels$estimate[2]
      ),
      direct |>
        rename_with(~paste0("period_", .x)),
      jump |>
        rename_with(~paste0("jump_", .x)),
      tibble(
        slope_change_log_odds = unname(slope_change),
        slope_change_se = unname(slope_se),
        slope_change_p = 2 * pnorm(-abs(slope_change / slope_se))
      )
    ),
    data = selected,
    segmented_model = segmented_model,
    segmented_vcov = segmented_vcov
  )
}

election_fits <- lapply(c(28, 35, 42, 44), function(width) {
  lapply(c("Combined", "Identifier", "Leaner"), function(group) {
    fit_election_spec(analysis_data, width, group)
  })
}) |>
  unlist(recursive = FALSE)
election_sensitivity <- bind_rows(lapply(election_fits, `[[`, "summary"))
write_result(election_sensitivity, "proposition4-sensitivity.csv")

# Moving-block bootstrap for nearby-date dependence ----------------------

moving_block_positions <- function(n, block_length) {
  starts <- seq_len(max(1, n - block_length + 1))
  sampled <- integer()
  while (length(sampled) < n) {
    start <- sample(starts, 1)
    sampled <- c(sampled, start:min(start + block_length - 1, n))
  }
  sampled[seq_len(n)]
}

prepare_daily_counts <- function(data, period_variable, group_variable = NULL, group_levels = NULL) {
  periods <- levels(data[[period_variable]])
  setNames(lapply(periods, function(period) {
    part <- data[data[[period_variable]] == period, , drop = FALSE]
    calendar <- seq(min(part$Obs_Date), max(part$Obs_Date), by = "day")
    if (is.null(group_variable)) {
      observed <- part |>
        group_by(Obs_Date) |>
        summarise(successes = sum(trust), n = n(), .groups = "drop")
      full <- tibble(Obs_Date = calendar) |>
        left_join(observed, by = "Obs_Date") |>
        mutate(successes = replace_na(successes, 0), n = replace_na(n, 0))
      return(list(successes = full$successes, n = full$n))
    }
    part <- part[!is.na(part[[group_variable]]) & part[[group_variable]] %in% group_levels, , drop = FALSE]
    observed <- part |>
      mutate(group = .data[[group_variable]]) |>
      group_by(Obs_Date, group) |>
      summarise(successes = sum(trust), n = n(), .groups = "drop")
    full <- expand_grid(Obs_Date = calendar, group = group_levels) |>
      left_join(observed, by = c("Obs_Date", "group")) |>
      mutate(successes = replace_na(successes, 0), n = replace_na(n, 0))
    list(
      successes = xtabs(successes ~ Obs_Date + group, full),
      n = xtabs(n ~ Obs_Date + group, full)
    )
  }), periods)
}

bootstrap_period_difference <- function(daily_counts, block_length, group_levels = NULL) {
  estimates <- lapply(daily_counts, function(part) {
    n_days <- if (is.null(dim(part$n))) length(part$n) else nrow(part$n)
    positions <- moving_block_positions(n_days, block_length)
    if (is.null(group_levels)) {
      return(sum(part$successes[positions]) / sum(part$n[positions]))
    }
    successes <- colSums(part$successes[positions, , drop = FALSE])
    totals <- colSums(part$n[positions, , drop = FALSE])
    probabilities <- successes / totals
    unname(probabilities[group_levels[2]] - probabilities[group_levels[1]])
  })
  unname(estimates[[2]] - estimates[[1]])
}

set.seed(20261218)
bootstrap_replicates <- 2000L
block_results <- list()
bootstrap_window <- daily_window

for (block_length in c(7, 14, 28)) {
  for (statistic in c("overall", "age_gap", "sex_gap")) {
    if (statistic == "overall") {
      daily_counts <- prepare_daily_counts(bootstrap_window, "window")
      group_levels <- NULL
    } else {
      group_variable <- if (statistic == "age_gap") "age_group" else "sex"
      group_levels <- if (statistic == "age_gap") c("18–24", "65+") else c("Male", "Female")
      daily_counts <- prepare_daily_counts(bootstrap_window, "window", group_variable, group_levels)
    }
    values <- replicate(
      bootstrap_replicates,
      bootstrap_period_difference(daily_counts, block_length, group_levels)
    )
    block_results[[length(block_results) + 1]] <- tibble(
      proposition = c(overall = "P1", age_gap = "P2", sex_gap = "P3")[[statistic]],
      estimand = statistic,
      window = 90,
      phase = "daily",
      block_length = block_length,
      replicates = bootstrap_replicates,
      successful = sum(is.finite(values)),
      estimate_boot_mean = mean(values, na.rm = TRUE),
      conf_low = quantile(values, 0.025, na.rm = TRUE, names = FALSE),
      conf_high = quantile(values, 0.975, na.rm = TRUE, names = FALSE)
    )
  }
  election_data_44 <- fit_election_spec(analysis_data, 44, "Combined")$data
  election_daily_counts <- prepare_daily_counts(election_data_44, "period")
  values <- replicate(
    bootstrap_replicates,
    bootstrap_period_difference(election_daily_counts, block_length)
  )
  block_results[[length(block_results) + 1]] <- tibble(
    proposition = "P4",
    estimand = "combined_after_before",
    window = 44,
    phase = "election",
    block_length = block_length,
    replicates = bootstrap_replicates,
    successful = sum(is.finite(values)),
    estimate_boot_mean = mean(values, na.rm = TRUE),
    conf_low = quantile(values, 0.025, na.rm = TRUE, names = FALSE),
    conf_high = quantile(values, 0.975, na.rm = TRUE, names = FALSE)
  )
}
block_results <- bind_rows(block_results)
write_result(block_results, "moving-block-bootstrap.csv")

# What exact-date measurement contributes --------------------------------

floor_date_base <- function(date, unit) {
  if (unit == "day") return(date)
  if (unit == "week") {
    weekday <- as.integer(format(date, "%u"))
    return(date - (weekday - 1))
  }
  if (unit == "month") return(as.Date(format(date, "%Y-%m-01")))
  month <- as.integer(format(date, "%m"))
  quarter_month <- ((month - 1) %/% 3) * 3 + 1
  as.Date(sprintf("%s-%02d-01", format(date, "%Y"), quarter_month))
}

add_months_start <- function(date, months) {
  year <- as.integer(format(date, "%Y"))
  month_zero <- as.integer(format(date, "%m")) - 1L + months
  new_year <- year + month_zero %/% 12L
  new_month <- month_zero %% 12L + 1L
  as.Date(sprintf("%04d-%02d-01", new_year, new_month))
}

calendar_bin_end <- function(bin_start, unit) {
  if (unit == "day") return(bin_start)
  if (unit == "week") return(bin_start + 6L)
  if (unit == "month") return(add_months_start(bin_start, 1L) - 1L)
  add_months_start(bin_start, 3L) - 1L
}

clip_date <- function(date, lower = series_start, upper = series_end) {
  as.Date(
    pmin(pmax(as.numeric(date), as.numeric(lower)), as.numeric(upper)),
    origin = "1970-01-01"
  )
}

representative_bin_date <- function(bin_start, unit, coding) {
  if (unit == "day") return(bin_start)
  clipped_start <- clip_date(bin_start)
  clipped_end <- clip_date(calendar_bin_end(bin_start, unit))
  if (coding == "start") return(clipped_start)
  if (coding == "end") return(clipped_end)
  # For an even number of included dates, use the earlier central date.
  clipped_start + floor(as.integer(clipped_end - clipped_start) / 2)
}

resolutions <- c("day", "week", "month", "quarter")
bin_codings <- c("start", "midpoint", "end")

observed_daily <- analysis_data |>
  group_by(Obs_Date) |>
  summarise(successes = sum(trust), n = n(), .groups = "drop") |>
  arrange(Obs_Date)

temporal_support <- bind_rows(lapply(bin_codings, function(coding) {
  bind_rows(lapply(resolutions, function(unit) {
    bin_starts <- sort(unique(floor_date_base(observed_daily$Obs_Date, unit)))
    encoded_dates <- representative_bin_date(bin_starts, unit, coding)
    tibble(
      coding = coding,
      resolution = unit,
      support_start = min(encoded_dates),
      support_end = max(encoded_dates)
    )
  }))
})) |>
  group_by(coding) |>
  mutate(
    common_start = max(support_start),
    common_end = min(support_end),
    common_days = as.integer(common_end - common_start) + 1L
  ) |>
  ungroup()

stopifnot(all(temporal_support$common_start <= temporal_support$common_end))
write_result(temporal_support, "temporal-resolution-support-audit.csv")

weighted_tabulate <- function(index, weights, nbins) {
  output <- numeric(nbins)
  grouped <- rowsum(weights, group = index, reorder = FALSE)
  output[as.integer(rownames(grouped))] <- grouped[, 1]
  output
}

build_temporal_spec <- function(unit, coding, df_value, common_start, common_end) {
  observed_bin_start <- floor_date_base(observed_daily$Obs_Date, unit)
  bin_starts <- sort(unique(observed_bin_start))
  bin_index <- match(observed_bin_start, bin_starts)
  encoded_dates <- representative_bin_date(bin_starts, unit, coding)
  encoded_day <- as.integer(encoded_dates - series_start)
  boundary_knots <- range(encoded_day)
  basis <- ns(encoded_day, df = df_value, Boundary.knots = boundary_knots)
  x <- cbind(`(Intercept)` = 1, basis)

  grid_dates <- seq(common_start, common_end, by = "day")
  grid_day <- as.integer(grid_dates - series_start)
  prediction_x <- cbind(`(Intercept)` = 1, predict(basis, grid_day))

  original_n <- weighted_tabulate(bin_index, observed_daily$n, length(bin_starts))
  first_dates <- as.Date(
    as.numeric(tapply(observed_daily$Obs_Date, bin_index, min)),
    origin = "1970-01-01"
  )
  last_dates <- as.Date(
    as.numeric(tapply(observed_daily$Obs_Date, bin_index, max)),
    origin = "1970-01-01"
  )

  list(
    resolution = unit,
    coding = coding,
    df = df_value,
    bin_starts = bin_starts,
    encoded_dates = encoded_dates,
    encoded_day = encoded_day,
    bin_index = bin_index,
    x = x,
    prediction_x = prediction_x,
    grid_dates = grid_dates,
    original_n = original_n,
    first_dates = first_dates,
    last_dates = last_dates
  )
}

fit_temporal_spec <- function(
  spec,
  daily_successes = observed_daily$successes,
  daily_totals = observed_daily$n
) {
  successes <- weighted_tabulate(
    spec$bin_index,
    daily_successes,
    length(spec$bin_starts)
  )
  totals <- weighted_tabulate(
    spec$bin_index,
    daily_totals,
    length(spec$bin_starts)
  )
  response <- ifelse(totals > 0, successes / totals, 0)

  fit <- tryCatch(
    suppressWarnings(glm.fit(
      x = spec$x,
      y = response,
      weights = totals,
      family = binomial()
    )),
    error = function(e) NULL
  )
  if (is.null(fit) || !isTRUE(fit$converged) || any(!is.finite(fit$coefficients))) {
    return(list(success = FALSE, steepest_date = as.Date(NA), summary = NULL))
  }

  predictions <- plogis(drop(spec$prediction_x %*% fit$coefficients))
  changes <- c(NA_real_, diff(predictions))
  # which.min returns the earliest date in an exact tie.
  steepest_index <- which.min(replace(changes, !is.finite(changes), Inf))
  steepest_date <- spec$grid_dates[steepest_index]
  bin_mixes_election <- spec$first_dates < election_date & spec$last_dates > election_date

  list(
    success = TRUE,
    steepest_date = steepest_date,
    summary = tibble(
      resolution = spec$resolution,
      coding = spec$coding,
      df = spec$df,
      time_points = length(spec$bin_starts),
      median_respondents_per_point = median(spec$original_n),
      maximum_calendar_span_days = max(as.integer(spec$last_dates - spec$first_dates)) + 1L,
      support_start = min(spec$encoded_dates),
      support_end = max(spec$encoded_dates),
      common_start = min(spec$grid_dates),
      common_end = max(spec$grid_dates),
      fitted_start = predictions[1],
      fitted_end = tail(predictions, 1),
      fitted_end_minus_start = tail(predictions, 1) - predictions[1],
      steepest_daily_change_date = steepest_date,
      steepest_daily_change = changes[steepest_index],
      bins_mixing_pre_and_post_election = sum(bin_mixes_election)
    )
  )
}

# Preserve exact round-two point estimates as a regression audit. Those values
# used start-coded bins and searched the full respondent-date span, including
# beyond the support of the last quarterly encoded date.
legacy_resolution_results <- bind_rows(lapply(resolutions, function(unit) {
  data <- analysis_data |>
    mutate(
      bin_date = floor_date_base(Obs_Date, unit),
      bin_day = as.integer(bin_date - series_start)
    )
  model <- glm(trust ~ ns(bin_day, df = 4), family = binomial(), data = data)
  grid <- tibble(
    bin_day = 0:as.integer(series_end - series_start),
    Obs_Date = series_start + bin_day
  )
  estimates <- predict(model, newdata = grid, type = "response")
  changes <- c(NA_real_, diff(estimates))
  steepest_index <- which.min(replace(changes, !is.finite(changes), Inf))
  tibble(
    resolution = unit,
    coding = "legacy start",
    search_start = series_start,
    search_end = series_end,
    last_encoded_date = max(data$bin_date),
    steepest_daily_change_date = grid$Obs_Date[steepest_index],
    steepest_daily_change = changes[steepest_index]
  )
}))
write_result(legacy_resolution_results, "temporal-resolution-legacy-audit.csv")

temporal_sensitivity <- list()
temporal_specs <- list()
for (coding_value in bin_codings) {
  support_row <- temporal_support |>
    filter(.data$coding == .env$coding_value) |>
    slice(1)
  for (df_value in 3:6) {
    key <- paste(coding_value, df_value, sep = "_")
    temporal_specs[[key]] <- setNames(lapply(resolutions, function(unit) {
      build_temporal_spec(
        unit,
        coding_value,
        df_value,
        support_row$common_start,
        support_row$common_end
      )
    }), resolutions)
    specification_results <- bind_rows(lapply(temporal_specs[[key]], function(spec) {
      fit_temporal_spec(spec)$summary
    }))
    stopifnot(nrow(specification_results) == length(resolutions))
    daily_date <- specification_results$steepest_daily_change_date[
      specification_results$resolution == "day"
    ]
    quarterly_date <- specification_results$steepest_daily_change_date[
      specification_results$resolution == "quarter"
    ]
    specification_results$daily_minus_quarterly_days <- as.integer(daily_date - quarterly_date)
    temporal_sensitivity[[length(temporal_sensitivity) + 1]] <- specification_results
  }
}
temporal_sensitivity <- bind_rows(temporal_sensitivity)
resolution_results <- temporal_sensitivity |>
  filter(coding == "midpoint", df == 4)
stopifnot(nrow(resolution_results) == 4L)
write_result(temporal_sensitivity, "temporal-resolution-sensitivity.csv")
write_result(resolution_results, "temporal-resolution-point-estimates.csv")
write_result(resolution_results, "temporal-resolution-comparison.csv")

# Paired moving-block uncertainty for the primary midpoint, four-df model.
calendar_dates <- seq(series_start, series_end, by = "day")
observed_calendar_index <- match(observed_daily$Obs_Date, calendar_dates)
primary_specs <- temporal_specs[["midpoint_4"]]
bootstrap_replicates_resolution <- 2000L
resolution_bootstrap <- list()
set.seed(20261219)

# A fixed-design residual block bootstrap preserves the fitted temporal trend.
# Standardized date-level residuals are resampled in calendar blocks and added
# to the fitted daily counts at their original target dates. One pseudo-dataset
# is then aggregated and refit at all four resolutions, making contrasts paired.
daily_spec <- primary_specs[["day"]]
daily_response <- observed_daily$successes / observed_daily$n
daily_baseline_fit <- glm.fit(
  x = daily_spec$x,
  y = daily_response,
  weights = observed_daily$n,
  family = binomial()
)
stopifnot(isTRUE(daily_baseline_fit$converged), all(is.finite(daily_baseline_fit$coefficients)))
daily_fitted_probability <- plogis(drop(daily_spec$x %*% daily_baseline_fit$coefficients))
daily_scale <- sqrt(observed_daily$n * daily_fitted_probability * (1 - daily_fitted_probability))
observed_pearson_residual <- (
  observed_daily$successes - observed_daily$n * daily_fitted_probability
) / daily_scale
observed_pearson_residual <- observed_pearson_residual - mean(observed_pearson_residual)
calendar_residual <- numeric(length(calendar_dates))
calendar_residual[observed_calendar_index] <- observed_pearson_residual

for (block_length in c(7L, 14L, 28L)) {
  message("Temporal-resolution bootstrap: ", block_length, "-day blocks")
  replicate_rows <- vector("list", bootstrap_replicates_resolution)
  for (replicate_id in seq_len(bootstrap_replicates_resolution)) {
    sampled_positions <- moving_block_positions(length(calendar_dates), block_length)
    sampled_residual <- calendar_residual[sampled_positions][observed_calendar_index]
    pseudo_successes <- round(
      observed_daily$n * daily_fitted_probability + sampled_residual * daily_scale
    )
    pseudo_successes <- pmin(observed_daily$n, pmax(0, pseudo_successes))
    fitted <- lapply(
      primary_specs,
      fit_temporal_spec,
      daily_successes = pseudo_successes,
      daily_totals = observed_daily$n
    )
    successful <- vapply(fitted, `[[`, logical(1), "success")
    fitted_dates <- as.Date(
      vapply(fitted, function(x) as.numeric(x$steepest_date), numeric(1)),
      origin = "1970-01-01"
    )
    names(fitted_dates) <- names(primary_specs)
    replicate_rows[[replicate_id]] <- tibble(
      block_length = block_length,
      replicate = replicate_id,
      successful = all(successful),
      day_date = fitted_dates[["day"]],
      week_date = fitted_dates[["week"]],
      month_date = fitted_dates[["month"]],
      quarter_date = fitted_dates[["quarter"]],
      daily_minus_quarterly_days = as.integer(fitted_dates[["day"]] - fitted_dates[["quarter"]])
    )
  }
  resolution_bootstrap[[length(resolution_bootstrap) + 1]] <- bind_rows(replicate_rows)
}
resolution_bootstrap <- bind_rows(resolution_bootstrap)
write_result(resolution_bootstrap, "temporal-resolution-bootstrap.csv")

summarize_bootstrap_dates <- function(data, column, resolution_label) {
  values <- as.numeric(data[[column]])
  values <- values[is.finite(values)]
  point_date <- resolution_results$steepest_daily_change_date[
    resolution_results$resolution == resolution_label
  ]
  tibble(
    statistic = "steepest date",
    resolution = resolution_label,
    units = "calendar date",
    estimate_date = as.character(point_date),
    median_date = as.character(as.Date(median(values), origin = "1970-01-01")),
    conf_low_date = as.character(as.Date(quantile(values, 0.025, names = FALSE), origin = "1970-01-01")),
    conf_high_date = as.character(as.Date(quantile(values, 0.975, names = FALSE), origin = "1970-01-01")),
    estimate_days = NA_real_,
    median_days = NA_real_,
    conf_low_days = NA_real_,
    conf_high_days = NA_real_,
    lower_boundary_percent = mean(values == as.numeric(min(primary_specs[[resolution_label]]$grid_dates) + 1L)) * 100,
    upper_boundary_percent = mean(values == as.numeric(max(primary_specs[[resolution_label]]$grid_dates))) * 100,
    successful = length(values)
  )
}

resolution_bootstrap_summary <- bind_rows(lapply(c(7L, 14L, 28L), function(block_value) {
  block_data <- resolution_bootstrap |>
    filter(.data$block_length == .env$block_value)
  date_rows <- bind_rows(lapply(resolutions, function(unit) {
    summarize_bootstrap_dates(block_data, paste0(unit, "_date"), unit)
  }))
  differences <- block_data$daily_minus_quarterly_days
  differences <- differences[is.finite(differences)]
  point_difference <- unique(resolution_results$daily_minus_quarterly_days)
  bind_rows(
    date_rows,
    tibble(
      statistic = "daily minus quarterly",
      resolution = "day-quarter",
      units = "days",
      estimate_date = NA_character_,
      median_date = NA_character_,
      conf_low_date = NA_character_,
      conf_high_date = NA_character_,
      estimate_days = point_difference,
      median_days = median(differences),
      conf_low_days = quantile(differences, 0.025, names = FALSE),
      conf_high_days = quantile(differences, 0.975, names = FALSE),
      lower_boundary_percent = NA_real_,
      upper_boundary_percent = NA_real_,
      successful = length(differences)
    )
  ) |>
    mutate(
      block_length = block_value,
      replicates = bootstrap_replicates_resolution,
      .before = 1
    )
}))
write_result(resolution_bootstrap_summary, "temporal-resolution-bootstrap-summary.csv")

# Primary models retained for figures and manuscript inline values --------

time_model <- glm(trust ~ ns(day, df = 4), family = binomial(), data = analysis_data)
time_vcov <- cluster_vcov(time_model, analysis_data)
time_grid <- tibble(day = sort(unique(c(seq(0, max(analysis_data$day), by = 3), max(analysis_data$day))))) |>
  mutate(Obs_Date = series_start + day)
time_predictions <- predict_probability(time_model, time_vcov, time_grid)

primary_endpoint_fit <- weighted_period_contrast(primary_window)
window_estimates <- primary_endpoint_fit$estimates
window_difference <- primary_endpoint_fit$contrast

age_data <- analysis_data |> filter(!is.na(age_group)) |> mutate(age_group = droplevels(age_group))
age_model <- glm(trust ~ age_group * ns(day, df = 4), family = binomial(), data = age_data)
age_vcov <- cluster_vcov(age_model, age_data)
age_interaction_test <- joint_interaction_test(age_model, age_vcov)
age_pooled_model <- glm(trust ~ age_group, family = binomial(), data = age_data)
age_pooled_vcov <- cluster_vcov(age_pooled_model, age_data)
age_levels <- levels(age_data$age_group)
age_pooled_estimates <- predict_probability(
  age_pooled_model,
  age_pooled_vcov,
  tibble(age_group = factor(age_levels, levels = age_levels))
) |>
  mutate(n = as.integer(table(age_data$age_group)[as.character(age_group)]))
oldest_youngest_difference <- probability_linear_contrast(
  age_pooled_model,
  age_pooled_vcov,
  tibble(age_group = factor(c("18–24", "65+"), levels = age_levels)),
  c(-1, 1)
)

age_descriptive <- age_pooled_estimates |>
  transmute(
    measure = "age",
    group = as.character(age_group),
    estimate,
    conf_low,
    conf_high,
    n
  )

sex_data <- analysis_data |> filter(!is.na(sex)) |> mutate(sex = factor(sex, levels = c("Male", "Female")))
sex_model <- glm(trust ~ sex * ns(day, df = 4), family = binomial(), data = sex_data)
sex_vcov <- cluster_vcov(sex_model, sex_data)
sex_interaction_test <- joint_interaction_test(sex_model, sex_vcov)
sex_pooled_model <- glm(trust ~ sex, family = binomial(), data = sex_data)
sex_pooled_vcov <- cluster_vcov(sex_pooled_model, sex_data)
sex_levels <- levels(sex_data$sex)
sex_pooled_estimates <- predict_probability(
  sex_pooled_model,
  sex_pooled_vcov,
  tibble(sex = factor(sex_levels, levels = sex_levels))
) |>
  mutate(n = as.integer(table(sex_data$sex)[as.character(sex)]))
female_male_difference <- probability_linear_contrast(
  sex_pooled_model,
  sex_pooled_vcov,
  tibble(sex = factor(c("Male", "Female"), levels = sex_levels)),
  c(-1, 1)
)

sex_descriptive <- sex_pooled_estimates |>
  transmute(
    measure = "sex",
    group = as.character(sex),
    estimate,
    conf_low,
    conf_high,
    n
  )

overall_descriptive <- tibble(
  measure = "overall",
  group = "All valid responses",
  estimate = mean(analysis_data$trust),
  conf_low = binom.test(sum(analysis_data$trust), nrow(analysis_data))$conf.int[1],
  conf_high = binom.test(sum(analysis_data$trust), nrow(analysis_data))$conf.int[2],
  n = nrow(analysis_data)
)
write_result(
  bind_rows(overall_descriptive, age_descriptive, sex_descriptive),
  "descriptive-levels.csv"
)

primary_election_fit <- fit_election_spec(analysis_data, 44, "Combined")

primary_summary <- bind_rows(
  tibble(
    proposition = "P1",
    estimand = "90-day end minus beginning",
    estimate = window_difference$estimate,
    conf_low = window_difference$conf_low,
    conf_high = window_difference$conf_high,
    n = nrow(primary_window)
  ),
  tibble(
    proposition = "P2",
    estimand = "all-series 65+ minus 18–24",
    estimate = oldest_youngest_difference$estimate,
    conf_low = oldest_youngest_difference$conf_low,
    conf_high = oldest_youngest_difference$conf_high,
    n = nrow(age_data)
  ),
  tibble(
    proposition = "P3",
    estimand = "all-series female minus male",
    estimate = female_male_difference$estimate,
    conf_low = female_male_difference$conf_low,
    conf_high = female_male_difference$conf_high,
    n = nrow(sex_data)
  ),
  primary_election_fit$summary |>
    transmute(
      proposition = "P4",
      estimand = "44-day after minus before, combined Democrats",
      estimate = period_estimate,
      conf_low = period_conf_low,
      conf_high = period_conf_high,
      n = before_n + after_n
    )
)
write_result(primary_summary, "primary-summary.csv")

# Source-row duplicate sensitivity ---------------------------------------

# The public file has no respondent identifier, so exact duplicate rows could
# be distinct respondents with identical released values. Primary analyses
# therefore retain every released row. This sensitivity removes only the later
# copy of each exact duplicate row and verifies that the four headline
# contrasts are not driven by that choice.
analysis_unique <- analysis_data |>
  filter(!duplicated(raw_data)[row_id])

unique_window <- make_window_data(analysis_unique, 90, "original")
unique_p1 <- weighted_period_contrast(unique_window)$contrast

unique_age <- analysis_unique |>
  filter(!is.na(age_group)) |>
  mutate(age_group = droplevels(age_group))
unique_age_model <- glm(trust ~ age_group, family = binomial(), data = unique_age)
unique_age_contrast <- probability_linear_contrast(
  unique_age_model,
  cluster_vcov(unique_age_model, unique_age),
  tibble(age_group = factor(c("18–24", "65+"), levels = levels(unique_age$age_group))),
  c(-1, 1)
)

unique_sex <- analysis_unique |>
  filter(!is.na(sex)) |>
  mutate(sex = factor(sex, levels = c("Male", "Female")))
unique_sex_model <- glm(trust ~ sex, family = binomial(), data = unique_sex)
unique_sex_contrast <- probability_linear_contrast(
  unique_sex_model,
  cluster_vcov(unique_sex_model, unique_sex),
  tibble(sex = factor(c("Male", "Female"), levels = levels(unique_sex$sex))),
  c(-1, 1)
)

unique_p4 <- fit_election_spec(analysis_unique, 44, "Combined")$summary

duplicate_sensitivity <- bind_rows(
  primary_summary |> mutate(dataset = "All released rows"),
  tibble(
    proposition = "P1",
    estimand = "90-day end minus beginning",
    estimate = unique_p1$estimate,
    conf_low = unique_p1$conf_low,
    conf_high = unique_p1$conf_high,
    n = nrow(unique_window),
    dataset = "Later exact copies removed"
  ),
  tibble(
    proposition = "P2",
    estimand = "all-series 65+ minus 18–24",
    estimate = unique_age_contrast$estimate,
    conf_low = unique_age_contrast$conf_low,
    conf_high = unique_age_contrast$conf_high,
    n = nrow(unique_age),
    dataset = "Later exact copies removed"
  ),
  tibble(
    proposition = "P3",
    estimand = "all-series female minus male",
    estimate = unique_sex_contrast$estimate,
    conf_low = unique_sex_contrast$conf_low,
    conf_high = unique_sex_contrast$conf_high,
    n = nrow(unique_sex),
    dataset = "Later exact copies removed"
  ),
  unique_p4 |>
    transmute(
      proposition = "P4",
      estimand = "44-day after minus before, combined Democrats",
      estimate = period_estimate,
      conf_low = period_conf_low,
      conf_high = period_conf_high,
      n = before_n + after_n,
      dataset = "Later exact copies removed"
    )
) |>
  select(dataset, everything())
write_result(duplicate_sensitivity, "duplicate-row-sensitivity.csv")

# Session record ----------------------------------------------------------

session_lines <- sub("[[:space:]]+$", "", capture.output(sessionInfo()))
writeLines(session_lines, file.path(output_dir, "session-info.txt"))

message("Round 3 analysis complete. Results written to ", output_dir)
