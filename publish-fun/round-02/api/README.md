# Round 2 API records

The round-two manuscript content passed Publish.fun’s non-mutating validator on December 18, 2026: no problems, no warnings, and five valid external figures.

The five figures use immutable URLs pinned to public Git commit `cb6da2936173e4b8475a72be355b3343e61bbcf3`; Publish.fun will copy those external images when review begins. No separate figure upload is required.

The exact candidate revision payload is `revision-payload.json`, SHA-256 `90cf2c11716711794712dc15c416294d3349aadc0eb20eee9d18c00e5bf2474c`. It contains the replacement title, abstract, keywords, full revised body, and point-by-point response letter permitted by the official revision schema.

Jason Jeffrey Jones approved that exact hash and separately authorized submission. The locked script called the revision endpoint once at `2026-12-18T21:44:14Z`. Publish.fun accepted the request for paper `p_J17ZOJyWVVPsooBu` with status `submitted`, round `2`. The protected temporary API-key file was deleted immediately afterward; no credential is retained here.

Files in this directory:

- `build-revision-payload.sh` deterministically builds and locally audits the payload.
- `revision-payload.json` is the exact candidate request body.
- `validation-content.json` is the sanitized non-mutating validation response.
- `check-revision-status.sh` confirms authenticated ownership and that round 1 is still awaiting revision.
- `submit-approved-revision.sh` is locked to the candidate payload hash, source commit, paper ID, and round; it refuses duplicate or ambiguous attempts.
- `status-before-revision.json` is the sanitized authenticated preflight record.
- `revision-attempt.json` records the single authorized attempt and payload hash.
- `revision-response.json` is Publish.fun’s sanitized successful response.

This directory must never contain an API key, authorization header, email address, raw account response, or other private account information.

The revision has already been submitted. Do not call the revision endpoint again. Future API activity should be limited to status retrieval unless a later editorial decision explicitly requests another revision.

