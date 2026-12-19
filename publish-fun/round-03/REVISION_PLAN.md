# Round 3 revision plan

Prepared: **December 19, 2026**

Paper: *Generalized Trust Among U.S. Survey Respondents, 2024–2026: Evidence from Open Daily Data*

Publish.fun paper ID: `p_J17ZOJyWVVPsooBu`

Round-two decision: **minor revision**

Status: **approved by Jason Jeffrey Jones on December 19, 2026; local implementation authorized**

## 1. Purpose and boundaries

This plan translates the round-two editor decision into a bounded set of analyses, manuscript edits, artifacts, and verification tests. The editor states that the six round-one concerns were substantively addressed and identifies a direct path to acceptance: add uncertainty and sensitivity for the temporal-localization result, separate reweighting from complete-case restriction in Proposition 1, and correct one benchmark sentence.

The authoritative feedback is preserved in:

- [`api/status/round-02-editorial-decision.json`](api/status/round-02-editorial-decision.json)
- [`api/status/round-02-reviewer-reports.json`](api/status/round-02-reviewer-reports.json)
- [`api/status/20261218T221313Z.json`](api/status/20261218T221313Z.json)

The round-one and round-two submission directories are immutable. Round-three results, figures, reproduction records, response materials, and API records will use new round-three paths. No upload, validation request, push, or revision submission is authorized by this plan. An exact final payload and its SHA-256 hash will require separate approval before submission.

### Fixed inputs

Round 3 will retain the exact data and external inputs reviewed in round 2:

- `data/jjjp-ai-support-daily-2026-12-17.csv`, SHA-256 `ff0f1c0eec8eb5c15df856809e2daa4b2d6592097d7608cc846bed0bffb40a06`
- `data/acs-2025-national-adult-targets.csv`, SHA-256 `7521c30be621e5ecb51501d91ca167006428084a4fcf1bc45634051a90dbd91b`
- `data/external-trust-benchmarks.csv`, SHA-256 `88e483ebc48d6e376abb36518f0e7afc68070813cc7e43a32db8bf16d633b703`

We will not extend the cutoff. The editor requested bounded analyses on the existing data, and adding observations would alter the election window, endpoint estimates, sample counts, and already-reviewed results.

## 2. Feedback diagnosis and response ledger

| # | Status | Feedback | Planned resolution | Main outputs |
|---|---|---|---|---|
| 1 | Required | Figure 5's 68-day daily-to-quarterly localization difference has no uncertainty or specification sensitivity | Add paired block-bootstrap intervals, spline-df and bin-date sensitivity, common-support rules, and conditional interpretation | Revised Figure 5; temporal-resolution point, bootstrap, and sensitivity CSVs |
| 2 | Required | Methods do not say which dates represent coarser bins or confirm a common comparison span | Define calendar bins, representative dates, boundary handling, daily derivative grid, and no-extrapolation common span | Revised Methods and machine-readable support audit |
| 3 | Required | Proposition 1 confounds adjustment with complete-case restriction | Add unweighted contrasts on exactly the rows used by every core, expanded, and Census-adjusted estimate; decompose the change from the full unweighted estimate | Revised Figure 1C; same-row decomposition CSV; Results and Discussion edits |
| 4 | Required | The Introduction incorrectly says 36.7% falls between 25% and 34% | State that 36.7% is above both benchmarks and closer to Pew's 34% | Corrected Introduction |
| 5 | Required | Proposition 1 interpretation understates non-decisive adjusted intervals | Explicitly state which expanded and Census intervals include zero and identify the evidence supporting the recommendation | Revised Results and Discussion |
| 6 | Recommended cleanup | Spina's article appeared online in 2021 before assignment to its 2025 issue | Retain the final issue citation and add a transparent online-first note | Introduction and bibliography note |
| 7 | Recommended cleanup | Democratic-leaner estimates and the 28-day block result can be overread | Label the leaner split descriptive/exploratory and explain the limited block information in an 88-day window | Methods, Proposition 4 Results, and Discussion |
| 8 | Verification clarification | Reviewer asked whether the clean-run report is included | Carry forward an updated verification report in the frozen bundle and identify it explicitly in the response | Round-three reproduction bundle and response letter |

