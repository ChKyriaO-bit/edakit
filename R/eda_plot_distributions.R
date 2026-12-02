#' Plot the distribution of every column in a data frame
#'
#' Draws a histogram for each numeric or date column and a bar chart of counts
#' for every other column. Missing values are ignored, and columns that are
#' entirely missing are skipped.
#'
#' @param df A data frame
#' @param bins Number of bins for the histograms. Defaults to 30.
#' @return A named list of ggplot objects, one per plotted column. Print one
#' with, for example, 'plots$mpg' or pick one by name with 'plots$Species.
#' @examples
#' plots <- eda_plot_distributions(iris)
#' plots$Sepal.Length
#' plots$Species
#' @importFrom rlang .data
#' @export
eda_plot_distributions <- function(df, bins = 30) {
  if (!is.data.frame(df)) stop("df must be a data frame")
  if (ncol(df) == 0) stop("df must have at least one column")
  if (nrow(df) == 0) stop("df must have at least one row")
  if (!is.numeric(bins) || length(bins) != 1 || is.na(bins) || bins < 1) {
    stop("bins must be a single positive number")
  }
  plots <- list()

  for (col in names(df)) {
    x <- df[[col]]
    x <- x[!is.na(x)]
    if (length(x) == 0) next

    plot_df <- data.frame(value = x)

    if (is.numeric(x) || inherits(x, "Date")) {
      p <- ggplot2::ggplot(plot_df, ggplot2::aes(x = .data$value)) +
        ggplot2::geom_histogram(bins = bins, fill = "lightgreen", color = "white")
    } else {
      plot_df$value <- as.factor(plot_df$value)
      p <- ggplot2::ggplot(plot_df, ggplot2::aes(x = .data$value)) +
        ggplot2::geom_bar(fill = "lightgreen")
    }

    p <- p +
      ggplot2::labs(title = col, x = col, y = "Count") +
      ggplot2::theme_minimal()

    plots[[col]] <- p
  }

  if (length(plots) == 0) warning("No columns had any non-missing values to plot")
  plots
}
