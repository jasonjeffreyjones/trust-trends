#!/usr/bin/env bash

set -euo pipefail

: "${PUBLISH_FUN_API_KEY:?Set PUBLISH_FUN_API_KEY in this shell before running this script.}"

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
submit_response="${script_dir}/api/submit-response.json"
status_dir="${script_dir}/api/status"
submission_id="$(jq -er '.id' "$submit_response")"
timestamp="$(date -u +%Y%m%dT%H%M%SZ)"
result_path="${status_dir}/${timestamp}.json"
latest_path="${status_dir}/latest.json"
raw_response="$(mktemp /tmp/trust-trends-status.XXXXXX.json)"
result_temp="${result_path}.tmp"
latest_temp="${latest_path}.tmp"

umask 077
mkdir -p "$status_dir"

cleanup() {
  rm -f "$raw_response" "$result_temp" "$latest_temp"
}
trap cleanup EXIT

http_status="$(curl --silent --show-error \
  --connect-timeout 20 \
  --max-time 120 \
  --output "$raw_response" \
  --write-out '%{http_code}' \
  -H "Authorization: Bearer ${PUBLISH_FUN_API_KEY}" \
  "https://publish.fun/api/papers/${submission_id}")"

if [[ "$http_status" != "200" ]]; then
  printf 'Status retrieval failed (HTTP %s).\n' "$http_status" >&2
  jq '{error, reason, message}' "$raw_response" 2>/dev/null >&2 || true
  exit 1
fi

jq 'walk(if type == "object" then del(.email, .api_key, .token) else . end)' \
  "$raw_response" > "$result_temp"

jq -e --arg submission_id "$submission_id" '
  .id == $submission_id and
  (.status | type) == "string"
' "$result_temp" >/dev/null

mv "$result_temp" "$result_path"
cp "$result_path" "$latest_temp"
mv "$latest_temp" "$latest_path"

printf 'Archived status at %s\n' "$result_path"
jq '{
  id,
  status,
  permanent_id,
  progress,
  latest_decision: ((.decisions // []) | last),
  review_count: ((.reviews // []) | length),
  version_count: ((.versions // []) | length)
}' "$result_path"
