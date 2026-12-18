# Response to the round-one major-revision decision

Paper: *Generalized Trust Among U.S. Survey Respondents, 2024–2026: Evidence from Open Daily Data*
Publish.fun paper ID: `p_J17ZOJyWVVPsooBu`

We thank the editor and reviewers for their careful evaluation. We followed every item in the editor's six-part `key_concerns` list. The revision uses a frozen cumulative data file through December 17, 2026, adds composition-adjusted and Census-calibrated analyses, separates the daily collection phase, weights dates equally, evaluates complete sensitivity grids and nearby-date dependence, estimates probability-scale equivalence bounds, benchmarks the results externally, quantifies what exact dates contribute, and supplies a one-command reproduction bundle.

The most important substantive change is to Proposition 2. The age gradient remains large, but the new probability-scale intervals are too wide to establish stability. We therefore changed the recommendation from **Believe** to **Withhold Judgement**. The other recommendations remain **Believe** for Proposition 1, **Disbelieve** for Proposition 3, and **Withhold Judgement** for Proposition 4.

## Concern 1 — Composition adjustment

> Results Proposition 1: report reweighted or post-stratified estimates (by age, sex, party, and other released demographics) alongside the unweighted endpoint contrast to test whether sample-composition drift explains the decline.

**Response.** We added two deliberately distinct adjustment strategies and explain the aim of each.

1. Internal standardization asks whether the endpoint contrast remains after both endpoint samples are aligned to the same pooled AI Daily composition. The core model uses age, sex, and party; the expanded model adds usable released ethnicity, birth region, nationality region, language, student, and employment fields. This analysis addresses within-study composition drift but does not claim population representativeness.
2. Census calibration aligns each endpoint sample to the same 2025 American Community Survey profile of U.S. resident adults using joint age-by-sex, five harmonized race categories, and nativity. This tests the contrast under an official external demographic profile. Party is excluded because the Census does not measure it. We state that demographic calibration cannot turn an opt-in sample into a probability sample or correct unmeasured selection.

For the original 90-day windows, the unweighted estimate is −6.5 percentage points (95% CI [−10.8, −2.3]); core internal standardization gives −5.1 [−9.3, −0.8]; expanded internal standardization gives −3.3 [−8.3, 1.7]; and Census calibration gives −6.6 [−14.8, 1.5]. The corresponding daily-phase estimates are −7.4, −6.2, −5.6, and −4.0 points. Thus, measured composition attenuates some specifications but never reverses the decline.

We report complete-case counts, selected variables, margin balance, convergence, weight distributions, effective sample sizes, and 1st-/99th-percentile winsorization sensitivities. The Census weights are demanding: untruncated maxima range from 9.8 to 20.2 and effective sample sizes from 272 to 403. We treat the Census results as directionally consistent but imprecise rather than privileging them over the descriptive estimates. Nationality region is omitted only from the original-window expanded analysis because a complete-case endpoint sample lacks a pooled category; the machine-readable selection audit records this explicitly.

**Changes made.** New ACS target data and documentation; internal and external calibration code; balance, variable-selection, and weight-diagnostic outputs; a composition panel in Figure 1; expanded Methods, Proposition 1 Results, and Discussion limitations.

**Locations.** Methods, “Proposition 1: endpoint change and composition”; Results, “Proposition 1”; Figure 1C; Discussion, “Proposition 1 — Believe” and “Limitations”; `results/round-02/proposition1-composition-adjustment.csv`; `composition-balance.csv`; `composition-weight-diagnostics.csv`; `composition-variable-selection.csv`.

## Concern 2 — Daily phase and equal-date weighting

> Methods/Results Proposition 1: re-estimate the endpoint contrast restricted to the daily phase (from April 18, 2024) and with equal weighting of dates, so the weekly-batch baseline cannot drive the result.

**Response.** We added the requested 2 × 2 comparison. For the 90-day endpoint definition:

| Beginning-period definition | Weighting | End minus beginning |
|---|---|---:|
| Original series | Respondent weighted | −6.5 pp |
| Original series | Equal observed-date weighted | −7.1 pp |
| Daily phase beginning April 18, 2024 | Respondent weighted | −7.4 pp |
| Daily phase beginning April 18, 2024 | Equal observed-date weighted | −7.5 pp |

The daily-only beginning window is April 18–July 16, 2024; the ending window is September 19–December 17, 2026. The equal-date analysis averages date-specific proportions and reports 90 observed beginning dates and 84 ending dates. The decline therefore does not depend on the initial weekly batches or on dates with larger respondent counts.

**Changes made.** We made the weekly-to-daily transition explicit, defined equal-date weighting, added counts of observations and dates, repeated the 2 × 2 comparison at 60, 90, 120, and 180 days, and displayed the results in Figure 1B.

