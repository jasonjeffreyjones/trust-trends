# Response to the round-two minor-revision decision

Paper: *Generalized Trust Among U.S. Survey Respondents, 2024–2026: Evidence from Open Daily Data*

Publish.fun paper ID: `p_J17ZOJyWVVPsooBu`

We thank the editor and reviewers for identifying two bounded analytic issues and one factual error. We retained the exact December 17, 2026 data file and all other reviewed inputs, added same-row unweighted comparisons for every Proposition 1 adjustment, rebuilt the temporal-resolution analysis with common support and paired uncertainty, corrected the benchmark sentence, and tempered the daily-measurement claim. The four proposition recommendations remain **Believe**, **Withhold Judgement**, **Disbelieve**, and **Withhold Judgement**, respectively.

## Concern 1 — Uncertainty and sensitivity for temporal localization

> Discussion “What daily measurement contributed” and Figure 5: report uncertainty for each resolution's steepest-decline date and for the daily-minus-quarterly difference, plus sensitivity to spline df 3–6 and bin-date coding, and temper the claim if intervals overlap.

**Response.** We replaced the unsupported 68-day comparison with a common-support analysis and paired fixed-design residual moving-block bootstrap. The revision uses 2,000 paired replicates, a 14-day primary block length, and 7- and 28-day sensitivities. The same residual-based pseudo-dataset is aggregated and refit at all four resolutions within each replicate.

Under the primary midpoint coding and four-df spline, the common span is March 9, 2024–November 8, 2026. The point dates are November 8 for daily and weekly data, November 3 for monthly data, and October 12 for quarterly data. The daily-minus-quarterly point difference is therefore +27 days, not 68.

The primary 14-day-block intervals are:

| Resolution | Point date | 95% bootstrap interval |
|---|---|---|
| Day | Nov. 8, 2026 | Sept. 20–Nov. 8, 2026 |
| Week | Nov. 8, 2026 | Mar. 10, 2024–Nov. 8, 2026 |
| Month | Nov. 3, 2026 | Mar. 10, 2024–Nov. 8, 2026 |
| Quarter | Oct. 12, 2026 | Mar. 10, 2024–Oct. 25, 2026 |

The paired daily-minus-quarterly interval is +8 to +268 days. The distributions are highly skewed and boundary-concentrated: 51.7% of primary replicates place the daily argmin on November 8, the upper boundary of the common grid.

The complete spline and bin-date grid changes the interpretation further. Across df 3–6, start coding places the daily date 25–32 days later and midpoint coding places it 24–28 days later than the quarterly date, but end coding places it 9–14 days earlier. We therefore withdraw the claim that daily measurement localizes the decline “more precisely” and remove the 68-day result as evidence. The revised conclusion is narrower: exact dates preserve calendar information and analytic flexibility, while the fitted date of steepest decline is not robustly localized.

**Changes made.** Rebuilt Figure 5 with date intervals, paired-difference intervals, and the full df-by-coding sensitivity grid; revised Methods, Discussion, figure caption, alt text, and limitations; added replicate-level and summary outputs.

**Locations.** Methods, “Nearby-date dependence and temporal resolution”; Discussion, “What daily measurement contributed” and “Limitations”; Figure 5; `results/round-03/temporal-resolution-point-estimates.csv`; `temporal-resolution-bootstrap.csv`; `temporal-resolution-bootstrap-summary.csv`; `temporal-resolution-sensitivity.csv`.

## Concern 2 — Bin dates and common calendar support

> Methods (temporal-resolution analysis): state which calendar date represents each weekly, monthly and quarterly bin and confirm that derivative maxima are compared over a common calendar span.

**Response.** The revised Methods now define every convention. Weeks run Monday–Sunday; months and quarters use calendar boundaries. Days retain their exact date. The primary coarser-bin date is the midpoint of its nominal calendar interval, clipped to the observed series boundary for the first or last partial bin; the earlier central date is used when an interval has two. Start and end coding are complete sensitivities.

Within each coding, all four derivative maxima are evaluated on the intersection of their encoded-date supports and on the same daily grid. No model is searched outside its support. The machine-readable support audit records each resolution's support and common span.

This correction matters. The round-two result used bin starts, so the final quarterly encoded date was October 1, 2026, but it searched the quarterly curve through December 17. We retain those exact dates only in a legacy regression audit; they no longer support a manuscript claim.

**Changes made.** Explicit bin and representative-date rules; common-span algorithm; partial-bin and tie rules; no-extrapolation verification; legacy audit.

**Locations.** Methods, “Nearby-date dependence and temporal resolution”; `results/round-03/temporal-resolution-support-audit.csv`; `temporal-resolution-legacy-audit.csv`; automated round-three verification report.

## Concern 3 — Same-row unweighted Proposition 1 contrasts

