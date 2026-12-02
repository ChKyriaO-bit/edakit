#' Find missing values in the data frame
#'
#' Reports how many values are missing in each column, and what percent of
#' the column that represents. Results are sorted from the most to the least missing.
#'
#' @param df A data frame
#' @param only_missing If 'TRUE'(the default), only columns with as least one
#' missing value are returned. If 'FALSE', every column is returned.
#' @return A data frame with one row per column and the columns 'column',
#'   'n_missing', and 'pct_missing'. If no columns have missing values and
#'   'only_missing = TRUE', a data frame with zero rows is returned.
#' @examples
#' eda_missing(airquality)
#' eda_missing(airquality, only_missing = FALSE)
#' eda_missing(mtcars)
#' @export
eda_missing <- function(df, only_missing = TRUE){
  if (!is.data.frame(df)) stop("df must be a data frame")
  if (ncol(df) == 0) stop("df must have at least one column")
  if (nrow(df) == 0) stop("df must have at least one row")
  if (!is.logical(only_missing) || length(only_missing) != 1 || is.na(only_missing)) {
    stop("only_missing must be TRUE or FALSE")
  }
  n_missing <- vapply(df, function(x) sum(is.na(x)), integer(1))

  out <- data.frame(
    column      = names(df),
    n_missing   = unname(n_missing),
    pct_missing = round(100 * unname(n_missing) / nrow(df), 1),
    stringsAsFactors = FALSE
  )

  out <- out[order(-out$n_missing, out$column), ]
  if (only_missing) out <- out[out$n_missing > 0, ]

  rownames(out) <- NULL
  out
}
