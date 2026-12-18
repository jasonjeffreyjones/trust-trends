# Round 2 revision plan

Prepared: **December 18, 2026**  
Paper: *Generalized Trust Among U.S. Survey Respondents, 2024–2026: Evidence from Open Daily Data*  
Publish.fun paper ID: `p_J17ZOJyWVVPsooBu`  
Round-one decision: **major revision**  
Status of this document: **author decisions recorded; no revised analysis has begun**

## 1. Purpose and boundaries

This plan translates every item in the editor’s six-part `key_concerns` list into a specific analysis, manuscript edit, artifact, and verification test. It also records the author’s methodological decisions before the analysis begins.

The authoritative decision and reviewer reports are preserved at:

- [`../round-01/api/status/round-01-editorial-decision.json`](../round-01/api/status/round-01-editorial-decision.json)
- [`../round-01/api/status/round-01-reviewer-reports.json`](../round-01/api/status/round-01-reviewer-reports.json)

The round-one submission is immutable. All round-two derived artifacts will remain under `publish-fun/round-02/`, while approved research-source changes will ultimately be made in the project’s Quarto, R, bibliography, and data files and frozen at a new source commit.

### Fixed date rule for round 2

The revised manuscript is being authored on **December 18, 2026**. We will freeze the cumulative data at **December 17, 2026**, one day earlier, to maximize both data coverage and timeliness while ensuring that every reported result comes from a fixed input. The manuscript will describe this as a revision-stage cutoff choice. It will not call the cutoff, endpoint windows, election windows, or original models “prespecified” unless a timestamped record actually establishes that status.

Required input, confirmed by Jason on December 18, 2026 but not yet ingested:

```text
data/jjjp-ai-support-daily-2026-12-17.csv
```

No analysis should begin until its checksum and structure are recorded and it is checked against the December 15 snapshot.

## 2. Concern ledger

| # | Editor concern | Required resolution | Principal outputs |
|---|---|---|---|
| 1 | Composition-adjusted Proposition 1 estimates | Separate within-sample composition drift from change, then assess the contrast after calibration to Census demographics | Covariate-balance table/plot; unweighted, internally standardized, and Census-calibrated contrasts; diagnostics |
| 2 | Daily-phase-only and equal-date-weighted estimates | Remove the weekly-batch/daily-phase confound and respondent-count weighting concern | A 2 × 2 endpoint specification table and revised Proposition 1 figure/text |
| 3 | Specification and serial-dependence sensitivities | Show how conclusions vary across windows, spline flexibility, nearby-date dependence, and partisan definitions, including alternative Proposition 4 windows | Plan-defined sensitivity grid; robustness tables/plots; block-based intervals |
| 4 | Probability-scale bounds for age-gap stability | Replace reliance on a nonsignificant log-odds interaction with an estimand and interval that directly quantify gap change | Oldest-minus-youngest gap-change estimate, confidence interval, and equivalence assessment |
| 5 | Daily-measurement value and external benchmarks | Quantify what exact dates add and compare levels/age gradients to GSS, Pew, and Marquette | Aggregation comparison; benchmark table; revised Introduction and Discussion |
| 6 | Prespecification and frozen reproduction bundle | Remove unsupported wording, explain the cutoff honestly, and provide a one-command frozen bundle | Terminology audit; immutable snapshot; dependency record; checksums; reproduction command |

## 3. Detailed plan by editor concern

### Concern 1 — Composition-adjusted estimates for Proposition 1

> Results Proposition 1: report reweighted or post-stratified estimates (by age, sex, party, and other released demographics) alongside the unweighted endpoint contrast to test whether sample-composition drift explains the decline.

#### Objective

Conduct two deliberately different adjustments and explain their different aims:

1. **Internal standardization** asks whether the beginning-versus-ending contrast remains when both AI Daily endpoint samples are given the same observed study-sample composition. Its purpose is to isolate composition drift within the collected samples without claiming population representativeness.
2. **Census calibration** asks what the endpoint contrast looks like when each AI Daily endpoint sample is reweighted to the same official demographic profile of U.S. resident adults. Its purpose is to test the contrast under an externally population-calibrated composition, while recognizing that weighting observed demographics cannot eliminate nonprobability-selection bias or unmeasured differences.

