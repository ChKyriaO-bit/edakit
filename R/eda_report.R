#' Run a full exploratory data analysis report
#'
#' Combines [eda_summary()], [eda_missing()], and [eda_plot_distributions()]
#' into a single call and returns the results as one object.
#'
#' @param df A data frame.
#' @param bins Number of bins for the histograms. Defaults to 30.
#' @param only_missing If 'TRUE'(the default), the missing value table lists
#' only columns with at least one missing value.
#' @return An object of class 'eda_report', which is a list with the elements
#' 'dimensions', 'summary', 'missing', and 'plots'. Printing it shows the
#' dimensions, summary, and missing value tables. Individual plots can be viewed
#' with, for example, 'report$plots$mpg.
#' report <- eda_report(airquality)
#' report
#' report$plots$Ozone
#' @export
eda_report <- function(df, bins = 30, only_missing = TRUE){
  if (!is.data.frame(df)) stop("df must be a data frame")
  if (ncol(df) == 0) stop("df must have at least one column")
  if (nrow(df) == 0) stop("df must have at least one row")

  report <- list(
    dimensions = c(rows = nrow(df), columns = ncol(df)),
    summary = eda_summary(df),
    missing = eda_missing(df, only_missing = only_missing),
    plots = eda_plot_distributions(df, bins = bins)
  )

  class(report) <- "eda_report"
  report
}

#' Print an EDA report
#'
#' @param x An object of class 'eda_report', created by [eda_report()].
#' @param ... Not used
#' @return 'x', invisibly
#' @export
print.eda_report <- function(x, ...){
  cat("EDA report\n")
  cat("Rows:", x$dimensions[["rows"]],
      " Columns:", x$dimensions[["columns"]], "\n\n")

  cat("-- Column summary --\n")
  print(x$summary)

  cat("\n-- Missing values --\n")
  if (nrow(x$missing) == 0) {
    cat("No missing values found.\n")
  } else {
    print(x$missing)
  }

  cat("\n-- Plots --\n")
  cat(length(x$plots), "plots stored. View one with report$plots$<column name>\n")

  invisible(x)
}
