#!/usr/bin/env bash

set -euo pipefail

: "${PUBLISH_FUN_API_KEY:?Set PUBLISH_FUN_API_KEY in this shell before running this script.}"

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
figures_dir="${script_dir}/figures"
uploads_dir="${script_dir}/api/uploads"
upload_temp_dir="$(mktemp -d /tmp/trust-trends-uploads.XXXXXX)"

umask 077
mkdir -p "$uploads_dir"

cleanup() {
  rm -f \
    "${upload_temp_dir}/01.json" "${upload_temp_dir}/01.headers" \
    "${upload_temp_dir}/02.json" "${upload_temp_dir}/02.headers" \
    "${upload_temp_dir}/03.json" "${upload_temp_dir}/03.headers" \
    "${upload_temp_dir}/04.json" "${upload_temp_dir}/04.headers" \
    "${upload_temp_dir}/figure-urls.json"
  rmdir "$upload_temp_dir" 2>/dev/null || true
}
trap cleanup EXIT

filenames=(
  "01-overall-trust.png"
  "02-trust-by-age.png"
  "03-trust-by-sex.png"
  "04-election-democrats.png"
)

approved_sha256=(
  "12300039fc3e89629f2e297f173e9627c1704dea0acaeb469667d90b2b6f6b75"
  "72ec45d57e046ed3ed3a67e5dec241b01ed776d5e481d1c7b640647f237aa842"
  "976b4534d57202a5630496050a5a21895ff81558af3922402d260afc079e44ee"
  "3a169b07831f71eb39f060f2a65b39210ec7200bab8416c7645bfe559c582d42"
)

for array_index in "${!filenames[@]}"; do
  filename="${filenames[$array_index]}"
  approved_sha="${approved_sha256[$array_index]}"
  prefix="${filename%%-*}"
  stem="${filename%.png}"
  image_path="${figures_dir}/${filename}"
  receipt_path="${uploads_dir}/${stem}.json"
  raw_response="${upload_temp_dir}/${prefix}.json"
  raw_headers="${upload_temp_dir}/${prefix}.headers"

  actual_sha="$(sha256sum "$image_path" | cut -d' ' -f1)"
  if [[ "$actual_sha" != "$approved_sha" ]]; then
    printf 'Refusing upload: SHA-256 mismatch for %s\n' "$filename" >&2
    exit 1
  fi

  if [[ -s "$receipt_path" ]] && jq -e '.url and .local_sha256' "$receipt_path" >/dev/null; then
    printf 'Already uploaded: %s -> %s\n' "$filename" "$(jq -r '.url' "$receipt_path")"
    continue
  fi

  http_status="$(curl --silent --show-error \
    --output "$raw_response" \
    --dump-header "$raw_headers" \
    --write-out '%{http_code}' \
    -X POST https://publish.fun/api/uploads/images \
    -H "Authorization: Bearer ${PUBLISH_FUN_API_KEY}" \
    -F "file=@${image_path}")"

  if [[ "$http_status" != "201" ]]; then
    printf 'Upload failed for %s (HTTP %s).\n' "$filename" "$http_status" >&2
    jq '{error, reason}' "$raw_response" 2>/dev/null >&2 || true
    awk 'BEGIN {IGNORECASE=1} /^retry-after:/ {gsub("\\r", ""); print}' "$raw_headers" >&2
    exit 1
  fi

  jq -e '
    (.url | type) == "string" and
    (.width | type) == "number" and
    (.height | type) == "number" and
    (.bytes | type) == "number" and
    (.sha256 | type) == "string"
  ' "$raw_response" >/dev/null

  receipt_temp="${receipt_path}.tmp"
  jq \
    --arg filename "$filename" \
    --arg local_sha256 "$actual_sha" \
    '{
      filename: $filename,
      local_sha256: $local_sha256,
      url,
      width,
      height,
      content_type,
      bytes,
      stored_sha256: .sha256,
      markdown
    }' "$raw_response" > "$receipt_temp"
  mv "$receipt_temp" "$receipt_path"

  printf 'Uploaded: %s -> %s\n' "$filename" "$(jq -r '.url' "$receipt_path")"
done

jq -s 'map({(.filename): .url}) | add' \
  "${uploads_dir}/01-overall-trust.json" \
  "${uploads_dir}/02-trust-by-age.json" \
  "${uploads_dir}/03-trust-by-sex.json" \
  "${uploads_dir}/04-election-democrats.json" \
  > "${upload_temp_dir}/figure-urls.json"

mv "${upload_temp_dir}/figure-urls.json" "${uploads_dir}/figure-urls.json"

printf 'All four approved figures were uploaded. Sanitized receipts are in %s.\n' "$uploads_dir"
