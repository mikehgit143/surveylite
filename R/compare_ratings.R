#' Compare two sets of ratings
#'
#' Puts the count, mean, and median of two sets of ratings side by side.
#'
#' @param a Numeric vector of ratings for the first group.
#' @param b Numeric vector of ratings for the second group.
#' @param label_a Name for the first group. Default is "A".
#' @param label_b Name for the second group. Default is "B".
#' @return A data frame with one row per group and columns group, n, mean, and median.
#' @examples
#' compare_ratings(c(4, 5, 3, 4), c(2, 3, 3, 4), "Fall", "Spring")
#' @export
compare_ratings <- function(a, b, label_a = "A", label_b = "B") {
  if (!is.numeric(a) || !is.numeric(b)) stop("a and b must be numeric")
  sa <- summarize_ratings(a)
  sb <- summarize_ratings(b)
  data.frame(
    group = c(label_a, label_b),
    n = c(sa$n, sb$n),
    mean = c(sa$mean, sb$mean),
    median = c(sa$median, sb$median)
  )
}
