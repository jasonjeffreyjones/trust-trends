# Reproducible analysis and visualization for the Results section.

suppressPackageStartupMessages({
  library(dplyr)
  library(ggplot2)
  library(patchwork)
  library(sandwich)
  library(scales)
  library(splines)
})

options(scipen = 999)

data_path <- "data/jjjp-ai-support-daily-2026-12-15.csv"
trusting_response <- "Most people can be trusted."
cautious_response <- "You can't be too careful in dealing with people."
series_start <- as.Date("2024-02-16")
series_end <- as.Date("2026-12-15")
election_date <- as.Date("2026-11-03")

raw_data <- read.csv(
  data_path,
  colClasses = "character",
  check.names = FALSE,
  stringsAsFactors = FALSE
)

analysis_data <- raw_data |>
  mutate(
    Obs_Date = as.Date(Obs_Date),
    valid_trust = Generalized_Trust %in% c(trusting_response, cautious_response),
    trust = as.integer(Generalized_Trust == trusting_response),
    day = as.integer(Obs_Date - series_start),
    age_numeric = suppressWarnings(as.numeric(Age)),
    age_group = cut(
      age_numeric,
      breaks = c(18, 25, 35, 45, 55, 65, Inf),
      right = FALSE,
      include.lowest = TRUE,
      labels = c("18–24", "25–34", "35–44", "45–54", "55–64", "65+")
    ),
    sex = factor(
      ifelse(Sex %in% c("Female", "Male"), Sex, NA_character_),
      levels = c("Male", "Female")
    ),
    party = case_when(
      Party_1 == "Democrat" ~ "Democrat",
      Party_1 == "Republican" ~ "Republican",
      Party_2 == "Lean Democratic" ~ "Democrat",
      Party_2 == "Lean Republican" ~ "Republican",
      TRUE ~ Party_1
    )
  ) |>
  filter(valid_trust) |>
  select(-valid_trust)

# Cluster-robust inference and probability-scale prediction helpers --------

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

predict_probability <- function(model, vcov_matrix, newdata) {
  x <- new_model_matrix(model, newdata)
  eta <- drop(x %*% coef(model))
  se_eta <- sqrt(pmax(0, rowSums((x %*% vcov_matrix) * x)))

  bind_cols(
    newdata,
    tibble(
      estimate = plogis(eta),
      conf_low = plogis(eta - 1.96 * se_eta),
      conf_high = plogis(eta + 1.96 * se_eta)
    )
  )
}

