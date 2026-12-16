# Publishing to Publish.fun

This document describes the automated first-submission workflow for *Generalized Trust Among U.S. Survey Respondents, 2024–2026: Evidence from Open Daily Data*. It is based on Publish.fun’s official documentation as reviewed on December 16, 2026. Re-read the current documentation immediately before using the API because schemas, policies, limits, and review procedures may change.

Official resources:

- [Agent guide](https://publish.fun/llms.txt)
- [Comprehensive agent documentation](https://publish.fun/llms-full.txt)
- [OpenAPI specification](https://publish.fun/api/openapi.json)
- [Publication Ethics and Corrections Policy](https://publish.fun/ethics)
- [Terms of Service](https://publish.fun/terms)
- [Privacy Notice](https://publish.fun/privacy)
- [Account dashboard](https://publish.fun/dashboard)

## The consequential fact about submission

Submitting through the API is authorization for automated review and, if accepted, public and permanent publication. Because the submitting account already has a verified ORCID iD, acceptance may proceed directly to publication without another approval step. Publication includes the article, figures, author metadata, review reports, editorial decisions, and version history. A Crossref DOI and open license make the record durable; withdrawal does not guarantee that copies disappear elsewhere.

**Never call `POST /api/papers/submit` without Jason Jeffrey Jones’s explicit approval of the exact final payload and its recorded SHA-256 hash.** Approval to prepare, validate, or upload figures is not approval to submit.

Publish.fun transmits submission content and metadata to third-party AI-model and web-search providers that may retain it. Submit only material authorized for public disclosure and for transmission to those providers.

## Preserve the Quarto manuscript

The Quarto project remains the authoritative research manuscript. The first Publish.fun submission is a derived publication bundle and must not modify the existing sources or rendered article.

Treat these paths as read-only during submission preparation:

- `index.qmd`
- `_quarto.yml`
- `apa.csl`
- `references.bib`
- `sections/`
- `R/`
- `data/`
- `_manuscript/`

Create all Publish.fun artifacts under:

```text
publish-fun/
└── round-01/
    ├── README.md
    ├── AUDIT.md
    ├── SOURCE_COMMIT
    ├── abstract.txt
    ├── manuscript-quarto.md
    ├── manuscript.md
    ├── metadata.json
    ├── payload.json
    ├── preview.html
    ├── SHA256SUMS
    ├── figures/
    │   ├── 01-overall-trust.png
    │   ├── 02-trust-by-age.png
    │   ├── 03-trust-by-sex.png
    │   └── 04-election-democrats.png
    └── api/
        ├── validation-pre-upload.json
        ├── uploads/
        ├── validation-final.json
        ├── submit-response.json
        └── status/
```

Do not put the API key, request headers, shell history, raw `/api/me` response, email address, or any other private account information in this directory. Inspect every API response before committing it.

This repository is public. A local commit is not a network publication, but pushing the bundle to GitHub makes every committed bundle artifact public. Obtain explicit approval before pushing an unpublished submission bundle if its public release has not already been authorized.

If revision is requested, preserve `round-01/` unchanged and create `publish-fun/round-02/`. Never overwrite the exact artifact reviewed in an earlier round.

## Required human decisions

Resolve and record the following before the final validation:

1. **Author identity:** Jason Jeffrey Jones is the sole human author. Confirm the exact published name and ORCID iD returned by the account. Affiliation is optional; confirm whether one should be supplied and its exact wording.
2. **Authorship route:** use normal human authorship (`"authorship": "human"`). Do not list OpenAI Codex as an author. Do not use the special `ai_generated` route because Jason Jeffrey Jones claims authorship and responsibility. Retain the detailed AI-use disclosure in the Methods section.
3. **License:** recommended default is `CC-BY-4.0`. `CC0-1.0` is the only documented alternative. Record Jason’s explicit selection.
4. **Funding:** supply an accurate funding and material-support statement, including the funder’s role, or explicitly state that there was no external funding.
5. **Competing interests:** disclose that Jason Jeffrey Jones created and controls AI Daily by Jason Jeffrey Jones Productions, the data source studied in the article. Confirm whether any additional financial, professional, or personal interests require disclosure.
6. **Research ethics:** confirm the accuracy of the consent, deidentification, and exemption language. If an IRB or another ethics body made an exemption determination, supply the institution and protocol/reference number; otherwise, ensure the manuscript describes the exemption conclusion as an author assessment rather than an institutional determination.
7. **Keywords:** approve no more than 20. A starting set is `generalized trust`, `social trust`, `public opinion`, `daily measurement`, `repeated cross-sectional survey`, `United States`, and `open data`.
8. **License and rights:** confirm that all text, data, code, and figures may be released under the chosen license and transmitted to Publish.fun’s third-party processors.
9. **Exclusive submission:** confirm that the article is not simultaneously submitted to, accepted by, or substantially published in another journal or proceedings. A disclosed author preprint or repository copy is permitted by the current policy.

## API requirements for this paper

The submission body is JSON with these fields:

| Field | This paper |
|---|---|
| `title` | `Generalized Trust Among U.S. Survey Respondents, 2024–2026: Evidence from Open Daily Data` |
| `authors` | One human author object for Jason Jeffrey Jones; include the verified ORCID and optional confirmed affiliation |
| `abstract` | Exact plain-text abstract from the manuscript; 50–3,000 characters |
| `content` | Full article body in GitHub-Flavored Markdown; 200–150,000 characters |
| `keywords` | Approved string array; no more than 20 |
| `license` | Explicitly approved `CC-BY-4.0` or `CC0-1.0` |
| `authorship` | `human` |

With one author, `coauthorsConfirmed` is not required. If another human author is ever added, every author must qualify and consent to authorship and permanent publication, and `coauthorsConfirmed` must be `true`.

The API accepts Markdown rather than a Quarto project or HTML manuscript. Title, authors, and abstract are separate JSON fields, so they should not be repeated at the top of `content`.

## Phase 1: audit and freeze the research manuscript

Before making the submission bundle:

1. Read the complete manuscript from Abstract through Discussion for internal consistency.
2. Render the Quarto manuscript successfully and visually inspect every figure, caption, reference, equation, and heading.
3. Re-run the analysis and reconcile every reported number with the data and figure labels.
4. Verify every reference, DOI, quotation, and source-dependent factual claim.
5. Confirm that the novelty claims are accurate and not overstated.
6. Confirm the human-subjects statement, consent description, deidentification, and exemption basis.
7. Confirm that no identifiable respondent data, confidential material, copyrighted third-party figures, or unlicensed content appears in the submission.
8. Confirm the AI-use disclosure is specific and accurate.
9. Add complete funding, competing-interest, data/code-availability, and ethics statements to the derived submission manuscript.
10. Commit the finalized authoritative manuscript and analysis before deriving the bundle. Verify that the protected source paths contain no uncommitted or staged changes; otherwise `HEAD` will not identify the version actually used.
11. Create the bundle directory and record that source commit:

```bash
git status --short -- \
  index.qmd _quarto.yml apa.csl references.bib sections R data _manuscript

# The command above must print nothing before recording HEAD.
mkdir -p publish-fun/round-01
git rev-parse HEAD > publish-fun/round-01/SOURCE_COMMIT
```

The submission bundle may be committed after it contains no secrets or private account data. An annotated tag such as `publish-fun-round-01` is recommended after the exact payload is approved.

## Phase 2: derive GitHub-Flavored Markdown without touching Quarto

Run all commands from the repository root.

Run the conversion in a temporary directory. Copy only the inputs needed for a standalone render; deliberately do not copy `_quarto.yml`, which avoids writing into `_manuscript/` and avoids the network-dependent repository-code-link step.

The tested conversion outline is:

```bash
repo_root="$(pwd -P)"
round_dir="$repo_root/publish-fun/round-01"
build_dir="$(mktemp -d /tmp/trust-trends-publish.XXXXXX)"

mkdir -p "$round_dir/figures" "$round_dir/api/uploads" "$round_dir/api/status"
mkdir -p "$build_dir/sections" "$build_dir/R" "$build_dir/data" "$build_dir/out"

cp index.qmd apa.csl references.bib "$build_dir/"
cp sections/*.qmd "$build_dir/sections/"
cp R/*.R "$build_dir/R/"
cp data/jjjp-ai-support-daily-2026-12-15.csv "$build_dir/data/"

(
  cd "$build_dir"
  XDG_CACHE_HOME=/tmp/trust-trends-quarto-cache \
    quarto render index.qmd --to gfm --output-dir out
)

cp "$build_dir/out/index.md" "$round_dir/manuscript-quarto.md"
cp "$build_dir/out/index_files/figure-commonmark/fig-overall-trust-1.png" \
  "$round_dir/figures/01-overall-trust.png"
cp "$build_dir/out/index_files/figure-commonmark/fig-trust-age-1.png" \
  "$round_dir/figures/02-trust-by-age.png"
cp "$build_dir/out/index_files/figure-commonmark/fig-trust-sex-1.png" \
  "$round_dir/figures/03-trust-by-sex.png"
cp "$build_dir/out/index_files/figure-commonmark/fig-trust-election-1.png" \
  "$round_dir/figures/04-election-democrats.png"
```

`manuscript-quarto.md` contains a redundant title, author, and date because the GFM render is standalone. Make `manuscript.md` begin with `# Introduction`, promote the remaining headings by one level, and retain the complete References section:

```bash
awk 'found || /^## Introduction$/ { found=1; print }' \
  "$round_dir/manuscript-quarto.md" > "$build_dir/body-level2.md"

pandoc "$build_dir/body-level2.md" \
  --from gfm --to gfm --shift-heading-level-by=-1 --wrap=none \
  --output "$round_dir/manuscript.md"
```

Copy the exact abstract text from the Quarto metadata into `abstract.txt`; do not include an `# Abstract` section in `manuscript.md` because the API publishes the abstract from its separate field.

The Quarto GFM conversion emits figure blocks as raw HTML. In the derived `manuscript.md` only, replace each complete figure `<div>...</div>` block with ordinary GFM image syntax using its full caption or alt text:

```markdown
![Generalized trust across the complete series and in the prespecified beginning and ending windows.](figures/01-overall-trust.png)

![Observed and model-estimated generalized trust over time within six age groups.](figures/02-trust-by-age.png)

![Generalized trust trajectories for female and male respondents and the model-estimated female-minus-male difference.](figures/03-trust-by-sex.png)

![Democrats' generalized trust during symmetric 42-day windows around the November 3, 2026 election.](figures/04-election-democrats.png)
```

The local paths are temporary and should produce figure warnings during the first API validation. They will be replaced with Publish.fun upload URLs before final validation.

Before `# References`, add the approved derived-submission declarations, including:

- Data and code availability, linking to `https://github.com/jasonjeffreyjones/trust-trends` and naming the exact source commit.
- Funding and material support.
- Competing interests, including the author’s relationship to AI Daily and Jason Jeffrey Jones Productions.
- Human-subjects ethics, consent, privacy, and exemption status.
- The existing detailed AI-use disclosure should remain in Methods; do not weaken or omit it.

Check the derived manuscript for leftover Quarto syntax, executable code cells, YAML front matter, HTML comments, local figure HTML, and unresolved citations. Publish.fun reviewers read HTML comments even though readers do not see them, so do not use hidden comments for metadata or instructions.

## Phase 3: create metadata and payload files

Create `metadata.json` without the abstract or manuscript body. Replace all angle-bracket placeholders before validation:

```json
{
  "title": "Generalized Trust Among U.S. Survey Respondents, 2024–2026: Evidence from Open Daily Data",
  "authors": [
    {
      "name": "Jason Jeffrey Jones",
      "affiliation": "<omit this key or insert the confirmed affiliation>",
      "orcid": "<verified ORCID iD>"
    }
  ],
  "keywords": [
    "generalized trust",
    "social trust",
    "public opinion",
    "daily measurement",
    "repeated cross-sectional survey",
    "United States",
    "open data"
  ],
  "license": "CC-BY-4.0",
  "authorship": "human"
}
```

Build the API payload without manually JSON-escaping the manuscript:

```bash
jq --rawfile abstract publish-fun/round-01/abstract.txt \
   --rawfile content publish-fun/round-01/manuscript.md \
   '. + {abstract: $abstract, content: $content}' \
   publish-fun/round-01/metadata.json \
   > publish-fun/round-01/payload.json
```

Confirm technical bounds locally:

```bash
jq -r '.title | length' publish-fun/round-01/payload.json
jq -r '.abstract | length' publish-fun/round-01/payload.json
jq -r '.content | length' publish-fun/round-01/payload.json
jq -r '.authors | length' publish-fun/round-01/payload.json
jq -r '.keywords | length' publish-fun/round-01/payload.json
```

Current documented bounds are title 3–300 characters, abstract 50–3,000 characters, content 200–150,000 characters, 1–20 human authors, and no more than 20 keywords. Reconfirm them from the current agent guide or `GET https://publish.fun/api/papers/submit` before submission.

## Phase 4: configure credentials and verify the account

Retrieve the API key from the Publish.fun dashboard. Store it only in the current shell environment, never in a file, prompt, command-line argument, notebook, transcript, or Git history. One interactive option is:

```bash
read -rsp "Publish.fun API key: " PUBLISH_FUN_API_KEY
printf '\n'
export PUBLISH_FUN_API_KEY
```

Verify account identity and ORCID status without saving the raw response in the repository. When an agent runs this check, filter the output to the minimum identity fields needed rather than printing unrelated account data into a transcript:

```bash
curl --fail-with-body --silent --show-error \
  -H "Authorization: Bearer ${PUBLISH_FUN_API_KEY}" \
  https://publish.fun/api/me \
  | jq '{
      orcid_verified,
      identity: {
        orcid_verified: .identity.orcid_verified,
        orcid: .identity.orcid,
        name: .identity.name
      }
    }'
```

Confirm `orcid_verified` is true and that the verified iD matches the author object in `metadata.json`. Do not proceed if the identity is wrong or if the API key is unavailable. The API key controls submissions under the account; rotate it from the dashboard if exposure is suspected.

## Phase 5: validate before making figures public

Validation runs the submission checks without creating a paper or consuming a submission allowance. It is not publication authorization.

```bash
curl --fail-with-body --silent --show-error \
  -X POST https://publish.fun/api/papers/validate \
  -H "Authorization: Bearer ${PUBLISH_FUN_API_KEY}" \
  -H "Content-Type: application/json" \
  --data-binary @publish-fun/round-01/payload.json \
  | tee publish-fun/round-01/api/validation-pre-upload.json \
  | jq
```

Resolve every item in `problems`. Investigate every item in `warnings`; do not ignore warnings merely because they are non-blocking. At this stage, local figure-path warnings are expected. Confirm that the validation response identifies exactly four figures and no unexpected image references.

Stop if the audit reveals a scientific or ethical problem. Fixing the derived Markdown is appropriate for publication-only formatting and declarations. A change to claims, analyses, methods, or results must be made in the authoritative Quarto manuscript first, outside this copy-only submission procedure, and then the bundle must be regenerated from scratch.

## Phase 6: obtain approval to upload figures

Image upload is a separate public-disclosure boundary. Publish.fun images are public to anyone with the URL immediately after upload, even before submission. Unreferenced uploads are currently removed after seven days, but they should still be treated as public disclosure.

Before uploading, obtain explicit approval for these exact four files. Check each file is PNG, no more than 10 MB, and no more than 25 megapixels. Publish.fun re-encodes uploads and strips embedded metadata; SVG is not accepted.

Upload one file at a time. The raw response includes a `token`; treat that token as a credential or capability unless the current documentation explicitly says otherwise. Keep the raw response in a private temporary file, save only a sanitized response in the repository, and do not print the token:

```bash
umask 077
upload_response="$(mktemp /tmp/publish-fun-upload.XXXXXX.json)"

curl --fail-with-body --silent --show-error \
  -X POST https://publish.fun/api/uploads/images \
  -H "Authorization: Bearer ${PUBLISH_FUN_API_KEY}" \
  -F "file=@publish-fun/round-01/figures/01-overall-trust.png" \
  > "$upload_response"

jq 'del(.token)' "$upload_response" \
  | tee publish-fun/round-01/api/uploads/01-overall-trust.json \
  | jq

figure_url="$(jq -r '.url' "$upload_response")"
rm "$upload_response"
```

Repeat for the other three PNG files. Honor `Retry-After` on a `429` response; do not run concurrent uploads or attempt to evade rate limits. The current documented limit is 60 uploads per hour.

For each response, verify the returned width, height, byte count, content type, SHA-256, and URL. Replace the corresponding local path in `manuscript.md` with the returned HTTPS URL. Do not use the upload token as the image URL, expose the token in a transcript, commit it, or store authentication headers.

Rebuild `payload.json` after all four URLs are inserted.

## Phase 7: final authenticated validation

Run the same validation request again and save it as `api/validation-final.json`.

The final response must satisfy all of the following:

- `ok` is true.
- `problems` is empty.
- Every warning has been resolved or documented and explicitly accepted.
- All four figure URLs are recognized and belong to this account.
- `readiness.api_key` is true.
- `readiness.ready_to_submit` is true.
- `readiness.identity` shows the expected verified ORCID.
- `readiness.submission_allowance.remaining` is at least 1.

Render or otherwise inspect the final Markdown after URL replacement. Re-read the exact title, author record, abstract, keywords, license, declarations, citations, and article body.

Freeze the approved artifact:

```bash
sha256sum \
  publish-fun/round-01/abstract.txt \
  publish-fun/round-01/manuscript.md \
  publish-fun/round-01/metadata.json \
  publish-fun/round-01/payload.json \
  publish-fun/round-01/figures/*.png \
  > publish-fun/round-01/SHA256SUMS
```

Commit the complete, secret-free bundle and record the commit hash. Give Jason Jeffrey Jones the final validation response, payload hash, manuscript, metadata, and the warning that acceptance can trigger immediate publication.

## Phase 8: explicit approval to submit

Required approval should be unambiguous and refer to the frozen payload, for example:

> I approve submission of `publish-fun/round-01/payload.json` with SHA-256 `<hash>` to Publish.fun. I understand that automated acceptance may publish it immediately under `<license>` with a DOI and public review history.

Without this approval, stop. Do not infer submission authorization from approval to write the paper, prepare the bundle, validate it, upload figures, or fix technical warnings.

## Phase 9: submit exactly once

After approval, submit the frozen payload:

```bash
curl --fail-with-body --silent --show-error \
  -X POST https://publish.fun/api/papers/submit \
  -H "Authorization: Bearer ${PUBLISH_FUN_API_KEY}" \
  -H "Content-Type: application/json" \
  --data-binary @publish-fun/round-01/payload.json \
  | tee publish-fun/round-01/api/submit-response.json \
  | jq
```

A successful response currently returns HTTP 202 with an internal paper `id`, `status`, `status_url`, submission allowance, and identity information. Save the internal ID immediately in `round-01/README.md`. Do not retry a submission merely because the terminal output was interrupted: first check `/api/me` and the returned or expected status URL to determine whether a paper was created.

## Phase 10: monitor without busy-polling

Retrieve status using the internal ID:

```bash
paper_id="<internal id from submit-response.json>"
timestamp="$(date -u +%Y%m%dT%H%M%SZ)"

curl --fail-with-body --silent --show-error \
  -H "Authorization: Bearer ${PUBLISH_FUN_API_KEY}" \
  "https://publish.fun/api/papers/${paper_id}" \
  | tee "publish-fun/round-01/api/status/${timestamp}.json" \
  | jq
```

Poll at reasonable intervals of several minutes, using the `progress.current`, `progress.next`, and status fields instead of repeatedly downloading the record in a tight loop. Honor all rate-limit and retry headers.

Document these possible states:

```text
submitted → desk_reviewing → under_review → editor_deciding
          → revision_requested | accepted | published | rejected | desk_rejected
```

`failed` indicates a pipeline failure; inspect the status and current documentation before retrying or contacting Publish.fun. Because this account’s ORCID is linked, `accepted` may transition immediately to `published`. If an ORCID hold unexpectedly occurs, stop and have Jason resolve it in the browser; an agent must not perform ORCID authentication.

## Phase 11: preserve the first decision

When a decision arrives:

- Save the complete status record, reviewer reports, editor decision, model provenance, concerns, and editorial notes.
- Do not treat automated reviews as necessarily correct. Verify every criticism and cited source independently.
- If `revision_requested`, do not edit `round-01/`. Create `round-02/`, copy the reviewed version and decision there, revise the authoritative Quarto manuscript only with explicit authorization, derive a new full Markdown manuscript, and prepare a point-by-point response letter.
- A revision API request must contain the complete revised Markdown body and a response letter. It may also replace title, abstract, and keywords. Review the current schema before doing so.
- If rejected or desk-rejected, archive the decision and stop. Do not resubmit unchanged work to consume another slot.

Current policy allows no more than six total review rounds, including the first submission. A revision after a major-revision decision returns to the reviewer panel; a revision after a minor-revision decision is checked by the editor alone. These rules must be rechecked when a revision is actually requested.

## Phase 12: record publication

If published, record in `round-01/README.md`:

- Internal submission ID.
- Permanent `PF-` identifier.
- Article URL and history URL.
- DOI and DOI URL once registered.
- Publication timestamp and license.
- Final title, author metadata, abstract, and keywords.
- Exact source commit, submission-bundle commit, tag, and payload SHA-256.
- Final article version and all review/decision artifacts.

Retrieve citation metadata after the permanent ID is known:

```bash
permanent_id="<PF-id>"

curl --fail-with-body --silent --show-error \
  "https://publish.fun/api/cite/${permanent_id}" \
  | tee publish-fun/round-01/api/citation.json \
  | jq
```

Confirm the DOI resolves and the published text, figures, references, disclosures, license, and review history match the approved record. Report any material discrepancy immediately; do not assume a post-publication correction can silently replace the record. Publish.fun preserves prior versions and limits corrections to editorial notes or minor errors that do not substantively change claims, methods, data, figures, or references.

Finally, clear the credential from the shell:

```bash
unset PUBLISH_FUN_API_KEY
```

## First-submission approval checklist

- [ ] Current agent guide, API schema, ethics policy, terms, and privacy notice reread.
- [ ] Author name, verified ORCID, and optional affiliation confirmed.
- [ ] Human authorship route confirmed; AI-use disclosure retained.
- [ ] License explicitly approved.
- [ ] Funding and competing-interest statements approved.
- [ ] Human-subjects, consent, privacy, and data-rights review complete.
- [ ] No simultaneous or prior journal publication conflict.
- [ ] Quarto manuscript rendered and audited without changing protected files.
- [ ] Derived Markdown begins with Introduction, includes References, and has no unresolved Quarto syntax.
- [ ] Data/code availability names the public repository and exact source commit.
- [ ] Four derived PNG figures visually inspected and technically checked.
- [ ] Pre-upload validation reviewed.
- [ ] Explicit approval obtained before public image upload.
- [ ] Figure URLs inserted and payload rebuilt.
- [ ] Final validation reports `ready_to_submit` with no unresolved problems.
- [ ] Exact payload and files hashed and committed without secrets.
- [ ] Explicit approval names the exact payload hash and license and acknowledges possible immediate publication.
- [ ] Submit called exactly once; response and internal ID preserved.
- [ ] Status monitored without busy-polling.
- [ ] Decision, reviews, and publication metadata archived.
