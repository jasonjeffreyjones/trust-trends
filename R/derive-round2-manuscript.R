# Convert Quarto's direct GFM output into the Publish.fun article body.

args <- commandArgs(trailingOnly = TRUE)
if (length(args) != 3) {
  stop("Usage: Rscript R/derive-round2-manuscript.R INPUT DIRECT_OUTPUT CLEAN_OUTPUT")
}

input_path <- args[[1]]
direct_path <- args[[2]]
clean_path <- args[[3]]

lines <- readLines(input_path, warn = FALSE, encoding = "UTF-8")
writeLines(lines, direct_path, useBytes = TRUE)

first_section <- match("## Introduction", lines)
if (is.na(first_section)) stop("Could not find the Introduction heading")
lines <- lines[first_section:length(lines)]

# The direct Quarto output nests article sections below its title. Publish.fun
# receives title and author as separate metadata fields, so promote body
# headings by one level after removing the redundant title block.
lines <- sub("^##", "#", lines)
text <- paste(lines, collapse = "\n")

figures <- list(
  list(
    id = "fig-overall-trust",
    path = "figures/figure-1-proposition-1.png",
    alt = "A three-panel figure shows a decline in generalized trust, negative endpoint contrasts for all combinations of four window widths, two recruitment phases, and two weighting choices, and negative composition-adjusted estimates with wider Census-calibrated intervals.",
    caption = "Figure 1. Overall generalized-trust trajectory, endpoint-specification sensitivity, and composition-adjusted endpoint contrasts."
  ),
  list(
    id = "fig-trust-age",
    path = "figures/figure-2-proposition-2.png",
    alt = "Six trajectories show higher trust among older age groups. Pooled estimates rise from about 29 percent at ages 18 to 24 to 56 percent at ages 65 and older. Wide intervals around change in the oldest-minus-youngest gap do not fit within the equivalence region.",
    caption = "Figure 2. Age-specific generalized trust, pooled age levels, and probability-scale bounds on change in the oldest-minus-youngest gap."
  ),
  list(
    id = "fig-trust-sex",
    path = "figures/figure-3-proposition-3.png",
    alt = "Male respondents have higher fitted and pooled trust than female respondents. The pooled female-minus-male difference is negative 5.4 percentage points. Intervals around changes in that gap are consistent with modest movement over time.",
    caption = "Figure 3. Sex-specific generalized-trust trajectories, pooled levels, and probability-scale bounds on change in the female-minus-male gap."
  ),
  list(
    id = "fig-trust-election",
    path = "figures/figure-4-proposition-4.png",
    alt = "Daily proportions and segmented fits show no obvious post-election increase. Forest plots for 28-, 35-, 42-, and 44-day windows show negative estimates for combined Democrats and identifiers, positive but highly uncertain estimates for leaners, and confidence intervals crossing zero.",
    caption = "Figure 4. Democrats' generalized trust around the November 3, 2026 election and sensitivity to window length and partisan definition."
  ),
  list(
    id = "fig-temporal-resolution",
    path = "figures/figure-5-temporal-resolution.png",
    alt = "A dot plot shows that daily and weekly models place the steepest decline in early November 2026, while monthly and quarterly models shift it backward to October and September. The number of time points falls from 968 daily to 12 quarterly.",
    caption = "Figure 5. Localization of the steepest fitted decline at daily, weekly, monthly, and quarterly temporal resolutions."
  )
)

for (figure in figures) {
  pattern <- paste0("(?s)<div id=\"", figure$id, "\">.*?</div>")
  replacement <- paste0(
    "<a id=\"", figure$id, "\"></a>\n\n",
    "![", figure$alt, "](", figure$path, ")\n\n",
    "*", figure$caption, "*"
  )
  text <- gsub(pattern, replacement, text, perl = TRUE)
}

# Preserve citation targets with simple anchors while removing Pandoc's
# presentational bibliography containers.
text <- gsub("(?s)<div id=\"refs\"[^>]*>[[:space:]]*", "", text, perl = TRUE)
text <- gsub(
  "<div id=\"ref-([^\"]+)\" class=\"csl-entry\">",
  "<a id=\"ref-\\1\"></a>",
  text,
  perl = TRUE
)
text <- gsub("</div>", "", text, fixed = TRUE)
text <- gsub("<span class=\"nocase\">", "", text, fixed = TRUE)
text <- gsub("</span>", "", text, fixed = TRUE)

source_commit_path <- "publish-fun/round-02/SOURCE_COMMIT"
if (file.exists(source_commit_path)) {
  source_commit <- trimws(readLines(source_commit_path, warn = FALSE)[1])
  availability_marker <- paste0(
    "The command[[:space:]]+",
    "`publish-fun/round-02/reproduction/reproduce\\.sh` verifies"
  )
  availability_replacement <- paste0(
    "The source version used to derive this revision is Git commit `",
    source_commit, "`.\n",
    "The command\n",
    "`publish-fun/round-02/reproduction/reproduce.sh` verifies"
  )
  text <- sub(availability_marker, availability_replacement, text, perl = TRUE)
}

text <- gsub("\n{3,}", "\n\n", text, perl = TRUE)
text <- sub("\n*$", "\n", text)

writeLines(text, clean_path, useBytes = TRUE)
