test_that("summarize_ratings works on a small example", {
  ratings <- c(4, 5, 3, 4, 5, NA, 2)
  result <- summarize_ratings(ratings)

  expect_equal(result$n, 6)
  expect_equal(result$mean, mean(c(4, 5, 3, 4, 5, 2)))
})