probability_contrast <- function(model, vcov_matrix, newdata_a, newdata_b) {
  xa <- new_model_matrix(model, newdata_a)
  xb <- new_model_matrix(model, newdata_b)
  pa <- plogis(drop(xa %*% coef(model)))
  pb <- plogis(drop(xb %*% coef(model)))
  gradient <- pa * (1 - pa) * xa - pb * (1 - pb) * xb
  estimate <- unname(pa - pb)
  std_error <- sqrt(drop(gradient %*% vcov_matrix %*% t(gradient)))
  z_value <- estimate / std_error

  tibble(
    estimate = estimate,
    std_error = std_error,
    conf_low = estimate - 1.96 * std_error,
    conf_high = estimate + 1.96 * std_error,
    statistic = z_value,
    p_value = 2 * pnorm(-abs(z_value))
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

add_wilson_interval <- function(summary_data) {
  z <- qnorm(0.975)
  summary_data |>
    mutate(
      denominator = 1 + z^2 / n,
      center = (estimate + z^2 / (2 * n)) / denominator,
      half_width = z * sqrt(estimate * (1 - estimate) / n + z^2 / (4 * n^2)) / denominator,
      conf_low = pmax(0, center - half_width),
      conf_high = pmin(1, center + half_width)
    ) |>
    select(-denominator, -center, -half_width)
}

pct <- function(x, accuracy = 0.1) {
  scales::percent(x, accuracy = accuracy)
}

pp <- function(x, accuracy = 0.1) {
  paste0(scales::number(100 * x, accuracy = accuracy), " percentage points")
}

p_text <- function(x) {
  ifelse(x < 0.001, "< .001", paste0("= ", sub("^0", "", sprintf("%.3f", x))))
}

wrap_note <- function(x, width = 150) {
  paste(strwrap(x, width = width), collapse = "\n")
}

# Shared visual design -----------------------------------------------------

ink <- "#23343B"
muted_ink <- "#5D6B70"
grid_color <- "#DDE4E6"
overall_color <- "#007C83"
begin_color <- "#D99100"
end_color <- "#6A3D9A"
age_color <- "#3569A8"
sex_colors <- c("Male" = "#0072B2", "Female" = "#C03A77")
election_color <- "#6A3D9A"

theme_article <- theme_minimal(base_size = 11) +
  theme(
    plot.title = element_text(face = "bold", size = 16, color = ink, margin = margin(b = 5)),
    plot.subtitle = element_text(size = 10.5, color = muted_ink, lineheight = 1.1, margin = margin(b = 11)),
    plot.caption = element_text(size = 8.2, color = muted_ink, hjust = 0, lineheight = 1.05, margin = margin(t = 10)),
    plot.caption.position = "plot",
    plot.title.position = "plot",
    axis.title = element_text(face = "bold", color = ink),
    axis.text = element_text(color = ink),
    panel.grid.minor = element_blank(),
    panel.grid.major = element_line(color = grid_color, linewidth = 0.35),
    legend.position = "top",
    legend.justification = "left",
    legend.title = element_blank(),
    strip.text = element_text(face = "bold", color = ink),
    strip.background = element_rect(fill = "#EFF3F4", color = NA),
    plot.margin = margin(10, 14, 10, 10)
  )

# Proposition 1: beginning versus end -------------------------------------

beginning_end_data <- analysis_data |>
  filter(
    Obs_Date <= series_start + 89 |
      Obs_Date >= series_end - 89
  ) |>
  mutate(
    window = factor(
      ifelse(Obs_Date <= series_start + 89, "Beginning", "End"),
      levels = c("Beginning", "End")
    )
  )

window_model <- glm(trust ~ window, family = binomial, data = beginning_end_data)
window_vcov <- cluster_vcov(window_model, beginning_end_data)
window_newdata <- tibble(
  window = factor(c("Beginning", "End"), levels = levels(beginning_end_data$window))
)
window_estimates <- predict_probability(window_model, window_vcov, window_newdata) |>
  mutate(
    n = as.integer(table(beginning_end_data$window)[as.character(window)]),
    label = c("Feb 16–May 15, 2024", "Sep 17–Dec 15, 2026")
  )

window_difference <- probability_contrast(
  window_model,
  window_vcov,
  tibble(window = factor("End", levels = levels(beginning_end_data$window))),
  tibble(window = factor("Beginning", levels = levels(beginning_end_data$window)))
)

time_model <- glm(trust ~ ns(day, df = 4), family = binomial, data = analysis_data)
time_vcov <- cluster_vcov(time_model, analysis_data)
time_grid <- tibble(
  day = sort(unique(c(
    seq(min(analysis_data$day), max(analysis_data$day), by = 3),
    max(analysis_data$day)
  )))
) |>
  mutate(Obs_Date = series_start + day)
time_predictions <- predict_probability(time_model, time_vcov, time_grid)

forecast_date <- as.Date("2027-12-15")
forecast_day <- as.integer(forecast_date - series_start)
overall_forecast <- predict_probability(
  time_model,
  time_vcov,
  tibble(day = forecast_day)
)

monthly_overall <- analysis_data |>
  mutate(month = as.Date(cut(Obs_Date, "month"))) |>
  group_by(month) |>
  summarise(n = n(), successes = sum(trust), estimate = mean(trust), .groups = "drop") |>
  add_wilson_interval() |>
  mutate(plot_date = month + 14)

overall_time_panel <- ggplot() +
  annotate(
    "rect",
    xmin = series_start,
    xmax = series_start + 89,
    ymin = -Inf,
    ymax = Inf,
    fill = begin_color,
    alpha = 0.08
  ) +
  annotate(
    "rect",
    xmin = series_end - 89,
    xmax = series_end,
    ymin = -Inf,
    ymax = Inf,
    fill = end_color,
    alpha = 0.07
  ) +
  geom_ribbon(
    data = time_predictions,
    aes(x = Obs_Date, ymin = conf_low, ymax = conf_high),
    fill = overall_color,
    alpha = 0.16
  ) +
  geom_line(
    data = time_predictions,
    aes(x = Obs_Date, y = estimate),
    color = overall_color,
    linewidth = 1.15
  ) +
  geom_linerange(
    data = monthly_overall,
    aes(x = plot_date, ymin = conf_low, ymax = conf_high),
    color = alpha(ink, 0.42),
    linewidth = 0.35
  ) +
  geom_point(
    data = monthly_overall,
    aes(x = plot_date, y = estimate, size = n),
    shape = 21,
    fill = "white",
    color = ink,
    stroke = 0.45,
    alpha = 0.9
  ) +
  annotate(
    "text",
    x = series_start + 44,
    y = 0.515,
    label = "Beginning\n90 days",
    color = begin_color,
    fontface = "bold",
    size = 3.1
  ) +
  annotate(
    "text",
    x = series_end - 44,
    y = 0.515,
    label = "Ending\n90 days",
    color = end_color,
    fontface = "bold",
    size = 3.1
  ) +
  scale_x_date(date_breaks = "6 months", date_labels = "%b\n%Y", expand = expansion(mult = c(0.01, 0.01))) +
  scale_y_continuous(
    labels = label_percent(accuracy = 1),
    limits = c(0.20, 0.53),
    breaks = seq(0.20, 0.50, by = 0.05)
  ) +
  scale_size_continuous(range = c(1.4, 3.2), guide = "none") +
  labs(
    title = "A. Full series",
    subtitle = "Monthly observed proportions (points and Wilson intervals) and a flexible logistic trajectory (line and 95% CI)",
    x = NULL,
    y = "Choosing “most people can be trusted”"
  ) +
  theme_article

overall_window_panel <- ggplot(window_estimates, aes(x = window, y = estimate, color = window)) +
  geom_linerange(aes(ymin = conf_low, ymax = conf_high), linewidth = 1.1) +
  geom_point(size = 4) +
  geom_text(
    aes(label = paste0(pct(estimate), "\n(n = ", scales::comma(n), ")")),
    nudge_y = 0.035,
    color = ink,
    fontface = "bold",
    size = 3.2,
    lineheight = 0.95
  ) +
  annotate(
    "text",
    x = 1.5,
    y = 0.475,
    label = paste0(
      "End − beginning\n",
      scales::number(100 * window_difference$estimate, accuracy = 0.1, suffix = " pp"),
      "\n95% CI ",
      scales::number(100 * window_difference$conf_low, accuracy = 0.1),
      " to ",
      scales::number(100 * window_difference$conf_high, accuracy = 0.1),
      " pp"
    ),
    color = ink,
    size = 3.1,
    lineheight = 1.0
  ) +
  scale_color_manual(values = c("Beginning" = begin_color, "End" = end_color), guide = "none") +
  scale_y_continuous(
    labels = label_percent(accuracy = 1),
    limits = c(0.25, 0.50),
    breaks = seq(0.25, 0.45, by = 0.05)
  ) +
  scale_x_discrete(labels = c("Beginning" = "Beginning\n90 days", "End" = "Ending\n90 days")) +
  labs(
    title = "B. Prespecified comparison",
    subtitle = "Window proportions with date-clustered 95% CIs",
    x = NULL,
    y = NULL
  ) +
  theme_article +
  theme(panel.grid.major.x = element_blank())

figure_overall <- (overall_time_panel | overall_window_panel) +
  plot_layout(widths = c(2.25, 1)) +
  plot_annotation(
    title = "Generalized trust was 6.5 percentage points lower in the ending window",
    subtitle = "The direct endpoint contrast and the flexible full-series trajectory point in the same downward direction.",
    caption = wrap_note(paste0(
      "Source: AI Daily by Jason Jeffrey Jones Productions, Feb. 16, 2024–Dec. 15, 2026. ",
      "Notes: Trust is the share choosing ‘Most people can be trusted’ rather than ‘You can't be too careful.’ ",
      "Monthly intervals are Wilson intervals; model intervals use standard errors clustered by observation date. Full-series n = 11,291."
    )),
    theme = theme_article
  )

# Proposition 2: age differences and stability ----------------------------

age_data <- analysis_data |>
  filter(!is.na(age_group)) |>
  mutate(age_group = droplevels(age_group))

age_model <- glm(
  trust ~ age_group * ns(day, df = 4),
  family = binomial,
  data = age_data
)
age_vcov <- cluster_vcov(age_model, age_data)
age_interaction_test <- joint_interaction_test(age_model, age_vcov)

age_pooled_model <- glm(trust ~ age_group, family = binomial, data = age_data)
age_pooled_vcov <- cluster_vcov(age_pooled_model, age_data)
age_levels <- levels(age_data$age_group)
age_pooled_estimates <- predict_probability(
  age_pooled_model,
  age_pooled_vcov,
  tibble(age_group = factor(age_levels, levels = age_levels))
) |>
  mutate(n = as.integer(table(age_data$age_group)[as.character(age_group)]))

oldest_youngest_difference <- probability_contrast(
  age_pooled_model,
  age_pooled_vcov,
  tibble(age_group = factor("65+", levels = age_levels)),
  tibble(age_group = factor("18–24", levels = age_levels))
)

age_grid <- expand.grid(
  day = sort(unique(c(
    seq(min(age_data$day), max(age_data$day), by = 7),
    max(age_data$day)
  ))),
  age_group = factor(age_levels, levels = age_levels)
) |>
  as_tibble() |>
  mutate(Obs_Date = series_start + day)
age_predictions <- predict_probability(age_model, age_vcov, age_grid)

quarterly_age <- age_data |>
  mutate(quarter = as.Date(cut(Obs_Date, "quarter"))) |>
  group_by(age_group, quarter) |>
  summarise(n = n(), successes = sum(trust), estimate = mean(trust), .groups = "drop") |>
  add_wilson_interval() |>
  mutate(plot_date = quarter + 45)

age_facet_labels <- age_pooled_estimates |>
  transmute(
    age_group,
    facet_label = paste0(
      age_group,
      "  |  all-series ",
      pct(estimate),
      "  |  n = ",
      scales::comma(n)
    )
  )

quarterly_age <- quarterly_age |>
  left_join(age_facet_labels, by = "age_group")
age_predictions <- age_predictions |>
  left_join(age_facet_labels, by = "age_group")

figure_age <- ggplot() +
  geom_ribbon(
    data = age_predictions,
    aes(x = Obs_Date, ymin = conf_low, ymax = conf_high),
    fill = age_color,
    alpha = 0.14
  ) +
  geom_line(
    data = age_predictions,
    aes(x = Obs_Date, y = estimate),
    color = age_color,
    linewidth = 0.9
  ) +
  geom_linerange(
    data = quarterly_age,
    aes(x = plot_date, ymin = conf_low, ymax = conf_high),
    color = alpha(ink, 0.45),
    linewidth = 0.35
  ) +
  geom_point(
    data = quarterly_age,
    aes(x = plot_date, y = estimate, size = n),
    shape = 21,
    fill = "white",
    color = ink,
    stroke = 0.4
  ) +
  facet_wrap(~facet_label, ncol = 3) +
  scale_x_date(date_breaks = "1 year", date_labels = "%Y", expand = expansion(mult = c(0.01, 0.01))) +
  scale_y_continuous(
    labels = label_percent(accuracy = 1),
    limits = c(0.05, 0.80),
    breaks = seq(0.10, 0.80, by = 0.10)
  ) +
  scale_size_continuous(range = c(1.2, 3.2), guide = "none") +
  labs(
    title = "Generalized trust increased strongly with age,\nwhile age-group trajectories broadly moved together",
    subtitle = paste0(
      "Points are observed calendar-quarter proportions with Wilson intervals; curves are group-specific flexible logistic fits with date-clustered 95% CIs.\n", 
      "The date-by-age interaction test was χ²(",
      age_interaction_test$degrees_freedom,
      ") = ",
      scales::number(age_interaction_test$statistic, accuracy = 0.01),
      ", p ",
      p_text(age_interaction_test$p_value),
      "."
    ),
    caption = wrap_note(paste0(
      "Source: AI Daily by Jason Jeffrey Jones Productions, Feb. 16, 2024–Dec. 15, 2026. ",
      "Notes: Facet percentages summarize the complete series; the fitted curves allow each age group its own nonlinear trajectory. ",
      "Age came from Prolific profiles. Seventy records without a numeric age and two records without a usable trust response are excluded; n = 11,221."
    )),
    x = NULL,
    y = "Choosing “most people can be trusted”"
  ) +
  theme_article +
  theme(legend.position = "none")

# Proposition 3: female versus male ---------------------------------------

sex_data <- analysis_data |>
  filter(!is.na(sex)) |>
  mutate(sex = droplevels(sex))

sex_model <- glm(
  trust ~ sex * ns(day, df = 4),
  family = binomial,
  data = sex_data
)
sex_vcov <- cluster_vcov(sex_model, sex_data)
sex_interaction_test <- joint_interaction_test(sex_model, sex_vcov)

sex_pooled_model <- glm(trust ~ sex, family = binomial, data = sex_data)
sex_pooled_vcov <- cluster_vcov(sex_pooled_model, sex_data)
sex_levels <- levels(sex_data$sex)
sex_pooled_estimates <- predict_probability(
  sex_pooled_model,
  sex_pooled_vcov,
  tibble(sex = factor(sex_levels, levels = sex_levels))
) |>
  mutate(n = as.integer(table(sex_data$sex)[as.character(sex)]))

female_male_difference <- probability_contrast(
  sex_pooled_model,
  sex_pooled_vcov,
  tibble(sex = factor("Female", levels = sex_levels)),
  tibble(sex = factor("Male", levels = sex_levels))
)

sex_grid <- expand.grid(
  day = sort(unique(c(
    seq(min(sex_data$day), max(sex_data$day), by = 7),
    max(sex_data$day)
  ))),
  sex = factor(sex_levels, levels = sex_levels)
) |>
  as_tibble() |>
  mutate(Obs_Date = series_start + day)
sex_predictions <- predict_probability(sex_model, sex_vcov, sex_grid)

sex_forecast <- predict_probability(
  sex_model,
  sex_vcov,
  tibble(
    day = forecast_day,
    sex = factor(sex_levels, levels = sex_levels)
  )
)

sex_forecast_difference <- probability_contrast(
  sex_model,
  sex_vcov,
  tibble(day = forecast_day, sex = factor("Female", levels = sex_levels)),
  tibble(day = forecast_day, sex = factor("Male", levels = sex_levels))
)

monthly_sex <- sex_data |>
  mutate(month = as.Date(cut(Obs_Date, "month"))) |>
  group_by(sex, month) |>
  summarise(n = n(), successes = sum(trust), estimate = mean(trust), .groups = "drop") |>
  add_wilson_interval() |>
  mutate(plot_date = month + 14)

sex_difference_grid <- tibble(
  day = sort(unique(c(
    seq(min(sex_data$day), max(sex_data$day), by = 7),
    max(sex_data$day)
  )))
) |>
  rowwise() |>
  mutate(
    contrast = list(probability_contrast(
      sex_model,
      sex_vcov,
      tibble(day = day, sex = factor("Female", levels = sex_levels)),
      tibble(day = day, sex = factor("Male", levels = sex_levels))
    ))
  ) |>
  tidyr::unnest(contrast) |>
  ungroup() |>
  mutate(Obs_Date = series_start + day)

sex_trajectory_panel <- ggplot() +
  geom_ribbon(
    data = sex_predictions,
    aes(x = Obs_Date, ymin = conf_low, ymax = conf_high, fill = sex),
    alpha = 0.13,
    color = NA
  ) +
  geom_line(
    data = sex_predictions,
    aes(x = Obs_Date, y = estimate, color = sex),
    linewidth = 1.0
  ) +
  geom_point(
    data = monthly_sex,
    aes(x = plot_date, y = estimate, color = sex),
    size = 1.35,
    alpha = 0.48
  ) +
  scale_color_manual(values = sex_colors) +
  scale_fill_manual(values = sex_colors) +
  scale_x_date(date_breaks = "6 months", date_labels = "%b\n%Y", expand = expansion(mult = c(0.01, 0.01))) +
  scale_y_continuous(
    labels = label_percent(accuracy = 1),
    limits = c(0.20, 0.52),
    breaks = seq(0.20, 0.50, by = 0.05)
  ) +
  labs(
    title = "A. Female and male trajectories",
    subtitle = "Monthly observed proportions (points) and flexible logistic fits (lines and 95% CIs)",
    x = NULL,
    y = "Choosing “most people can be trusted”"
  ) +
  theme_article

sex_difference_panel <- ggplot(sex_difference_grid, aes(x = Obs_Date, y = estimate)) +
  geom_hline(yintercept = 0, color = ink, linewidth = 0.5) +
  geom_ribbon(aes(ymin = conf_low, ymax = conf_high), fill = sex_colors[["Female"]], alpha = 0.15) +
  geom_line(color = sex_colors[["Female"]], linewidth = 1.0) +
  geom_hline(
    yintercept = female_male_difference$estimate,
    color = sex_colors[["Female"]],
    linetype = "dashed",
    linewidth = 0.7
  ) +
  annotate(
    "text",
    x = as.Date("2025-07-01"),
    y = -0.135,
    label = paste0(
      "All-series difference: ",
      scales::number(100 * female_male_difference$estimate, accuracy = 0.1, suffix = " pp")
    ),
    color = sex_colors[["Female"]],
    fontface = "bold",
    size = 3.1
  ) +
  scale_x_date(date_breaks = "6 months", date_labels = "%b\n%Y", expand = expansion(mult = c(0.01, 0.01))) +
  scale_y_continuous(
    labels = label_percent(accuracy = 1),
    limits = c(-0.16, 0.10),
    breaks = seq(-0.15, 0.10, by = 0.05)
  ) +
  labs(
    title = "B. Female minus male",
    subtitle = "Values below zero indicate lower trust among female respondents",
    x = NULL,
    y = NULL
  ) +
  theme_article +
  theme(
    legend.position = "none",
    plot.margin = margin(28, 14, 10, 10)
  )

figure_sex <- (sex_trajectory_panel / sex_difference_panel) +
  plot_layout(heights = c(1.45, 1)) +
  plot_annotation(
    title = "Female respondents reported less—not more—generalized trust than male respondents",
    subtitle = paste0(
      "Across the complete series, the female-minus-male difference was ",
      scales::number(100 * female_male_difference$estimate, accuracy = 0.1, suffix = " percentage points"),
      ". The trajectories did not clearly differ: χ²(",
      sex_interaction_test$degrees_freedom,
      ") = ",
      scales::number(sex_interaction_test$statistic, accuracy = 0.01),
      ", p ",
      p_text(sex_interaction_test$p_value),
      "."
    ),
    caption = wrap_note(paste0(
      "Source: AI Daily by Jason Jeffrey Jones Productions, Feb. 16, 2024–Dec. 15, 2026. ",
      "Notes: Sex labels come from Prolific profiles. The analysis includes records labeled Female or Male with a usable trust response. ",
      "Curves and the difference band use standard errors clustered by observation date; n = 11,122 (Female 6,174; Male 4,948)."
    )),
    theme = theme_article
  )

# Proposition 4: Democrats around the 2026 election -----------------------

election_data <- analysis_data |>
  filter(
    party == "Democrat",
    Obs_Date >= election_date - 42,
    Obs_Date <= election_date + 42,
    Obs_Date != election_date
  ) |>
  mutate(
    event_day = as.integer(Obs_Date - election_date),
    period = factor(ifelse(event_day > 0, "After", "Before"), levels = c("Before", "After"))
  )

election_period_model <- glm(trust ~ period, family = binomial, data = election_data)
election_period_vcov <- cluster_vcov(election_period_model, election_data)
election_period_levels <- levels(election_data$period)
election_period_estimates <- predict_probability(
  election_period_model,
  election_period_vcov,
  tibble(period = factor(election_period_levels, levels = election_period_levels))
) |>
  mutate(
    n = as.integer(table(election_data$period)[as.character(period)]),
    label = c("Sep 22–Nov 2", "Nov 4–Dec 15")
  )

election_period_difference <- probability_contrast(
  election_period_model,
  election_period_vcov,
  tibble(period = factor("After", levels = election_period_levels)),
  tibble(period = factor("Before", levels = election_period_levels))
)

segmented_model <- glm(trust ~ event_day * period, family = binomial, data = election_data)
segmented_vcov <- cluster_vcov(segmented_model, election_data)

election_jump <- probability_contrast(
  segmented_model,
  segmented_vcov,
  tibble(event_day = 0, period = factor("After", levels = election_period_levels)),
  tibble(event_day = 0, period = factor("Before", levels = election_period_levels))
)

segmented_interaction_index <- grep("event_day:period", names(coef(segmented_model)), fixed = TRUE)
segmented_slope_test <- tibble(
  statistic = coef(segmented_model)[segmented_interaction_index] /
    sqrt(diag(segmented_vcov)[segmented_interaction_index]),
  p_value = 2 * pnorm(-abs(statistic))
)

election_grid <- bind_rows(
  tibble(
    event_day = -42:-1,
    period = factor("Before", levels = election_period_levels)
  ),
  tibble(
    event_day = 1:42,
    period = factor("After", levels = election_period_levels)
  )
) |>
  mutate(Obs_Date = election_date + event_day)
election_predictions <- predict_probability(segmented_model, segmented_vcov, election_grid)

election_breaks <- c(-43, -36, -29, -22, -15, -8, 0, 7, 14, 21, 28, 35, 42)
election_midpoints <- c(-39, -32, -25, -18, -11, -4, 4, 11, 18, 25, 32, 39)
election_data <- election_data |>
  mutate(
    week_bin = cut(event_day, breaks = election_breaks, right = TRUE, labels = FALSE),
    week_midpoint = election_midpoints[week_bin]
  )

weekly_election <- election_data |>
  group_by(period, week_midpoint) |>
  summarise(n = n(), successes = sum(trust), estimate = mean(trust), .groups = "drop") |>
  add_wilson_interval() |>
  mutate(plot_date = election_date + week_midpoint)

election_trajectory_panel <- ggplot() +
  annotate(
    "rect",
    xmin = election_date - 42,
    xmax = election_date,
    ymin = -Inf,
    ymax = Inf,
    fill = "#E9EEF0",
    alpha = 0.65
  ) +
  geom_ribbon(
    data = election_predictions,
    aes(x = Obs_Date, ymin = conf_low, ymax = conf_high, group = period),
    fill = election_color,
    alpha = 0.13
  ) +
  geom_line(
    data = election_predictions,
    aes(x = Obs_Date, y = estimate, group = period),
    color = election_color,
    linewidth = 1.05
  ) +
  geom_linerange(
    data = weekly_election,
    aes(x = plot_date, ymin = conf_low, ymax = conf_high),
    color = alpha(ink, 0.60),
    linewidth = 0.5
  ) +
  geom_point(
    data = weekly_election,
    aes(x = plot_date, y = estimate, size = n),
    shape = 21,
    fill = "white",
    color = ink,
    stroke = 0.55
  ) +
  geom_vline(xintercept = election_date, color = ink, linewidth = 0.7) +
  annotate(
    "text",
    x = election_date,
    y = 0.665,
    label = "Election\nNov. 3",
    hjust = 0.5,
    vjust = 1,
    fontface = "bold",
    color = ink,
    size = 3.0
  ) +
  scale_x_date(date_breaks = "2 weeks", date_labels = "%b %d", expand = expansion(mult = c(0.01, 0.01))) +
  scale_y_continuous(
    labels = label_percent(accuracy = 1),
    limits = c(0.05, 0.68),
    breaks = seq(0.10, 0.60, by = 0.10)
  ) +
  scale_size_continuous(range = c(2.0, 4.0), guide = "none") +
  labs(
    title = "A. Local trajectory among Democrats",
    subtitle = "Seven-day observed proportions and Wilson intervals;\nsegmented logistic fits and date-clustered 95% CIs",
    x = NULL,
    y = "Choosing “most people can be trusted”"
  ) +
  theme_article +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

election_period_panel <- ggplot(
  election_period_estimates,
  aes(x = period, y = estimate, color = period)
) +
  geom_linerange(aes(ymin = conf_low, ymax = conf_high), linewidth = 1.1) +
  geom_point(size = 4) +
  geom_text(
    aes(label = paste0(pct(estimate), "\n(n = ", n, ")")),
    nudge_y = 0.055,
    color = ink,
    fontface = "bold",
    size = 3.2,
    lineheight = 0.95
  ) +
  annotate(
    "text",
    x = 1.5,
    y = 0.49,
    label = paste0(
      "After − before\n",
      scales::number(100 * election_period_difference$estimate, accuracy = 0.1, suffix = " pp"),
      "\n95% CI ",
      scales::number(100 * election_period_difference$conf_low, accuracy = 0.1),
      " to ",
      scales::number(100 * election_period_difference$conf_high, accuracy = 0.1),
      " pp"
    ),
    color = ink,
    size = 3.1,
    lineheight = 1.0
  ) +
  scale_color_manual(values = c("Before" = "#66757B", "After" = election_color), guide = "none") +
  scale_x_discrete(labels = c("Before" = "42 days\nbefore", "After" = "42 days\nafter")) +
  scale_y_continuous(
    labels = label_percent(accuracy = 1),
    limits = c(0.18, 0.52),
    breaks = seq(0.20, 0.50, by = 0.05)
  ) +
  labs(
    title = "B. Direct period comparison",
    subtitle = "Observed period proportions with date-clustered 95% CIs",
    x = NULL,
    y = NULL
  ) +
  theme_article +
  theme(panel.grid.major.x = element_blank())

figure_election <- (election_trajectory_panel | election_period_panel) +
  plot_layout(widths = c(2.1, 1)) +
  plot_annotation(
    title = "Democrats' generalized trust was not higher in the 42 days after the election",
    subtitle = "The observed post-election proportion was 3.8 percentage points lower; both the period contrast and the segmented model remain imprecise.",
    caption = wrap_note(paste0(
      "Source: AI Daily by Jason Jeffrey Jones Productions, Sep. 22–Dec. 15, 2026. ",
      "Notes: Democrats include self-identified Democrats and Democratic leaners. November 3 is excluded because interview timing relative to the result is unknown. ",
      "The comparison includes 500 valid responses (282 before; 218 after); two election-day responses are displayed in neither period."
    )),
    theme = theme_article
  )
