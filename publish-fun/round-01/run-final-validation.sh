#!/usr/bin/env bash

set -euo pipefail

: "${PUBLISH_FUN_API_KEY:?Set PUBLISH_FUN_API_KEY in this shell before running this script.}"

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
payload_path="${script_dir}/payload.json"
result_path="${script_dir}/api/validation-final.json"
raw_response="$(mktemp /tmp/trust-trends-final-validation.XXXXXX.json)"

umask 077
mkdir -p "${script_dir}/api"

cleanup() {
  rm -f "$raw_response"
}
trap cleanup EXIT

http_status="$(curl --silent --show-error \
  --output "$raw_response" \
  --write-out '%{http_code}' \
  -X POST https://publish.fun/api/papers/validate \
  -H "Authorization: Bearer ${PUBLISH_FUN_API_KEY}" \
  -H "Content-Type: application/json" \
  --data-binary "@${payload_path}")"

if [[ "$http_status" != "200" ]]; then
  printf 'Final validation failed (HTTP %s).\n' "$http_status" >&2
  jq '{error, reason, message}' "$raw_response" 2>/dev/null >&2 || true
  exit 1
fi

result_temp="${result_path}.tmp"
jq 'walk(if type == "object" then del(.email, .api_key, .token) else . end)' \
  "$raw_response" > "$result_temp"
mv "$result_temp" "$result_path"

jq '{ok, problems, warnings, figures, readiness}' "$result_path"
