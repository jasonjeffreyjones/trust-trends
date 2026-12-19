# Generalized Trust Among U.S. Survey Respondents, 2024–2026: Evidence from Open Daily Data
Jason Jeffrey Jones
2026-12-19

## Introduction

Everyday cooperation rests on expectations about people we may not know
well. We accept another person’s promise, enter exchanges we cannot
monitor completely, and expect strangers to follow shared rules.
*Generalized trust* names the broad expectation that other people can
usually be relied upon. It differs from confidence in a government,
institution, or known individual because its object is “most people.”
Social scientists study it both as an important orientation and as a
component of social capital that can make cooperation less costly
([Delhey et al., 2011](#ref-delhey2011); [Nannestad,
2008](#ref-nannestad2008)).

A standard survey item asks respondents to choose between saying that
most people can be trusted and saying that one cannot be too careful in
dealing with people. The item’s durability makes it useful for tracking
change, but its simplicity also demands restraint. A binary answer
compresses a complicated judgment, and respondents need not imagine the
same set of people when they hear “most people” ([Delhey et al.,
2011](#ref-delhey2011); [Sturgis & Smith, 2010](#ref-sturgis2010)). Even
small wording differences matter: replacing “can’t be too careful” with
“most people can’t be trusted” produces a substantially higher trusting
share ([Pew Research Center, 2025](#ref-pew2025method)). We therefore
treat the response as a concise indicator of generalized trust and
compare surveys only when their response alternatives are understood.

### A long decline observed at long intervals

U.S. research repeatedly documents a long-run decline. Putnam
([1995](#ref-putnam1995)) placed falling trust within a broader account
of weakening social capital. Using several indicators, Paxton
([1999](#ref-paxton1999)) found declining trust in individuals but not
uniform deterioration in institutional confidence or association.
Analyses of General Social Survey (GSS) data found lower interpersonal
trust over time while differing over the roles of historical period,
birth cohort, and aging ([Robinson & Jackson, 2001](#ref-robinson2001);
[Schwadel & Stout, 2012](#ref-schwadel2012); [Twenge et al.,
2014](#ref-twenge2014)). Later work extended the decline through 2018
([Mewes et al., 2021](#ref-mewes2021)), and analysis through 2024
reported that the trusting share fell from 49% in 1984 to about 25% in
2024 ([Bollyky et al., 2026](#ref-bollyky2026)). This history makes
recent decline plausible, but it does not dictate what happened within
2024–2026. A decades-long trend can pause, accelerate, or reverse over
shorter intervals.

Age differences complicate the aggregate story. Older respondents
generally report more trust, but cross-sectional differences can reflect
aging, birth-cohort differences, or events experienced in a shared
period. The classic age–period–cohort problem means that a visible age
gradient and a stable age gradient are separate empirical claims
([Robinson & Jackson, 2001](#ref-robinson2001); [Schwadel & Stout,
2012](#ref-schwadel2012)). Recent evidence makes that distinction
especially important. GSS trends through 2024 suggest particularly sharp
decline among younger adults ([Bollyky et al., 2026](#ref-bollyky2026)).
In Pew Research Center’s nationally representative 2023–2024 Religious
Landscape Study, 26% of adults aged 18–29 and 44% of adults aged 65 or
older selected the trusting response ([Pew Research Center,
2025](#ref-pew2025method); [Silver et al., 2025](#ref-pew2025trust)).
Marquette’s 2026 national polls likewise show a steep ordering by birth
cohort, although their less cautionary response alternative produces
higher absolute levels ([Marquette Law School Poll,
2026](#ref-marquette2026trust)).

Sex differences provide another benchmark. Prior GSS analysis found
women somewhat less trusting than men after adjustment ([Alesina & La
Ferrara, 2002](#ref-alesina2002)). Pew’s 2023–2024 estimates similarly
placed men at 37% and women at 32% ([Silver et al.,
2025](#ref-pew2025trust)). The proposition we evaluate specifies the
opposite direction and also claims stability, so direction and stability
must be evaluated separately.

Political events may operate on a shorter clock. Generalized trust is
not political trust, yet partisan identities and electoral experiences
can spill into judgments about people. Stronger partisan identification
was associated with lower generalized trust in GSS data from 1972–2014
([Hooghe & Oser, 2017](#ref-hooghe2017)). A panel study surrounding the
2016 presidential election—published online in 2021 and assigned to a
2025 journal issue—found a meaningful decline among losing voters with
strong Democratic attachments, but not among weakly attached Democrats
or election winners ([Spina, 2025](#ref-spina2025)). That result
motivates a descriptive comparison of Democratic identifiers and leaners
after the 2026 election; it does not predict the direction of their
response.

### What an open daily series can add

High-quality national surveys are indispensable for estimating
population levels and decades-long trends, but annual or biennial
observations reveal little about when recent movement occurred. A daily
repeated cross-section serves a different purpose. It can compare
equally defined periods, distinguish a local event window from the rest
of the series, preserve the calendar gaps between observations, and show
how conclusions change when observations are aggregated to weeks,
months, or quarters. It does not, by its frequency alone, make an opt-in
sample representative or turn a temporal association into a causal
effect.

We use AI Daily, an automated system created and controlled by Jason
Jeffrey Jones Productions that recruits U.S. adult participants through
Prolific, removes recruitment identifiers, and releases cumulative open
microdata ([Jones, 2024](#ref-jones2024), [2026](#ref-jones2026)). The
frozen file contains 11,315 released rows on 968 observed dates from
February 16, 2024, through December 17, 2026; 11,313 rows contain a
valid trust response. We chose December 17 as the round-two cutoff to
maximize both data coverage and timeliness while retaining a fixed
input, and we retain that same file in this revision so the editor’s
requested analyses are evaluated on the reviewed observations. This is a
documented revision-stage choice, not a claim that the date or analysis
windows were preregistered.

The series’ overall trusting share, 36.7%, is above both the GSS 2024
estimate of about 25% and Pew’s 2023–2024 estimate of 34%; it is much
closer to Pew, while Marquette reports 54% in 2026 with a materially
different response alternative ([Bollyky et al.,
2026](#ref-bollyky2026); [Marquette Law School Poll,
2026](#ref-marquette2026trust); [Silver et al.,
2025](#ref-pew2025trust)). These gaps are not a league table of survey
quality. They may reflect selection into Prolific, weighting, field
period, mode, sample composition, and wording. We use internal
standardization and calibration to 2025 American Community Survey
demographics to ask how observed composition affects the temporal
contrast, while explicitly recognizing that weighting cannot correct
selection on unmeasured characteristics ([U.S. Census Bureau,
2026](#ref-census2026acs)).

We assess how much the available evidence should move belief in four
propositions:

1.  **Generalized trust decreased over time.** Among the sampled
    American adults, the proportion choosing “Most people can be
    trusted” was lower toward the end of the series than toward its
    beginning.

2.  **Generalized trust differed by age, and those differences were
    stable over time.**

3.  **Female respondents reported more generalized trust than male
    respondents, and that difference was stable over time.**

4.  **Democrats’ generalized trust increased after the November 3, 2026
    election.**

These are propositions to evaluate, not conclusions assumed in advance.
We report probability-scale effect sizes and uncertainty,
composition-adjusted estimates, alternative window and spline
specifications, and moving-block intervals that allow dependence across
nearby dates. The Discussion then recommends **Believe**,
**Disbelieve**, or **Withhold Judgement** for each proposition and
predicts the likely state of evidence in December 2027.

## Methods

### Study design and data source

We analyze repeated cross-sectional data from AI Daily by Jason Jeffrey
Jones Productions. AI Daily connects a Qualtrics questionnaire to
participant recruitment through Prolific, retrieves completed responses
and participant-supplied demographics, removes the recruitment
identifier used to join those records, and publishes cumulative
anonymized microdata. Its workflow uses open R and Python code with
scheduled automation ([Jones, 2026](#ref-jones2026)). Jason Jeffrey
Jones created and controls AI Daily.

AI Daily used Prolific’s Standard Sample restricted to people whose
current country of residence was the United States. Eligible Prolific
members could choose to accept the study. Recruitment was repeated
cross-sectional, not longitudinal: each released row represents a newly
recruited response rather than a repeated observation of a panel member.
New respondents were obtained by increasing the original Prolific
study’s requested participant count. The eligible pool was sampled
without replacement, so an account could not complete the study
repeatedly. The design describes successive samples, not within-person
change.

The Qualtrics questionnaire contained six survey items. Respondents
reviewed study information and chose whether to continue. Each completed
response received \$0.30, with an additional platform fee paid to
Prolific ([Jones, 2026](#ref-jones2026)). The automated workflow
retained completed and consented records, matched questionnaire
responses to Prolific profile fields, and removed the Prolific
participant identifier before publication.

Collection began February 16, 2024. During an initial weekly phase, 639
responses were released on eight collection dates through April 11.
Daily operation began April 18, with a target of 11 new respondents per
day ([Jones, 2026](#ref-jones2026)). The frozen archive contains 11,315
rows on 968 observed dates through December 17, 2026. Fifteen dates in
the daily phase have no released observations, and daily sample sizes
occasionally differ from the target.

We froze the cumulative file on December 17, 2026, during the round-two
revision to maximize the amount and timeliness of available data while
retaining a fixed input. We retain that exact file for round three
rather than changing the observations underlying the reviewed results.
The cutoff and analysis windows are transparent revision-stage choices.
We do not describe them as preregistered or prespecified. The
authoritative file is `data/jjjp-ai-support-daily-2026-12-17.csv`,
SHA-256
`ff0f1c0eec8eb5c15df856809e2daa4b2d6592097d7608cc846bed0bffb40a06`.

The source contains 12 later rows that exactly duplicate all 16 released
values of an earlier row. Those duplicates were already present in the
earlier December 15 snapshot. Because the release has no respondent
identifier, identical released values do not establish that two rows are
the same person. Primary analyses therefore retain every released row,
and a declared sensitivity removes only each later exact copy.

This design provides dense temporal coverage but not a probability
sample of U.S. adults. Participation required Prolific membership,
eligibility, encountering the study, and choosing to participate. AI
Daily did not use population quotas. We therefore distinguish three
targets: the unweighted analyses describe released AI Daily respondents;
internal standardization asks about change at a fixed AI Daily sample
composition; Census calibration asks about change after aligning
selected observed demographics to a U.S. adult profile. None is a
design-based nationally representative estimate.

### Human subjects, consent, and privacy

Respondents consented by accepting and completing the online survey and
could stop at any time without penalty. In the author’s assessment, the
collection meets the exemption criteria for survey research under 45
C.F.R. § 46.104(d)(2): the released records contain no information
through which identities can readily be ascertained directly or through
linked identifiers ([U.S. Department of Health and Human Services,
2018](#ref-hhs2018)). No institutional review board or other ethics body
made this determination. The workflow used the Prolific identifier only
to join the survey and demographic record, then removed it. Some
demographic values were later replaced by Prolific with `DATA_EXPIRED`
or `CONSENT_REVOKED`; we treat these as unavailable values and report
them by year rather than interpreting them as characteristics.

### Measures

#### Generalized trust

The outcome is the standard binary generalized-trust item introduced by
Rosenberg ([1956](#ref-rosenberg1956)):

> Generally speaking, would you say that most people can be trusted or
> that you can’t be too careful in dealing with people?

Respondents selected “Most people can be trusted” or “You can’t be too
careful in dealing with people.” We code the former 1 and the latter 0.
Two of 11,315 rows lack a usable response, leaving 11,313 for outcome
analyses. This forced choice is an indicator of generalized trust, not a
scale of intensity or a measure of confidence in government.

#### Date, age, sex, and party

`Obs_Date` is the collection date. Full-series models use calendar days
since February 16, 2024, preserving dates without observations. For the
election analysis, November 3, 2026 is day zero. November 3 responses
are excluded from before/after comparisons because interview timing
relative to election results is unknown.

Age and sex come from Prolific profiles. Numeric age is grouped as
18–24, 25–34, 35–44, 45–54, 55–64, and 65 or older. We do not interpret
these repeated-cross-sectional age differences as effects of aging
because age, cohort, and period cannot be separated. For Proposition 3,
we use records labeled `Female` or `Male`; `Prefer not to say` and
unavailable values are not assigned to either category. The labels
follow the released field, which does not separately measure gender
identity.

Party identification was measured in the questionnaire. Respondents
first chose Democrat, Republican, independent, or something else; those
not choosing a major party were asked whether they leaned Democratic or
Republican. Combined Democrats include Democratic identifiers and
Democratic leaners ([Pew Research Center, 2014](#ref-pew2014)).
Proposition 4 reports this conventional combined group and then
separates identifiers from leaners.

### Analytic strategy

We treat the propositions as descriptive and exploratory. Estimates are
on the probability scale and normally include a 95% confidence interval
with standard errors clustered by collection date. We do not impute
outcomes or demographics. Each analysis excludes records unavailable for
its required variables. We interpret effect sizes, interval widths, raw
summaries, and robustness together rather than using a single *p* \< .05
rule or treating a nonsignificant interaction as evidence of
equivalence.

#### Proposition 1: endpoint change and composition

The primary contrast compares two 90-calendar-day windows: February
16–May 15, 2024, and September 19–December 17, 2026. It is the ending
trust probability minus the beginning probability. A respondent-level
logistic regression with a four-degree-of-freedom natural cubic spline
describes the complete temporal trajectory.

We vary endpoint width across 60, 90, 120, and 180 days. For each width,
we compare the original series with a daily-phase-only beginning period
starting April 18, 2024, and compare respondent weighting with equal
observed-date weighting. Equal-date estimates average date-specific
proportions so that a high-volume collection date has the same total
influence as another observed date. We also vary spline degrees of
freedom from 3 through 6.

We conduct two adjustments with different aims:

1.  **Internal standardization** asks whether endpoint change remains
    after holding the observed AI Daily composition constant. Within
    each endpoint period, iterative proportional fitting aligns margins
    to the pooled endpoint sample. The core specification uses age
    group, sex, and five-category party identification. The expanded
    specification adds usable released ethnicity, birth region,
    nationality region, language, student, and employment fields. A
    variable is dropped only when an endpoint complete-case sample lacks
    a pooled category; the machine-readable audit records that
    nationality region was unsupported in the original-series expanded
    comparison but supported in the daily-phase comparison.

2.  **Census calibration** asks whether endpoint change remains after
    making selected observed demographics resemble an external U.S.
    adult profile. We use a fixed national target for U.S. residents
    aged 18 or older from the 2025 American Community Survey 1-year
    tables released October 29, 2026 ([U.S. Census Bureau,
    2026](#ref-census2026acs)). We rake on the joint age-by-sex
    distribution, five harmonized race categories, and U.S.- versus
    foreign-born nativity. Party cannot be calibrated because the Census
    does not measure it. The source tables, transformations, checksums,
    and category limitations are documented with the target file.

The internal and Census analyses use complete cases for their included
margins, report convergence and effective sample size, and use
untruncated weights as primary. For every adjusted estimate, we also
estimate an unweighted contrast on exactly the same complete-case rows.
We decompose the difference between the adjusted estimate and the
full-sample unweighted reference into a row-restriction component
(same-row unweighted minus full-sample unweighted) and a reweighting
component (adjusted minus same-row unweighted). This percentage-point
decomposition is descriptive, not causal. A 1st-/99th-percentile
winsorization tests sensitivity to extreme weights. Race harmonization
is necessarily imperfect because the AI Daily ethnicity field does not
separately encode Hispanic origin. Census calibration can reduce
measured demographic imbalance; it cannot make an opt-in sample
probabilistic or correct unmeasured selection.

#### Propositions 2 and 3: group levels and stability

Pooled logistic models estimate all-series trust probabilities by age
and sex. Flexible trajectory models interact group with a natural cubic
spline for date. Spline degrees of freedom vary from 3 through 6 as a
shape sensitivity.

Stability is evaluated directly on the probability scale. For age, the
estimand is:

$$
[(P_{65+}-P_{18\text{–}24})_{end}] - [(P_{65+}-P_{18\text{–}24})_{begin}].
$$

For sex, it is the analogous change in the female-minus-male difference.
We report 95% intervals and 90% intervals for two one-sided equivalence
assessment. The plan-defined smallest substantively meaningful
difference is ±5 percentage points, with ±3 and ±10 points as stricter
and looser sensitivities. A gap is called stable only if its entire 90%
interval lies within the selected bounds. We estimate these contrasts
for 60-, 90-, 120-, and 180-day endpoints. Interaction tests remain
descriptive shape checks, not proof of stability.

#### Proposition 4: the 2026 election

The primary local comparison uses the complete symmetric 44-day span
available on both sides of November 3: September 20–November 2 and
November 4–December 17. We estimate the direct after-minus-before
difference and a segmented logistic trajectory with centered event day,
a post-election indicator, and their interaction. This separates an
estimated discontinuity from differing local slopes, but neither
identifies a causal effect because the election and party are not
assigned.

To satisfy the editor’s request for alternative window lengths, we
repeat both models with 28-, 35-, 42-, and 44-day windows. The 42-day
result reproduces the round-one window; 44 days uses the complete
revised post-election period. Every window is estimated for combined
Democrats, Democratic identifiers, and Democratic leaners. The
identifier/leaner split is descriptive and exploratory; the small leaner
sample does not support a precise test of heterogeneity.

#### Nearby-date dependence and temporal resolution

Date-clustered intervals allow responses collected on one date to share
unmeasured circumstances but do not fully represent serial dependence
across nearby dates. As a sensitivity, a moving-block bootstrap
resamples consecutive calendar-day blocks while preserving all responses
from a date together and preserving zero-observation calendar dates in
the sequence. We use 2,000 replicates with seed `20261218` and block
lengths of 7, 14, and 28 days; 14 days is primary. Proposition 1–3 block
analyses use daily-phase 90-day endpoints, and Proposition 4 uses the
combined-Democrat 44-day window. All 2,000 replicates succeeded in every
specification. The 28-day election sensitivity has only 44 calendar days
on each side—about 1.6 nonoverlapping block lengths per side—so it
provides little independent block information and is not privileged over
the shorter-block results.

To examine what exact dates preserve, we aggregate successes and trials
to day, Monday–Sunday week, calendar month, and calendar quarter and fit
binomial natural-cubic-spline curves. Four degrees of freedom is
primary; 3–6 form the sensitivity grid. Days retain their date. The
primary date for a coarser bin is the midpoint of its calendar interval,
clipped to the series boundary for the first or last partial bin; start
and end dates are coding sensitivities. When an interval has two central
dates, we use the earlier. Within each coding, derivative maxima are
compared only on the intersection of the four models’ encoded-date
supports, on a common daily grid, so no model is extrapolated beyond its
temporal support. The estimand is the earliest calendar date tied for
the most negative adjacent-day fitted change, and the paired contrast is
the daily date minus the quarterly date.

Timing uncertainty uses 2,000 paired fixed-design residual moving-block
replicates with seed `20261219`. We standardize date-level residuals
from the primary daily spline, sample them in consecutive calendar
blocks that retain zero-response days, and add them to fitted counts at
the original target dates. The same pseudo-dataset is aggregated and
refit at all four resolutions in each replicate. Fourteen-day blocks are
primary; 7 and 28 days are sensitivities. We report percentile
intervals, successful replicates, and concentration at the first or last
date of the common derivative grid. An argmin date is an exploratory
feature of a smooth curve, not a known change point.

### Reproducibility and AI assistance

The frozen bundle verifies input SHA-256 values, runs
`R/revision-analysis.R`, regenerates production figures with
`R/results-presentation.R`, renders the Quarto manuscript, and verifies
machine-readable outputs. It records R and package versions, all
specification-level estimates, weight diagnostics, balance, unavailable
labels, and the duplicate-row sensitivity.

OpenAI Codex, a GPT-5–based AI system, contributed substantively to
literature discovery, manuscript drafting, analytical code, statistical
analysis, and visualization. Jason Jeffrey Jones defined the research
questions, supplied the data and project requirements, reviewed the
work, and accepts responsibility for the complete article.

## Results

### Proposition 1: Generalized trust decreased over time

<div id="fig-overall-trust">

<img src="index_files/figure-commonmark/fig-overall-trust-1.png"
data-fig-alt="A three-panel figure shows a decline in generalized trust, negative endpoint contrasts for all combinations of four window widths, two recruitment phases, and two weighting choices, and full-sample, same-row unweighted, and adjusted estimates for internal and Census weighting."
alt="A three-panel figure shows a decline in generalized trust, negative endpoint contrasts for all combinations of four window widths, two recruitment phases, and two weighting choices, and full-sample, same-row unweighted, and adjusted estimates for internal and Census weighting." />

Figure 1: Overall generalized-trust trajectory, endpoint-specification
sensitivity, and same-row comparisons separating complete-case
restriction from reweighting.

</div>

The primary 90-day comparison supports the first proposition. Trust was
38.2% among 948 valid responses in the beginning window and 31.6% among
923 in the ending window. The end-minus-beginning contrast was -6.5
percentage points (95% CI \[-10.8 percentage points, -2.3 percentage
points\], *p* = .002). The four-degree-of-freedom full-series spline
estimated a -9.9 percentage points opening-to-cutoff change; varying
spline flexibility from three to six degrees of freedom produced
declines from 9.4 to 10.8 points, with every interval below zero.

The weekly-phase and respondent-weighting concerns do not account for
the result. Within the 90-day grid, the original respondent-weighted
estimate was −6.5 points, the original equal-date estimate was −7.1, the
daily-phase respondent-weighted estimate was −7.4, and the daily-phase
equal-date estimate was −7.5. The last comparison uses April 18–July 16,
2024, as its beginning period and gives every one of 90 beginning and 84
ending observed dates equal total weight. Across all 16 combinations of
60-, 90-, 120-, and 180-day windows, phase definition, and weighting,
the estimated decrease ranged from 3.6 to 12.3 points. Every 95%
interval remained below zero.

Same-row comparisons distinguish complete-case restriction from
reweighting. In the original windows, restricting the full −6.5-point
estimate to the 941 beginning and 879 ending core complete cases
produced −6.1 points (95% CI \[−10.3, −1.8\]); core reweighting then
produced −5.1 \[−9.3, −0.8\]. Thus row restriction accounted for 0.5
points of attenuation and reweighting for 1.0 point. For the expanded
specification, the same 634 beginning and 737 ending rows gave an
unweighted −6.3 points \[−11.2, −1.4\], while reweighting produced −3.3
\[−8.3, 1.7\]. Row restriction therefore attenuated the reference by
only 0.3 points; reweighting accounted for another 3.0 points.
Nationality region was omitted from this specification because an
endpoint complete-case sample lacked a pooled category, as recorded in
the audit.

The daily-phase pattern is similar. Core complete-case restriction
changed −7.4 to −7.1 points, followed by −6.2 after reweighting.
Expanded restriction strengthened the contrast to −8.1 points (95% CI
\[−13.4, −2.9\]), followed by −5.6 \[−11.4, 0.2\] after reweighting. The
original and daily-phase expanded adjusted intervals both include zero,
whereas every same-row unweighted interval excludes zero. Winsorizing
weights at the 1st and 99th percentiles changed none of these adjusted
estimates by more than 0.2 points.

Census calibration answers a different question and is less precise. The
original-window Census complete cases gave −6.1 points unweighted
\[−10.4, −1.9\] and −6.6 after calibration \[−14.8, 1.5\]: restriction
attenuated by 0.4 points and reweighting strengthened the point estimate
by 0.5. Daily-phase Census complete cases gave −7.0 points unweighted
\[−11.8, −2.3\] and −4.0 after calibration \[−12.5, 4.6\]: restriction
attenuated by 0.4 points and reweighting by another 3.1. Both calibrated
intervals include zero. The weights were demanding, with untruncated
maxima from 9.8 to 20.2 and effective sample sizes from 272 to 403.
Winsorization produced −6.7 and −4.4 points, respectively, without
making the intervals decisive. The complete-case samples still show a
decline; calibration changes its estimated magnitude and sharply reduces
precision.

Allowing nearby-date dependence reinforced the daily-phase result.
Moving-block bootstrap intervals for the 90-day decline were \[−11.3,
−3.4\], \[−11.6, −3.1\], and \[−11.5, −4.5\] points for 7-, 14-, and
28-day blocks. Removing the later copy of each exact duplicate source
row left the primary −6.5-point estimate unchanged because none fell in
the endpoint windows.

### Proposition 2: Age differences were large, but stability was unresolved

<div id="fig-trust-age">

<img src="index_files/figure-commonmark/fig-trust-age-1.png"
data-fig-alt="Six trajectories show higher trust among older age groups. Pooled estimates rise from about 29 percent at ages 18 to 24 to 56 percent at ages 65 and older. Wide intervals around change in the oldest-minus-youngest gap do not fit within the equivalence region."
alt="Six trajectories show higher trust among older age groups. Pooled estimates rise from about 29 percent at ages 18 to 24 to 56 percent at ages 65 and older. Wide intervals around change in the oldest-minus-youngest gap do not fit within the equivalence region." />

Figure 2: Age-specific generalized trust, pooled age levels, and
probability-scale bounds on change in the oldest-minus-youngest gap.

</div>

Age differences are clear. Across all dates, trust increased from 29.3%
among respondents aged 18–24 to 55.5% among those aged 65 or older. The
intermediate estimates were 33.5%, 35.4%, 39.7%, and 45.4% in ascending
age groups. The pooled oldest-minus-youngest difference was 26.2
percentage points (95% CI \[21.0 percentage points, 31.4 percentage
points\]). This ordering resembles the external Pew and Marquette
gradients even though survey levels and age definitions differ.

The stability portion of the proposition does not receive equally strong
support. In the primary 90-day endpoints, the 65+-minus-18–24 gap
changed by −3.0 points, but its 95% interval ranged from −30.6 to 24.7
points and its 90% interval from −26.2 to 20.3. Thus, both narrowing and
widening of substantively important size remain compatible with the
data. The 90% interval does not fit inside the plan-defined ±5-point
equivalence region, the stricter ±3-point region, or even the looser
±10-point region.

Changing endpoint width did not solve the precision problem. Gap-change
estimates were 10.1, −3.0, 2.4, and 2.5 points for 60-, 90-, 120-, and
180-day windows; all 90% intervals extended beyond ±10 points. The
oldest group had only 179 relevant endpoint observations in the 60-day
comparison and 577 in the 180-day comparison, explaining much of the
uncertainty. Date-by-age interaction tests across spline degrees of
freedom 3–6 had *p* values from .053 to .235, but those nonsignificant
or borderline results do not establish stability. Moving-block intervals
for the daily-phase 90-day gap change remained broad: \[−25.0, 20.1\],
\[−22.2, 20.5\], and \[−18.2, 18.4\] points for 7-, 14-, and 28-day
blocks.

Removing later exact duplicate copies changed the pooled
oldest-minus-youngest estimate only from 26.19 to 26.16 points. The
strong age gradient is robust; the claim that it was stable is simply
underpowered in these endpoint samples.

### Proposition 3: Female respondents did not report more trust

<div id="fig-trust-sex">

<img src="index_files/figure-commonmark/fig-trust-sex-1.png"
data-fig-alt="Male respondents have higher fitted and pooled trust than female respondents. The pooled female-minus-male difference is negative 5.4 percentage points. Intervals around changes in that gap are consistent with modest movement over time."
alt="Male respondents have higher fitted and pooled trust than female respondents. The pooled female-minus-male difference is negative 5.4 percentage points. Intervals around changes in that gap are consistent with modest movement over time." />

Figure 3: Sex-specific generalized-trust trajectories, pooled levels,
and probability-scale bounds on change in the female-minus-male gap.

</div>

The directional claim is contradicted. Across all dates, 34.4% of 6,187
female respondents selected the trusting response, compared with 39.8%
of 4,954 male respondents. In the proposition’s female-minus-male
direction, the difference was -5.4 percentage points (95% CI \[-7.2
percentage points, -3.7 percentage points\], *p* \< .001). The estimate
closely matches Pew’s five-point male advantage, although AI Daily is
not population representative.

The stability evidence is more qualified than the direction. The primary
90-day female-minus-male gap changed by 1.9 points (95% CI \[−7.2,
11.0\]; 90% CI \[−5.8, 9.5\]). This is compatible with no change and
with modest movement, but the 90% interval does not fit within ±5
points; it does fit within the deliberately loose ±10-point bound. The
60-day estimate was 5.1 points with wider uncertainty, while the 120-
and 180-day estimates were −1.5 and 0.1 points and met only the
±10-point equivalence criterion. Spline interaction tests across degrees
of freedom 3–6 had *p* values from .252 to .545. Daily-phase
moving-block intervals likewise included zero and changes of roughly 6–9
points in either direction.

The proposition joins a clear directional claim to a stability claim.
Because the observed direction is reversed by 5.4 points across more
than 11,000 responses, uncertainty about exact stability cannot rescue
the proposed female advantage. Removing later exact duplicate copies
changed the pooled difference from −5.44 to −5.40 points.

### Proposition 4: Democrats’ trust did not clearly increase after the election

<div id="fig-trust-election">

<img src="index_files/figure-commonmark/fig-trust-election-1.png"
data-fig-alt="Daily proportions and segmented fits show no obvious post-election increase. Forest plots for 28-, 35-, 42-, and 44-day windows show negative estimates for combined Democrats and identifiers, positive but highly uncertain estimates for leaners, and confidence intervals crossing zero."
alt="Daily proportions and segmented fits show no obvious post-election increase. Forest plots for 28-, 35-, 42-, and 44-day windows show negative estimates for combined Democrats and identifiers, positive but highly uncertain estimates for leaners, and confidence intervals crossing zero." />

Figure 4: Democrats’ generalized trust around the November 3, 2026
election and sensitivity to window length and partisan definition.

</div>

In the primary symmetric 44-day comparison, 294 combined Democratic
identifiers and leaners were observed on 44 pre-election dates, and 236
were observed on 38 post-election dates. Trust was 34.4% before and
29.7% after. The after-minus-before estimate was -4.7 percentage points
(95% CI \[-12.2 percentage points, 2.8 percentage points\], *p* = .221).
The point estimate is opposite the proposed increase, but its interval
still permits an increase of 2.8 points.

Alternative windows tell the same broad story for combined Democrats.
The 28-, 35-, 42-, and 44-day direct estimates were −1.1, −1.6, −3.8,
and −4.7 points; every date-clustered interval crossed zero. Segmented
estimates of an immediate election-day jump also crossed zero for every
window and partisan definition. The 44-day segmented jump for combined
Democrats was +4.6 points with a 95% interval from −12.1 to 21.2,
showing that a local trajectory model cannot distinguish a jump from
noise in these small daily samples.

The descriptive partisan split does not reveal hidden support for the
combined proposition. Across the four windows, Democratic identifiers’
direct estimates ranged from −4.1 to −7.3 points. Leaners’ estimates
ranged from +5.2 to +10.0 points, but their samples were small—only 113
leaners in the 44-day comparison—and every interval was wide and crossed
zero. The differing point estimates are exploratory; these data do not
establish subgroup heterogeneity.

Moving-block results remain negative but depend somewhat on block
length. The 44-day combined-Democrat intervals were \[−8.5, 2.1\],
\[−7.5, 1.5\], and \[−6.4, −0.5\] points for 7-, 14-, and 28-day blocks.
The longest-block interval excludes zero, but each 44-day side contains
only about 1.6 nonoverlapping 28-day block lengths. That sensitivity
therefore has little independent block information and should not be
privileged over the date-clustered and shorter-block intervals, which
remain compatible with a small increase. Removing exact duplicate copies
did not change the election estimate because no duplicates occurred in
the window.

## Discussion

The four propositions receive different answers because they make
different combinations of directional and stability claims. The revised
analyses strengthen the evidence for overall decline, preserve a clear
age gradient while weakening the claim that it was stable, contradict
the proposed female advantage, and leave the election proposition
unresolved. Our recommendations are:

1.  **Overall decrease — Believe.**
2.  **Stable age differences — Withhold Judgement.**
3.  **Stable female advantage — Disbelieve.**
4.  **Post-election increase among Democrats — Withhold Judgement.**

### Proposition 1 — Believe

The direct evidence is an ending 90-day trust proportion 6.5 percentage
points below the beginning proportion. That result is not an artifact of
the unusually large weekly batches early in the series: the
daily-phase-only estimate is −7.4 points. Nor is it produced by dates
with more respondents: equal-date weighting yields −7.1 points for the
original windows and −7.5 for the daily-phase windows. All 16
combinations of endpoint width, phase, and weighting are negative,
spline endpoint changes are negative at every tested degree of freedom,
and moving-block intervals remain below zero.

Complete-case restriction does not explain the attenuation. Every
unweighted same-row estimate remains negative, from −6.1 points in the
original core and Census samples to −8.1 in the daily-phase expanded
sample, and every interval excludes zero. In the original expanded
model, row restriction changes −6.5 to −6.3 points, whereas reweighting
changes −6.3 to −3.3. In the daily-phase expanded model, restriction
strengthens −7.4 to −8.1 before reweighting attenuates it to −5.6. The
measured-margin weights, not merely the loss of incomplete records,
produce most of the expanded-model attenuation.

The more composition-aggressive specifications are individually
non-decisive. Both expanded internal intervals include zero: −3.3 points
\[−8.3, 1.7\] in the original windows and −5.6 \[−11.4, 0.2\] in the
daily-phase windows. Both Census-calibrated intervals also include zero:
−6.6 \[−14.8, 1.5\] and −4.0 \[−12.5, 4.6\]. The Census weights sharply
reduce effective sample size, and their intervals do not establish
population change. We therefore do not make these four estimates carry
the recommendation.

The basis for **Believe** is the convergence of the full-sample
unweighted decline, the core-standardized estimates whose intervals
exclude zero, the daily-phase and equal-date analyses, all 16
alternative endpoint specifications, spline sensitivity, and
moving-block intervals. The same-row analyses show that complete-case
selection does not remove the decline. This recommendation concerns
sampled American adults; the aggressive adjustments appropriately widen
uncertainty about its magnitude and do not establish a nationally
representative trend.

### Proposition 2 — Withhold Judgement

The first half of the proposition is strongly supported. Trust rises
monotonically across the pooled age groups, and respondents aged 65 or
older are 26.2 points more trusting than those aged 18–24. This is not
merely an AI Daily pattern. Pew’s 2023–2024 national estimate was 44%
for ages 65+ and 26% for ages 18–29, an 18-point difference; Marquette’s
differently worded 2026 item also shows trust falling steadily across
successive birth cohorts ([Marquette Law School Poll,
2026](#ref-marquette2026trust); [Silver et al.,
2025](#ref-pew2025trust)). The recurring ordering across designs makes a
substantial age gradient credible.

The second half claims stability. Here, the appropriate result is the
probability-scale interval, not the nonsignificant spline interaction.
The primary change in the oldest-minus-youngest gap is near zero, but
its 90% interval extends from a 26.2-point narrowing to a 20.3-point
widening. No tested endpoint width establishes equivalence even within
±10 points. The small 65+ endpoint samples allow many substantively
different trajectories.

Because the proposition joins “differences existed” with “differences
were stable,” we recommend **Withhold Judgement** rather than believing
the compound statement. We believe the age-gradient component, but the
data do not tell us how constant its magnitude was. This is a
substantive correction from the round-one interpretation: absence of a
conventionally significant interaction is not affirmative evidence of
stability.

### Proposition 3 — Disbelieve

Female respondents do not report more trust in these data. They report
34.4% trust, compared with 39.8% among male respondents, for a
female-minus-male difference of −5.4 points. The interval is entirely
negative, the fitted curves generally preserve the male advantage, and
removing later exact duplicate copies changes the estimate by less than
one-twentieth of a point. Pew’s 2023–2024 estimates show the same
five-point ordering ([Silver et al., 2025](#ref-pew2025trust)).

We are less certain that the gap’s magnitude was fixed. The primary
90-day change interval is too wide for ±5-point equivalence and only
meets the loose ±10-point criterion. That qualification does not alter
the recommendation because the proposition requires a stable *female
advantage*. A clear pooled difference in the opposite direction is
sufficient reason to **Disbelieve** it.

### Proposition 4 — Withhold Judgement

The data do not support the proposed increase. Combined Democrats’ trust
is 4.7 points lower after the election in the primary 44-day comparison.
Alternative direct estimates range from −1.1 to −4.7 points, and
segmented models find no clear upward jump. Democratic identifiers have
consistently negative point estimates, while leaners have positive but
very imprecise estimates. This descriptive split motivates further study
but does not establish heterogeneity.

We nevertheless stop short of **Disbelieve**. The primary 95% interval
extends from −12.2 to +2.8 points, so a small increase remains possible.
Only the 28-day-block bootstrap interval excludes zero; the
date-clustered and 7- and 14-day-block intervals do not. With only 44
calendar days on each side, a 28-day block represents about 1.6
nonoverlapping block lengths per side and supplies little independent
block information. The leaner group is especially small. The honest
conclusion is that the observed point estimates oppose the proposition
but do not bound a small increase tightly enough. We therefore
**Withhold Judgement**.

The analysis is temporal, not causal. Respondents before and after
November 3 are different people; the election was not assigned; and
other events can occur in the same period. Even a precise discontinuity
would require stronger assumptions than this descriptive design
provides.

### What daily measurement contributed

<div id="fig-temporal-resolution">

<img src="index_files/figure-commonmark/fig-temporal-resolution-1.png"
data-fig-alt="Three panels show wide and boundary-concentrated intervals around steepest-decline dates, highly skewed paired daily-minus-quarterly intervals, and reversal of the date displacement when bins are coded by their end rather than their start or midpoint."
alt="Three panels show wide and boundary-concentrated intervals around steepest-decline dates, highly skewed paired daily-minus-quarterly intervals, and reversal of the date displacement when bins are coded by their end rather than their start or midpoint." />

Figure 5: Uncertainty and specification sensitivity in the estimated
date of steepest fitted decline at daily, weekly, monthly, and quarterly
resolutions.

</div>

The defensible contribution of daily measurement is preservation of
temporal information, not proof that one exact change date has been
recovered. Under the primary midpoint coding and the common March 9,
2024–November 8, 2026 support, the day, week, month, and quarter curves
all estimate a broad decline of about 7.6–8.0 points. Coarser
aggregation therefore preserves the headline decrease in this
specification.

Point dates still vary with resolution. The primary four-df models place
the steepest decrease on November 8 for daily and weekly data, November
3 for monthly data, and October 12 for quarterly data, a 27-day
daily-minus-quarterly displacement. The daily and weekly dates equal the
final day of the common search span. In the primary 14-day residual
moving-block bootstrap, the daily interval is September 20–November 8,
while the weekly and monthly intervals extend from March 10, 2024, to
November 8, 2026, and the quarterly interval extends from March 10,
2024, to October 25, 2026. The paired daily-minus-quarterly interval is
+8 to +268 days. All 2,000 replicates succeed, but 51.7% place the daily
argmin at the upper boundary. These skewed, boundary-concentrated
distributions show that an exact date is poorly localized, especially
after aggregation.

The specification grid removes any basis for retaining the old 68-day
claim. Across spline degrees of freedom 3–6, start coding places the
daily date 25–32 days later than the quarterly date and midpoint coding
places it 24–28 days later; end coding places it 9–14 days earlier. Thus
the direction itself depends on which calendar date represents a coarse
bin. Weekly, monthly, and quarterly bins also each mix pre- and
post-election observations, whereas exact dates keep them separate.
Daily measurement does not make roughly 11 responses per date precise.
Its robust advantage is that it preserves calendar order so researchers
can pool transparent windows, identify gaps, and compare alternative
aggregations without having erased timing information in advance.

### External benchmarks and the level gap

The main external comparisons are:

| Source and field period | Item contrast | Overall trust | Age comparison |
|----|----|---:|----|
| GSS, 2024 | Trusted / can’t be too careful | about 25% | Recent decline especially sharp among young adults |
| Pew, 2023–2024 | Trusted / can’t be too careful | 34% | 26% at 18–29; 44% at 65+ |
| AI Daily, 2024–2026 | Trusted / can’t be too careful | 36.7% | 29.3% at 18–24; 55.5% at 65+ |
| Marquette, 2026 | Trusted / most people can’t be trusted | 54% | 35% born in 2000s; 77% born before 1960 |

Selected generalized-trust benchmarks. Sources: Bollyky et al.
([2026](#ref-bollyky2026)); Silver et al. ([2025](#ref-pew2025trust));
Pew Research Center ([2025](#ref-pew2025method)); Marquette Law School
Poll ([2026](#ref-marquette2026trust)). Age bands, cohort definitions,
field periods, modes, and sampling designs differ.

AI Daily’s 36.7% all-series level is about 12 points above the GSS 2024
value and close to Pew’s 34%. The contrast with GSS does not have a
single identified cause. GSS is a national probability survey, AI Daily
is an opt-in Prolific sample, and the surveys differ in mode, field
timing, weighting, and respondent composition. Composition is
demonstrably relevant within AI Daily, but the Census calibration has
extreme weights and cannot correct unobserved selection. We therefore
should not read the AI Daily level as evidence that GSS is too low or
that U.S. population trust rebounded.

Marquette’s 54% provides a useful warning about item comparability. Its
alternative is “most people can’t be trusted,” not “you can’t be too
careful.” Pew’s experimental comparison reports substantially higher
trust with this less cautionary alternative ([Pew Research Center,
2025](#ref-pew2025method)). Marquette is valuable evidence for the age
ordering, but its level should not be compared to AI Daily as though
both numbers measured an identical forced choice.

### Limitations

First, selection is the central limitation. Prolific members who
accepted this brief study are not a probability sample. Internal
standardization can hold measured sample margins constant, and Census
calibration can align selected demographics, but neither addresses
education—which is not released here—or any other unmeasured source of
participation and response. The demanding Census weights and reduced
effective samples are evidence of imperfect overlap, not a technical
nuisance to conceal.

Second, this is a sequence of cross-sections. The data do not show the
same people losing trust, aging, or responding to the election.
Composition can change on measured and unmeasured dimensions. Repeated
observations of a date and serial-dependence sensitivities improve
uncertainty accounting but do not convert the design into a panel.

Third, the outcome is one forced-choice item. Its response alternatives
affect levels, it contains no intensity scale, and it cannot represent
trust in institutions, intimates, or every form of cooperative behavior.
The `Sex` field is not a separate gender-identity measure, age
categories simplify a continuous characteristic, and unavailable
demographic labels increase complete-case loss in expanded weighting.

Fourth, subgroup precision is uneven. Respondents aged 65+ and
Democratic leaners are much fewer than the largest groups. That
imbalance is exactly why probability-scale bounds change the Proposition
2 conclusion and why the Proposition 4 subgroup estimates remain
inconclusive.

Finally, the analysis is exploratory. Window lengths, spline
flexibility, equivalence margins, weighting targets, bin-date
conventions, and block lengths are defensible choices rather than
natural constants. An argmin date from a smooth curve has an irregular,
boundary-concentrated uncertainty distribution here, and its
daily-minus-quarterly direction reverses under end coding. We froze a
finite grid before running the revised analyses and report its full
pattern. The date cutoff maximizes timeliness but was selected during
revision, so claims of preregistration would be inappropriate.

### Predictions for the evidence in December 2027

These are extrapolations from the current evidence, not assumptions used
to judge it.

1.  **Overall decrease — predicted state: Believe.** Another year at
    approximately 11 respondents per day would add about 4,000
    observations. We do not project the late-2026 spline mechanically
    for a full year; boundary slopes are fragile. We predict that an
    ending window will remain below the 2024 benchmark unless a
    substantial rebound occurs, and that the recommendation will remain
    **Believe**.

2.  **Stable age differences — predicted state: probably Withhold
    Judgement, with a better chance of resolution.** We expect the age
    ordering to persist because it is large and externally replicated.
    Stability is harder. More observations will narrow intervals, but
    the 65+ group remains small and new data cannot enlarge the already
    observed 2024 beginning window. Unless future analysis uses a
    better-powered estimand or the added trajectory is unusually clear,
    we predict the compound proposition will still merit **Withhold
    Judgement**.

3.  **Stable female advantage — predicted state: Disbelieve.** The
    current direction is reversed, precise, and consistent with the Pew
    benchmark. Even if the gap narrows during 2027, that would not
    transform the 2024–2026 record into a stable female advantage. We
    predict **Disbelieve** will remain appropriate.

4.  **Post-election increase among Democrats — predicted state: Withhold
    Judgement.** The symmetric 44-day event window is complete. Data
    collected in 2027 cannot add respondents retrospectively to it, and
    delayed changes become harder to attribute to the election as other
    events accumulate. Without a larger contemporaneous survey or panel,
    we predict **Withhold Judgement** will remain appropriate.

### Conclusion

Open daily data sharpen where the evidence is strong and expose where it
is not. They support believing that generalized trust decreased among
the sampled respondents and disbelieving the proposed female advantage.
They reveal a large, externally recognizable age gradient but do not
establish its stability, and they show no clear Democratic increase
after the election while leaving a small increase possible. The
methodological lesson is equally important: higher-frequency measurement
is most valuable when paired with transparent targets, probability-scale
bounds, composition diagnostics, alternative specifications, and a
frozen reproduction record.

## Declarations

### Data and code availability

The deidentified data analyzed in this article, the complete R analysis
code, the Quarto manuscript source, machine-readable results, and the
frozen reproduction materials are publicly available at
<https://github.com/jasonjeffreyjones/trust-trends>. The command
`publish-fun/round-03/reproduction/reproduce.sh` verifies fixed input
checksums and regenerates the analyses, figures, and rendered
manuscript. The reproduction directory contains an R dependency
lockfile, session record, result and artifact checksums, and a
verification report.

### Funding

AI Daily data collection was funded by Jason Jeffrey Jones Productions.
No additional funding or material support was received for this analysis
or manuscript. The funder’s interest is in providing free, open
datasets; its role in this work was funding the source data collection.

### Competing interests

Jason Jeffrey Jones created and controls AI Daily and Jason Jeffrey
Jones Productions, the organization that funded and released the source
data. The funder’s interest is in providing free, open datasets. The
author declares no competing interests.

### Human-subjects ethics

Respondents consented by accepting and completing the online survey and
could stop participating at any time without penalty. In the author’s
assessment, the data collection meets the exemption criteria for survey
research in 45 C.F.R. § 46.104(d)(2) because the released records
contain no information through which respondents’ identities can readily
be ascertained, directly or through linked identifiers. No institutional
review board or other ethics body made this exemption determination.
This analysis uses the deidentified, publicly released dataset.

## References

<div id="refs" class="references csl-bib-body hanging-indent"
data-entry-spacing="0" data-line-spacing="2">

<div id="ref-alesina2002" class="csl-entry">

Alesina, A., & La Ferrara, E. (2002). Who trusts others? *Journal of
Public Economics*, *85*(2), 207–234.
<https://doi.org/10.1016/S0047-2727(01)00084-6>

</div>

<div id="ref-bollyky2026" class="csl-entry">

Bollyky, T. J., Patel, N., Searchinger, C., Hirschfeld, A., Larson, H.
J., & Dieleman, J. L. (2026). Social trust, US life expectancy, and the
causes of US working-age mortality. *JAMA Health Forum*, *7*(11),
e264471. <https://doi.org/10.1001/jamahealthforum.2026.4471>

</div>

<div id="ref-delhey2011" class="csl-entry">

Delhey, J., Newton, K., & Welzel, C. (2011). How general is trust in
“most people”? Solving the radius of trust problem. *American
Sociological Review*, *76*(5), 786–807.
<https://doi.org/10.1177/0003122411420817>

</div>

<div id="ref-hooghe2017" class="csl-entry">

Hooghe, M., & Oser, J. (2017). Partisan strength, political trust and
generalized trust in the United States: An analysis of the General
Social Survey, 1972–2014. *Social Science Research*, *68*, 132–146.
<https://doi.org/10.1016/j.ssresearch.2017.08.005>

</div>

<div id="ref-jones2024" class="csl-entry">

Jones, J. J. (2024). *Thinking machines, pondering humans: Public
perception of artificial intelligence*. Jason Jeffrey Jones Productions.
<https://jasonjones.ninja/thinking-machines-pondering-humans/>

</div>

<div id="ref-jones2026" class="csl-entry">

Jones, J. J. (2026). Support for AI development: Automated daily
measurement with open data and code. In R. Thomson, D. Mortimore, & N.
Agarwal (Eds.), *Social, cultural, and behavioral modeling* (Vol. 16997,
pp. 64–74). Springer Nature Switzerland.
<https://doi.org/10.1007/978-3-032-40581-4_6>

</div>

<div id="ref-marquette2026trust" class="csl-entry">

Marquette Law School Poll. (2026). *Marquette law school poll finds a
steady decline, by age, in trust in other people*.
<https://law.marquette.edu/poll/2026/07/07/marquette-law-school-poll-finds-a-steady-decline-by-age-in-trust-in-other-people/>

</div>

<div id="ref-mewes2021" class="csl-entry">

Mewes, J., Fairbrother, M., Giordano, G. N., Wu, C., & Wilkes, R.
(2021). Experiences matter: A longitudinal study of individual-level
sources of declining social trust in the United States. *Social Science
Research*, *95*, 102537.
<https://doi.org/10.1016/j.ssresearch.2021.102537>

</div>

<div id="ref-nannestad2008" class="csl-entry">

Nannestad, P. (2008). What have we learned about generalized trust, if
anything? *Annual Review of Political Science*, *11*, 413–436.
<https://doi.org/10.1146/annurev.polisci.11.060606.135412>

</div>

<div id="ref-paxton1999" class="csl-entry">

Paxton, P. (1999). Is social capital declining in the United States? A
multiple indicator assessment. *American Journal of Sociology*,
*105*(1), 88–127. <https://doi.org/10.1086/210268>

</div>

<div id="ref-pew2014" class="csl-entry">

Pew Research Center. (2014). *Appendix b: Why we include leaners with
partisans*.
<https://www.pewresearch.org/politics/2014/06/12/appendix-b-why-we-include-leaners-with-partisans/>

</div>

<div id="ref-pew2025method" class="csl-entry">

Pew Research Center. (2025). *Methodology: Americans’ trust in one
another*.
<https://www.pewresearch.org/2025/05/08/methodology-social-trust/>

</div>

<div id="ref-putnam1995" class="csl-entry">

Putnam, R. D. (1995). Bowling alone:
<span class="nocase">America’s</span> declining social capital. *Journal
of Democracy*, *6*(1), 65–78. <https://doi.org/10.1353/jod.1995.0002>

</div>

<div id="ref-robinson2001" class="csl-entry">

Robinson, R. V., & Jackson, E. F. (2001). Is trust in others declining
in America? An age–period–cohort analysis. *Social Science Research*,
*30*(1), 117–145. <https://doi.org/10.1006/ssre.2000.0692>

</div>

<div id="ref-rosenberg1956" class="csl-entry">

Rosenberg, M. (1956). Misanthropy and political ideology. *American
Sociological Review*, *21*(6), 690–695.
<https://doi.org/10.2307/2088419>

</div>

<div id="ref-schwadel2012" class="csl-entry">

Schwadel, P., & Stout, M. (2012). Age, period and cohort effects on
social capital. *Social Forces*, *91*(1), 233–252.
<https://doi.org/10.1093/sf/sos062>

</div>

<div id="ref-pew2025trust" class="csl-entry">

Silver, L., Keeter, S., Kramer, S., Lippert, J., Hernandez Ramones, S.,
Cooperman, A., Baronavski, C., Webster, B., Nadeem, R., & Chavda, J.
(2025). *Americans’ trust in one another*. Pew Research Center.
<https://www.pewresearch.org/2025/05/08/americans-trust-in-one-another/>

</div>

<div id="ref-spina2025" class="csl-entry">

Spina, N. (2025). Partisanship and generalized trust in response to the
2016 U.S. Presidential election. *The Social Science Journal*, *62*(1),
123–135. <https://doi.org/10.1080/03623319.2021.1899361>

</div>

<div id="ref-sturgis2010" class="csl-entry">

Sturgis, P., & Smith, P. (2010). Assessing the validity of generalized
trust questions: What kind of trust are we measuring? *International
Journal of Public Opinion Research*, *22*(1), 74–92.
<https://doi.org/10.1093/ijpor/edq003>

</div>

<div id="ref-twenge2014" class="csl-entry">

Twenge, J. M., Campbell, W. K., & Carter, N. T. (2014). Declines in
trust in others and confidence in institutions among American adults and
late adolescents, 1972–2012. *Psychological Science*, *25*(10),
1914–1923. <https://doi.org/10.1177/0956797614545133>

</div>

<div id="ref-census2026acs" class="csl-entry">

U.S. Census Bureau. (2026). *2025 ACS 1-year estimates data release*.
<https://www.census.gov/programs-surveys/acs/news/data-releases/2025/release.html>

</div>

<div id="ref-hhs2018" class="csl-entry">

U.S. Department of Health and Human Services. (2018). *Protection of
human subjects, 45 C.F.R. § 46*.
<https://www.ecfr.gov/current/title-45/subtitle-A/subchapter-A/part-46>

</div>

</div>
