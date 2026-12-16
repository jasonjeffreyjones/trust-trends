#!/usr/bin/env bash

set -euo pipefail

: "${PUBLISH_FUN_API_KEY:?Set PUBLISH_FUN_API_KEY in this shell before running this script.}"

approved_payload_sha256="be7988f7af404bdaebc7484976c4cb0cf444392c10b5d59de53e21c5fcdeeef8"
script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
payload_path="${script_dir}/payload.json"
checksums_path="${script_dir}/SHA256SUMS"
validation_path="${script_dir}/api/validation-final.json"
attempt_path="${script_dir}/api/submission-attempt.json"
response_path="${script_dir}/api/submit-response.json"
error_path="${script_dir}/api/submit-error.json"
raw_response="$(mktemp /tmp/trust-trends-submit.XXXXXX.json)"
attempt_temp="${attempt_path}.tmp"
response_temp="${response_path}.tmp"

umask 077
mkdir -p "${script_dir}/api"

cleanup() {
  rm -f "$raw_response" "$attempt_temp" "$response_temp"
}
trap cleanup EXIT

if [[ -s "$response_path" ]] && jq -e '.id and .status' "$response_path" >/dev/null; then
  printf 'Refusing duplicate submission: a successful response already exists at %s.\n' "$response_path" >&2
  jq '{id, status, status_url}' "$response_path"
  exit 1
fi

if [[ -e "$attempt_path" ]]; then
  printf 'Refusing another submission attempt: %s already exists. Inspect it and the Publish.fun dashboard before taking any further action.\n' "$attempt_path" >&2
  jq . "$attempt_path"
  exit 1
fi

actual_payload_sha256="$(sha256sum "$payload_path" | cut -d' ' -f1)"
if [[ "$actual_payload_sha256" != "$approved_payload_sha256" ]]; then
  printf 'Refusing submission: payload SHA-256 is %s, not the approved %s.\n' \
    "$actual_payload_sha256" "$approved_payload_sha256" >&2
  exit 1
fi

(
  cd "$(dirname -- "$script_dir")/.."
  sha256sum --check "$checksums_path" >/dev/null
)

jq -e '
  .ok == true and
  (.problems | length) == 0 and
  (.warnings | length) == 0 and
  .figures.total == 4 and
  .figures.uploaded == 4 and
  .readiness.ready_to_submit == true and
  .readiness.identity.orcid_verified == true
' "$validation_path" >/dev/null

jq -e '
  .license == "CC-BY-4.0" and
  .authorship == "human" and
  (.authors | length) == 1 and
  .authors[0].name == "Jason Jeffrey Jones" and
  .authors[0].orcid == "0000-0002-4140-0268"
' "$payload_path" >/dev/null

jq -n \
  --arg attempted_at "$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  --arg payload "payload.json" \
  --arg payload_sha256 "$approved_payload_sha256" \
  --arg endpoint "https://publish.fun/api/papers/submit" \
  '{
    status: "attempting",
    attempted_at: $attempted_at,
    payload: $payload,
    payload_sha256: $payload_sha256,
    endpoint: $endpoint
  }' > "$attempt_temp"
mv "$attempt_temp" "$attempt_path"

set +e
http_status="$(curl --silent --show-error \
  --connect-timeout 20 \
  --max-time 120 \
  --output "$raw_response" \
  --write-out '%{http_code}' \
  -X POST https://publish.fun/api/papers/submit \
  -H "Authorization: Bearer ${PUBLISH_FUN_API_KEY}" \
  -H "Content-Type: application/json" \
  --data-binary "@${payload_path}")"
curl_status=$?
set -e

if [[ "$curl_status" != "0" ]]; then
  jq '.status = "outcome_unknown" | .note = "The transport failed or timed out. Do not resubmit until the dashboard and account records have been checked."' \
    "$attempt_path" > "$attempt_temp"
  mv "$attempt_temp" "$attempt_path"
  printf 'Submission outcome is unknown because curl exited with status %s. Do not rerun this script. Check the Publish.fun dashboard first.\n' "$curl_status" >&2
  exit 1
fi

if [[ "$http_status" != "202" ]]; then
  jq 'walk(if type == "object" then del(.email, .api_key, .token) else . end)' \
    "$raw_response" > "$error_path" 2>/dev/null || true
  jq --arg http_status "$http_status" '.status = "http_error" | .http_status = $http_status' \
    "$attempt_path" > "$attempt_temp"
  mv "$attempt_temp" "$attempt_path"
  printf 'Publish.fun returned HTTP %s. No retry was attempted; inspect %s.\n' "$http_status" "$error_path" >&2
  exit 1
fi

jq 'walk(if type == "object" then del(.email, .api_key, .token) else . end)' \
  "$raw_response" > "$response_temp"
mv "$response_temp" "$response_path"

jq -e '
  (.id | type) == "string" and
  .status == "submitted" and
  (.status_url | type) == "string"
' "$response_path" >/dev/null

submission_id="$(jq -r '.id' "$response_path")"
jq --arg submission_id "$submission_id" \
  '.status = "submitted" | .submission_id = $submission_id' \
  "$attempt_path" > "$attempt_temp"
mv "$attempt_temp" "$attempt_path"

printf 'Submission accepted by the API.\n'
jq '{id, status, status_url, submission_allowance, identity}' "$response_path"
