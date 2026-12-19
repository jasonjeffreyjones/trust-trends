# Production figures and inline objects for the round-three manuscript.

source("R/revision-analysis.R", encoding = "UTF-8")

suppressPackageStartupMessages({
  library(dplyr)
  library(ggplot2)
  library(patchwork)
  library(scales)
  library(tidyr)
})

figure_dir <- "publish-fun/round-03/figures"
dir.create(figure_dir, recursive = TRUE, showWarnings = FALSE)

pct <- function(x, accuracy = 0.1) scales::percent(x, accuracy = accuracy)
pp <- function(x, accuracy = 0.1) {
  paste0(scales::number(100 * x, accuracy = accuracy), " percentage points")
}
p_text <- function(x) {
  ifelse(x < 0.001, "< .001", paste0("= ", sub("^0", "", sprintf("%.3f", x))))
}

ink <- "#20343B"
muted <- "#5D6B70"
grid <- "#DDE4E6"
teal <- "#007C83"
orange <- "#D99100"
purple <- "#6A3D9A"
blue <- "#3569A8"
pink <- "#C03A77"
green <- "#39734D"
red <- "#B2473E"

theme_article <- theme_minimal(base_size = 11) +
  theme(
    plot.title = element_text(face = "bold", size = 14, color = ink),
    plot.subtitle = element_text(size = 9.5, color = muted, lineheight = 1.08),
    plot.caption = element_text(size = 8.2, color = muted, hjust = 0, lineheight = 1.05),
    plot.caption.position = "plot",
    plot.title.position = "plot",
    axis.title = element_text(face = "bold", color = ink),
    axis.text = element_text(color = ink),
    panel.grid.minor = element_blank(),
    panel.grid.major = element_line(color = grid, linewidth = 0.35),
    legend.position = "top",
    legend.justification = "left",
    legend.title = element_blank(),
    strip.text = element_text(face = "bold", color = ink),
    strip.background = element_rect(fill = "#EFF3F4", color = NA),
    plot.margin = margin(8, 10, 8, 8)
  )

source_caption <- paste(
  "Source: AI Daily by Jason Jeffrey Jones Productions, frozen Dec. 17, 2026.",
  "Bands and bars are 95% confidence intervals clustered by collection date unless noted.",
  "The Prolific sample is not nationally representative."
)

save_figure <- function(plot, stem, width, height) {
  ggsave(
    file.path(figure_dir, paste0(stem, ".png")),
    plot,
    width = width,
    height = height,
    units = "in",
    dpi = 240,
    bg = "white",
    device = ragg::agg_png
  )
  ggsave(
    file.path(figure_dir, paste0(stem, ".pdf")),
    plot,
    width = width,
    height = height,
    units = "in",
    bg = "white",
    device = grDevices::cairo_pdf
  )
}

# Proposition 1 ----------------------------------------------------------

monthly_overall <- analysis_data |>
  mutate(month = as.Date(format(Obs_Date, "%Y-%m-01"))) |>
  group_by(month) |>
  summarise(estimate = mean(trust), n = n(), .groups = "drop") |>
  mutate(
    plot_date = month + 14,
    std_error = sqrt(estimate * (1 - estimate) / n),
    conf_low = pmax(0, estimate - 1.96 * std_error),
    conf_high = pmin(1, estimate + 1.96 * std_error)
  )

p1_time <- ggplot() +
  annotate(
    "rect", xmin = series_start, xmax = series_start + 89,
    ymin = -Inf, ymax = Inf, fill = orange, alpha = 0.09
  ) +
  annotate(
    "rect", xmin = series_end - 89, xmax = series_end,
    ymin = -Inf, ymax = Inf, fill = purple, alpha = 0.08
  ) +
  geom_ribbon(
    data = time_predictions,
    aes(Obs_Date, ymin = conf_low, ymax = conf_high),
    fill = teal,
    alpha = 0.16
  ) +
  geom_line(data = time_predictions, aes(Obs_Date, estimate), color = teal, linewidth = 1) +
  geom_linerange(
    data = monthly_overall,
    aes(plot_date, ymin = conf_low, ymax = conf_high),
    color = muted,
    alpha = 0.45,
    linewidth = 0.35
  ) +
  geom_point(
    data = monthly_overall,
    aes(plot_date, estimate, size = n),
    color = ink,
    alpha = 0.65
  ) +
  geom_vline(xintercept = daily_start, linetype = "22", color = red, linewidth = 0.55) +
  annotate(
    "text", x = daily_start + 10, y = 0.62,
    label = "Daily phase begins", hjust = 0, size = 3, color = red
  ) +
  scale_x_date(date_breaks = "4 months", date_labels = "%b\n%Y", expand = expansion(mult = c(0.01, 0.015))) +
  scale_y_continuous(labels = percent_format(accuracy = 1), limits = c(0.18, 0.66)) +
  scale_size_continuous(range = c(1.7, 4.4), guide = "none") +
  labs(
    title = "A. The fitted series declines, especially in 2026",
    subtitle = "Dots are monthly proportions; shaded areas are the primary 90-day endpoint windows.",
    x = NULL,
    y = "Choosing ‘most people can be trusted’"
  ) +
  theme_article