Items 1–5 are the editor's acceptance conditions. Items 6–8 are low-risk clarifications responsive to reviewer comments; they do not introduce a new research question.

## 3. Analysis A: uncertainty and sensitivity for temporal localization

### 3.1 Estimand

For each temporal resolution—day, week, month, and quarter—the estimand is the calendar date on which the fitted trust probability has its most negative one-day change. The main between-resolution estimand is:

> daily steepest-decline date minus quarterly steepest-decline date, in calendar days.

A positive value means that the daily model places the steepest decline later than the quarterly model. Dates will be treated as estimates with uncertainty, not as known change points or causal event dates.

### 3.2 Calendar bins and representative dates

- Days retain their observed calendar dates.
- Weeks run Monday through Sunday.
- Months and quarters use ordinary calendar boundaries.
- The **primary** representative date for a weekly, monthly, or quarterly bin is the midpoint of its nominal calendar interval, clipped to the observed series boundaries for the first or last partial bin.
- **Sensitivity codings** assign each bin its calendar start or calendar end, likewise clipped at the series boundaries.
- If an interval has an even number of days, the documented rounding rule will be applied consistently to every bin and tested directly.

Midpoint coding is primary because it does not mechanically assign an entire interval to its earliest or latest day. Start and end coding reveal how much estimated localization depends on that convention.

### 3.3 Model and common calendar span

Within each resolution and coding, aggregate successes and trials by bin and fit the same binomial natural-cubic-spline model. Four spline degrees of freedom remain the primary model; degrees of freedom 3, 4, 5, and 6 form the complete sensitivity grid.

For every combination of bin coding and spline degrees of freedom:

1. determine the encoded-date support of all four resolutions;
2. take the intersection of those supports;
3. evaluate all four fitted curves on the same daily calendar grid within that intersection; and
4. find the most negative adjacent-day fitted change on that common grid.

No derivative maximum outside a model's encoded-date support will be used. The exact common start and end dates will be written to the result file for every specification. This corrects the round-two analysis, which searched through December 17 even though start-coded quarterly time had its last encoded point on October 1.

### 3.4 Paired moving-block bootstrap

The primary uncertainty analysis will use 2,000 paired moving-block replicates with a fixed, recorded seed and a 14-calendar-day block length. Seven- and 28-day blocks will be reported as dependence sensitivities.

The resampling unit is the calendar day, including zero-response days in the calendar sequence. We will use a fixed-design residual moving-block bootstrap: standardized date-level residuals from the primary daily spline are sampled in overlapping calendar blocks and added to fitted counts at the original target dates. Original calendar labels, response counts, spline bases, and comparison spans remain fixed. Each resulting pseudo-dataset will be applied to all four temporal resolutions in a replicate, ensuring that the daily-minus-quarterly contrast is paired rather than formed from unrelated marginal intervals and that resampling does not erase the fitted long-run trend.

Bootstrap intervals will be computed for the primary midpoint-coded, four-df specification at all three block lengths. The full df 3–6 by start/midpoint/end coding grid will supply the requested specification sensitivity without presenting dozens of secondary bootstrap intervals as though they were co-primary.

For each resolution and block length, report:

- the original point date;
- the bootstrap median date;
- the 2.5th and 97.5th percentile dates;
- the number and percentage of successful replicates; and
- the empirical distribution's main features if it is visibly multimodal or boundary-concentrated.

For the daily-minus-quarterly contrast, report the point difference and paired 95% percentile interval in days. The 14-day block result is primary; 7- and 28-day results remain visible rather than being selected according to outcome.

### 3.5 Interpretation rules fixed before analysis

- We will not describe the daily point date as the true date of change.
- We will use “more precise” only if the daily bootstrap interval is materially narrower than the quarterly interval; a different point date alone does not establish greater precision or accuracy.
- If the paired 95% interval contains zero, the manuscript will say that the magnitude and direction of the daily-to-quarterly displacement are unresolved.
- If the date intervals overlap substantially or the displacement changes sign across spline degrees of freedom or reasonable bin codings, the 68-day claim will be withdrawn and replaced with a restrained statement that estimated timing is sensitive to aggregation choices.
- Even if the paired interval excludes zero, the conclusion will be limited to evidence that aggregation changes fitted localization. It will not identify an election effect or establish that the daily date is correct.
- The durable advantage that can be stated regardless of the result is that retaining exact dates preserves the option to define event windows and alternative aggregations after collection; that is a data-resolution property, not a statistical accuracy claim.

