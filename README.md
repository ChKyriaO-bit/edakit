
# edakit

<!-- badges: start -->
<!-- badges: end -->

`edakit` makes exploratory data analysis (EDA) repeatable. With a single call, it
summarizes every column of a data frame, flags missing values, and draws
distribution plots. The same input always produces the same output, and the
plots are ggplot objects you can edit.

## Installation

Install the development version from GitHub:

```r
# install.packages("devtools")
devtools::install_github("ChKyriaO-bit/edakit")
```

## Functions

| Function | What it does |
|---|---|
| `eda_summary()` | Column types, missing counts, unique values, and basic stats |
| `eda_missing()` | Which columns have missing data, and how much |
| `eda_plot_distributions()` | A histogram or bar chart for every column |
| `eda_report()` | Runs all of the above in one call |


## Example
```r
library(edakit)

# Run the full report
report <- eda_report(airquality)
report

# View and customize one of the plots
library(ggplot2)
report$plots$Ozone + labs(title = "Ozone levels")

# Or use the functions individually
eda_missing(airquality)
```

