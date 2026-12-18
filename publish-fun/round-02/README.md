# Publish.fun round 2 revision workspace

Status: **round-two revision submitted to Publish.fun on December 18, 2026; review pending**

Paper ID: `p_J17ZOJyWVVPsooBu`
Revision date: December 18, 2026

The reviewed round-one record is preserved unchanged in `../round-01/`. This directory contains the revised manuscript bundle, point-by-point response, production figures, frozen reproduction materials, and sanitized round-two API records.

The authoritative round-two source is commit `ab786d6e4788b5507db548cd733efe5445f01179`, verified on `origin/main` and recorded in `SOURCE_COMMIT`.

## Scientific outcome

The revision implements all six editor concerns. The final recommendations are:

1. Proposition 1, overall decrease: **Believe**.
2. Proposition 2, stable age differences: **Withhold Judgement**. The age gradient is large, but its change is too imprecise to establish stability.
3. Proposition 3, stable female advantage: **Disbelieve**.
4. Proposition 4, post-election Democratic increase: **Withhold Judgement**.

The Proposition 2 change is the principal departure from round one.

## Frozen input and date rationale

The revision uses `data/jjjp-ai-support-daily-2026-12-17.csv`, SHA-256 `ff0f1c0eec8eb5c15df856809e2daa4b2d6592097d7608cc846bed0bffb40a06`. The manuscript is authored on December 18, 2026. Freezing the cumulative file one day earlier maximizes data coverage and timeliness while retaining a fixed input. The date and analysis windows are described as revision-stage choices, not as preregistered or prespecified.

## Contents

- `REVISION_PLAN.md`: the committed pre-analysis plan and decision history.
- `PRE_ANALYSIS_AUDIT.md`: public-repository and input-intake audit performed before analysis.
- `SOURCE_COMMIT`: authoritative pushed source commit for this revision.
- `abstract.txt`: revised plain-text abstract.
- `manuscript-quarto.md`: direct Quarto-to-GFM derivative, retained for provenance.
- `manuscript.md`: cleaned Publish.fun Markdown body with local round-two figure paths.
- `metadata.json`: author-confirmed round-one metadata carried forward.
- `response-letter.md`: complete point-by-point response to all six key concerns.
- `figures/`: five production figures in PNG and PDF formats.
- `reproduction/`: input manifest, dependency lock, one-command runner, checksum manifest, and verification report.
- `api/`: sanitized API records only, currently containing no round-two API action.

Machine-readable estimates and diagnostics are in `../../results/round-02/`.

## Reproduce

From the repository root:

```bash
publish-fun/round-02/reproduction/reproduce.sh
```

The command verifies fixed inputs, regenerates analyses and figures, renders the manuscript, checks expected results, and writes artifact checksums. The complete offline run passes.

## Submission record

The manuscript content passed Publish.fun validation with no problems or warnings. Five figures use public URLs pinned to commit `cb6da2936173e4b8475a72be355b3343e61bbcf3`, so no separate figure upload was needed. Jason Jeffrey Jones approved exact revision-payload SHA-256 `90cf2c11716711794712dc15c416294d3349aadc0eb20eee9d18c00e5bf2474c` and separately authorized submission.

The locked revision script made one request at `2026-12-18T21:44:14Z`. Publish.fun accepted paper `p_J17ZOJyWVVPsooBu` as round `2` with status `submitted`. Sanitized validation, preflight, attempt, payload, and response records are in `api/`. Do not resubmit this round; retrieve status instead.