**Locations.** Methods, “Study design and data source” and “Proposition 1: endpoint change and composition”; Results, “Proposition 1”; Figure 1A–B; `results/round-02/proposition1-endpoint-sensitivity.csv`.

## Concern 3 — Specification and serial-dependence sensitivity

> Analytic strategy: report sensitivity of Propositions 1, 2 and 4 to alternative window lengths, spline degrees of freedom, inference allowing serial dependence across nearby dates, and separate analysis of Democratic identifiers versus leaners.

**Response.** We implemented the complete finite grid recorded in the revision plan.

- Proposition 1 uses 60-, 90-, 120-, and 180-day endpoints crossed with original versus daily-only phases and respondent versus equal-date weighting (16 specifications), plus spline degrees of freedom 3–6. All 16 endpoint estimates are negative and all 95% intervals exclude zero. Spline opening-to-cutoff estimates range from −9.4 to −10.8 points.
- Proposition 2 uses spline degrees of freedom 3–6 and direct oldest-minus-youngest gap changes for all four endpoint widths. The interaction-test *p* values range from .053 to .235, but we no longer interpret them as stability evidence.
- Proposition 4 now uses symmetric 28-, 35-, 42-, and 44-day windows. The 42-day specification reproduces round one; 44 days is primary because the revised frozen file provides 44 complete post-election days. Every window includes a direct contrast and segmented trajectory for combined Democrats, identifiers, and leaners (12 specifications).

For nearby-date dependence, we use 2,000-replicate moving-block bootstraps with fixed seed `20261218`, preserve respondents from one date together, retain zero-observation calendar dates in the sequence, and use 7-, 14-, and 28-day blocks. All 24,000 planned statistic-by-block replicates succeeded. Proposition 1's daily-phase intervals remain entirely negative. The age- and sex-gap intervals remain broad. Proposition 4's 7- and 14-day intervals cross zero; the 28-day interval is negative. We report the full pattern rather than selecting the favorable block length.

For Proposition 4, combined-Democrat direct estimates across the four windows range from −1.1 to −4.7 points. Identifier estimates range from −4.1 to −7.3; leaner estimates range from +5.2 to +10.0 but are based on small samples and have wide intervals crossing zero. The separate analysis therefore reveals heterogeneity rather than a hidden combined increase.

**Changes made.** Full sensitivity code and CSVs; forest/specification panels in Figures 1, 2, 3, and 4; serial-dependence Methods and Results; robustness incorporated into every recommendation.

**Locations.** Methods, “Analytic strategy,” all proposition subsections, and “Nearby-date dependence and temporal resolution”; Results, all four proposition subsections; Figures 1B, 2C, 3C, and 4B; `results/round-02/proposition1-spline-sensitivity.csv`; `age-sex-spline-sensitivity.csv`; `age-sex-gap-change.csv`; `proposition4-sensitivity.csv`; `moving-block-bootstrap.csv`.

## Concern 4 — Bounds on change in the age gap

> Results/Discussion Proposition 2: replace the reliance on a non-significant interaction with interval estimates or equivalence bounds on change in the oldest-minus-youngest percentage-point gap over time.

**Response.** We replaced the inferential basis of the stability conclusion. The primary estimand is the ending-minus-beginning change in the 65+-minus-18–24 probability gap. In the 90-day endpoints, it is −3.0 points, with a 95% CI of [−30.6, 24.7] and a 90% CI of [−26.2, 20.3]. The 90% interval does not fit within the plan-defined ±5-point equivalence region, a stricter ±3-point region, or even a looser ±10-point region. None of the 60-, 90-, 120-, or 180-day comparisons establishes ±10-point equivalence.

The pooled age gradient remains strong: 55.5% trust at age 65+ versus 29.3% at 18–24, a 26.2-point difference (95% CI [21.0, 31.4]). What the data cannot establish is stability of that gap. We therefore changed the Proposition 2 recommendation from **Believe** to **Withhold Judgement** and explicitly state that a nonsignificant interaction is not evidence of equivalence.

**Changes made.** Probability-scale gap-change estimand; 90% and 95% intervals; ±3, ±5, and ±10-point equivalence assessments; sample-size display; revised abstract, Results, Discussion, conclusion, and December 2027 prediction.

**Locations.** Abstract; Methods, “Propositions 2 and 3: group levels and stability”; Results, “Proposition 2”; Figure 2B–C; Discussion, “Proposition 2 — Withhold Judgement”; `results/round-02/age-sex-gap-change.csv`.

## Concern 5 — Daily measurement and external benchmarks

> Introduction/Discussion “What daily measurement contributed”: quantify what the daily series reveals that coarser aggregation would miss, and benchmark trust levels and the age gradient against GSS, Pew and Marquette 2026 estimates, explaining the gap between the 38% observed level and the GSS 2024 level of about 25%.

