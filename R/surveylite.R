#' Create a survey ratings object
#'
#' @param ratings Numeric vector of ratings.
#' @param label Character label for the set of ratings.
#' @param scale_min Minimum value on the rating scale. Default is 1.
#' @param scale_max Maximum value on the rating scale. Default is 5.
#' @return An object of class `survey_ratings`.
#' @examples
#' survey_ratings(c(5, 4, 5, 3, 4), label = "Midterm")
#' @export
survey_ratings <- function(ratings, label = "Survey", scale_min = 1, scale_max = 5) {
  if (!is.numeric(ratings)) stop("ratings must be numeric")
  structure(
    list(
      ratings = ratings,
      label = label,
      scale_min = scale_min,
      scale_max = scale_max
    ),
    class = "survey_ratings"
  )
}

#' Print method for survey_ratings
#' @param x A survey_ratings object.
#' @param ... Unused.
#' @export
print.survey_ratings <- function(x, ...) {
  cat("Survey ratings:", x$label, "\n")
  cat("Scale:", x$scale_min, "to", x$scale_max, "\n")
  cat("Ratings:", paste(x$ratings, collapse = ", "), "\n")
  invisible(x)
}

#' Summary method for survey_ratings
#' @param object A survey_ratings object.
#' @param ... Unused.
#' @export
summary.survey_ratings <- function(object, ...) {
  used <- object$ratings[!is.na(object$ratings)]
  list(
    label = object$label,
    n = length(used),
    mean = mean(used),
    median = median(used),
    min = min(used),
    max = max(used)
  )
}