#### Planned estimands

1. Retain the unweighted, respondent-weighted endpoint contrast as the descriptive reference.
2. Estimate a **core internally standardized contrast** adjusting for age, sex, and party identification.
3. Estimate an **expanded internally standardized contrast** adding every usable released demographic field with adequate support, expected to include ethnicity, birth country, nationality, language, student status, and employment status.
4. Estimate a **Census-calibrated contrast** using harmonizable official demographic targets for U.S. resident adults aged 18 or older.
5. Report the change from the unweighted estimate to each internally standardized and Census-calibrated estimate in percentage points.
6. Decompose the evidence descriptively by showing how each demographic distribution changed between endpoint windows.

#### Internal standardization method and aim

- Use the pooled respondents from the two endpoint periods as the common target distribution. This symmetric internal target directly asks whether differences in observed sample composition account for the temporal contrast and avoids claiming external population calibration.
- Use calibration weighting by iterative proportional fitting (raking) within each endpoint period so both periods reproduce the same pooled covariate margins. The core analysis will rake on age group, sex, and party; the expanded analysis will add each other usable released demographic after category harmonization and support checks.
- Treat unavailable labels as explicit missing categories where defensible rather than silently deleting them; separately report `DATA_EXPIRED`, `CONSENT_REVOKED`, and ordinary missingness by period.
- Collapse sparse categories only under a written rule based on minimum cell support, with original and collapsed mappings preserved.
- Keep the core and expanded weighting schemes separate so instability from sparse high-dimensional adjustment is visible rather than hidden.
- Report untruncated weights as primary and a 1st-/99th-percentile winsorization as a declared weight-stability sensitivity.

The manuscript will explain that this analysis holds the observed AI Daily composition constant. It addresses the editor’s question about sample-composition drift over time, but it does not estimate a nationally representative trust level.

#### Census calibration method and aim

- Define the target population as U.S. resident adults aged 18 or older.
- Use an official U.S. Census Bureau American Community Survey source released before the December 17 cutoff. At implementation, record the exact ACS product, reference year, release date, table or PUMS variables, retrieval date, and immutable source file/checksum.
- Use one fixed Census target distribution for both endpoint periods so the contrast is not confounded by changing external population margins.
- Harmonize only defensible common categories. The expected core targets are age, sex, and race/ethnicity; nativity, language, employment, and student status may be added when definitions can be aligned transparently and cells have adequate support.
- Party identification cannot be calibrated to Census data because the Census Bureau does not measure it. Party is handled in the internal standardization analysis; this difference between the two analyses will be stated explicitly.
- Prefer transparent calibration/raking weights with documented convergence criteria. Report any category collapsing and all target margins.
- Report untruncated weights as primary and 1st-/99th-percentile winsorized weights as a declared sensitivity, along with effective sample size and balance to the Census targets.

The manuscript will explain that this analysis makes the observed demographic composition more like an official U.S. adult profile. It is a stronger population-composition check, but it does not convert an opt-in Prolific sample into a probability sample or correct selection on unmeasured characteristics.

#### Diagnostics and safeguards

- Table of counts and percentages for every adjustment variable by endpoint period.
- Standardized mean differences or analogous balance diagnostics before and after internal standardization and Census calibration.
- Positivity/overlap diagnostics and, if weights are used, their range, effective sample size, and results before and after a documented truncation sensitivity.
- Date-aware uncertainty using the serial-dependence procedure specified under Concern 3.
- A negative or weakly changed adjusted contrast may strengthen the within-sample trend claim; substantial attenuation or reversal must weaken or change the recommendation.
- Continue to state that neither the internally standardized nor Census-calibrated estimate is a design-based nationally representative estimate.

#### Manuscript and artifact changes

