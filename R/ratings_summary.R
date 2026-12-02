#' Summarize numeric survey ratings
#'
#' @param ratings Numeric vector of survey responses
#' @return A named list with mean, median, and count
#' @examples
#' summarize_ratings(c(2, 4, 5, 3, NA, 5))
#' @importFrom stats median
#' @export
summarize_ratings <- function(ratings) {
  ratings <- ratings[!is.na(ratings)]
  list(
    mean = mean(ratings),
    median = median(ratings),
    n = length(ratings)
  )
}
