#' Round to the nearest integer
#'
#' At a tie, choose the larger integer. For example, 2.5 becomes 3 and
#' -2.5 becomes -2. By comparison, [base::round()] chooses the even
#' integer at a tie.
#'
#' @param x A numeric vector of finite values, possibly containing missing values.
#' @returns A vector of rounded values with missing entries preserved.
#' @examples
#' x <- c(0.5, 1.5, 2.5, 3.5)
#' round(x)
#' round_to_integer(x)
#' round_to_integer(c(-2.5, 0.49, 1.51, NA))
#' @export
round_to_integer <- function(x) {
  lower <- floor(x)
  fraction <- x - lower
  ifelse(dplyr::between(fraction, 0.5, 1), ceiling(x), lower)
}
