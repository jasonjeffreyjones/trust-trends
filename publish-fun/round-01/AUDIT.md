# First-submission readiness audit

Audit date: 2026-12-16

Status: **major revision requested; round-one decision archived; revision work deferred**

## Source integrity and derivation

- The authoritative Quarto source used for this submission is Git commit `51c98c9e1505c2c8c99f4b87dfbffa23376a0ed8`, which is present on `origin/main`.
- That commit incorporates the author-approved final title, *Generalized Trust Among U.S. Survey Respondents, 2024–2026: Evidence from Open Daily Data*, and confirmed submission metadata. The analysis, data, figures, and article-body claims are unchanged from the audited analysis commit.
- Quarto was rendered to GitHub-Flavored Markdown in a temporary directory. The successful render reproduced all four figures.
- `manuscript-quarto.md` preserves the direct Quarto output. `manuscript.md` is the submission copy: its redundant front matter was removed, headings were promoted, figure blocks were converted to Markdown images, declarations were added, and the two bibliographic corrections documented below were applied.

## Reproducibility and numerical reconciliation

`R/results-analysis.R` was rerun against `data/jjjp-ai-support-daily-2026-12-15.csv`. It completed without error and reproduced the manuscript's reported sample counts, estimates, intervals, and tests.

| Check | Recomputed result | Manuscript result |
|---|---:|---:|
| Raw records / collection dates | 11,293 / 966 | 11,293 / 966 |
| Valid trust responses | 11,291 | 11,291 |
| Ending minus beginning 90-day windows | -6.55 pp; 95% CI [-10.78, -2.32]; p = .00242 | -6.5 pp; 95% CI [-10.8, -2.3]; p = .002 |
| Age: 65+ minus 18–24 | 26.08 pp; 95% CI [20.85, 31.31] | 26.1 pp; 95% CI [20.8, 31.3] |
| Date-by-age interaction | chi-squared(20) = 24.79; p = .209 | chi-squared(20) = 24.79; p = .209 |
| Female minus male | -5.42 pp; 95% CI [-7.19, -3.65]; p < .001 | -5.4 pp; 95% CI [-7.2, -3.6]; p < .001 |
| Date-by-sex interaction | chi-squared(4) = 5.35; p = .253 | chi-squared(4) = 5.35; p = .253 |
| Democrats: after minus before | -3.77 pp; 95% CI [-11.59, 4.06]; p = .345 | -3.8 pp; 95% CI [-11.6, 4.1]; p = .345 |
| Segmented-model election jump | 3.30 pp; 95% CI [-13.83, 20.43]; p = .706 | 3.3 pp; 95% CI [-13.8, 20.4]; p = .706 |

The four figures were visually inspected at their exported dimensions. Titles, axes, legends, estimates, confidence intervals, source notes, dates, and sample sizes are readable and agree with the text. No third-party figure is included.

## Reference and citation audit

- The final Markdown contains 19 cited works and 19 corresponding bibliography anchors. No unresolved Quarto/Pandoc citation marker remains.
- The bibliography contains 16 DOI references and three direct-URL references. Metadata and links were reviewed against publisher or indexing records.
- Two errors inherited from the source bibliography were corrected in `manuscript.md` only, preserving the authoritative Quarto files as requested:
  - Springer lists the Jones conference paper as first online on October 9, 2026, but its official citation is **Jones (2027)**. The submission copy follows the publisher's citation year: <https://link.springer.com/chapter/10.1007/978-3-032-40581-4_6>.
  - Rosenberg's *Misanthropy and Political Ideology* has DOI `10.2307/2088419`. The source bibliography incorrectly supplied `10.2307/2088418`, which identifies the preceding article in the same issue. The submission copy uses the correct DOI: <https://www.jstor.org/stable/2088419>.
- The article contains no attributed verbatim quotation other than the survey item and response wording being analyzed.

Before a future authoritative-source revision, apply the same two corrections to `references.bib` and rename citation key `jones2026` to `jones2027`. Those source changes are deliberately outside this first-submission bundle.

## Local format and API-bound checks

- Title: 89 characters; documented range 3–300.
- Abstract: 1,568 characters and 222 words; documented range 50–3,000 characters.
- Manuscript body: approximately 49,700 characters and 6,900 words; documented range 200–150,000 characters.
- Authors: one; documented range 1–20.
- Keywords: seven; documented maximum 20.
- License value: author-approved `CC-BY-4.0`.
- Authorship route: `human`.
- Figures: four PNG files, each well below 10 MB and 25 megapixels.
- The body begins with `# Introduction` and contains Methods, Results, Discussion, Declarations, and References.
- No YAML front matter, Quarto include, executable code cell, HTML comment, or unresolved citation remains. Raw HTML is limited to Pandoc's bibliography containers and one `nocase` span, all valid in GitHub-Flavored Markdown.
- After explicit author approval, all four figures were uploaded. Their successful responses reported the expected dimensions and PNG content type; sanitized receipts contain the approved local SHA-256 values, stored-object SHA-256 values, and public HTTPS URLs. No capability token was retained. The four local paths in the manuscript were replaced with those URLs.

