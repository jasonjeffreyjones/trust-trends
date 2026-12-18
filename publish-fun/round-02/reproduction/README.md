# Frozen round-two reproduction bundle

Status: **complete and locally verified on December 18, 2026**

Run from the repository root:

```bash
publish-fun/round-02/reproduction/reproduce.sh
```

The command requires R 4.3.x, Quarto, `sha256sum`, and the R packages recorded in `renv.lock`. It performs no download and makes no network request. It:

1. verifies the SHA-256 hashes of the frozen AI Daily input, ACS targets, and external benchmark table;
2. runs `R/revision-analysis.R` to regenerate every machine-readable result;
3. runs `R/results-presentation.R` to regenerate five publication figures in PNG and PDF;
4. renders the Quarto manuscript;
5. runs `R/verify-revision-results.R`, which checks headline estimates, grid completeness, calibration convergence, equivalence results, bootstrap completion, figures, and the rendered article;
6. derives the direct and cleaned Publish.fun Markdown manuscripts;
7. runs the local submission-format and citation audit; and
8. writes `ARTIFACT-SHA256SUMS`.

The latest verified run is recorded in `verification-report.txt`. `renv.lock` records R 4.3.3 and the package versions used. `results/round-02/session-info.txt` records the actual session. `INPUT-MANIFEST.md` documents the source snapshot and its strict extension of the December 15 round-one file.

## Fixed inputs

| Input | SHA-256 |
|---|---|
| `data/jjjp-ai-support-daily-2026-12-17.csv` | `ff0f1c0eec8eb5c15df856809e2daa4b2d6592097d7608cc846bed0bffb40a06` |
| `data/acs-2025-national-adult-targets.csv` | `7521c30be621e5ecb51501d91ca167006428084a4fcf1bc45634051a90dbd91b` |
| `data/external-trust-benchmarks.csv` | `88e483ebc48d6e376abb36518f0e7afc68070813cc7e43a32db8bf16d633b703` |

## Outputs

- Specification-level CSVs: `results/round-02/`
- Production figures: `publish-fun/round-02/figures/`
- Rendered article: `_manuscript/index.html`
- Verification report: `publish-fun/round-02/reproduction/verification-report.txt`
- Artifact checksums: `publish-fun/round-02/reproduction/ARTIFACT-SHA256SUMS`

The authoritative source commit is `ab786d6e4788b5507db548cd733efe5445f01179`. It is recorded in `../SOURCE_COMMIT` and was verified on `origin/main` before this provenance-only follow-up was prepared.
