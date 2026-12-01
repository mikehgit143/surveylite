# surveylite

Small R package for summarizing survey ratings.

This is the LIS 6371 final project package.
## Example

```r
library(surveylite)

ratings <- c(4, 5, 3, 4, 5, NA, 2)
summarize_ratings(ratings)
