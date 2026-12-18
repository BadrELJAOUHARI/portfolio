test_that("the rounding threshold is one half", {
  expect_equal(round_to_integer(c(0.5, 1.5, 2.5, 3.5)), 1:4)
  expect_equal(round_to_integer(c(0.49, 1.49, 2.49, 3.49)), 0:3)
  expect_equal(round_to_integer(c(2, 2.51, 2.99)), c(2, 3, 3))
})

test_that("ties can give a different answer from base R", {
  x <- c(0.5, 1.5, 2.5, 3.5)
  expect_false(identical(round_to_integer(x), round(x)))
  # This decimal is so close to 2.5 that R stores it as 2.5.
  y <- 2.499999999999999999995
  expect_equal(round_to_integer(y), 3)
  expect_equal(round(y), 2)
})

test_that("negative ties go toward positive infinity and NA stays missing", {
  expect_equal(round_to_integer(c(-2.51, -2.5, -0.5, NA)), c(-3, -2, 0, NA))
})