- **Methods:** add a “Composition-adjusted sensitivity analyses” subsection defining both targets, their different aims, variables, missing-data handling, estimators, diagnostics, and limits.
- **Results, Proposition 1:** present unweighted, core internally standardized, expanded internally standardized, and Census-calibrated estimates together.
- **Discussion:** distinguish change remaining after internal standardization, change remaining after Census calibration, unmeasured selection, and population change.
- **Figure/table:** add a compact coefficient/contrast plot and a balance appendix or supplementary table; avoid overloading the primary figure if readability suffers.
- **Response letter:** state the estimator, target population, included fields, diagnostics, numerical change from the unweighted result, and exact manuscript locations.

#### Completion test

Concern 1 is complete only when a reader can reproduce the unweighted, both internally standardized, and Census-calibrated contrasts; inspect balance/overlap and weight diagnostics; understand what question each analysis answers; and see how adjustment changes the substantive recommendation.

---

### Concern 2 — Daily-phase-only and equal-date-weighted estimates

> Methods/Results Proposition 1: re-estimate the endpoint contrast restricted to the daily phase (from April 18, 2024) and with equal weighting of dates, so the weekly-batch baseline cannot drive the result.

#### Objective

Show whether the original decline depends on (a) including the eight weekly-batch collection dates in the beginning window or (b) allowing dates with more respondents to receive more weight.

#### Planned 2 × 2 specification grid

Estimate every combination below:

| Recruitment-period definition | Weighting definition |
|---|---|
| Original-series beginning window, which includes the weekly phase | Respondent-weighted |
| Original-series beginning window, which includes the weekly phase | Equal observed-date weighted |
| Daily phase beginning April 18, 2024 | Respondent-weighted |
| Daily phase beginning April 18, 2024 | Equal observed-date weighted |

For the daily-phase-only 90-day comparison, the proposed beginning window is April 18–July 16, 2024. With the new December 17 cutoff, the corresponding ending 90-day window is September 19–December 17, 2026. Exact inclusive-date arithmetic will be tested in code.

Equal-date weighting will give each observed collection date the same total weight, equivalent to averaging date-specific trust proportions. Dates with no released observations will not be imputed; their number and placement will be reported.

#### Additional checks

- Report observations, observed dates, trust proportions, and interval estimates for every cell in the grid.
- Show the distribution of respondents per date in each window.
- Repeat the grid for the alternative window widths selected under Concern 3.
- Make clear which estimate is the main descriptive comparison and which estimates are sensitivity checks.

#### Manuscript and artifact changes

- **Methods:** make the weekly-to-daily design transition impossible to miss and define equal-date weighting.
- **Results, Proposition 1:** add the four-specification table/plot immediately after the direct endpoint contrast.
- **Primary Proposition 1 visualization:** label the weekly and daily phases and identify which endpoint window overlaps the weekly phase.
- **Discussion:** state whether the recommendation survives restriction to the daily phase and equal date weights.
- **Response letter:** report all four contrasts and point to the updated figure/table and discussion.

#### Completion test

Concern 2 is complete only when the daily-phase-only, equal-date-weighted estimate is visible alongside the original estimate and the conclusion does not rely on prose assurances.

---

### Concern 3 — Specification and serial-dependence sensitivity

> Analytic strategy: report sensitivity of Propositions 1, 2 and 4 to alternative window lengths, spline degrees of freedom, inference allowing serial dependence across nearby dates, and separate analysis of Democratic identifiers versus leaners.

#### Objective

Replace isolated modeling choices with a finite, documented specification grid and show whether each proposition’s recommendation is robust, fragile, or unresolved.

#### Approved sensitivity grid

The exact grid will be frozen in this plan before results are computed.

**Proposition 1**

- Endpoint windows: 60, 90, 120, and 180 calendar days.
- Recruitment phase: original series and daily-phase-only.
- Unit weighting: respondent weighted and equal observed-date weighted.
- Temporal curve: natural-spline degrees of freedom 3, 4, 5, and 6.
- Composition: unweighted, core internally standardized, expanded internally standardized, and Census calibrated where support permits.

