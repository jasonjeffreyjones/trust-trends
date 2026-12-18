# Publish.fun round 2 workspace

Status: **analysis plan approved in principle; data intake and plan freeze still required before analysis**

This directory will hold the revision package requested in Publish.fun’s round-one major-revision decision. The reviewed round-one artifacts remain frozen in [`../round-01/`](../round-01/). Nothing in this directory supersedes that record until the revised manuscript has been completed, checked, approved, and submitted.

## Confirmed data snapshot

The revision will use observations through **December 17, 2026**. The requested snapshot is now present at:

```text
data/jjjp-ai-support-daily-2026-12-17.csv
```

Jason confirmed on December 18, 2026 that this is the intended cumulative snapshot. It has not been analyzed. Its checksum, dimensions, date range, fields, and relationship to the round-one snapshot must be recorded before it is used.

## Why December 17 is the cutoff

The revised manuscript is being authored on **December 18, 2026**. Freezing the cumulative data on **December 17, 2026**, one day earlier, is a deliberate choice to maximize the amount of available data and the timeliness of the analysis while retaining a fixed, reproducible input. This is a transparent revision-stage choice, not a claim that the cutoff was prespecified before the data were examined.

## Files

- `REVISION_PLAN.md`: complete concern-by-concern work plan and decision gates.
- `manuscript.md`: stub for the full clean revised manuscript submitted to Publish.fun.
- `abstract.txt`: stub for the replacement abstract.
- `response-letter.md`: point-by-point response-letter skeleton keyed to all six editor concerns.
- `figures/`: placeholder for revised submission figures after the analysis is approved and run.
- `reproduction/`: placeholder and manifest plan for the frozen data-and-code bundle.
- `api/`: placeholder for sanitized validation, upload, and revision receipts.

`revision-payload.json`, `SOURCE_COMMIT`, and `SHA256SUMS` will not be created as misleading stubs. They will be generated only after the revised sources and artifacts are final and author-approved.

## Work explicitly not performed yet

- The updated data file has not been loaded or inspected analytically.
- No statistical analysis has been run.
- No models, estimates, tables, or figures have been changed.
- No authoritative Quarto manuscript source has been edited.
- No figures have been uploaded.
- No Publish.fun validation or revision endpoint has been called.

## Approval gates

1. Verify and checksum the confirmed December 17 data snapshot.
2. Freeze the approved methodological decisions in `REVISION_PLAN.md`.
3. Review and publicly commit the frozen plan before any new analysis is run.
4. Review the resulting analysis and proposed conclusion changes.
5. Approve edits to the authoritative Quarto manuscript.
6. Approve the exact frozen revision payload and its SHA-256 hash.
7. Separately authorize the external Publish.fun revision submission.