**Response.** We added both requested components.

First, we refit the same four-degree-of-freedom curve after representing time at day, week, month, and quarter resolution. The broad fitted decline is nearly unchanged (9.9–10.1 points), but localization is not. The daily series retains 968 time points and locates the steepest fitted decrease on November 9, 2026. Weekly aggregation retains 148 points and locates it on November 6; monthly aggregation retains 35 and shifts it to October 23; quarterly aggregation retains 12 and shifts it to September 2. The 68-day daily-to-quarterly displacement is consequential for event analysis. Weekly, monthly, and quarterly aggregation also each create a bin containing both pre- and post-election observations; exact dates do not. We emphasize that daily proportions based on roughly 11 respondents are noisy and that the value comes from preserving timing for transparent pooling, not from treating each date as a precise population estimate.

Second, we benchmarked AI Daily against:

- GSS 2024: about 25% trusting on the same core contrast;
- Pew 2023–2024: 34% overall, 26% at ages 18–29, 44% at ages 65+, 37% among men, and 32% among women;
- Marquette 2026: 54% overall and a steep cohort gradient, using the different alternative “most people can't be trusted.”

AI Daily's all-series 36.7% is about 12 points above GSS and close to Pew. We explain that the GSS gap is not identified as one effect: sampling frame, opt-in selection, mode, field period, weighting, and composition all differ. Internal standardization demonstrates that composition can affect endpoint change, while Census calibration cannot correct unobserved selection. We use Marquette to benchmark age ordering, not absolute level, because Pew's methodological comparison shows that Marquette's less cautionary alternative yields higher trust.

**Changes made.** Revised literature framing; source-recorded benchmark dataset; benchmark table; temporal-resolution analysis and Figure 5; expanded interpretation of wording and sample-design differences.

**Locations.** Introduction, “A long decline observed at long intervals” and “What an open daily series can add”; Discussion, “What daily measurement contributed” and “External benchmarks and the level gap”; Figure 5; `data/external-trust-benchmarks.csv`; `results/round-02/temporal-resolution-comparison.csv`.

## Concern 6 — Prespecification and frozen reproduction bundle

> Methods and Declarations: either document the “prespecified” cutoff and windows with a timestamped plan or commit, or remove the term, and provide a frozen data-and-code bundle that regenerates every reported number.

**Response.** We removed unsupported “prespecified” language throughout. The revised manuscript is being authored on December 18, 2026. We froze the cumulative data at December 17, one day earlier, to maximize the amount of data and timeliness of the analysis while retaining a fixed input. We identify this as a transparent revision-stage choice, not preregistration. The revision plan also records that the author first selected a 44-day election window and then, before analysis, chose to satisfy the request for alternative windows.

The reproduction bundle uses the immutable input `data/jjjp-ai-support-daily-2026-12-17.csv` with SHA-256 `ff0f1c0eec8eb5c15df856809e2daa4b2d6592097d7608cc846bed0bffb40a06`. One command:

```bash
publish-fun/round-02/reproduction/reproduce.sh
```

verifies the fixed input, ACS-target, and benchmark checksums; regenerates every machine-readable analysis; builds all production figures; renders the Quarto manuscript; checks expected headline estimates, grid dimensions, convergence, successful bootstrap counts, figure presence, and rendered output; and writes an artifact checksum manifest. The bundle includes `renv.lock`, `session-info.txt`, all specification-level CSVs, the verification report, Census source documentation, and input manifests. The complete offline clean run passed.

The authoritative revised source is Git commit `ab786d6e4788b5507db548cd733efe5445f01179`, recorded in `publish-fun/round-02/SOURCE_COMMIT` and verified on `origin/main`.

We also document the 12 exact duplicate released rows. Because the public data lack a respondent identifier, the primary analysis retains every released row; a sensitivity removes later exact copies. Headline changes are zero or less than 0.04 percentage points.

**Changes made.** Terminology audit; explicit cutoff rationale; fixed checksums; one-command reproduction; dependency and session records; complete result grid; duplicate-row sensitivity; Data and Code Availability declaration.

**Locations.** Introduction and Methods cutoff paragraphs; Methods, “Reproducibility and AI assistance”; Declarations; `publish-fun/round-02/reproduction/`; `results/round-02/`; `publish-fun/round-02/PRE_ANALYSIS_AUDIT.md`; `REVISION_PLAN.md`.

## Closing

We appreciate the editor's emphasis on separating robust descriptive findings from claims that the available sample cannot identify precisely. The revision is more transparent about composition, dependence, specification choice, survey comparability, and timing. It strengthens the basis for Proposition 1, corrects the interpretation of Proposition 2, preserves the reversed direction for Proposition 3, and makes the uncertainty and partisan heterogeneity in Proposition 4 explicit.