**Proposition 2**

- Natural-spline degrees of freedom 3, 4, 5, and 6.
- Direct beginning-to-ending oldest-minus-youngest probability-gap change using the selected endpoint widths.
- Probability-scale confidence intervals and equivalence assessments as detailed under Concern 4.
- Check whether conclusions are artifacts of the oldest age group’s smaller sample by reporting its counts across time and a sensitivity analysis using a less extreme older-group comparison if needed; the required 65+-versus-18–24 estimand remains primary.

**Proposition 4**

- Use symmetric 28-, 35-, 42-, and 44-day windows before and after November 3, 2026.
- Treat the 44-day window as primary because it uses the complete available post-election period through December 17; use 28, 35, and the original 42 days as declared sensitivities.
- Report the direct before/after contrast and segmented trajectory for every window.
- Separate estimates for self-identified Democrats, Democratic leaners, and their combined group.
- Report observed dates and missing collection dates on each side of the election.
- Preserve November 3 as excluded because interview timing relative to election results is unknown.

The December 17 cutoff supplies 44 complete post-election days. Jason initially selected only that window, then decided before analysis to include the alternative window lengths requested by the editor. This revision history is retained here for transparency.

#### Inference allowing nearby-date dependence

- Preserve all responses from a collection date together.
- Use a moving-block bootstrap over consecutive calendar dates as the primary serial-dependence sensitivity, with 2,000 replicates and random seed `20261218`.
- Use block lengths of 7, 14, and 28 days; 14 days is the primary block length, and the others show sensitivity.
- Missing calendar dates remain represented in the calendar sequence rather than being silently treated as adjacent observed days.
- Compare block-based intervals with the existing date-clustered intervals. Do not select whichever interval is most favorable.
- Record bootstrap failures, convergence issues, and effective replicates.

#### Presentation

- Use specification-curve or forest-plot summaries rather than dozens of prose estimates.
- Mark the round-one 42-day specification and the round-two primary 44-day specification in the Proposition 4 sensitivity display.
- Report the range of point estimates and intervals, but base interpretation on the full pattern and plan-defined decision rules rather than a vote count of significant results.
- If conclusions differ materially across reasonable specifications, recommend **Withhold Judgement** or narrow the claim.

#### Manuscript and artifact changes

- **Methods:** add a complete sensitivity-analysis subsection and point to a machine-readable specification table.
- **Results:** include compact sensitivity displays under Propositions 1, 2, and 4.
- **Discussion:** make robustness or fragility part of each Believe/Disbelieve/Withhold recommendation.
- **Reproduction bundle:** save one row per specification with input choices, estimate, standard error/interval, sample size, observed dates, and status.
- **Response letter:** enumerate the grid and summarize whether Proposition 4 changes across the 28-, 35-, 42-, and 44-day windows.

#### Completion test

Concern 3 is complete when the same frozen code runs every declared specification, produces machine-readable results, and documents both alternative Proposition 4 windows and separate Democratic-identifier and leaner estimates.

---

### Concern 4 — Bounds on change in the age gap

> Results/Discussion Proposition 2: replace the reliance on a non-significant interaction with interval estimates or equivalence bounds on change in the oldest-minus-youngest percentage-point gap over time.

#### Objective

Directly estimate the change over time in the probability-scale gap between respondents aged 65+ and respondents aged 18–24. A nonsignificant omnibus interaction will no longer be treated as evidence of stability.

#### Primary estimand

Define:

```text
[(65+ trust − 18–24 trust) in the ending period]
−
[(65+ trust − 18–24 trust) in the beginning period]
```

Report this difference-in-differences in percentage points with a 95% confidence interval using the date-dependence-aware inference specified under Concern 3.

#### Approved equivalence framework

