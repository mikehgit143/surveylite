# surveylite

Lightweight tools for summarizing and comparing survey rating scales.

## Installation

```r
# Install from GitHub
devtools::install_github("mikehgit143/surveylite")
library(surveylite)

# Example ratings
q1 <- c(2, 2, 4, 5, 3, 3, 5, 4, 5, 5)
summarize_ratings(q1)
