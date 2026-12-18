#!/usr/bin/env bash

set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
round_dir="$(cd -- "${script_dir}/.." && pwd -P)"
payload_path="${script_dir}/revision-payload.json"
payload_temp="${payload_path}.tmp"

asset_commit="cb6da2936173e4b8475a72be355b3343e61bbcf3"
asset_base="https://raw.githubusercontent.com/jasonjeffreyjones/trust-trends/${asset_commit}/publish-fun/round-02/figures"

cleanup() {
  rm -f "$payload_temp"
}
trap cleanup EXIT

jq -n \
  --slurpfile metadata "${round_dir}/metadata.json" \
  --rawfile abstract "${round_dir}/abstract.txt" \
  --rawfile content "${round_dir}/manuscript.md" \
  --rawfile response_letter "${round_dir}/response-letter.md" \
  --arg asset_base "$asset_base" \
  '{
    title: $metadata[0].title,
    abstract: ($abstract | sub("[[:space:]]+$"; "")),
    keywords: $metadata[0].keywords,
    content: ($content | gsub("\\]\\(figures/"; "](" + $asset_base + "/")),
    response_letter: $response_letter
  }' > "$payload_temp"

jq -e --arg asset_base "$asset_base" '
  type == "object" and
  ((keys - ["abstract", "content", "keywords", "response_letter", "title"]) | length == 0) and
  (.title | type == "string" and length >= 3 and length <= 300) and
  (.abstract | type == "string" and length >= 50 and length <= 3000) and
  (.keywords | type == "array" and length <= 20 and all(.[]; type == "string" and length <= 100)) and
  (.content | type == "string" and length >= 200 and length <= 150000) and
  (.response_letter | type == "string" and length >= 20 and length <= 50000) and
  (.content | contains("](figures/") | not) and
  ([.content | scan("!\\[[^]]*\\]\\([^)]+\\)")] | length == 5) and
  ([.content | scan("!\\[[^]]*\\]\\([^)]+\\)") | select(contains($asset_base + "/"))] | length == 5)
' "$payload_temp" >/dev/null

mv "$payload_temp" "$payload_path"

printf 'Built %s\n' "$payload_path"
printf 'Payload SHA-256: '
sha256sum "$payload_path" | cut -d' ' -f1
printf 'Pinned figure commit: %s\n' "$asset_commit"

