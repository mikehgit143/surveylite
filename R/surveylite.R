#' Summarize survey ratings
#'
#' @param ratings Numeric vector of survey ratings (for example 1 to 5).
#' @return A named list with the mean, median, and number of ratings.
#' @export
summarize_ratings <- function(ratings) {
  list(
    mean = mean(ratings, na.rm = TRUE),
    median = median(ratings, na.rm = TRUE),
    n = sum(!is.na(ratings))
  )
}