### 3.6 Outputs and presentation

Planned machine-readable outputs under `results/round-03/`:

- `temporal-resolution-point-estimates.csv`
- `temporal-resolution-bootstrap.csv`
- `temporal-resolution-sensitivity.csv`
- `temporal-resolution-support-audit.csv`

Figure 5 will be rebuilt as a production-quality multi-panel figure:

- Panel A: steepest-decline dates and 95% block-bootstrap intervals for all four resolutions under the primary model;
- Panel B: the paired daily-minus-quarterly difference under 7-, 14-, and 28-day blocks; and
- Panel C: the complete spline-df by bin-coding sensitivity grid.

The title and caption will be neutral until the results are known. The caption will name the bin coding, common span, spline degrees of freedom, bootstrap block length and replicate count, frozen source, and nonprobability-sample limitation.

## 4. Analysis B: separating row restriction from reweighting

### 4.1 Required comparisons

For each scope (original-series endpoint windows and daily-phase endpoint windows) and each adjustment target (internal core, internal expanded, and Census calibrated), estimate:

1. the existing unweighted contrast on every eligible endpoint response;
2. an unweighted contrast on exactly the complete-case rows entering that adjustment; and
3. the adjusted contrast on those same rows.

Repeat the row-matched comparison for untruncated and winsorized weights. The same-row unweighted value will be identical across weight treatments when their row sets are identical; duplicated display will be avoided while the result file preserves the mapping.

### 4.2 Percentage-point decomposition

For each adjustment, report:

- **row-restriction component:** same-row unweighted minus full-sample unweighted;
- **reweighting component:** adjusted minus same-row unweighted; and
- **total change from the reference:** adjusted minus full-sample unweighted.

On the probability scale, the two components must sum exactly to the total change, within numerical tolerance. Each unweighted and adjusted endpoint contrast will retain a date-clustered 95% confidence interval. The decomposition is descriptive; we will not imply that its components are causal.

### 4.3 Interpretation rules

- “Attenuation from adjustment” will refer only to the adjusted-versus-same-row difference.
- Any change caused by dropping incomplete rows will be described separately as complete-case selection.
- The manuscript will state plainly that the original and daily-phase expanded internal-standardization intervals include zero, as do both untruncated Census-calibrated intervals.
- The **Believe** recommendation will be retained only if the full evidence pattern after decomposition still warrants it. If retained, its basis will be stated as the unweighted, core-standardized, daily-phase, equal-date, alternative-window, spline, and block-bootstrap evidence—not the individually non-decisive expanded or Census specifications.
- If the same-row comparisons reveal that row restriction explains most of the apparent attenuation or produces a materially different direction, the interpretation and recommendation will be reconsidered rather than forced to match round 2.

### 4.4 Outputs and presentation

Planned outputs under `results/round-03/`:

- `proposition1-same-row-comparisons.csv`
- `proposition1-adjustment-decomposition.csv`
- an updated verification table linking each adjusted estimate to its exact row count and same-row comparator.

Figure 1C will distinguish full-sample unweighted, same-row unweighted, and adjusted estimates without overloading the plot. The exact design will be selected after inspecting the estimates, but all three quantities and their sample sizes will remain recoverable from the figure or adjacent text.

## 5. Manuscript revisions

### Introduction

- Replace “36.7% falls between about 25% and 34%” with the arithmetically correct statement that AI Daily's 36.7% is above both estimates and closer to Pew's 34% than to the GSS value of about 25%.
- Note that Spina's article was first published online in 2021 and later assigned to the 2025 journal issue, while retaining the final issue citation.
- Do not add a new novelty claim before the localization uncertainty is known.

### Methods

- Define the week, month, and quarter bins; representative-date rules; partial-bin clipping; spline grid; common-support restriction; derivative calculation; and tie-breaking rule.
- Define the paired moving-block bootstrap, fixed seed, 2,000 replicates, block lengths, success accounting, and paired date-difference interval.
- Define the same-row unweighted estimand and the row-restriction/reweighting decomposition.
- Label the Democratic-identifier/leaner split as exploratory/descriptive and explain that the 28-day block sensitivity has very few block-length equivalents within each 44-day side of the election window.