endpoint_plot_data <- endpoint_grid |>
  mutate(
    phase_label = recode(phase, original = "Full series", daily = "Daily phase only"),
    weighting_label = recode(weighting, respondent = "Respondent weighted", equal_date = "Equal date weighted"),
    specification = paste(phase_label, weighting_label, sep = " · "),
    specification = factor(
      specification,
      levels = rev(c(
        "Full series · Respondent weighted",
        "Full series · Equal date weighted",
        "Daily phase only · Respondent weighted",
        "Daily phase only · Equal date weighted"
      ))
    ),
    window = factor(paste0(width, " days"), levels = paste0(c(60, 90, 120, 180), " days"))
  )

p1_specs <- ggplot(endpoint_plot_data, aes(estimate, specification, color = window)) +
  geom_vline(xintercept = 0, color = ink, linewidth = 0.45) +
  geom_errorbarh(aes(xmin = conf_low, xmax = conf_high), height = 0, position = position_dodge(width = 0.65), linewidth = 0.45) +
  geom_point(position = position_dodge(width = 0.65), size = 2.1) +
  scale_x_continuous(labels = label_percent(accuracy = 1), limits = c(-0.19, 0.015)) +
  scale_color_manual(values = c(orange, teal, blue, purple)) +
  labs(
    title = "B. Every endpoint specification estimates a decrease",
    subtitle = "End minus beginning across window widths, recruitment phases, and date weighting.",
    x = "End minus beginning",
    y = NULL
  ) +
  theme_article +
  theme(legend.position = "bottom")

composition_plot_data <- same_row_comparisons |>
  filter(!winsorized) |>
  filter(estimate_type != "Full-sample unweighted") |>
  mutate(
    scope = recode(scope, original = "Full series windows", daily = "Daily-phase windows"),
    specification = case_when(
      estimate_type == "Same-row unweighted" ~ paste(adjustment, "same rows"),
      TRUE ~ paste(adjustment, "adjusted")
    )
  ) |>
  bind_rows(
    same_row_comparisons |>
      filter(!winsorized, adjustment == "Internal core", estimate_type == "Full-sample unweighted") |>
      mutate(
        scope = recode(scope, original = "Full series windows", daily = "Daily-phase windows"),
        specification = "Full-sample unweighted"
      )
  ) |>
  mutate(
    specification = factor(
      specification,
      levels = rev(c(
        "Full-sample unweighted",
        "Internal core same rows", "Internal core adjusted",
        "Internal expanded same rows", "Internal expanded adjusted",
        "Census calibrated same rows", "Census calibrated adjusted"
      ))
    )
  )

p1_adjust <- ggplot(composition_plot_data, aes(estimate, specification, color = scope)) +
  geom_vline(xintercept = 0, color = ink, linewidth = 0.45) +
  geom_errorbarh(aes(xmin = conf_low, xmax = conf_high), height = 0, position = position_dodge(width = 0.45), linewidth = 0.5) +
  geom_point(position = position_dodge(width = 0.45), size = 2.3) +
  scale_x_continuous(labels = label_percent(accuracy = 1), limits = c(-0.16, 0.06)) +
  scale_color_manual(values = c("Full series windows" = purple, "Daily-phase windows" = teal)) +
  labs(
    title = "C. Row restriction and reweighting are distinct",
    subtitle = "Each adjustment is paired with an unweighted contrast on its exact complete cases.",
    x = "End minus beginning",
    y = NULL
  ) +
  theme_article +
  theme(legend.position = "bottom")