- Primary smallest effect size of interest: **±5 percentage points** for change in the oldest-minus-youngest gap, approved by Jason on December 18, 2026.
- Report whether the full 90% two-one-sided-test interval lies within ±5 points.
- Also show ±3-point and ±10-point margins as declared sensitivity thresholds so the reader can see how the judgment depends on the substantive margin.
- Report the ordinary 95% interval regardless of equivalence-test outcome.
- Do not describe the gap as stable merely because zero lies inside the interval. “Stable” requires either evidence of equivalence under the approved margin or carefully qualified language that the data cannot rule out meaningful change.

The ±5-point primary margin and the ±3-/±10-point sensitivity thresholds were approved before analysis.

#### Extension to the sex-gap stability language

Although key concern 4 names Proposition 2, the editor’s rationale also requests an equivalence-style bound on sex-gap change. Apply the same probability-scale framework to the female-minus-male gap for Proposition 3, with the same approved margins, and revise the stability language accordingly.

#### Manuscript and artifact changes

- **Methods:** define both probability-gap-change estimands and the equivalence margin before presenting results.
- **Results, Proposition 2:** replace the interaction-test-centered stability claim with the interval and equivalence result; retain the omnibus test only as secondary context.
- **Results, Proposition 3:** add the corresponding female-minus-male gap-change interval.
- **Discussion:** separate evidence for persistent average ordering from evidence that the magnitude of the gap was stable.
- **Visualization:** add a gap-over-time panel or endpoint-gap comparison with direct change intervals.
- **Response letter:** quote the estimand, margin, interval, and resulting revision to the recommendation.

#### Completion test

Concern 4 is complete only when a reader can answer, in percentage points, how much widening or narrowing the data rule out and how that answer maps to the word “stable.”

---

### Concern 5 — Value added by daily measurement and external benchmarking

> Introduction/Discussion “What daily measurement contributed”: quantify what the daily series reveals that coarser aggregation would miss, and benchmark trust levels and the age gradient against GSS, Pew and Marquette 2026 estimates, explaining the gap between the 38% observed level and the GSS 2024 level of about 25%.

#### Objective

Demonstrate rather than assert the contribution of exact-date measurement, and place the AI Daily levels and age pattern beside appropriate external estimates without treating unlike surveys as directly interchangeable.

#### Quantifying temporal resolution

Using the same respondents, construct daily, weekly, monthly, and quarterly representations. For each level:

1. Record the number of distinct time points and respondents per point.
2. Re-estimate comparable overall trajectories under a documented complexity rule.
3. Quantify how precisely the timing of the recent decline can be localized.
4. Show whether a local election contrast can be defined without mixing pre- and post-election observations inside the same aggregate period.
5. Compare resulting Proposition 1 estimates and uncertainty where the estimand remains equivalent.
6. State plainly when coarser aggregation changes the question rather than merely reducing precision.

The goal is not to guarantee that daily data produce a different conclusion. If coarser aggregation retains the same evidence, that is itself a result. The manuscript will claim only the gains demonstrated by the comparison.

Potential presentation: a single “resolution ladder” table and a plot showing the same series aggregated by day, week, month, and quarter, with the election date and endpoint windows marked.

#### External benchmark table

Locate and verify primary or peer-reviewed sources for:

- General Social Survey 2024 overall trust estimate and, where available, age estimates.
- Relevant Pew generalized-trust estimates using sufficiently comparable wording.
- Marquette 2026 overall and age-cohort estimates cited by the reviewers.

For each source, record:

- field dates;
- target population and sampling design;
- survey mode;
- weighting;
- exact item wording and response options;
- questionnaire context if documented;
- overall estimate;
- age-group definitions and age estimates;
- uncertainty, if available.

Compute the closest defensible AI Daily comparisons using matching field periods and age categories where possible. Do not force harmonization when wording or categories differ.

#### Explaining the approximately 38% versus 25% gap

The revised Discussion will distinguish plausible contributors that the evidence can support:

- opt-in Prolific sample composition versus probability sampling;
- absence versus presence of population weights;
- web administration and other mode effects;
- item wording, ordering, and questionnaire context;
- field-period differences;
- chance and sampling uncertainty.

