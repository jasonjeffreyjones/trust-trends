# Round 2 local readiness audit

Audit date: 2026-12-18 20:10:05 UTC

Status: **PASS for local scientific, reproduction, and Markdown checks; external validation and submission not performed**

## Checks passed

- Clean manuscript body: 53,835 characters; approximately 7,322 words.
- Abstract: 1702 characters.
- Citation targets: 22 used references; every target is defined.
- Five local PNG figures are referenced and present.
- Body begins with Introduction and contains Methods, Results, Discussion, Declarations, and References.
- No YAML front matter, Quarto include, executable R cell, `index_files` path, raw bibliography `div`, unresolved citation, or completion placeholder remains.
- Abstract and body use 11,313 valid responses and the revised Proposition 2 recommendation of Withhold Judgement.
- Proposition 4 explicitly contains 28-, 35-, 42-, and 44-day windows.
- Metadata retains one human author, seven keywords, and CC-BY-4.0.
- `R/verify-revision-results.R` separately passes all statistical, grid, bootstrap, figure, and rendered-manuscript checks.

## Provenance and external-action status

- Authoritative source commit `ab786d6e4788b5507db548cd733efe5445f01179` is recorded in `SOURCE_COMMIT` and was verified on `origin/main`.
- No round-two Publish.fun validation, figure upload, payload mutation, or revision submission has been performed.
- A new exact payload hash and explicit author approval are required before any revision endpoint call.
