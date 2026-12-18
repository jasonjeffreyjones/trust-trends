# Round 3 API records

The authenticated paper record was retrieved read-only on December 18, 2026. It confirms status `revision_requested`, current round `2`, and outcome `minor_revision`. No round-three API mutation has been performed.

This directory is reserved for inspected, sanitized records associated with the round-two decision and any future round-three workflow. It must never contain an API key, authorization header, email address, raw account response, or other private account information.

Status retrieval is read-only. Validation does not authorize submission. Any eventual round-three revision endpoint call requires approval of its exact payload hash and a separate instruction to submit.

The fixed archive in `status/` contains the full sanitized record, exact editorial decision, four round-two review records, and their checksums. The temporary API-key file used for retrieval was deleted immediately afterward; no credential is retained here.

