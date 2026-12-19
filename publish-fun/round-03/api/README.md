# Round 3 API records

The authenticated paper record was retrieved read-only on December 18, 2026. It confirms status `revision_requested`, current round `2`, and outcome `minor_revision`. The author approved the completed round-three revision on December 19, 2026.

`build-revision-payload.sh` deterministically creates the candidate revision request from the approved title, abstract, keywords, manuscript, and response letter. It also replaces the five relative figure paths with immutable raw GitHub URLs pinned to local bundle commit `fd3d160bbd9d39e2c453da147624edbf8e23cfe9`. Those URLs will not be externally fetchable until the commit is pushed.

`revision-payload.json` is the exact candidate request body, SHA-256 `315374cee2b73d0d6f252b9aae1b180a6c632e912331224a28befa69448cc8ef`. `PAYLOAD-SHA256` provides a machine-checkable copy of that hash. Preparing these files does not authorize pushing the asset commit, external validation, figure retrieval, or submission.

This directory must never contain an API key, authorization header, email address, raw account response, or other private account information. The fixed archive in `status/` contains the full sanitized record, exact editorial decision, four round-two review records, and their checksums. No credential is retained here.

Any round-three revision endpoint call requires approval of the exact payload hash and a separate instruction to submit.

