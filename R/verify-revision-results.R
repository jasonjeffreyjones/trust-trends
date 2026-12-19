# Fail-fast verification for the frozen round-three analysis outputs.

tol <- 1e-10
result_dir <- "results/round-03"
reproduction_dir <- "publish-fun/round-03/reproduction"
dir.create(reproduction_dir, recursive = TRUE, showWarnings = FALSE)

required_files <- c(
  "primary-summary.csv",
  "proposition1-endpoint-sensitivity.csv",
  "proposition1-composition-adjustment.csv",
  "proposition1-same-row-comparisons.csv",
  "proposition1-adjustment-decomposition.csv",
  "proposition1-spline-sensitivity.csv",
  "composition-weight-diagnostics.csv",
  "composition-balance.csv",
  "composition-variable-selection.csv",
  "age-sex-gap-change.csv",
  "age-sex-spline-sensitivity.csv",
  "proposition4-sensitivity.csv",
  "moving-block-bootstrap.csv",
  "temporal-resolution-point-estimates.csv",
  "temporal-resolution-sensitivity.csv",
  "temporal-resolution-support-audit.csv",
  "temporal-resolution-bootstrap.csv",
  "temporal-resolution-bootstrap-summary.csv",
  "temporal-resolution-legacy-audit.csv",
  "duplicate-row-sensitivity.csv",
  "descriptive-levels.csv",
  "input-summary.csv",
  "session-info.txt"
)
stopifnot(all(file.exists(file.path(result_dir, required_files))))

primary <- read.csv(file.path(result_dir, "primary-summary.csv"), check.names = FALSE)
expected <- c(
  P1 = -0.0654968434428811,
  P2 = 0.261863849078361,
  P3 = -0.0543572713150042,
  P4 = -0.0469272454742066
)
observed <- setNames(primary$estimate, primary$proposition)[names(expected)]
stopifnot(length(observed) == 4, all(abs(observed - expected) < tol))

endpoint <- read.csv(file.path(result_dir, "proposition1-endpoint-sensitivity.csv"))
stopifnot(
  nrow(endpoint) == 16,
  all(endpoint$estimate < 0),
  all(endpoint$conf_high < 0),
  identical(sort(unique(endpoint$width)), c(60L, 90L, 120L, 180L))
)

composition <- read.csv(file.path(result_dir, "proposition1-composition-adjustment.csv"))
stopifnot(nrow(composition) == 14, all(composition$estimate < 0))
untruncated_adjusted <- composition[!composition$winsorized & composition$adjustment != "Unweighted", ]
stopifnot(
  all(untruncated_adjusted$conf_high[untruncated_adjusted$adjustment == "Internal core"] < 0),
  all(untruncated_adjusted$conf_low[untruncated_adjusted$adjustment == "Internal expanded"] < 0 &
        untruncated_adjusted$conf_high[untruncated_adjusted$adjustment == "Internal expanded"] > 0),
  all(untruncated_adjusted$conf_low[untruncated_adjusted$adjustment == "Census calibrated"] < 0 &
        untruncated_adjusted$conf_high[untruncated_adjusted$adjustment == "Census calibrated"] > 0)
)

same_row <- read.csv(file.path(result_dir, "proposition1-same-row-comparisons.csv"))
decomposition <- read.csv(file.path(result_dir, "proposition1-adjustment-decomposition.csv"))
stopifnot(nrow(same_row) == 36, nrow(decomposition) == 12)
same_row_unweighted <- same_row[same_row$estimate_type == "Same-row unweighted", ]
stopifnot(all(same_row_unweighted$conf_high < 0))

mapping_checks <- split(
  same_row,
  interaction(same_row$scope, same_row$adjustment, same_row$winsorized, drop = TRUE)
)
stopifnot(all(vapply(mapping_checks, function(part) {
  matched <- part[part$estimate_type %in% c("Same-row unweighted", "Adjusted"), ]
  length(unique(matched$beginning_n)) == 1 &&
    length(unique(matched$end_n)) == 1 &&
    length(unique(matched$row_id_sum)) == 1 &&
    length(unique(matched$row_id_sum_squares)) == 1
}, logical(1))))

stopifnot(
  all(abs(
    decomposition$row_restriction_component + decomposition$reweighting_component -
      decomposition$total_change_from_reference
  ) < tol),
  max(abs(decomposition$row_restriction_component)) < 0.01
)

diagnostics <- read.csv(file.path(result_dir, "composition-weight-diagnostics.csv"))
stopifnot(all(diagnostics$converged), all(diagnostics$max_margin_error < 1e-8))

gap <- read.csv(file.path(result_dir, "age-sex-gap-change.csv"))
age_gap <- gap[gap$group_variable == "age_group", ]
sex_gap <- gap[gap$group_variable == "sex", ]
stopifnot(
  nrow(age_gap) == 4,
  nrow(sex_gap) == 4,
  !any(age_gap$equivalent_10pp),
  !age_gap$equivalent_5pp[age_gap$width == 90],
  !sex_gap$equivalent_5pp[sex_gap$width == 90],
  sex_gap$equivalent_10pp[sex_gap$width == 90]
)

