#' Pull out the high ratings
#'
#' Keeps only the ratings at or above a cutoff and drops missing values.
#'
#' @param ratings Numeric vector of survey responses.
#' @param threshold Lowest rating that counts as high. Default is 4.
#' @return A numeric vector of the ratings at or above the threshold.
#' @examples
#' high_ratings(c(2, 4, 5, 3, NA, 5))
#' high_ratings(c(2, 4, 5, 3, NA, 5), threshold = 5)
#' @export
high_ratings <- function(ratings, threshold = 4) {
  if (!is.numeric(ratings)) stop("ratings must be numeric")
  ratings <- ratings[!is.na(ratings)]
  ratings[ratings >= threshold]
}