The manuscript will not attribute the entire gap to one cause without direct evidence. Composition standardization from Concern 1 will show how much observed released demographics explain within AI Daily, while the benchmark comparison will establish what remains unresolved.

#### Novelty framing

- Acknowledge that Jones’s prior work introduced AI Daily and that the dashboard already displays parts of the data infrastructure.
- Frame the contribution as the proposition-centered, reproducible analysis of recent generalized trust, the direct robustness tests, and the empirical evaluation of what temporal resolution contributes.
- Avoid claiming that the age gradient or daily system itself is novel.

#### Manuscript and artifact changes

- **Introduction:** sharpen the complementary-design claim and preview the explicit resolution comparison.
- **Methods:** describe aggregation and benchmarking rules.
- **Results or Discussion:** add the resolution ladder and benchmark table.
- **Discussion, “What daily measurement contributed”:** replace qualitative claims with numerical comparisons.
- **Limitations:** expand comparability caveats and explain why AI Daily levels are not population estimates.
- **References:** add verified GSS, Pew, and Marquette primary sources and correct metadata before use.
- **Response letter:** identify the exact quantitative demonstration and summarize the benchmark explanation.

#### Completion test

Concern 5 is complete only when the manuscript contains at least one numerical comparison across temporal resolutions and a source-audited benchmark table that directly addresses the approximate 38% versus 25% discrepancy.

---

### Concern 6 — Prespecification language and frozen reproduction bundle

> Methods and Declarations: either document the “prespecified” cutoff and windows with a timestamped plan or commit, or remove the term, and provide a frozen data-and-code bundle that regenerates every reported number.

#### Terminology decision

Remove “prespecified” from the cutoff, endpoint windows, election window, captions, predictions, and any other location. The available commits were created after the December 15 round-one data cutoff and do not establish prospective specification.

Use language such as:

> The revised manuscript was authored on December 18, 2026. We froze the cumulative AI Daily file at December 17, 2026, one day earlier, to maximize data coverage and timeliness while retaining a fixed input for reproducible analysis. The cutoff and analytic windows are transparent analysis choices rather than preregistered or prespecified decisions.

Run a repository-wide audit for `prespecified`, `preregistered`, `a priori`, and equivalent wording before freezing the revision.

This `REVISION_PLAN.md`, once author-approved and committed before analysis, may be cited as a timestamped revision analysis plan. It must not be described as a preregistration, and deviations must be logged rather than erased.

#### Frozen data-and-code bundle

The bundle must contain or point immutably to:

1. Exact December 17, 2026 CSV snapshot.
2. SHA-256 checksum and data manifest: rows, columns, minimum/maximum dates, duplicate-key checks, and missingness summary.
3. All analysis scripts and Quarto sources needed for every manuscript number, table, and figure.
4. A machine-readable results directory containing the primary estimates and full sensitivity grid.
5. R version, platform, locale, package versions, and a dependency lockfile or equivalent restorable environment record.
6. A single noninteractive reproduction command that starts from the frozen data and regenerates the article, figures, tables, and results files.
7. A clean-environment test log showing that command completed successfully.
8. A manifest connecting every reported result and figure to its generating script/output.
9. Checksums for the final bundle.
10. The exact source commit and an immutable release/tag or archival deposit approved by Jason.

Proposed command interface:

```bash
./scripts/reproduce-round-02.sh
```

The script will fail fast if the data checksum, required software, or output checks do not match. It will not download a moving “latest” dataset.

#### Publish.fun submission freeze

- Render the approved Quarto manuscript to GFM in a temporary directory.
- Produce a clean full `manuscript.md`, replacement `abstract.txt`, revised figures, and point-by-point `response-letter.md`.
- Validate all figure URLs and the revision schema.
- Build `revision-payload.json` only after all content is final.
- Record `SOURCE_COMMIT` and `SHA256SUMS` only after the authoritative sources are clean and committed.
- Obtain explicit author approval for the exact payload hash.
- Do not call the revision endpoint without separate explicit authorization.

