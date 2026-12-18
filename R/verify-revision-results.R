# Fail-fast verification for the frozen round-two analysis outputs.

tol <- 1e-10
result_dir <- "results/round-02"

required_files <- c(
  "primary-summary.csv",
  "proposition1-endpoint-sensitivity.csv",
  "proposition1-composition-adjustment.csv",
  "proposition1-spline-sensitivity.csv",
  "composition-weight-diagnostics.csv",
  "composition-balance.csv",
  "composition-variable-selection.csv",
  "age-sex-gap-change.csv",
  "age-sex-spline-sensitivity.csv",
  "proposition4-sensitivity.csv",
  "moving-block-bootstrap.csv",
  "temporal-resolution-comparison.csv",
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

resolution <- read.csv(file.path(result_dir, "temporal-resolution-comparison.csv"))
stopifnot(
  identical(resolution$resolution, c("day", "week", "month", "quarter")),
  identical(resolution$time_points, c(968L, 148L, 35L, 12L))
)

duplicates <- read.csv(file.path(result_dir, "duplicate-row-sensitivity.csv"))
stopifnot(nrow(duplicates) == 8)

figures <- file.path(
  "publish-fun/round-02/figures",
  c(
    "figure-1-proposition-1.png",
    "figure-2-proposition-2.png",
    "figure-3-proposition-3.png",
    "figure-4-proposition-4.png",
    "figure-5-temporal-resolution.png"
  )
)
stopifnot(all(file.exists(figures)), all(file.info(figures)$size > 50000))
stopifnot(file.exists("_manuscript/index.html"), file.info("_manuscript/index.html")$size > 100000)

report <- c(
  "Round 2 verification: PASS",
  paste("Verified at:", format(Sys.time(), tz = "UTC", usetz = TRUE)),
  paste("Primary estimates:", paste(names(expected), sprintf("%.10f", observed), collapse = "; ")),
  "Endpoint specifications: 16/16 negative with 95% intervals below zero",
  "Election specifications: 12/12 present (4 windows x 3 partisan definitions)",
  "Moving-block bootstrap: 12/12 specifications have 2,000 successful replicates",
  "Production figures: 5 PNG files present",
  "Rendered manuscript: present"
)
writeLines(report, "publish-fun/round-02/reproduction/verification-report.txt")
writeLines(report)
