#' Summarize every column of a data frame

#' Returns column types, missing counts, and basic stats

#' @param df A data frame.
#' @return A data frame with one row per column of 'df' and the columns
#' 'column', 'type', 'n_missing', 'pct_missing', 'n_unique', 'mean',
#'  'median', 'sd', 'min', and 'max'. Statistics are 'NA' for non-numerics
#' @examples
#' eda_summary(mtcars)
#' eda_summary(iris)
#' @export
eda_summary <- function(df) {
  if (!is.data.frame(df)) stop("df must be a data frame")
  if (ncol(df) == 0) stop("df must have at least one column")
  
  #Compute a statistic only for numeric columns that have some data
  num_stat <- function(x, f){
  if(is.numeric(x) && any(!is.na(x))) f(x, na.rm = TRUE) else NA_real_
  }
  
  summarize_col <- function(x) {
    data.frame(
      type = class(x)[1],
      n_missing = sum(is.na(x)),
      pct_missing = round(100 * mean(is.na(x)), 1),
      n_unique = length(unique(x)),
      mean = num_stat(x, mean),
      median = num_stat(x, stats::median),
      sd = num_stat(x, stats::sd),
      min = num_stat(x, min),
      max = num_stat(x, max)
    )
  }
  
  out <- do.call(rbind, lapply(df, summarize_col))
  out <- cbind(column = names(df), out)
  rownames(out) <- NULL
  out
}