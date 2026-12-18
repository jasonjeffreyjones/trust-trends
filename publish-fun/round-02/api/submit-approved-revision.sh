#!/usr/bin/env bash

set -euo pipefail

: "${PUBLISH_FUN_API_KEY:?Set PUBLISH_FUN_API_KEY in this shell before running this script.}"

approved_payload_sha256="90cf2c11716711794712dc15c416294d3349aadc0eb20eee9d18c00e5bf2474c"
approved_asset_commit="cb6da2936173e4b8475a72be355b3343e61bbcf3"
paper_id="p_J17ZOJyWVVPsooBu"

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
repo_root="$(git -C "$script_dir" rev-parse --show-toplevel)"
payload_path="${script_dir}/revision-payload.json"
validation_path="${script_dir}/validation-content.json"
status_path="${script_dir}/status-before-revision.json"
attempt_path="${script_dir}/revision-attempt.json"
response_path="${script_dir}/revision-response.json"
error_path="${script_dir}/revision-error.json"
raw_response="$(mktemp /tmp/trust-trends-round2-submit.XXXXXX.json)"
attempt_temp="${attempt_path}.tmp"
response_temp="${response_path}.tmp"

umask 077

cleanup() {
  rm -f "$raw_response" "$attempt_temp" "$response_temp"
}
trap cleanup EXIT

if [[ -s "$response_path" ]] && jq -e '.id and .status and .round' "$response_path" >/dev/null; then
  printf 'Refusing duplicate revision: a successful response already exists at %s.\n' "$response_path" >&2
  jq '{id, status, round, status_url}' "$response_path"
  exit 1
fi

if [[ -e "$attempt_path" ]]; then
  printf 'Refusing another revision attempt: %s already exists. Inspect it and the Publish.fun dashboard before taking any further action.\n' "$attempt_path" >&2
  jq . "$attempt_path"
  exit 1
fi

if [[ "$(git -C "$repo_root" rev-parse origin/main)" != "$approved_asset_commit" ]]; then
  printf 'Refusing revision: origin/main is not the approved asset commit %s.\n' "$approved_asset_commit" >&2
  exit 1
fi

git -C "$repo_root" diff --quiet "$approved_asset_commit" -- \
  publish-fun/round-02/abstract.txt \
  publish-fun/round-02/manuscript.md \
  publish-fun/round-02/metadata.json \
  publish-fun/round-02/response-letter.md \
  publish-fun/round-02/figures

"${script_dir}/build-revision-payload.sh" >/dev/null

actual_payload_sha256="$(sha256sum "$payload_path" | cut -d' ' -f1)"
if [[ "$actual_payload_sha256" != "$approved_payload_sha256" ]]; then
  printf 'Refusing revision: payload SHA-256 is %s, not the approved %s.\n' \
    "$actual_payload_sha256" "$approved_payload_sha256" >&2
  exit 1
fi

(
  cd "$repo_root"
  sha256sum --check publish-fun/round-02/reproduction/ARTIFACT-SHA256SUMS >/dev/null
)

jq -e '
  .ok == true and
  (.problems | length) == 0 and
  (.warnings | length) == 0 and
  .figures.total == 5 and
  .figures.external == 5 and
  .figures.other == 0
' "$validation_path" >/dev/null

jq -e --arg paper_id "$paper_id" '
  .id == $paper_id and
  .status == "revision_requested" and
  .current_round == 1
' "$status_path" >/dev/null

jq -e '
  ((keys - ["abstract", "content", "keywords", "response_letter", "title"]) | length == 0) and
  (.content | length >= 200 and length <= 150000) and
  (.response_letter | length >= 20 and length <= 50000) and
  ([.content | scan("!\\[[^]]*\\]\\([^)]+\\)")] | length == 5) and
  ([.content | scan("!\\[[^]]*\\]\\([^)]+\\)") | select(contains("raw.githubusercontent.com/jasonjeffreyjones/trust-trends/cb6da2936173e4b8475a72be355b3343e61bbcf3/"))] | length == 5)
' "$payload_path" >/dev/null

jq -n \
  --arg attempted_at "$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  --arg payload "revision-payload.json" \
  --arg payload_sha256 "$approved_payload_sha256" \
  --arg endpoint "https://publish.fun/api/papers/${paper_id}/revisions" \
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
  -X POST "https://publish.fun/api/papers/${paper_id}/revisions" \
  -H "Authorization: Bearer ${PUBLISH_FUN_API_KEY}" \
  -H "Content-Type: application/json" \
  --data-binary "@${payload_path}")"
curl_status=$?
set -e

if [[ "$curl_status" != "0" ]]; then
  jq '.status = "outcome_unknown" | .note = "The transport failed or timed out. Do not resubmit until the dashboard and account record have been checked."' \
    "$attempt_path" > "$attempt_temp"
  mv "$attempt_temp" "$attempt_path"
  printf 'Revision outcome is unknown because curl exited with status %s. Do not rerun this script. Check Publish.fun first.\n' "$curl_status" >&2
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

jq -e --arg paper_id "$paper_id" '
  .id == $paper_id and
  .status == "submitted" and
  .round == 2 and
  (.status_url | type) == "string"
' "$response_path" >/dev/null

jq '.status = "submitted" | .round = 2' "$attempt_path" > "$attempt_temp"
mv "$attempt_temp" "$attempt_path"

printf 'Round-two revision accepted by the API.\n'
jq '{id, status, round, status_url}' "$response_path"

