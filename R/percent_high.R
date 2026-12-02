#' Percent of ratings that are high
#'
#' Share of non-missing ratings at or above a cutoff, as a percent.
#'
#' @param ratings Numeric vector of survey responses.
#' @param threshold Lowest rating that counts as high. Default is 4.
#' @return A single number from 0 to 100, or NA if there are no ratings.
#' @examples
#' percent_high(c(2, 4, 5, 3, NA, 5))
#' @export
percent_high <- function(ratings, threshold = 4) {
  if (!is.numeric(ratings)) stop("ratings must be numeric")
  ratings <- ratings[!is.na(ratings)]
  if (length(ratings) == 0) return(NA_real_)
  100 * mean(ratings >= threshold)
}
