#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
repo_root="$(cd "$script_dir/../../.." && pwd -P)"
cd "$repo_root"

export TZ=Etc/UTC
export XDG_CACHE_HOME=/tmp/trust-trends-quarto-cache
mkdir -p "$XDG_CACHE_HOME"

printf '%s  %s\n' \
  'ff0f1c0eec8eb5c15df856809e2daa4b2d6592097d7608cc846bed0bffb40a06' \
  'data/jjjp-ai-support-daily-2026-12-17.csv' | sha256sum -c -
printf '%s  %s\n' \
  '7521c30be621e5ecb51501d91ca167006428084a4fcf1bc45634051a90dbd91b' \
  'data/acs-2025-national-adult-targets.csv' | sha256sum -c -
printf '%s  %s\n' \
  '88e483ebc48d6e376abb36518f0e7afc68070813cc7e43a32db8bf16d633b703' \
  'data/external-trust-benchmarks.csv' | sha256sum -c -

Rscript R/revision-analysis.R
Rscript R/results-presentation.R
quarto render
Rscript R/verify-revision-results.R
publish-fun/round-02/reproduction/derive-submission.sh
Rscript R/audit-round2-submission.R

find \
  _quarto.yml \
  index.qmd \
  references.bib \
  apa.csl \
  R \
  data \
  sections \
  results/round-02 \
  publish-fun/round-02 \
  -type f \
  ! -name 'ARTIFACT-SHA256SUMS' \
  ! -path 'publish-fun/round-02/api/*' \
  -print0 | sort -z | xargs -0 sha256sum \
  > publish-fun/round-02/reproduction/ARTIFACT-SHA256SUMS

printf '%s\n' 'Round 2 reproduction, submission derivation, and audit completed successfully.'
