# Publish.fun round 1 preparation record

Status: **major revision requested; round-one decision archived; revision work deferred**

The authoritative Quarto source used for this submission is Git commit `51c98c9e1505c2c8c99f4b87dfbffa23376a0ed8`, which is present on `origin/main`. It includes the author-approved final title and confirmed submission metadata.

## Confirmed metadata

- Title: *Generalized Trust Among U.S. Survey Respondents, 2024–2026: Evidence from Open Daily Data*
- Sole human author: Jason Jeffrey Jones
- ORCID: `0000-0002-4140-0268` (author-confirmed; the authenticated validation reports a verified linked ORCID and no ORCID mismatch warning)
- Affiliation: Stony Brook University, Stony Brook, New York, USA
- License: `CC-BY-4.0`
- Authorship route: `human`
- Keywords: seven approved keywords in `metadata.json`

## Author confirmations recorded December 16, 2026

- [x] Verify that the account has a linked ORCID and that validation reports no mismatch with the listed author.
- [x] Record the confirmed affiliation.
- [x] Approve `CC-BY-4.0`.
- [x] Complete the funding statement in `manuscript.md`.
- [x] Confirm the competing-interest statement in `manuscript.md` is complete.
- [x] Identify the exemption conclusion as the author’s assessment, not an institutional determination.
- [x] Approve the seven keywords.
- [x] Confirm rights for public/open-licensed publication and third-party processing.
- [x] Confirm no simultaneous submission or prior journal/proceedings publication.

## Preparation completed

- [x] Quarto sources copied to a temporary directory and rendered to GFM; the authoritative project was later changed only to synchronize the author-approved title.
- [x] Redundant title, author, date, and abstract removed from the Markdown body; the body begins with Introduction.
- [x] Headings promoted for standalone Markdown.
- [x] Four Quarto figure blocks converted to GFM image references.
- [x] Four PNG figure files copied into this round directory.
- [x] Data/code availability and human-subjects declarations added to the derived submission.
- [x] Provisional metadata and abstract files created.
- [x] Statistical results independently rerun and reconciled with the submission text.
- [x] Four exported figures visually inspected.
- [x] Citation anchors checked and two inherited bibliographic errors corrected in the derived submission.
- [x] Local API-bound and Markdown checks completed; see `AUDIT.md`.
- [x] Authenticated pre-upload validation passed with no problems and only the expected local-figure-path warning.
- [x] The four author-approved PNG files were uploaded publicly; sanitized receipts and URLs were preserved.
- [x] All four local figure paths were replaced with their Publish.fun HTTPS URLs and `payload.json` was rebuilt.
- [x] The source commit was reconciled to clean, pushed commit `51c98c9e1505c2c8c99f4b87dfbffa23376a0ed8`; the payload was rebuilt after this provenance-only change.
- [x] Final authenticated validation passed with no problems or warnings and recognized all four account-uploaded figures.
- [x] The exact submission artifacts were frozen in `SHA256SUMS`; the payload SHA-256 is `be7988f7af404bdaebc7484976c4cb0cf444392c10b5d59de53e21c5fcdeeef8`.

## External actions

- The account endpoint was called without saving its raw response; the account reports a verified linked ORCID.
- The validation endpoint returned `ok: true`, no problems, exactly four local figures, and five available submission slots. The sanitized response is in `api/validation-pre-upload.json`.
- Four author-approved images were uploaded and made public through Publish.fun. Sanitized receipts are in `api/uploads/`; no upload capability token was retained.
- A final validation returned no problems or warnings and recognized all four uploaded figures. Because the manuscript’s source-commit reference was then reconciled to the newer pushed commit, that response was preserved as `api/validation-before-source-commit-reconciliation.json` and the rebuilt payload requires one final revalidation.
- Final revalidation of the reconciled payload returned `ok: true`, no problems, no warnings, four recognized uploaded figures, verified ORCID readiness, and five available submission slots. The response is in `api/validation-final.json`.
- The exact approved payload was submitted once at `2026-12-16T21:50:11Z`. Publish.fun returned HTTP 202 semantics with status `submitted`, internal ID `p_J17ZOJyWVVPsooBu`, and status URL `https://publish.fun/api/papers/p_J17ZOJyWVVPsooBu`. The sanitized response is in `api/submit-response.json`.
- The status endpoint was retrieved at `2026-12-16T22:12:05Z`. It reported `revision_requested`, with a round-one outcome of `major_revision` decided at `2026-12-16T21:54:15.742Z`. All three reviewers recommended major revision.

## Round-one editorial decision

The editor identified six principal revision areas: composition-adjusted estimates; daily-phase-only and equal-date-weighted estimates; specification and serial-dependence sensitivity analyses; interval or equivalence bounds for change in the age gap; clearer benchmarking and evidence of the value added by daily measurement; and support for or removal of the word “prespecified,” accompanied by a frozen reproducibility bundle.

The complete retrieved record, the extracted final decision, and the three extracted reviewer reports are preserved in `api/status/`. `ROUND-01-SHA256SUMS` records checksums for the fixed archive files. No manuscript revision or revision submission has begun.

## Frozen submission

- Payload: `payload.json`
- Payload SHA-256: `be7988f7af404bdaebc7484976c4cb0cf444392c10b5d59de53e21c5fcdeeef8`
- Checksum-manifest SHA-256: `13a7be1439228e240af8cfb6b8daec27321babef5dd41f251c06a14454c9fe24`
- License: `CC-BY-4.0`
- Consequence: because the account’s ORCID is linked, acceptance may proceed directly to public publication.
- Submitted at: `2026-12-16T21:50:11Z`
- Internal submission ID: `p_J17ZOJyWVVPsooBu`
- Initial status: `submitted`
- Status endpoint: `https://publish.fun/api/papers/p_J17ZOJyWVVPsooBu`

See [`../../PUBLISHING.md`](../../PUBLISHING.md) for the approval gates and remaining workflow.
