test_that("high_ratings keeps only ratings at or above the threshold", {
  expect_equal(high_ratings(c(2, 4, 5, 3, NA, 5)), c(4, 5, 5))
  expect_equal(high_ratings(c(2, 4, 5), threshold = 5), 5)
})

test_that("percent_high gives the share of high ratings", {
  expect_equal(percent_high(c(2, 4, 5, 3, NA, 5)), 60)
  expect_true(is.na(percent_high(c(NA_real_, NA_real_))))
})

test_that("compare_ratings returns one row per group", {
  out <- compare_ratings(c(4, 5, 3), c(2, 3, 3), "Fall", "Spring")
  expect_equal(nrow(out), 2)
  expect_equal(out$group, c("Fall", "Spring"))
  expect_equal(out$mean[1], 4)
})

test_that("new functions reject non-numeric input", {
  expect_error(high_ratings("a"))
  expect_error(percent_high("a"))
  expect_error(compare_ratings("a", 1))
})