#### Completion test

Concern 6 is complete only when a clean checkout plus the frozen input can regenerate every reported number with one command and the manuscript contains no unsupported claim of prespecification.

## 4. Secondary reviewer issues to resolve while revising

These items are not substitutes for the six key concerns, but addressing them will reduce the risk of a new correctness or reproducibility objection:

- Verify and correct the publication year and bibliographic metadata for the Spina article.
- Report whether `DATA_EXPIRED` and `CONSENT_REVOKED` demographic labels vary over time and explain their handling.
- Explain the substantive origin of Proposition 4 without portraying it as a preregistered directional hypothesis.
- Keep causal language out of the election analysis.
- Reconcile every updated sample count and date in the abstract, Methods, figures, Results, Discussion, and declarations.
- Reassess all four Believe/Disbelieve/Withhold recommendations after the robustness analyses; do not preserve a verdict merely for continuity with round 1.
- Verify every new literature claim against the primary source and synchronize `references.bib`.

## 5. Planned file changes after plan approval

| Project file or area | Planned role |
|---|---|
| `data/jjjp-ai-support-daily-2026-12-17.csv` | Confirmed fixed input; intake verification pending |
| Frozen official Census/ACS target file | External demographic calibration target, exact release to be documented and checksummed |
| `R/results-analysis.R` | Refactor shared estimands and add primary round-two models |
| New R sensitivity/reproduction scripts, if warranted | Keep the specification grid and bundle checks auditable rather than overloading one script |
| `sections/methods.qmd` | Cutoff rationale, standardization, equal-date weighting, sensitivities, equivalence, aggregation comparison |
| `sections/results.qmd` | Updated primary estimates and concern-specific robustness evidence |
| `sections/introduction.qmd` | Refined novelty and benchmark framing |
| `sections/discussion.qmd` | Evidence-based recommendations, benchmark explanation, daily-resolution contribution, limitations |
| `index.qmd` | Updated abstract and dates/counts |
| `references.bib` | Verified GSS, Pew, Marquette, and corrected article metadata |
| `publish-fun/round-02/` | Derived submission, response letter, figures, frozen manifests, sanitized API receipts |

No authoritative source file listed above will be edited until this revised plan is publicly frozen and the required inputs pass intake checks.

## 6. Ordered execution sequence

### Phase A — Author decisions and data intake

1. Record Jason’s confirmation that `data/jjjp-ai-support-daily-2026-12-17.csv` is the intended final cumulative snapshot.
2. Record its SHA-256 without modifying it.
3. Compare schema, row identity, historical rows, and date coverage to the December 15 snapshot; investigate any retrospective changes.
4. Retrieve and freeze the exact official Census/ACS target source and document category harmonization without estimating results.
5. Publicly commit the approved plan and input manifests before running results.

### Phase B — Analysis implementation

6. Refactor common data cleaning and estimand functions with deterministic tests.
7. Implement Concern 1 internal-standardization and Census-calibration diagnostics and estimates.
8. Implement Concern 2’s 2 × 2 daily-phase/date-weighting grid.
9. Implement Concern 3’s fixed sensitivity grid and moving-block inference.
10. Implement Concern 4’s probability-gap changes and equivalence tests.
11. Implement Concern 5’s temporal-resolution comparison and source-audited benchmark table.
12. Export tidy machine-readable results before drafting prose.

### Phase C — Independent reconciliation

13. Recompute central estimands through a second, simpler route where feasible.
14. Reconcile counts, dates, confidence intervals, labels, and recommendation logic.
15. Inspect every revised figure at publication size.
16. Record deviations from this plan with date, rationale, and impact.

### Phase D — Manuscript revision

17. Update Methods before Results so all estimands and decisions are declared in the manuscript.
18. Revise each Results subsection and its opening production-quality visualization.
19. Re-evaluate and rewrite Discussion recommendations from the completed evidence.
20. Update Introduction, abstract, benchmark framing, limitations, predictions, and declarations.
21. Run a terminology audit for unsupported prespecification language.

