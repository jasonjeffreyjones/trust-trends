# Generalized Trust Among U.S. Survey Respondents, 2024–2026: Evidence from Open Daily Data
Jason Jeffrey Jones
2026-12-16

## Introduction

Everyday life depends on decisions about people we do not know well. We
accept another person’s promise, expect a stranger to follow a shared
rule, or enter an exchange without being able to monitor every action.
*Generalized trust* names the broad expectation that other people,
including people beyond one’s family and close associates, can usually
be relied upon. It differs from confidence in a particular institution
or approval of the government in office: its object is other people in
general. Social scientists study generalized trust both as an important
orientation in its own right and as a civic component of social capital,
the relationships and expectations that make cooperation possible
([Delhey et al., 2011](#ref-delhey2011); [Nannestad,
2008](#ref-nannestad2008)).

One standard survey item asks respondents to choose between saying that
most people can be trusted and saying that one cannot be too careful in
dealing with people. Its simplicity has made it unusually durable and
useful for tracking change, but it also demands careful interpretation.
A binary answer compresses a complicated judgment, and different
respondents may imagine different sets of people when they hear “most
people.” Interview-based and cross-national research nevertheless
indicates that the item reaches substantially beyond trust in intimates,
while also showing that the imagined radius of trust is not identical
for everyone ([Delhey et al., 2011](#ref-delhey2011); [Sturgis & Smith,
2010](#ref-sturgis2010)). We therefore treat the response as a concise
indicator of generalized trust, not as an exhaustive measure of every
form of interpersonal trust.

### A long decline, viewed at long intervals

Research on the United States has repeatedly asked whether generalized
trust has eroded. Putnam ([1995](#ref-putnam1995)) placed declining
trust within a broader account of weakening American social capital.
Subsequent work made the empirical story both stronger and more
qualified. Using multiple indicators, Paxton ([1999](#ref-paxton1999))
found a decline in trust in individuals but not a uniform decline across
institutional confidence and voluntary association. Analyses of General
Social Survey data also found lower interpersonal trust over time,
although they differed over how much of the change should be attributed
to historical periods, birth cohorts, or aging. Robinson and Jackson
([2001](#ref-robinson2001)) reported a nonlinear relationship with age
alongside period and cohort change; Schwadel and Stout
([2012](#ref-schwadel2012)) found substantial declines across both
periods and cohorts; and Twenge et al. ([2014](#ref-twenge2014))
concluded that period change accounted for most of the decline through
2012.

Later evidence extends the decline beyond the years covered by those
studies. Using General Social Survey data through 2018, Mewes et al.
([2021](#ref-mewes2021)) documented a continuing decrease and linked
part of it to changing individual experiences and institutional
confidence. The most recent analysis of the 1972–2024 series reported
that the share of American adults choosing “most people can be trusted”
fell from 49% in 1984 to 25% in 2024 ([Bollyky et al.,
2026](#ref-bollyky2026)). Taken together, this literature gives
substantial reason to describe the United States as having undergone a
long-run decline in generalized trust. It does not, however, determine
the direction of change within every shorter interval. A decades-long
decline can accelerate, flatten, pause, or reverse over a period of
months or a few years.

The literature also cautions against treating an aggregate trend as
though it describes every part of the population equally. Age is
especially consequential because differences observed between younger
and older respondents can represent several processes: change as people
age, durable differences between birth cohorts, or events that affect
many ages during the same period. The competing age–period–cohort
accounts in prior research show why a visible age gradient and a stable
age gradient are distinct claims ([Robinson & Jackson,
2001](#ref-robinson2001); [Schwadel & Stout, 2012](#ref-schwadel2012)).
Recent evidence through 2024 indicates that trust declined across adult
age groups but especially sharply among young adults ([Bollyky et al.,
2026](#ref-bollyky2026)). A shorter, higher-frequency series cannot by
itself resolve the classic age–period–cohort identification problem, but
it can show whether age differences persist, narrow, widen, or cross
during the observed period.

Sex differences present a separate empirical question. A prominent
analysis of U.S. General Social Survey data found that women expressed
somewhat less trust than men after accounting for other individual and
community characteristics ([Alesina & La Ferrara,
2002](#ref-alesina2002)). Such average differences need not be large,
and an average over many years can conceal changes in magnitude or
direction. It is therefore useful to ask not only which group reports
more trust in this sample, but also whether any difference remains
stable over time. This distinction is central here because the
proposition under review specifies both a direction—higher trust among
female respondents—and temporal stability.

Political context may introduce change on an even shorter clock.
Generalized trust is conceptually different from political trust, yet
political identities and experiences can spill into judgments about
other people. In General Social Survey data from 1972 through 2014,
stronger partisan identification was associated with lower generalized
trust even while it was associated with higher political trust ([Hooghe
& Oser, 2017](#ref-hooghe2017)). Panel data surrounding the 2016
presidential election provide a more direct precedent: strongly attached
Democrats who supported the losing candidate showed a meaningful decline
in generalized trust, whereas election winners and weakly attached
Democrats showed no substantial change ([Spina, 2025](#ref-spina2025)).
That study also emphasized how rarely major U.S. surveys measure the
same people’s generalized trust on both sides of an election. These
findings establish election-linked partisan change as an empirical
question; they do not establish that change must occur after the 2026
election or what direction it would take.

### A daily, open view of recent change

Most evidence about U.S. trust comes from high-quality surveys conducted
at intervals of a year or more. Those surveys are indispensable for
estimating change across decades, but the gaps between observations make
it difficult to see when a recent change began, whether an apparent
difference persisted, or whether a political event coincided with a
discontinuity. A small number of widely spaced measurements can also
make short-lived fluctuation look like a durable trend—or conceal
short-lived change entirely.

We take a complementary approach using AI Daily, an automated system
created and controlled by Jason Jeffrey Jones Productions to collect,
anonymize, and openly distribute survey responses from American adults
on a continuing basis ([Jones, 2026](#ref-jones2026)). The
generalized-trust item was introduced in earlier work on public
perceptions of artificial intelligence ([Jones, 2024](#ref-jones2024))
and then fielded repeatedly through AI Daily. The present dataset
contains 11,293 responses collected on 966 dates from February 16, 2024,
through the prespecified cutoff of December 15, 2026. The value of this
design is temporal resolution: nearly daily, respondent-level
observations permit us to describe recent movement and subgroup patterns
without interpolating across years. The public microdata and
reproducible code also allow readers to inspect how each claim is
operationalized and to reproduce or challenge the evidence.

This design has a different purpose from a long-running benchmark
survey. It does not replace the General Social Survey, and a dense
series does not automatically make a sample representative or a
relationship causal. Instead, it provides a close view of a recent
period that conventional survey calendars observe only sparsely. We use
that view to assess how much the available evidence should move belief
in four propositions:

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
The Methods section explains how AI Daily recruited respondents,
presented the trust item, and produced the analytic data. The Results
section addresses each proposition separately with a detailed
visualization and statistical evidence. The Discussion then recommends
whether to **Believe**, **Disbelieve**, or **Withhold Judgement** on
each proposition, reviews the limitations of those recommendations, and
states what we expect the evidence to show by December 2027.

## Methods

### Study design and data source

We analyze repeated cross-sectional survey data from AI Daily by Jason
Jeffrey Jones Productions. AI Daily is an automated survey system
designed to add a small new sample of U.S. adults to a cumulative public
dataset on a continuing schedule. Its workflow connects a Qualtrics
questionnaire to participant recruitment through Prolific, retrieves
completed responses and participant-supplied demographics, removes the
recruitment identifier used to join those records, and publishes
updated, anonymized microdata and dashboard summaries. The workflow is
implemented with open R and Python code and scheduled automation
([Jones, 2026](#ref-jones2026)). Jason Jeffrey Jones created and
controls AI Daily.

AI Daily used Prolific’s Standard Sample with current country of
residence restricted to the United States. Prolific is an online
participant-recruitment platform through which eligible adults can
choose to take part in posted studies ([Palan & Schitter,
2018](#ref-palan2018)). Recruitment was repeated cross-sectional rather
than longitudinal: each row represents a newly recruited respondent, not
another observation of a panel member. New respondents were obtained by
increasing the original Prolific study’s requested participant count on
each collection day. The eligible participant pool was sampled without
replacement, so a person could not complete this study repeatedly. The
design therefore traces change in the responses of successive samples;
it does not trace change within the same individuals.

The Qualtrics questionnaire contained six survey items. Respondents
first reviewed the study information and chose whether to continue.
Among those who participated, the median completion time was slightly
less than two minutes. Each respondent received \$0.30; Prolific charged
an additional platform fee ([Jones, 2026](#ref-jones2026)). The
automated data workflow retained completed records with consent, matched
the survey records to Prolific demographic records, and removed the
Prolific participant identifier before producing the cumulative file
used here.

Collection began on February 16, 2024. During an initial weekly phase,
639 responses were obtained on eight collection dates through April 11.
Daily operation began on April 18, 2024, with a target of 11 new
respondents per day ([Jones, 2026](#ref-jones2026)). From then through
our cutoff, the archive contains 10,654 responses on 958 dates. Thus,
the complete analytic archive contains 11,293 respondents observed on
966 distinct dates from February 16, 2024, through the prespecified
cutoff of December 15, 2026. Fourteen calendar dates in the daily phase
have no released observations, and the number released on a date
occasionally differs from the recruitment target. We analyze the
observations that appear in the cumulative file
`data/jjjp-ai-support-daily-2026-12-15.csv`.

This recruitment process yields a dense view of recent responses, but
not a probability sample of the U.S. adult population. People had to be
registered with Prolific, meet the study’s eligibility settings,
encounter the available study, and decide to participate. The service
provides broad demographic coverage, but AI Daily did not use population
quotas or survey weights ([Jones, 2026](#ref-jones2026)). Consequently,
our descriptive target is the sampled American adults named in the
propositions. We do not interpret a sample proportion as a nationally
representative population estimate.

### Human subjects, consent, and privacy

Respondents consented by accepting and completing the online survey and
could stop participating at any time without penalty. The data
collection meets the exemption criteria for survey research in 45 C.F.R.
§ 46.104(d)(2): the released records contain no information through
which respondents’ identities can readily be ascertained, directly or
through linked identifiers ([U.S. Department of Health and Human
Services, 2018](#ref-hhs2018)). The processing workflow used the
Prolific participant identifier only to join a survey response to that
participant’s demographic record, then removed it before publication.
Our analysis uses this deidentified, publicly released dataset. Some
Prolific demographic values were subsequently replaced by the service
with labels such as `DATA_EXPIRED` or `CONSENT_REVOKED`; we treat those
labels as unavailable rather than as respondent characteristics.

### Measures

#### Generalized trust

The outcome for all four propositions is the standard binary
generalized-trust item introduced by Rosenberg
([1956](#ref-rosenberg1956)). The questionnaire asked:

> Generally speaking, would you say that most people can be trusted or
> that you can’t be too careful in dealing with people?

Respondents selected either “Most people can be trusted” or “You can’t
be too careful in dealing with people.” We code the first response as 1
and the second as 0, so a proportion or predicted probability is the
share choosing the trusting response. This forced choice is a broad
indicator of trust in people generally; it is not a scale of trust
intensity and is not a measure of confidence in government or another
institution. Of the 11,293 records, 4,144 contain the trusting response,
7,147 contain the cautious response, and two do not contain a usable
answer. Analyses of generalized trust therefore begin with 11,291
respondents.

#### Observation date

`Obs_Date` records the collection date. For full-series models, we
express time as the number of calendar days since February 16, 2024.
Using calendar time rather than row number preserves gaps in collection
and prevents the large weekly batches at the beginning of the archive
from being mistaken for equally spaced daily samples. For the election
analysis, November 3, 2026, is the event date. We define “before” as
dates through November 2 and “after” as dates beginning November 4;
responses collected on election day are displayed for context but
excluded from the before-versus-after contrast because their timing
relative to the election outcome is unknown.

#### Age

Age came from the respondent’s Prolific profile rather than from a
question in the six-item AI Daily questionnaire. Numeric ages range from
18 to 106. For presentation and estimation, we group respondents into
18–24, 25–34, 35–44, 45–54, 55–64, and 65 years or older. These
categories keep the analysis interpretable while allowing the
relationship between age and trust to be non-linear. Seventy records
lack a numeric age; after also requiring a valid trust response, the age
analysis contains 11,221 respondents. We do not interpret age-group
differences in this repeated cross-section as the effects of aging
because age, birth cohort, and historical period cannot be separated by
this design.

#### Sex

Sex also came from the respondent’s Prolific profile. The released
values are `Female`, `Male`, `Prefer not to say`, and the two
unavailable-data labels described above. The third proposition makes a
specific comparison between respondents recorded as female and male, so
its analysis includes those two groups only. We do not recode “Prefer
not to say” or unavailable values into either group. Requiring both a
female or male value and a valid trust response leaves 11,122
respondents. The labels in the article follow the field and response
labels in the source data; the survey did not provide a separate
gender-identity measure in this release.

#### Party identification

Party identification was measured within the AI Daily questionnaire.
Respondents first identified as a Democrat, Republican, independent, or
something else. Those who did not initially choose Democrat or
Republican were then asked whether they leaned more toward the
Democratic Party or the Republican Party. Following the usual practice
of classifying partisan leaners with the party toward which they lean
([Pew Research Center, 2014](#ref-pew2014)), we define Democrats as
respondents who either initially selected Democrat or subsequently
selected “Lean Democratic.” This produces 6,097 Democrats, 6,096 of whom
supplied a valid generalized-trust response. The fourth proposition and
its local election analysis apply to this combined Democratic group.

### Analytic strategy

We treat the four statements as descriptive, exploratory propositions
rather than as a single confirmatory hypothesis test. Every figure will
show the observed data or transparent summaries of them, and every
statistical comparison will report an estimated probability or
percentage-point difference with a 95% confidence interval. Models use
individual responses, not daily proportions, so a date with fewer
responses does not receive the same weight as a date with a larger
sample. To allow respondents recruited on the same date to share
unmeasured circumstances, inferential standard errors are clustered by
observation date. Primary analyses are unweighted and unadjusted,
matching the propositions as written. We use no imputation: each
analysis excludes only records unavailable for its outcome or grouping
variable.

For the first proposition, “toward the beginning” and “toward the end”
are operationalized as equal 90-calendar-day windows. We compare the
proportion choosing the trusting response from February 16 through May
15, 2024, with the proportion from September 17 through December 15,
2026. The windows contain 948 and 923 valid responses, respectively.
This is the direct test of the proposition’s endpoint claim. We
supplement it with the fitted trajectory from a respondent-level
logistic regression in which calendar date is represented by a natural
cubic spline with four degrees of freedom. The spline describes broad,
potentially non-linear movement without requiring trust to rise or fall
at a constant rate.

For the second and third propositions, we fit separate logistic
regressions for age group and sex. Each model includes the group
indicator, the same four-degree-of-freedom spline for calendar date, and
all interactions between group and the date spline. From these models,
we estimate each group’s trust probability over time and the
between-group contrasts at substantively useful dates. A joint test of
the interaction terms addresses stability: it asks whether the temporal
trajectory differs across age groups or between female and male
respondents. We interpret stability from the size and uncertainty of
those time-varying contrasts, not merely from whether one omnibus test
crosses a conventional significance threshold.

For the fourth proposition, we use only Democrats and a symmetric local
window around the November 3 election. Because the dataset ends 42 days
after the election, the window covers September 22 through November 2
before the election and November 4 through December 15 after it. It
contains 282 valid Democratic responses on 42 pre-election dates and 218
on 36 post-election dates; the two Democratic responses collected on
election day are not assigned to either period. We first report the
unadjusted difference between the pre- and post-election proportions. We
then fit a segmented logistic regression with calendar day centered on
the election, an indicator for the post-election period, and an
interaction that permits the daily slope to differ after the election.
This distinguishes an estimated immediate discontinuity from gradual
movement already under way. Because neither the election nor party
identification was assigned by the researchers, these estimates describe
temporal association and do not identify a causal effect of the
election.

We do not use a single *p* \< .05 rule to translate these analyses into
conclusions, and we do not adjust intervals for four-family multiple
testing. Instead, the Results report effect sizes, uncertainty, sample
sizes, raw temporal patterns, and model-based summaries together. The
Discussion uses that full record to recommend **Believe**,
**Disbelieve**, or **Withhold Judgement** for each proposition. All data
preparation and analysis are conducted in R, with the article and
executable materials organized as a Quarto manuscript.

### AI assistance and author responsibility

OpenAI Codex, a GPT-5–based AI system, contributed substantively to
literature discovery, manuscript drafting, analytical code, statistical
analysis, and visualization. Jason Jeffrey Jones defined the research
questions, supplied the data and project requirements, reviewed the
work, and accepts responsibility for the complete article.

## Results

### Proposition 1: Generalized trust decreased over time

<div id="fig-overall-trust">

<img src="index_files/figure-commonmark/fig-overall-trust-1.png"
data-fig-alt="A time-series chart shows generalized trust gradually declining from 2024 through 2026. A comparison panel shows 38.2 percent trust in the beginning window and 31.6 percent in the ending window, a difference of negative 6.5 percentage points."
alt="A time-series chart shows generalized trust gradually declining from 2024 through 2026. A comparison panel shows 38.2 percent trust in the beginning window and 31.6 percent in the ending window, a difference of negative 6.5 percentage points." />

Figure 1: Generalized trust across the complete series and in the
prespecified beginning and ending windows.

</div>

The primary endpoint comparison was consistent with the first
proposition. In the beginning 90-day window, 948 respondents supplied
valid trust responses, and 38.2% chose “Most people can be trusted” (95%
CI \[35.4%, 41.0%\]). Among the 923 respondents in the ending window,
the corresponding proportion was 31.6% (95% CI \[28.6%, 34.9%\]). The
end-minus-beginning contrast was therefore -6.5 percentage points (95%
CI \[-10.8 percentage points, -2.3 percentage points\], *p* = .002). The
interval excludes zero and even its upper endpoint represents a decrease
of more than two percentage points.

The flexible full-series model told the same broad story without
assuming constant change. Its estimated trust probability was 39.1% at
the opening of the series and 29.5% at the cutoff. Monthly observations
fluctuated around the curve, but the fitted level was approximately flat
through much of 2024 and 2025 before declining more sharply during 2026.
The observed endpoint contrast is therefore part of a broader downward
trajectory rather than the product of one unusual final collection date.

### Proposition 2: Age differences were large and broadly stable

<div id="fig-trust-age">

<img src="index_files/figure-commonmark/fig-trust-age-1.png"
data-fig-alt="Six small-multiple time-series charts show that generalized trust is lowest among respondents aged 18 to 24 and rises across age categories, reaching its highest level among respondents aged 65 or older. The trajectories fluctuate but show no clear divergence over time."
alt="Six small-multiple time-series charts show that generalized trust is lowest among respondents aged 18 to 24 and rises across age categories, reaching its highest level among respondents aged 65 or older. The trajectories fluctuate but show no clear divergence over time." />

Figure 2: Observed and model-estimated generalized trust over time
within six age groups.

</div>

Age differences were large and ordered. Across the complete series, the
proportion choosing the trusting response rose from 29.4% among
respondents aged 18–24 to 55.4% among those aged 65 or older. The
intermediate estimates increased from 33.5% at ages 25–34, to 35.4% at
ages 35–44, 39.7% at ages 45–54, and 45.4% at ages 55–64. The
oldest-minus-youngest contrast was 26.1 percentage points (95% CI \[20.8
percentage points, 31.3 percentage points\], *p* \< .001).

The group-specific trajectories changed shape somewhat, as expected with
smaller samples in the oldest categories, but they did not provide clear
evidence that the age gradient systematically widened, narrowed, or
crossed during the series. The joint date-by-age interaction test was
$\chi^2(20) = 24.79$, *p* = .209. At the beginning, midpoint, and end of
the fitted series, the 65-or-older group remained the highest-trust
group and the 18–24 group remained the lowest or nearly lowest. Failure
to detect an interaction does not establish that every age difference
was literally constant, but the data show a persistent age ordering with
no clear coordinated departure from stability.

### Proposition 3: Female respondents did not report more trust

<div id="fig-trust-sex">

<img src="index_files/figure-commonmark/fig-trust-sex-1.png"
data-fig-alt="The male trust trajectory lies above the female trajectory through most of the series. A difference plot shows a negative female-minus-male estimate throughout, with uncertainty bands sometimes crossing zero."
alt="The male trust trajectory lies above the female trajectory through most of the series. A difference plot shows a negative female-minus-male estimate throughout, with uncertainty bands sometimes crossing zero." />

Figure 3: Generalized trust trajectories for female and male respondents
and the model-estimated female-minus-male difference.

</div>

The directional part of the third proposition was contradicted by the
observed data. Across all dates, 34.4% of female respondents selected
the trusting response (95% CI \[33.2%, 35.7%\]), compared with 39.9% of
male respondents (95% CI \[38.5%, 41.2%\]). Expressed in the
proposition’s female-minus-male direction, the difference was -5.4
percentage points (95% CI \[-7.2 percentage points, -3.6 percentage
points\], *p* \< .001). Thus, the estimated difference was not merely
inconsistent with a female advantage; it favored male respondents by
about five percentage points.

There was no clear evidence that this difference followed a different
temporal trajectory for the two groups. The joint date-by-sex
interaction test was $\chi^2(4) = 5.35$, *p* = .253. The fitted
female-minus-male difference varied in magnitude and its interval
included zero during parts of the series, but its point estimate
remained on the female-lower side throughout the weekly prediction grid.
The evidence is therefore compatible with a fairly stable difference,
but its direction is the reverse of the proposition.

### Proposition 4: Democrats’ trust did not increase after the election

<div id="fig-trust-election">

<img src="index_files/figure-commonmark/fig-trust-election-1.png"
data-fig-alt="A local time-series chart shows noisy Democratic trust proportions before and after the November 3 election, with slightly declining fitted lines on both sides. A comparison panel shows 34.0 percent before and 30.3 percent after, a difference of negative 3.8 percentage points with a confidence interval spanning zero."
alt="A local time-series chart shows noisy Democratic trust proportions before and after the November 3 election, with slightly declining fitted lines on both sides. A comparison panel shows 34.0 percent before and 30.3 percent after, a difference of negative 3.8 percentage points with a confidence interval spanning zero." />

Figure 4: Democrats’ generalized trust during symmetric 42-day windows
around the November 3, 2026 election.

</div>

The direct period comparison did not show the increase stated in the
fourth proposition. Before the election, 282 Democrats contributed valid
responses and 34.0% chose the trusting response (95% CI \[28.9%,
39.6%\]). After the election, 218 Democrats contributed responses and
30.3% chose the trusting response (95% CI \[24.9%, 36.3%\]). The
after-minus-before difference was -3.8 percentage points (95% CI \[-11.6
percentage points, 4.1 percentage points\], *p* = .345). Although the
point estimate is negative, the interval remains compatible with either
a moderate decrease or a small increase.

The segmented model likewise supplied little evidence of an
election-linked increase. At the election boundary, it estimated an
immediate change of 3.3 percentage points (95% CI \[-13.8 percentage
points, 20.4 percentage points\], *p* = .706). The fitted trajectory
declined modestly before the election and continued to decline modestly
afterward; the change in slope was small and uncertain (*p* = .707).
With only 500 off-election-day Democratic responses in the local
comparison and just 42 days of post-election follow-up, these estimates
are imprecise. What they do show is that neither the observed period
proportions nor the interrupted trajectory contains a clear
post-election increase.

## Discussion

AI Daily provides an unusually close view of a social attitude that is
ordinarily measured at long intervals. Across 11,291 valid responses
collected between February 2024 and December 2026, the evidence was not
evenly divided among the four propositions. Generalized trust finished
the series below where it began; substantial age differences persisted;
female respondents reported less trust than male respondents, contrary
to the stated direction; and the short post-election series for
Democrats did not resolve whether a small increase occurred. Those
distinctions matter. A visible estimate is not automatically persuasive
evidence, and failure to demonstrate an increase is not always evidence
of no increase.

### Recommendations

#### Proposition 1: **Believe**

We recommend **Believe** for the proposition that generalized trust
decreased over time among the sampled American adults. The most direct
comparison matches the wording of the proposition: 38.2% chose the
trusting response in the beginning 90-day window, compared with 31.6% in
the ending window. The estimated decline was 6.5 percentage points, and
its 95% confidence interval ranged from 2.3 to 10.8 points of decline.
The conclusion therefore does not depend on treating a very small
estimate as substantively important or on a confidence interval that
barely excludes no difference.

The full trajectory strengthens this conclusion. Monthly proportions
varied, as small samples should, but the flexible curve showed that the
ending-window estimate belonged to a broader decline rather than to one
isolated final day. The recent series was relatively level through much
of 2024 and 2025 and then fell more sharply in 2026. This pattern is
compatible with the long decline reported in national survey research
([Bollyky et al., 2026](#ref-bollyky2026); [Mewes et al.,
2021](#ref-mewes2021); [Twenge et al., 2014](#ref-twenge2014)), but our
recommendation is narrower. AI Daily is not a probability sample, so the
present evidence supports a decrease *within these successive samples*;
it does not by itself establish the size of a contemporaneous decline
among all U.S. adults. Nor does a repeated cross-section show that
particular individuals became less trusting.

#### Proposition 2: **Believe**

We recommend **Believe** for the proposition that generalized trust
differed by age and that the differences were broadly stable during the
observed period. The age gradient was large and orderly when the entire
series was pooled. Trust rose from 29.4% among respondents aged 18–24 to
55.4% among those aged 65 or older, an oldest-minus-youngest difference
of 26.1 percentage points. Each intervening age category fell between
those endpoints in ascending order. This is substantially more than a
fragile difference between two neighboring estimates.

The stability claim deserves a more qualified interpretation than the
difference claim. The joint date-by-age interaction test did not reveal
clear evidence of diverging trajectories, and the oldest respondents
remained the highest-trust group while the youngest were lowest or
nearly lowest at the beginning, midpoint, and end of the fitted series.
Yet a non-rejection of interaction terms does not prove exact equality
of change. The oldest groups were the smallest, making their curves and
especially their endpoint estimates less precise. We therefore believe
“stable” in the practical sense that the broad age ordering persisted
and did not clearly reverse, not in the literal sense that every
pairwise gap was constant on every date.

This result also should not be read as the effect of growing older. In a
short repeated cross-section, an age difference may reflect life-course
change, durable cohort differences, or both. Prior age–period–cohort
research illustrates why those explanations cannot be separated merely
by observing that older respondents report more trust ([Robinson &
Jackson, 2001](#ref-robinson2001); [Schwadel & Stout,
2012](#ref-schwadel2012)). AI Daily adds evidence about the recent
persistence of the gradient, not a solution to that identification
problem.

#### Proposition 3: **Disbelieve**

We recommend **Disbelieve** for the proposition that female respondents
reported more trust than male respondents and that this difference was
stable. The proposition is conjunctive: both the direction and stability
are part of the claim. Its directional component was clearly reversed.
Trust was 34.4% among female respondents and 39.9% among male
respondents. The female-minus-male estimate was −5.4 percentage points,
with a 95% confidence interval from −7.2 to −3.6. Thus, the observed
data do not merely fail to show a female advantage; they show a
reasonably precise male advantage. That direction is consistent with an
earlier multivariable analysis of U.S. survey data in which women
reported somewhat less generalized trust ([Alesina & La Ferrara,
2002](#ref-alesina2002)).

The difference was broadly stable in one limited sense. We found no
clear date-by-sex interaction, and the fitted female-minus-male point
estimate remained negative throughout the weekly prediction grid. Its
magnitude varied, however, and its interval included zero over portions
of the series. We should therefore avoid replacing the rejected
proposition with a stronger claim that a fixed male advantage exists at
every moment or in the population. The defensible conclusion is simpler:
for these data and this period, the claimed female advantage is false,
while the estimated difference usually runs in the opposite direction.

#### Proposition 4: **Withhold Judgement**

We recommend **Withhold Judgement** for the proposition that Democrats’
generalized trust increased after the November 3, 2026 election. The
observed direction was negative: trust was 34.0% during the 42 days
before the election and 30.3% during the 42 days after it, an
after-minus-before difference of −3.8 percentage points. The segmented
model estimated a small positive discontinuity at the election boundary,
followed by a modest downward trajectory. Neither estimate was precise.
The period-difference interval extended from an 11.6-point decrease to a
4.1-point increase, while the immediate-change interval was wider still.

These results provide no affirmative evidence for the proposed increase,
but **Disbelieve** would overstate what 500 off-election-day Democratic
responses can establish. A small increase remains compatible with the
direct comparison, and the segmented model cannot distinguish a genuine
discontinuity from ordinary fluctuation. The two designs also answer
slightly different questions: the period contrast asks whether average
trust was higher after the election, whereas the discontinuity asks
whether the fitted level changed immediately after accounting for the
local pre-election slope. Neither identifies a causal effect.
Respondents were different people on different dates, the election was
not assigned, and other events or sample-composition changes could
coincide with November 3. Prior panel research shows that
election-linked changes in generalized trust can differ according to
partisan attachment and electoral experience ([Spina,
2025](#ref-spina2025)), but this small repeated cross-section cannot
adjudicate those mechanisms. The proportionate response to that
uncertainty is to withhold judgement rather than convert “not
demonstrated” into “disproved.”

### What daily measurement contributed

The value of daily measurement is clearest when considered alongside,
rather than in place of, long-running representative surveys. Dense
observations allowed us to locate the recent overall decline, see that
it was not created by a single endpoint, examine whether age and sex
differences moved together, and define a genuinely local election
window. The cumulative sample also made the overall and demographic
comparisons reasonably precise even though a typical daily sample was
small. Because the microdata and analytical code are public, each
decision—from the 90-day endpoint windows to the classification of
partisan leaners—can be inspected and changed ([Jones,
2026](#ref-jones2026)).

At the same time, temporal density and statistical information are not
interchangeable. Eleven respondents per day can describe broad movement
after many months of accumulation, but a 42-day event window split by
party still contains few observations. Daily measurement tells us *when*
responses were collected; it does not automatically supply enough
respondents to identify every short-lived subgroup change. This
distinction explains why the same dataset supports strong
recommendations for the first three propositions but not the fourth.

### Limitations

Several limitations bound all four recommendations. First, the Prolific
Standard Sample is an opt-in, nonprobability sample. AI Daily applied a
U.S.-residence eligibility setting but no population quotas or survey
weights. The respondents can therefore reveal change within the
collected samples without yielding a design-based estimate for all U.S.
adults. Changes in who was available and chose to participate may also
contribute to apparent temporal movement. The unweighted analyses
intentionally match the propositions as written, but they do not
separate attitude change from changing sample composition.

Second, the design recruited new respondents rather than following a
panel. We can estimate how the composition of responses differed across
dates, age groups, sexes, and party groups, but not how a given person’s
trust changed. This limitation is especially important for claims about
aging and election responses. A panel measured immediately before and
after an election would address within-person change more directly,
although it would introduce its own attrition and repeated-measurement
concerns.

Third, the binary generalized-trust item is concise rather than
exhaustive. It forces a choice between trust and caution, does not
measure intensity, and leaves “most people” open to respondents’
interpretation. Prior validation research supports treating it as a
measure of generalized trust while also documenting variation in the
social radius respondents have in mind ([Delhey et al.,
2011](#ref-delhey2011); [Sturgis & Smith, 2010](#ref-sturgis2010)). A
trend in this item should not be generalized automatically to
institutional confidence, trust in known others, or every form of
cooperative behavior.

Fourth, subgroup measurement is limited by the released fields. Age
categories simplify a continuous characteristic and cannot distinguish
age from cohort. The `Sex` field supplied female, male, and “Prefer not
to say” labels but no separate gender-identity measure; the
proposition-specific comparison excluded the latter response and
unavailable profile values. Party classification combined
self-identified Democrats with Democratic leaners, which is conventional
but may obscure heterogeneous reactions. The smaller numbers of older
respondents and Democrats near the election produced visibly wider
intervals.

Finally, the analyses are exploratory and depend on transparent but
consequential choices. Ninety-day windows, a four-degree-of-freedom
spline, age cut points, and a symmetric 42-day election window are
reasonable operationalizations, not facts dictated by nature. Clustered
intervals account for shared collection dates but not every source of
selection or model misspecification. We considered effect sizes,
uncertainty, raw summaries, and fitted trajectories together instead of
treating *p* \< .05 as a truth machine. Other defensible specifications
should be examined as sensitivity analyses before making claims stronger
than the recommendations offered here.

### Predictions for the evidence in December 2027

The following predictions extrapolate observed patterns; they are not
assumptions used to judge the four propositions above. For a
quantitative directional benchmark, we mechanically extended the fitted
natural splines to December 15, 2027. A natural spline continues
linearly on the log-odds scale beyond its boundary. That property makes
the projection reproducible, but it does not make a sharp recent slope
durable. Uncertainty expands quickly, particularly for small subgroups,
so we use exact extrapolations only where they clarify the direction and
otherwise predict the likely *state of evidence*.

1.  **Overall decline—predicted state: Believe, probably with stronger
    evidence.** The mechanical full-series extrapolation places
    generalized trust at 17.5% in December 2027, with a wide 95%
    interval from 10.7% to 27.4%. We do not regard that exact level as a
    reliable forecast; it extends the unusually steep late-2026 boundary
    slope for an entire year. We do predict that another year of
    collection will leave the ending period below the 38.2% beginning
    benchmark unless a substantial rebound occurs. Additional
    observations would make it possible to determine whether the late
    decline persisted, leveled off, or reversed. Our forecast is that
    the recommendation will remain **Believe**.

2.  **Stable age differences—predicted state: Believe, with a better
    test of stability.** Continuing at approximately 11 respondents per
    day would add roughly 4,000 observations by the next cutoff. If the
    observed ordering persists, every broad age group should become more
    precisely estimated and the large oldest-versus-youngest contrast
    should remain evident. The subgroup spline extrapolations themselves
    are too unstable to take literally, especially for respondents aged
    65 or older, but they preserve the broad expectation that older
    respondents will report more trust. We predict that the
    recommendation will remain **Believe**, while the added year may
    reveal more clearly whether the gaps are actually stable or merely
    appeared so in a shorter series.

3.  **Female respondents report more trust—predicted state:
    Disbelieve.** A mechanical extension of the current sex-specific
    curves nearly closes the fitted gap by December 2027: it projects
    18.9% for female respondents and 19.1% for male respondents. Both
    projections are highly uncertain, so convergence is a question to
    test rather than a confident forecast. Even if the recent boundary
    slopes continued and the gap closed, that would not turn the
    observed female disadvantage into a stable female advantage. We
    predict that the proposition will still merit **Disbelieve**,
    although the stability component may look weaker than it does now.

4.  **Post-election increase among Democrats—predicted state: Withhold
    Judgement.** The prespecified 42-day window is already complete.
    Collecting responses in 2027 cannot add respondents retrospectively
    to either side of that local comparison, so its −3.8-point estimate
    and uncertainty will not become more precise merely with time. Later
    observations can show whether Democrats’ trust subsequently rose or
    fell, but attributing a delayed change to the November 2026 election
    would become harder as other events accumulate. Unless a
    better-powered contemporaneous survey or panel becomes available, we
    predict that the appropriate recommendation in December 2027 will
    remain **Withhold Judgement**.

### Conclusion

The article’s central lesson is not that every proposition receives the
same kind of answer. The evidence supports believing that generalized
trust decreased in these samples and that large age differences
persisted. It supports disbelieving the proposed female advantage
because the observed difference runs clearly in the opposite direction.
It does not support believing an election-linked increase among
Democrats, but neither is it precise enough to dismiss a small increase.
Open daily data make those distinctions visible and revisable. As the
series grows, the strongest use of that resolution will be to learn
which apparent movements persist—not to mistake the availability of a
measurement every day for certainty about what caused it.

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

<div id="ref-palan2018" class="csl-entry">

Palan, S., & Schitter, C. (2018). Prolific.ac—a subject pool for online
experiments. *Journal of Behavioral and Experimental Finance*, *17*,
22–27. <https://doi.org/10.1016/j.jbef.2017.12.004>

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
<https://doi.org/10.2307/2088418>

</div>

<div id="ref-schwadel2012" class="csl-entry">

Schwadel, P., & Stout, M. (2012). Age, period and cohort effects on
social capital. *Social Forces*, *91*(1), 233–252.
<https://doi.org/10.1093/sf/sos062>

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

<div id="ref-hhs2018" class="csl-entry">

U.S. Department of Health and Human Services. (2018). *Protection of
human subjects, 45 C.F.R. § 46*.
<https://www.ecfr.gov/current/title-45/subtitle-A/subchapter-A/part-46>

</div>

</div>