## Scientific and disclosure checks

- The abstract, Results, Discussion recommendations, and figure summaries agree.
- Claims are consistently limited to the sampled respondents; the manuscript does not present the Prolific sample as nationally representative.
- The repeated cross-sectional design is not described as within-person change or causal identification.
- Model choices, missing-data handling, clustering, lack of weighting, and lack of multiplicity adjustment are disclosed.
- The data/code availability statement identifies the public repository and exact source commit.
- The manuscript includes a detailed AI-assistance statement and assigns authorship and responsibility to the human author, consistent with Publish.fun's normal human-authorship route.
- Funding, competing-interest, and ethics language incorporates the author’s factual confirmations. The ethics statement expressly identifies exemption as the author’s assessment rather than an institutional determination.

## Author confirmations recorded

On December 16, 2026, Jason Jeffrey Jones confirmed the author name and ORCID, the Stony Brook University affiliation, `CC-BY-4.0`, the funding and competing-interest statements, the author-assessed exemption status, all seven keywords, public-release and third-party-processing rights, and the absence of simultaneous submission or prior journal/proceedings publication. The authenticated account and validation checks report a verified linked ORCID and no mismatch warning for the listed author.

## External actions and remaining gates

- The authenticated pre-upload validation returned `ok: true`, no problems, exactly four local figures, and only the expected `figure_not_a_url` warning. `readiness.ready_to_submit` was true, and the account had five daily and five in-flight slots available. The sanitized response is preserved at `api/validation-pre-upload.json`.
- Four images were uploaded after explicit author approval and are public at their returned Publish.fun URLs. Sanitized receipts are preserved in `api/uploads/`.
- The first post-upload validation returned `ok: true`, no problems, no warnings, and four recognized uploaded figures. The response was preserved as `api/validation-before-source-commit-reconciliation.json`. The source-commit reference was then updated to clean, pushed commit `51c98c9e1505c2c8c99f4b87dfbffa23376a0ed8`, so the rebuilt payload requires final revalidation before freezing.
- Final revalidation of the reconciled payload returned `ok: true`, no problems, no warnings, four recognized uploaded figures, `readiness.ready_to_submit: true`, verified ORCID readiness, and five available submission slots. The sanitized response is preserved at `api/validation-final.json`.
- Jason Jeffrey Jones explicitly approved submission of payload SHA-256 `be7988f7af404bdaebc7484976c4cb0cf444392c10b5d59de53e21c5fcdeeef8` under `CC-BY-4.0`, acknowledging that acceptance may trigger immediate publication. The submission endpoint was called exactly once at `2026-12-16T21:50:11Z`; it returned status `submitted` and internal ID `p_J17ZOJyWVVPsooBu`. The attempt and sanitized response are preserved in `api/submission-attempt.json` and `api/submit-response.json`.
- `SHA256SUMS` was generated and verified. The payload SHA-256 is `be7988f7af404bdaebc7484976c4cb0cf444392c10b5d59de53e21c5fcdeeef8`; the checksum-manifest SHA-256 is `13a7be1439228e240af8cfb6b8daec27321babef5dd41f251c06a14454c9fe24`.

## Round-one decision archive

The status endpoint was retrieved at `2026-12-16T22:12:05Z`. It reported `revision_requested`, with a round-one outcome of `major_revision` decided at `2026-12-16T21:54:15.742Z`. Three of three reviewer reports were complete, and all three reviewers recommended major revision. The final editor identified six principal areas for revision: composition adjustment; restriction to the daily phase and equal weighting of dates; sensitivity analyses; interval or equivalence bounds for change in the age gap; external benchmarking and a clearer demonstration of daily measurement’s contribution; and substantiation or removal of “prespecified” together with a frozen reproduction bundle.

The complete timestamped status response is preserved at `api/status/20261216T221205Z.json`; `api/status/latest.json` is its mutable convenience copy. The final editorial decision and all three reviewer reports were extracted to `api/status/round-01-editorial-decision.json` and `api/status/round-01-reviewer-reports.json`. Their checksums, together with the complete response checksum, are preserved in `api/status/ROUND-01-SHA256SUMS` and verify successfully. The archive contains no API key, capability token, or account email.

No revision work has begun. Before any future revision is submitted, the concerns must be evaluated, the authoritative Quarto manuscript and reproducibility materials must be updated as warranted, a point-by-point response must be prepared, and the author must give fresh explicit approval.
