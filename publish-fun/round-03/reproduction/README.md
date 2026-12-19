# Frozen round-three reproduction bundle

Status: **locally verified; no external validation, upload, push, or submission performed**

Run from the repository root:

```bash
publish-fun/round-03/reproduction/reproduce.sh
```

The command requires R 4.3.x, Quarto, `sha256sum`, and the packages recorded in `renv.lock`. It makes no network request. It:

1. verifies the fixed AI Daily, ACS-target, and benchmark checksums;
2. regenerates every round-three machine-readable result;
3. rebuilds five production figures in PNG and PDF;
4. renders the Quarto manuscript;
5. verifies primary estimates, same-row mappings, decompositions, temporal support, all 6,000 temporal bootstrap replicates, figures, and revised prose;
6. derives the Publish.fun Markdown manuscripts;
7. runs the local submission-format and citation audit; and
8. writes `ARTIFACT-SHA256SUMS`.

`verification-report.txt` provides a short human-readable record of expected results. `INPUT-MANIFEST.md` documents the unchanged inputs. `results/round-03/session-info.txt` records the actual R session.

The temporal bootstrap is intentionally compute-intensive: the analysis and each manuscript render refit four resolutions for 2,000 replicates at each of three block lengths.