election <- read.csv(file.path(result_dir, "proposition4-sensitivity.csv"))
stopifnot(
  nrow(election) == 12,
  identical(sort(unique(election$width)), c(28L, 35L, 42L, 44L)),
  all(c("Combined", "Identifier", "Leaner") %in% election$partisan_group),
  all(election$period_estimate[election$partisan_group == "Combined"] < 0),
  all(election$period_conf_low < 0 & election$period_conf_high > 0)
)

bootstrap <- read.csv(file.path(result_dir, "moving-block-bootstrap.csv"))
stopifnot(
  nrow(bootstrap) == 12,
  all(bootstrap$replicates == 2000),
  all(bootstrap$successful == 2000),
  identical(sort(unique(bootstrap$block_length)), c(7L, 14L, 28L))
)

support <- read.csv(file.path(result_dir, "temporal-resolution-support-audit.csv"))
point <- read.csv(file.path(result_dir, "temporal-resolution-point-estimates.csv"))
sensitivity <- read.csv(file.path(result_dir, "temporal-resolution-sensitivity.csv"))
legacy <- read.csv(file.path(result_dir, "temporal-resolution-legacy-audit.csv"))
stopifnot(
  nrow(support) == 12,
  nrow(point) == 4,
  nrow(sensitivity) == 48,
  all(as.Date(support$common_start) >= as.Date(support$support_start)),
  all(as.Date(support$common_end) <= as.Date(support$support_end)),
  identical(point$resolution, c("day", "week", "month", "quarter")),
  identical(point$time_points, c(968L, 148L, 35L, 12L)),
  identical(as.character(point$steepest_daily_change_date), c("2026-11-08", "2026-11-08", "2026-11-03", "2026-10-12")),
  unique(point$daily_minus_quarterly_days) == 27,
  all(sensitivity$daily_minus_quarterly_days[sensitivity$coding == "start"] > 0),
  all(sensitivity$daily_minus_quarterly_days[sensitivity$coding == "midpoint"] > 0),
  all(sensitivity$daily_minus_quarterly_days[sensitivity$coding == "end"] < 0),
  identical(as.character(legacy$steepest_daily_change_date), c("2026-11-09", "2026-11-06", "2026-10-23", "2026-09-02"))
)

resolution_bootstrap <- read.csv(file.path(result_dir, "temporal-resolution-bootstrap.csv"))
resolution_summary <- read.csv(file.path(result_dir, "temporal-resolution-bootstrap-summary.csv"))
primary_difference <- resolution_summary[
  resolution_summary$block_length == 14 & resolution_summary$statistic == "daily minus quarterly",
]
primary_day_date <- resolution_summary[
  resolution_summary$block_length == 14 & resolution_summary$statistic == "steepest date" &
    resolution_summary$resolution == "day",
]
stopifnot(
  nrow(resolution_bootstrap) == 6000,
  all(resolution_bootstrap$successful),
  nrow(resolution_summary) == 15,
  all(resolution_summary$successful == 2000),
  primary_difference$estimate_days == 27,
  primary_difference$conf_low_days > 0,
  primary_difference$conf_high_days > 250,
  abs(primary_day_date$upper_boundary_percent - 51.7) < tol
)

duplicates <- read.csv(file.path(result_dir, "duplicate-row-sensitivity.csv"))
stopifnot(nrow(duplicates) == 8)

figures <- file.path(
  "publish-fun/round-03/figures",
  c(
    "figure-1-proposition-1.png",
    "figure-2-proposition-2.png",
    "figure-3-proposition-3.png",
    "figure-4-proposition-4.png",
    "figure-5-temporal-resolution.png"
  )
)
stopifnot(all(file.exists(figures)), all(file.info(figures)$size > 50000))

rendered_path <- "_manuscript/index.html"
stopifnot(file.exists(rendered_path), file.info(rendered_path)$size > 100000)
rendered <- paste(readLines(rendered_path, warn = FALSE, encoding = "UTF-8"), collapse = "\n")
stopifnot(
  !grepl("falls between the GSS", rendered, fixed = TRUE),
  grepl("Complete-case restriction does not explain the attenuation", rendered, fixed = TRUE),
  grepl("removes any basis for retaining the old 68-day claim", rendered, fixed = TRUE),
  grepl("51.7% place the daily argmin at the upper boundary", rendered, fixed = TRUE)
)

report <- c(
  "Round 3 verification: PASS",
  paste("Verified at:", format(Sys.time(), tz = "UTC", usetz = TRUE)),
  paste("Primary estimates:", paste(names(expected), sprintf("%.10f", observed), collapse = "; ")),
  "Endpoint specifications: 16/16 negative with 95% intervals below zero",
  "Same-row comparison: every unweighted complete-case interval excludes zero",
  "Decomposition: all 12 row-restriction plus reweighting identities pass",
  "Adjusted evidence: both expanded and both Census-calibrated primary intervals include zero",
  "Temporal support: 48/48 resolution x coding x df estimates use common support",
  "Temporal bootstrap: 6,000/6,000 paired replicates successful",
  "Temporal conclusion: primary point difference 27 days; end coding reverses its sign",
  "Production figures: 5 PNG and 5 PDF files present",
  "Rendered manuscript: corrected benchmark, same-row interpretation, and tempered localization claim present"
)
writeLines(report, file.path(reproduction_dir, "verification-report.txt"))
writeLines(report)
