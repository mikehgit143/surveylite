# surveylite

Lightweight tools for summarizing and comparing survey rating scales.

## Installation

```r
# install.packages("remotes")
remotes::install_github("mikehgit143/surveylite")
```

## Functions

- `survey_ratings()` creates a `survey_ratings` object, with `print()` and `summary()` methods.
- `summarize_ratings()` gives the count, mean, median, and spread of a set of ratings.
- `high_ratings()` keeps only the ratings at or above a cutoff.
- `percent_high()` gives the percent of ratings at or above a cutoff.
- `compare_ratings()` puts two sets of ratings side by side.

## Example

```r
library(surveylite)

q1 <- c(2, 2, 4, 5, 3, 3, 5, 4, 5, 5)
q2 <- c(1, 3, 3, 4, 2, 3, 4, 2, 3, 5)

summarize_ratings(q1)
high_ratings(q1)
percent_high(q1)
compare_ratings(q1, q2, "Q1", "Q2")
```

## Blog post

[Link to my blog post] https://www.blogger.com/blog/posts/7435067651479395707?hl=en&tab=jj

## AI use statement

I used AI tools for the example data, help troubleshooting a long error (NAMESPACE and missing functions), and reviewing GitHub Copilot suggestions after commits.
