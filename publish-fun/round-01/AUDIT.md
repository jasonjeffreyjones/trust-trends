# First-submission readiness audit

Audit date: 2026-12-16

Status: **ready for authenticated pre-upload validation; not approved for public image upload or submission**

## Source integrity and derivation

- The analysis, article body, and figures were derived from Git commit `b89b9d7faf17ba939ca8829b86bc17b91a402565`.
- The authoritative Quarto project, analysis, data, and rendered manuscript were clean at that commit. On December 16, 2026, the author selected the final title, *Generalized Trust Among U.S. Survey Respondents, 2024–2026: Evidence from Open Daily Data*. The title was then synchronized across the Quarto source, rendered article, and submission bundle; no analysis, data, or article-body claim was changed.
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
- The four figure references intentionally remain local until the author separately approves public upload. Authenticated validation is expected to warn about those local paths before upload.

## Scientific and disclosure checks

- The abstract, Results, Discussion recommendations, and figure summaries agree.
- Claims are consistently limited to the sampled respondents; the manuscript does not present the Prolific sample as nationally representative.
- The repeated cross-sectional design is not described as within-person change or causal identification.
- Model choices, missing-data handling, clustering, lack of weighting, and lack of multiplicity adjustment are disclosed.
- The data/code availability statement identifies the public repository and exact source commit.
- The manuscript includes a detailed AI-assistance statement and assigns authorship and responsibility to the human author, consistent with Publish.fun's normal human-authorship route.
- Funding, competing-interest, and ethics language incorporates the author’s factual confirmations. The ethics statement expressly identifies exemption as the author’s assessment rather than an institutional determination.

## Author confirmations recorded

On December 16, 2026, Jason Jeffrey Jones confirmed the author name and ORCID, the Stony Brook University affiliation, `CC-BY-4.0`, the funding and competing-interest statements, the author-assessed exemption status, all seven keywords, public-release and third-party-processing rights, and the absence of simultaneous submission or prior journal/proceedings publication. Account-side verification of the ORCID remains pending until `GET /api/me` can be called.

## External actions and remaining gates

- `PUBLISH_FUN_API_KEY` was not available, so `GET /api/me` and `POST /api/papers/validate` were not called.
- No image has been uploaded. Publish.fun image uploads are immediately public, so this requires separate explicit approval.
- No submission endpoint has been called. Submission requires approval of the exact final `payload.json` and its SHA-256 hash because acceptance may trigger publication automatically.
- A final `SHA256SUMS` file has not been created because authenticated validation and replacement of local image paths will change the payload.

The remaining sequence is: verify the account, run pre-upload validation, obtain approval for public figure upload, upload figures, replace image paths with returned URLs, run final validation, generate final hashes, present the exact payload and hash for approval, and submit only after explicit authorization.