figure_overall <- (p1_time / (p1_specs | p1_adjust)) +
  plot_layout(heights = c(1.15, 1)) +
  plot_annotation(
    title = "Proposition 1: generalized trust was lower at the end of the series",
    subtitle = "The result survives phase, date-weighting, and window changes; same-row comparisons isolate complete-case restriction from reweighting.",
    caption = source_caption,
    theme = theme_article
  )

# Proposition 2 ----------------------------------------------------------

age_grid <- expand_grid(
  day = sort(unique(c(seq(0, max(analysis_data$day), by = 7), max(analysis_data$day)))),
  age_group = factor(age_levels, levels = age_levels)
)
age_predictions <- predict_probability(age_model, age_vcov, age_grid) |>
  mutate(Obs_Date = series_start + day)

quarterly_age <- age_data |>
  mutate(quarter = floor_date_base(Obs_Date, "quarter"), plot_date = quarter + 45) |>
  group_by(age_group, quarter, plot_date) |>
  summarise(estimate = mean(trust), n = n(), .groups = "drop")

p2_trajectory <- ggplot(age_predictions, aes(Obs_Date, estimate)) +
  geom_line(color = blue, linewidth = 0.75) +
  geom_point(
    data = quarterly_age,
    aes(plot_date, estimate, size = n),
    inherit.aes = FALSE,
    color = ink,
    alpha = 0.55
  ) +
  facet_wrap(~age_group, ncol = 3) +
  scale_x_date(date_breaks = "1 year", date_labels = "%Y") +
  scale_y_continuous(labels = label_percent(accuracy = 1), limits = c(0.08, 0.83)) +
  scale_size_continuous(range = c(1, 3.8), guide = "none") +
  labs(
    title = "A. Older groups report more trust throughout",
    subtitle = "Lines are spline estimates; dots are quarterly proportions sized by respondents.",
    x = NULL,
    y = "Trusting response"
  ) +
  theme_article

p2_levels <- ggplot(age_pooled_estimates, aes(estimate, age_group)) +
  geom_errorbarh(aes(xmin = conf_low, xmax = conf_high), height = 0, color = blue, linewidth = 0.65) +
  geom_point(color = blue, size = 2.8) +
  geom_text(aes(label = paste0("n=", comma(n))), x = 0.70, hjust = 1, size = 3, color = muted) +
  scale_x_continuous(labels = label_percent(accuracy = 1), limits = c(0.20, 0.72)) +
  labs(
    title = "B. The pooled gradient spans 26 points",
    subtitle = "All dates combined.",
    x = "Trusting response",
    y = NULL
  ) +
  theme_article

age_gap_plot <- gap_sensitivity |>
  filter(group_variable == "age_group") |>
  mutate(window = factor(paste0(width, " days"), levels = rev(paste0(c(60, 90, 120, 180), " days"))))

p2_stability <- ggplot(age_gap_plot, aes(estimate, window)) +
  annotate("rect", xmin = -0.05, xmax = 0.05, ymin = -Inf, ymax = Inf, fill = green, alpha = 0.08) +
  geom_vline(xintercept = 0, color = ink, linewidth = 0.45) +
  geom_errorbarh(aes(xmin = conf_low, xmax = conf_high), height = 0, color = blue, linewidth = 0.45) +
  geom_errorbarh(aes(xmin = conf90_low, xmax = conf90_high), height = 0, color = blue, linewidth = 1.5) +
  geom_point(color = blue, size = 2.3) +
  scale_x_continuous(labels = label_percent(accuracy = 1), limits = c(-0.32, 0.48)) +
  labs(
    title = "C. Stability remains too imprecise to establish",
    subtitle = "65+ minus 18–24 gap change; thin 95%, thick 90%, and green ±5-point equivalence region.",
    x = "Change in age gap: end minus beginning",
    y = "Endpoint window"
  ) +
  theme_article

figure_age <- (p2_trajectory / (p2_levels | p2_stability)) +
  plot_layout(heights = c(1.25, 1)) +
  plot_annotation(
    title = "Proposition 2: the age gradient is strong, but its stability is unresolved",
    subtitle = "Age differences are substantively large; none of the probability-scale intervals is narrow enough to establish equivalence, even within ±10 points.",
    caption = source_caption,
    theme = theme_article
  )

