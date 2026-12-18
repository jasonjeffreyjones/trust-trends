# Pre-analysis public-repository audit

Recorded: **December 18, 2026**  
Scope: the round-one status archive and round-two scaffold  
Status: **passed with disclosed public-source email snippets**

## Credential and secret scan

No API authorization header, bearer credential, API-key value, password, secret value, or upload token was found by the repository scan.

The scan found email addresses only inside web-evidence snippets returned with the public reviewer reports:

- Jason Jeffrey Jones’s already-public academic contact information in a prior-publication snippet.
- A corresponding author’s already-public journal contact information in a source snippet.

These are part of the retrieved review evidence rather than Publish.fun account data or private credentials. They are retained to preserve the exact review record. The raw account endpoint, API key, and authorization headers are not present.

## Input intake

The confirmed December 17 snapshot passed the pre-analysis extension check documented in `reproduction/INPUT-MANIFEST.md`: identical schema, no earlier exact rows removed, and 22 rows added on December 16–17.

## Scope boundary

This audit authorizes a public pre-analysis checkpoint only. It does not certify statistical results, manuscript claims, figure uploads, a Publish.fun payload, or external submission.