### Phase E — Reproduction and submission bundle

22. Build and test the one-command reproduction bundle in a clean temporary checkout.
23. Freeze package versions, source commit, manifests, and checksums.
24. Render the Quarto manuscript to GFM and prepare the clean revision package.
25. Complete `response-letter.md` concern by concern with verified locations and values.
26. Validate locally and through Publish.fun without submitting.
27. Present the full diff, rendered article, response letter, payload, and SHA-256 to Jason.
28. Submit only after explicit approval of that exact payload and a separate instruction to call the revision endpoint.

## 7. Acceptance criteria before requesting submission approval

- [ ] All six editor concerns have a direct response and manuscript location.
- [ ] Updated data through December 17 are frozen and checksummed.
- [ ] All old December 15 dates, counts, and estimates are either updated or explicitly retained for a stated reason.
- [ ] Internal composition adjustment includes age, sex, party, and all other usable released demographics.
- [ ] A separate Census-calibrated analysis uses documented official margins and explains its different aim and limitations.
- [ ] Daily-phase-only and equal-date-weighted estimates are reported.
- [ ] Sensitivity grids cover the approved windows, spline degrees of freedom, nearby-date dependence, and partisan identifiers versus leaners.
- [ ] Proposition 4 sensitivity results cover symmetric 28-, 35-, 42-, and 44-day windows.
- [ ] Age-gap and sex-gap changes are reported on the percentage-point scale with intervals and approved equivalence margins.
- [ ] Daily resolution is compared numerically with coarser aggregation.
- [ ] GSS, Pew, and Marquette benchmarks are source-audited and comparability limits are explicit.
- [ ] Unsupported “prespecified” language is absent.
- [ ] One command reproduces all reported numbers, tables, and figures from the frozen snapshot.
- [ ] Figures remain interpretable outside the article and contain complete source captions.
- [ ] References, cross-references, and response-letter locations have been checked.
- [ ] The final revision payload passes Publish.fun validation with no unresolved warning.
- [ ] Jason has approved the exact payload hash and separately authorized submission.

## 8. Author decisions recorded December 18, 2026

1. Use `data/jjjp-ai-support-daily-2026-12-17.csv` as the final cumulative analysis snapshot.
2. Conduct both internal study-sample standardization and a separate reweighting to official Census/ACS adult demographics; explain the distinct aim and limitation of each.
3. Use ±5 percentage points as the primary equivalence margin for age- and sex-gap change, with ±3 and ±10 points as sensitivity thresholds.
4. Use a symmetric 44-day window before and after the election as primary and satisfy the editor’s request with 28-, 35-, and 42-day sensitivity windows. This supersedes the author’s earlier same-day preference for a 44-day-only analysis.
5. Maintain a diligent, transparent public GitHub record and tell Jason when a repository check-in is appropriate.

## 9. Public GitHub check-in plan

Because the repository is public, every push is a publication event. Use three deliberate checkpoints:

### Checkpoint 1 — Before analysis

After Jason has read this updated plan and the staged files have been checked for secrets, commit and push:

- the confirmed December 17 data snapshot and its checksum/manifest;
- the archived round-one decision and reviewer reports, after sanitization review;
- this approved revision plan and round-two stubs; and
- no analysis results.

This checkpoint gives the revision choices a public timestamp before new results are computed. It is the next recommended check-in.

### Checkpoint 2 — After analysis audit

Once the complete analysis code, machine-readable results, and figures reproduce cleanly and have been reconciled, commit and push them with the analysis-plan deviation log. Do not wait until after prose is written to expose undocumented analytical changes.

### Checkpoint 3 — Final pre-submission freeze

After the manuscript, response letter, and reproduction bundle are author-approved, commit the exact sources, push them, and create a permanent Git tag and GitHub release containing the checksummed bundle. Record that commit and release URL in the manuscript declarations and response letter. A separate DOI archive can be considered later if it materially improves preservation or citation; it is not required for the current plan.

