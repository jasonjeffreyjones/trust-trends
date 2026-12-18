#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
repo_root="$(cd "$script_dir/../../.." && pwd -P)"
build_dir=/tmp/trust-trends-round2-gfm

cd "$repo_root"
export TZ=Etc/UTC
export XDG_CACHE_HOME=/tmp/trust-trends-quarto-cache
mkdir -p "$XDG_CACHE_HOME" "$build_dir"

quarto render index.qmd --to gfm --output-dir "$build_dir"
Rscript R/derive-round2-manuscript.R \
  "$build_dir/index.md" \
  publish-fun/round-02/manuscript-quarto.md \
  publish-fun/round-02/manuscript.md

printf '%s\n' 'Round 2 Markdown derivatives regenerated successfully.'
