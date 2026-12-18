#!/usr/bin/env bash

set -euo pipefail

: "${PUBLISH_FUN_API_KEY:?Set PUBLISH_FUN_API_KEY in this shell before running this script.}"

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
paper_id="p_J17ZOJyWVVPsooBu"
result_path="${script_dir}/status-before-revision.json"
raw_response="$(mktemp /tmp/trust-trends-round2-status.XXXXXX.json)"
result_temp="${result_path}.tmp"

umask 077

cleanup() {
  rm -f "$raw_response" "$result_temp"
}
trap cleanup EXIT

http_status="$(curl --silent --show-error \
  --connect-timeout 20 \
  --max-time 120 \
  --output "$raw_response" \
  --write-out '%{http_code}' \
  -H "Authorization: Bearer ${PUBLISH_FUN_API_KEY}" \
  "https://publish.fun/api/papers/${paper_id}")"

if [[ "$http_status" != "200" ]]; then
  printf 'Status retrieval failed (HTTP %s).\n' "$http_status" >&2
  jq '{error, reason, message}' "$raw_response" 2>/dev/null >&2 || true
  exit 1
fi

jq 'walk(if type == "object" then del(.email, .api_key, .token) else . end)' \
  "$raw_response" > "$result_temp"

jq -e --arg paper_id "$paper_id" '
  .id == $paper_id and
  .status == "revision_requested" and
  .current_round == 1
' "$result_temp" >/dev/null

mv "$result_temp" "$result_path"

jq '{id, status, current_round, progress, latest_decision: ((.decisions // []) | last)}' \
  "$result_path"