# Proposition 3 ----------------------------------------------------------

sex_grid <- expand_grid(
  day = sort(unique(c(seq(0, max(analysis_data$day), by = 7), max(analysis_data$day)))),
  sex = factor(sex_levels, levels = sex_levels)
)
sex_predictions <- predict_probability(sex_model, sex_vcov, sex_grid) |>
  mutate(Obs_Date = series_start + day)

quarterly_sex <- sex_data |>
  mutate(quarter = floor_date_base(Obs_Date, "quarter"), plot_date = quarter + 45) |>
  group_by(sex, quarter, plot_date) |>
  summarise(estimate = mean(trust), n = n(), .groups = "drop")

p3_trajectory <- ggplot(sex_predictions, aes(Obs_Date, estimate, color = sex, fill = sex)) +
  geom_ribbon(aes(ymin = conf_low, ymax = conf_high), alpha = 0.10, color = NA) +
  geom_line(linewidth = 0.9) +
  geom_point(
    data = quarterly_sex,
    aes(plot_date, estimate, color = sex, size = n),
    inherit.aes = FALSE,
    alpha = 0.65
  ) +
  scale_color_manual(values = c(Male = blue, Female = pink)) +
  scale_fill_manual(values = c(Male = blue, Female = pink)) +
  scale_size_continuous(range = c(1.2, 3.5), guide = "none") +
  scale_x_date(date_breaks = "4 months", date_labels = "%b\n%Y") +
  scale_y_continuous(labels = label_percent(accuracy = 1), limits = c(0.18, 0.58)) +
  labs(
    title = "A. Male respondents have the higher fitted level through most of the series",
    subtitle = "Lines and bands are sex-specific splines; dots are quarterly proportions.",
    x = NULL,
    y = "Trusting response"
  ) +
  theme_article

p3_levels <- ggplot(sex_pooled_estimates, aes(estimate, sex, color = sex)) +
  geom_errorbarh(aes(xmin = conf_low, xmax = conf_high), height = 0, linewidth = 0.75) +
  geom_point(size = 3) +
  geom_text(aes(label = paste0(pct(estimate), "  n=", comma(n))), nudge_x = 0.015, hjust = 0, size = 3.2, color = ink) +
  scale_x_continuous(labels = label_percent(accuracy = 1), limits = c(0.28, 0.48)) +
  scale_color_manual(values = c(Male = blue, Female = pink), guide = "none") +
  labs(
    title = "B. The pooled female-minus-male gap is −5.4 points",
    subtitle = "95% CI: −7.2 to −3.7 percentage points.",
    x = "Trusting response",
    y = NULL
  ) +
  theme_article

sex_gap_plot <- gap_sensitivity |>
  filter(group_variable == "sex") |>
  mutate(window = factor(paste0(width, " days"), levels = rev(paste0(c(60, 90, 120, 180), " days"))))

p3_stability <- ggplot(sex_gap_plot, aes(estimate, window)) +
  annotate("rect", xmin = -0.05, xmax = 0.05, ymin = -Inf, ymax = Inf, fill = green, alpha = 0.08) +
  geom_vline(xintercept = 0, color = ink, linewidth = 0.45) +
  geom_errorbarh(aes(xmin = conf_low, xmax = conf_high), height = 0, color = pink, linewidth = 0.45) +
  geom_errorbarh(aes(xmin = conf90_low, xmax = conf90_high), height = 0, color = pink, linewidth = 1.5) +
  geom_point(color = pink, size = 2.3) +
  scale_x_continuous(labels = label_percent(accuracy = 1), limits = c(-0.19, 0.19)) +
  labs(
    title = "C. Small changes in the sex gap remain plausible",
    subtitle = "Female-minus-male gap change; thin 95%, thick 90%, and green ±5-point equivalence region.",
    x = "Change in sex gap: end minus beginning",
    y = "Endpoint window"
  ) +
  theme_article

figure_sex <- (p3_trajectory / (p3_levels | p3_stability)) +
  plot_layout(heights = c(1.05, 1)) +
  plot_annotation(
    title = "Proposition 3: the proposed female advantage is reversed",
    subtitle = "The direction is clear across the pooled series; the exact stability of the gap is less certain.",
    caption = source_caption,
    theme = theme_article
  )