> Results and Discussion, Proposition 1: report unweighted endpoint contrasts on exactly the complete-case rows used by each core, expanded and Census adjustment, so attenuation from reweighting is separated from attenuation from row restriction.

**Response.** We now report three estimates for every adjustment: the full-sample unweighted reference, an unweighted contrast on exactly the adjustment's complete-case rows, and the adjusted contrast on those same rows. We decompose the adjusted-minus-reference change into row restriction and reweighting on the percentage-point scale.

The primary untruncated results are:

| Scope and adjustment | Full unweighted | Same-row unweighted | Adjusted |
|---|---:|---:|---:|
| Original, internal core | −6.5 | −6.1 | −5.1 |
| Original, internal expanded | −6.5 | −6.3 | −3.3 |
| Original, Census | −6.5 | −6.1 | −6.6 |
| Daily phase, internal core | −7.4 | −7.1 | −6.2 |
| Daily phase, internal expanded | −7.4 | −8.1 | −5.6 |
| Daily phase, Census | −7.4 | −7.0 | −4.0 |

Every same-row unweighted interval excludes zero. Complete-case restriction changes the full reference by at most 0.7 points. In the original expanded model, row restriction accounts for only +0.3 points of attenuation, while reweighting accounts for +3.0; in the daily-phase expanded model, restriction strengthens the decline by 0.7 points before reweighting attenuates it by 2.5. For Census calibration, restriction changes the estimate by about +0.4 points in both scopes; reweighting changes it by −0.5 in the original windows and +3.1 in the daily-phase windows. Thus complete-case loss does not explain the decline or most of the expanded-model attenuation.

**Changes made.** Revised Figure 1C, Methods, Results, and Discussion; exact row identifiers and counts are audited; all 12 decomposition identities are automatically verified.

**Locations.** Methods, “Proposition 1: endpoint change and composition”; Results, “Proposition 1”; Figure 1C; Discussion, “Proposition 1 — Believe”; `results/round-03/proposition1-same-row-comparisons.csv`; `proposition1-adjustment-decomposition.csv`.

## Concern 4 — Incorrect benchmark sentence

> Introduction “What an open daily series can add”: correct the statement that 36.7% “falls between” the GSS 25% and Pew 34% estimates.

**Response.** Corrected. The Introduction now says that AI Daily's 36.7% is above both estimates and much closer to Pew's 34% than to the GSS value of about 25%. The Discussion continues to quantify the gap and explain why sample design, mode, field period, weighting, composition, and wording prevent a league-table interpretation.

**Location.** Introduction, “What an open daily series can add.”

## Concern 5 — Evidentiary basis for Proposition 1

> Discussion, Proposition 1: state explicitly that the expanded-standardization and both Census-calibrated intervals include zero, and that Believe rests on the unweighted, core-standardized, phase and window analyses.

**Response.** The Discussion now states all four non-decisive intervals explicitly. The original and daily-phase expanded internal estimates are −3.3 [−8.3, 1.7] and −5.6 [−11.4, 0.2]. The corresponding Census-calibrated estimates are −6.6 [−14.8, 1.5] and −4.0 [−12.5, 4.6]. We say directly that these estimates do not carry the recommendation.

The **Believe** recommendation rests on the full-sample unweighted estimate, both core-standardized estimates whose intervals exclude zero, the daily-phase and equal-date analyses, all 16 endpoint specifications, spline sensitivity, and moving-block intervals. The new same-row estimates additionally show that complete-case restriction does not remove the decline. We retain the limitation that these results describe sampled respondents and do not establish a nationally representative trend.

**Locations.** Results, “Proposition 1”; Discussion, “Proposition 1 — Believe.”

## Additional reviewer clarifications

- **Spina publication year.** The Introduction now states that the article appeared online in 2021 and was assigned to its 2025 journal issue. The bibliography retains the final volume/issue year and the online-publication note.
- **Democratic leaners.** The Methods, Results, and Discussion now label the identifier/leaner split descriptive and exploratory. We no longer describe the differing point estimates as established heterogeneity.
- **Twenty-eight-day election blocks.** We state that each 44-day side contains only about 1.6 nonoverlapping 28-day block lengths, so the one interval excluding zero is not privileged over the date-clustered and shorter-block results.
- **Verification report.** The updated human-readable report is included at `publish-fun/round-03/reproduction/verification-report.txt`; the clean reproduction command regenerates it alongside the machine-readable results.

## Closing

This revision leaves the proposition-level recommendations unchanged but materially narrows the daily-measurement claim. The Proposition 1 decomposition shows that row restriction is not driving the adjusted pattern. The temporal-resolution analysis now reports the uncertainty and coding sensitivity that the claim requires and concludes that a unique displacement is not robustly identified. We appreciate the editor's guidance toward these more precise distinctions.
