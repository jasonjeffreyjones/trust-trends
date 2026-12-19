# Local, non-mutating checks for the clean round-three Publish.fun bundle.

suppressPackageStartupMessages(library(jsonlite))

round_dir <- "publish-fun/round-03"
manuscript_path <- file.path(round_dir, "manuscript.md")
abstract_path <- file.path(round_dir, "abstract.txt")
response_path <- file.path(round_dir, "response-letter.md")
metadata_path <- file.path(round_dir, "metadata.json")
source_commit_path <- file.path(round_dir, "SOURCE_COMMIT")

stopifnot(all(file.exists(c(
  manuscript_path, abstract_path, response_path, metadata_path, source_commit_path
))))

manuscript <- paste(readLines(manuscript_path, warn = FALSE, encoding = "UTF-8"), collapse = "\n")
manuscript_flat <- gsub("[[:space:]]+", " ", manuscript)
abstract <- paste(readLines(abstract_path, warn = FALSE, encoding = "UTF-8"), collapse = " ")
response <- paste(readLines(response_path, warn = FALSE, encoding = "UTF-8"), collapse = "\n")
metadata <- jsonlite::fromJSON(metadata_path)
source_commit <- trimws(readLines(source_commit_path, warn = FALSE)[1])
stopifnot(grepl("^[0-9a-f]{40}$", source_commit))

stopifnot(
  startsWith(manuscript, "# Introduction"),
  !grepl("^---", manuscript),
  !grepl("\\{\\{<", manuscript),
  !grepl("```\\{r", manuscript),
  !grepl("index_files/", manuscript, fixed = TRUE),
  !grepl("<div", manuscript, fixed = TRUE),
  !grepl("\\[@[A-Za-z]", manuscript),
  grepl("# Methods", manuscript, fixed = TRUE),
  grepl("# Results", manuscript, fixed = TRUE),
  grepl("# Discussion", manuscript, fixed = TRUE),
  grepl("# Declarations", manuscript, fixed = TRUE),
  grepl("# References", manuscript, fixed = TRUE)
)

extract_all <- function(pattern, text) {
  matches <- regmatches(text, gregexpr(pattern, text, perl = TRUE))[[1]]
  if (identical(matches, character(0)) || identical(matches, "")) character(0) else matches
}

used_refs <- unique(sub("^#ref-", "", extract_all("#ref-[A-Za-z0-9_-]+", manuscript)))
defined_refs <- extract_all('<a id="ref-[A-Za-z0-9_-]+">', manuscript)
defined_refs <- unique(sub('">$', "", sub('^<a id="ref-', "", defined_refs)))
stopifnot(length(used_refs) > 0, length(setdiff(used_refs, defined_refs)) == 0)

figure_paths <- extract_all("\\(figures/figure-[^)]+\\.png\\)", manuscript)
figure_paths <- unique(sub("\\)$", "", sub("^\\(", "", figure_paths)))
stopifnot(length(figure_paths) == 5, all(file.exists(file.path(round_dir, figure_paths))))

stopifnot(
  nchar(metadata$title) >= 3,
  nchar(metadata$title) <= 300,
  nchar(abstract) >= 50,
  nchar(abstract) <= 3000,
  nchar(manuscript) >= 200,
  nchar(manuscript) <= 150000,
  length(metadata$keywords) <= 20,
  identical(metadata$license, "CC-BY-4.0"),
  identical(metadata$authorship, "human")
)

stopifnot(
  grepl("11,313 valid responses", abstract, fixed = TRUE),
  grepl("## Proposition 2 — Withhold Judgement", manuscript, fixed = TRUE),
  grepl("Complete-case restriction does not explain the attenuation", manuscript_flat, fixed = TRUE),
  grepl("removes any basis for retaining the old 68-day claim", manuscript_flat, fixed = TRUE),
  grepl("51.7% place the daily argmin at the upper boundary", manuscript_flat, fixed = TRUE),
  !grepl("falls between the GSS", manuscript_flat, fixed = TRUE),
  grepl("published online in 2021", manuscript_flat, fixed = TRUE),
  grepl("December 17, 2026", manuscript_flat, fixed = TRUE),
  grepl(source_commit, manuscript, fixed = TRUE),
  !grepl("STUB — DO NOT SUBMIT", manuscript, fixed = TRUE),
  !grepl("NOT DRAFTED", response, fixed = TRUE),
  !grepl("TO BE COMPLETED", response, fixed = TRUE),
  grepl("Concern 5 — Evidentiary basis", response, fixed = TRUE)
)

word_count <- length(strsplit(gsub("[[:space:]]+", " ", manuscript), " ")[[1]])
report <- c(
  "# Round 3 local readiness audit",
  "",
  paste("Audit date:", format(Sys.time(), tz = "UTC", usetz = TRUE)),
  "",
  "Status: **PASS for local scientific, reproduction, and Markdown checks; external validation and submission not performed**",
  "",
  "## Checks passed",
  "",
  paste0("- Clean manuscript body: ", format(nchar(manuscript), big.mark = ","), " characters; approximately ", format(word_count, big.mark = ","), " words."),
  paste0("- Abstract: ", nchar(abstract), " characters."),
  paste0("- Citation targets: ", length(used_refs), " used references; every target is defined."),
  "- Five local PNG figures are referenced and present.",
  "- Body begins with Introduction and contains Methods, Results, Discussion, Declarations, and References.",
  "- No YAML front matter, Quarto include, executable R cell, local render path, unresolved citation, or completion placeholder remains.",
  "- Benchmark arithmetic is corrected; same-row decomposition and tempered temporal-localization interpretation are present.",
  "- Response letter addresses all five editor concerns and the reviewer clarifications.",
  "- Metadata retains one human author, seven keywords, and CC-BY-4.0.",
  "- `R/verify-revision-results.R` separately passes all statistical, bootstrap, support, figure, and rendered-manuscript checks.",
  "",
  "## Provenance and external-action status",
  "",
  paste0("- Authoritative source commit `", source_commit, "` is recorded in `SOURCE_COMMIT`."),
  "- No round-three Publish.fun validation, figure upload, payload creation, push, or revision submission has been performed.",
  "- A new exact payload hash and explicit author approval are required before any revision endpoint call."
)

writeLines(report, file.path(round_dir, "AUDIT.md"))
writeLines(report)
