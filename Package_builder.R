install.packages(c("devtools", "usethis", "roxygen2", "testthat"))

library(usethis)
library(devtools)
library(roxygen2)
library(testthat)

usethis::create_package("~/edakit")
usethis::use_mit_license("Kyria Owens")
usethis::use_readme_md()

list.files(all.files = TRUE)
usethis::create_package(".", check_name = FALSE, open = FALSE)

usethis::use_r("eda_summary")

devtools::load_all()
devtools::document()
devtools::check()
pkgbuild::check_build_tools(debug = TRUE)
pkgbuild::has_build_tools(debug = TRUE)
R.version.string

usethis::use_build_ignore("Package_builder.R")

?eda_summary
