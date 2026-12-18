#!/usr/bin/env bash

set -euo pipefail

: "${PUBLISH_FUN_API_KEY:?Set PUBLISH_FUN_API_KEY in this shell before running this script.}"

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
repo_root="$(git -C "$script_dir" rev-parse --show-toplevel)"
paper_id="p_J17ZOJyWVVPsooBu"
timestamp="$(date -u +%Y%m%dT%H%M%SZ)"
status_dir="${script_dir}/status"
status_path="${status_dir}/${timestamp}.json"
decision_path="${status_dir}/round-02-editorial-decision.json"
reviews_path="${status_dir}/round-02-reviewer-reports.json"
checksums_path="${status_dir}/ROUND-02-DECISION-SHA256SUMS"
raw_response="$(mktemp /tmp/trust-trends-round2-decision.XXXXXX.json)"
status_temp="${status_path}.tmp"
decision_temp="${decision_path}.tmp"
reviews_temp="${reviews_path}.tmp"

umask 077
mkdir -p "$status_dir"

cleanup() {
  rm -f "$raw_response" "$status_temp" "$decision_temp" "$reviews_temp"
}
trap cleanup EXIT

if [[ -e "$decision_path" || -e "$reviews_path" || -e "$checksums_path" ]]; then
  printf 'Refusing overwrite: fixed round-two decision records already exist in %s.\n' "$status_dir" >&2
  exit 1
fi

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
  "$raw_response" > "$status_temp"

jq -e --arg paper_id "$paper_id" '
  .id == $paper_id and
  .status == "revision_requested" and
  .current_round == 2 and
  ((.decisions // []) | last | .round == 2 and .outcome == "minor_revision")
' "$status_temp" >/dev/null

jq '(.decisions // []) | map(select(.round == 2)) | last' \
  "$status_temp" > "$decision_temp"
jq '(.reviews // []) | map(select(.round == 2))' \
  "$status_temp" > "$reviews_temp"

jq -e '.round == 2 and .outcome == "minor_revision"' "$decision_temp" >/dev/null
jq -e 'type == "array" and all(.[]; .round == 2)' "$reviews_temp" >/dev/null

mv "$status_temp" "$status_path"
mv "$decision_temp" "$decision_path"
mv "$reviews_temp" "$reviews_path"

(
  cd "$repo_root"
  sha256sum \
    "${status_path#${repo_root}/}" \
    "${decision_path#${repo_root}/}" \
    "${reviews_path#${repo_root}/}" \
    > "${checksums_path#${repo_root}/}"
)

printf 'Archived authenticated round-two decision records.\n'
jq '{round, outcome, summary_to_authors, key_concerns}' "$decision_path"
printf 'Round-two reviewer reports archived: %s\n' "$(jq 'length' "$reviews_path")"
printf 'Full status record: %s\n' "${status_path#${repo_root}/}"

