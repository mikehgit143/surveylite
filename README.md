# surveylite

A small R package for summarizing survey ratings on a 1 to 5 scale. It is meant for class evaluations or short feedback forms when you just want the average, how many people answered, what share of the ratings were high, and a simple side-by-side comparison of two groups. It drops missing values and keeps the functions short so they are easy to read.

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

[Link to my blog post] [https://www.blogger.com/blog/posts/7435067651479395707?hl=en&tab=jj](https://rprogrammingjournalmichaelholstein.blogspot.com/2026/12/surveylite-small-r-package-for.html)

## AI use statement

I used AI tools for the example data, help troubleshooting a long error (NAMESPACE and missing functions), and reviewing GitHub Copilot suggestions after commits.