# Proposition 4 ----------------------------------------------------------

election_data <- primary_election_fit$data
daily_election <- election_data |>
  group_by(Obs_Date, period) |>
  summarise(estimate = mean(trust), n = n(), .groups = "drop")

election_prediction_grid <- bind_rows(
  tibble(
    event_day = seq(-44, -1),
    period = factor("Before", levels = c("Before", "After"))
  ),
  tibble(
    event_day = seq(1, 44),
    period = factor("After", levels = c("Before", "After"))
  )
)
election_predictions <- predict_probability(
  primary_election_fit$segmented_model,
  primary_election_fit$segmented_vcov,
  election_prediction_grid
) |>
  mutate(Obs_Date = election_date + event_day)

p4_time <- ggplot() +
  annotate("rect", xmin = election_date + 1, xmax = election_date + 44, ymin = -Inf, ymax = Inf, fill = purple, alpha = 0.06) +
  geom_ribbon(
    data = election_predictions,
    aes(Obs_Date, ymin = conf_low, ymax = conf_high, fill = period),
    alpha = 0.12,
    color = NA
  ) +
  geom_line(data = election_predictions, aes(Obs_Date, estimate, color = period), linewidth = 0.9) +
  geom_point(
    data = daily_election,
    aes(Obs_Date, estimate, size = n, color = period),
    alpha = 0.55
  ) +
  geom_vline(xintercept = election_date, linetype = "22", linewidth = 0.6, color = ink) +
  annotate("text", x = election_date, y = 0.98, label = "Election\nNov. 3", vjust = 1, size = 3, color = ink) +
  scale_color_manual(values = c(Before = orange, After = purple)) +
  scale_fill_manual(values = c(Before = orange, After = purple)) +
  scale_size_continuous(range = c(1.3, 3.8), guide = "none") +
  scale_y_continuous(labels = label_percent(accuracy = 1), limits = c(0, 1)) +
  scale_x_date(date_breaks = "2 weeks", date_labels = "%b %d") +
  labs(
    title = "A. Local observations are noisy and show no clear upward break",
    subtitle = "Daily proportions and segmented fits for identifiers plus leaners; election-day responses are excluded.",
    x = NULL,
    y = "Trusting response"
  ) +
  theme_article

election_forest <- election_sensitivity |>
  mutate(
    partisan_group = factor(partisan_group, levels = rev(c("Combined", "Identifier", "Leaner"))),
    window = factor(paste0(width, " days"), levels = paste0(c(28, 35, 42, 44), " days"))
  )

p4_specs <- ggplot(election_forest, aes(period_estimate, partisan_group, color = window)) +
  geom_vline(xintercept = 0, color = ink, linewidth = 0.45) +
  geom_errorbarh(
    aes(xmin = period_conf_low, xmax = period_conf_high),
    height = 0,
    position = position_dodge(width = 0.65),
    linewidth = 0.45
  ) +
  geom_point(position = position_dodge(width = 0.65), size = 2.1) +
  scale_x_continuous(labels = label_percent(accuracy = 1), limits = c(-0.34, 0.37)) +
  scale_color_manual(values = c(orange, teal, blue, purple)) +
  labs(
    title = "B. Alternative windows and partisan definitions do not support an increase",
    subtitle = "After minus before. The original 42-day and revised 44-day specifications are both shown.",
    x = "Post-election minus pre-election",
    y = NULL
  ) +
  theme_article +
  theme(legend.position = "bottom")

figure_election <- (p4_time / p4_specs) +
  plot_layout(heights = c(1.1, 1)) +
  plot_annotation(
    title = "Proposition 4: evidence for a post-election Democratic increase is absent but imprecise",
    subtitle = "Combined Democrats decrease by 4.7 points in the 44-day comparison; the small leaner subgroup remains highly uncertain.",
    caption = source_caption,
    theme = theme_article
  )

# Temporal-resolution comparison ----------------------------------------

resolution_plot_data <- resolution_bootstrap_summary |>
  filter(block_length == 14, statistic == "steepest date") |>
  mutate(
    resolution = factor(resolution, levels = rev(c("day", "week", "month", "quarter"))),
    estimate_date = as.Date(estimate_date),
    conf_low_date = as.Date(conf_low_date),
    conf_high_date = as.Date(conf_high_date)
  )

