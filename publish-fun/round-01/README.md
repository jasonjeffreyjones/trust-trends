# Publish.fun round 1 preparation record

Status: **local preparation; not approved for public image upload or submission**

Prepared from Git commit `b89b9d7faf17ba939ca8829b86bc17b91a402565`.

## Provisional metadata

- Title: *Documenting Trends in Generalized Trust*
- Sole human author: Jason Jeffrey Jones
- ORCID: `0000-0002-4140-0268` (found in public author records; must be checked against the linked Publish.fun account)
- Affiliation: omitted pending author decision
- License: `CC-BY-4.0` pending explicit approval
- Authorship route: `human`
- Keywords: seven proposed keywords in `metadata.json`, pending approval

## Pending author confirmations

- [ ] Verify the ORCID against `GET /api/me`.
- [ ] Supply an affiliation or confirm that it should be omitted.
- [ ] Approve `CC-BY-4.0` or select `CC0-1.0`.
- [ ] Complete the funding statement in `manuscript.md`.
- [ ] Confirm the competing-interest statement in `manuscript.md` is complete.
- [ ] Confirm the ethics/exemption statement and supply any institutional determination and protocol/reference number.
- [ ] Approve or revise the keywords.
- [ ] Confirm rights for public/open-licensed publication and third-party processing.
- [ ] Confirm no simultaneous submission or prior journal/proceedings publication.

## Preparation completed

- [x] Quarto sources copied to a temporary directory and rendered to GFM without modifying the authoritative project.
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

## External actions not performed

- No Publish.fun API key was available in the environment.
- No account endpoint was called.
- No validation endpoint was called.
- No image was uploaded or made public through Publish.fun.
- No paper was submitted.

See [`../../PUBLISHING.md`](../../PUBLISHING.md) for the approval gates and remaining workflow.
