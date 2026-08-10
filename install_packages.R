packages <- c(
  "tidyverse",
  "janitor",
  "skimr",
  "caret",
  "rsample",
  "rpart",
  "rpart.plot",
  "yardstick",
  "pROC"
)

missing <- packages[!vapply(packages, requireNamespace, logical(1), quietly = TRUE)]

if (length(missing) > 0) {
  install.packages(missing, repos = "https://cloud.r-project.org")
}

message("All required packages are available.")