p5_dates <- ggplot(resolution_plot_data, aes(estimate_date, resolution, color = resolution)) +
  geom_errorbarh(aes(xmin = conf_low_date, xmax = conf_high_date), height = 0, linewidth = 0.7) +
  geom_point(size = 3) +
  geom_text(aes(label = format(estimate_date, "%b %d, %Y")), nudge_x = -5, hjust = 1, size = 3, color = ink) +
  scale_x_date(date_breaks = "4 months", date_labels = "%b\n%Y", expand = expansion(mult = c(0.01, 0.02))) +
  scale_color_manual(values = c(day = teal, week = blue, month = orange, quarter = purple), guide = "none") +
  labs(
    title = "A. Timing uncertainty expands under coarser aggregation",
    subtitle = "Point date and 95% residual moving-block interval; midpoint coding, four-df spline, 14-day blocks.",
    x = "Estimated date of steepest fitted decline",
    y = "Aggregation"
  ) +
  theme_article

resolution_difference_plot <- resolution_bootstrap_summary |>
  filter(statistic == "daily minus quarterly") |>
  mutate(block = factor(paste0(block_length, " days"), levels = rev(paste0(c(7, 14, 28), " days"))))

p5_difference <- ggplot(resolution_difference_plot, aes(estimate_days, block)) +
  geom_vline(xintercept = 0, color = ink, linewidth = 0.45) +
  geom_errorbarh(aes(xmin = conf_low_days, xmax = conf_high_days), height = 0, color = teal, linewidth = 0.65) +
  geom_point(color = teal, size = 2.8) +
  scale_x_continuous(
    trans = pseudo_log_trans(sigma = 10),
    breaks = c(0, 10, 25, 50, 100, 250, 500, 1000),
    labels = label_number(accuracy = 1)
  ) +
  labs(
    title = "B. Paired intervals are highly skewed",
    subtitle = "Daily date minus quarterly date; paired 95% intervals on a transformed axis.",
    x = "Daily minus quarterly date (days)",
    y = "Block length"
  ) +
  theme_article

resolution_sensitivity_plot <- temporal_sensitivity |>
  distinct(coding, df, daily_minus_quarterly_days) |>
  mutate(coding = factor(coding, levels = c("start", "midpoint", "end")))

p5_sensitivity <- ggplot(
  resolution_sensitivity_plot,
  aes(df, daily_minus_quarterly_days, color = coding, group = coding)
) +
  geom_hline(yintercept = 0, color = ink, linewidth = 0.45) +
  geom_line(linewidth = 0.7) +
  geom_point(size = 2.5) +
  scale_x_continuous(breaks = 3:6) +
  scale_color_manual(values = c(start = orange, midpoint = teal, end = purple)) +
  labs(
    title = "C. Bin-date coding reverses direction",
    subtitle = "Positive values place daily later; common support is enforced within each coding.",
    x = "Spline degrees of freedom",
    y = "Daily − quarterly (days)"
  ) +
  theme_article +
  theme(legend.position = "bottom")

resolution_caption <- paste(
  "Source: AI Daily by Jason Jeffrey Jones Productions, frozen Dec. 17, 2026.",
  "Intervals use 2,000 paired fixed-design residual moving-block replicates.",
  "The primary common span is Mar. 9, 2024–Nov. 8, 2026; exact dates are estimates, not causal change points.",
  "The Prolific sample is not nationally representative."
)

figure_resolution <- (p5_dates / (p5_difference | p5_sensitivity)) +
  plot_layout(heights = c(1.05, 1)) +
  plot_annotation(
    title = "Estimated timing depends on temporal resolution and bin-date coding",
    subtitle = "The old 68-day point comparison is not robust: common-support midpoint coding yields 27 days, while end coding reverses the sign.",
    caption = paste(strwrap(resolution_caption, width = 135), collapse = "\n"),
    theme = theme_article
  )

save_figure(figure_overall, "figure-1-proposition-1", 13, 9.4)
save_figure(figure_age, "figure-2-proposition-2", 13, 10.2)
save_figure(figure_sex, "figure-3-proposition-3", 13, 9.4)
save_figure(figure_election, "figure-4-proposition-4", 13, 9.2)
save_figure(figure_resolution, "figure-5-temporal-resolution", 12, 8.5)