### Results

- Proposition 1: report full-sample, same-row, and adjusted contrasts with row counts and intervals; quantify the two decomposition components; state explicitly which expanded and Census intervals include zero.
- Temporal resolution: report uncertainty for each resolution's date, the paired daily-minus-quarterly interval, the full df 3–6 and date-coding pattern, and any multimodality or boundary concentration.
- Proposition 4: retain the full sensitivity pattern but avoid presenting the small leaner subgroup as established heterogeneity.

### Discussion

- Proposition 1: state the precise evidentiary basis for Believe or change the recommendation if the new decomposition warrants it.
- “What daily measurement contributed”: replace the unsupported precision claim with the strongest statement allowed by the fixed interpretation rules.
- Limitations: note that an argmin date from a smooth exploratory curve is specification-sensitive and may have an irregular uncertainty distribution.
- Predictions for December 2027: revise only if the new analyses change the present evidentiary interpretation.

### Abstract, declarations, and references

- Change the abstract only if a headline interpretation or recommendation changes; avoid adding technical detail that belongs in Methods or Results.
- Keep authorship, AI-use, funding, competing-interest, ethics, data/code, and license statements unchanged unless the author identifies a factual update.
- Add the online-first bibliographic clarification for Spina.
- Point readers to the updated round-three verification report and exact source commit.

## 6. Verification and reproducibility

Before manuscript interpretation, automated checks must establish that:

1. the three frozen input checksums match round 2;
2. round-one and round-two bundle files have not changed;
3. every adjusted estimate maps to the exact same rows as its unweighted comparator;
4. decomposition components sum to the adjusted-minus-reference total within `1e-10`;
5. every bin is assigned to the documented calendar interval and representative date, including leap-year and first/last partial bins;
6. all four resolutions share an identical derivative-search span within each specification and no search point is extrapolated beyond encoded support;
7. the bootstrap uses the identical residual-based pseudo-dataset across resolutions within each replicate;
8. all planned df, bin-coding, resolution, and block-length combinations are present;
9. bootstrap failures are counted and reported rather than silently removed;
10. the legacy round-two point estimates can be reproduced as an audit before applying the corrected support rule;
11. Figure 1 and Figure 5 labels, captions, intervals, and manuscript numbers agree with their CSVs;
12. all five figures render successfully in PNG and PDF, citations resolve, and no Quarto syntax leaks into the submission Markdown; and
13. a clean, offline, one-command reproduction regenerates all round-three results, figures, manuscript derivatives, checksums, and a human-readable verification report.

The round-three bundle will record package versions, session information, input and artifact checksums, the authoritative source commit, and the exact command used to reproduce the revision.

## 7. Response letter and final audit

The response letter will quote and answer each of the editor's five concerns separately. Each response will give the new result, manuscript location, figure/table location, and machine-readable artifact. Reviewer-only clarifications will follow in a short additional section rather than being presented as editor requirements.

Before any external action:

1. reconcile every response-letter claim to the rendered manuscript and result files;
2. verify the corrected benchmark arithmetic and Spina publication history;
3. visually inspect Figures 1 and 5 at publication size;
4. run the complete offline reproduction and local submission audit;
5. derive a new round-three payload without mutating prior-round artifacts;
6. record the exact payload SHA-256; and
7. obtain Jason Jeffrey Jones's explicit approval of that exact payload before any revision endpoint is called.

## 8. Author decisions

Jason Jeffrey Jones approved all three recommended defaults on December 19, 2026:

1. **Keep the December 17 frozen data and all reviewed inputs unchanged.** Approved.
2. **Use the temporal-localization specification:** midpoint bin dates primary; start/end sensitivities; df 4 primary and df 3–6 sensitivity; 2,000 paired calendar-block replicates; 14-day blocks primary with 7/28-day sensitivities; common-support/no-extrapolation rule. Approved.
3. **Include the reviewer-only cleanups:** Spina online-first note, descriptive labeling of leaner estimates, caution about the 28-day election bootstrap, and explicit verification-report pointer. Approved.

Approval of this plan authorizes local analysis, manuscript editing, figure generation, and offline verification only. It does not authorize upload, public push, API validation, or submission.
