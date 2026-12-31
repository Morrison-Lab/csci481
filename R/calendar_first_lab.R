# The page sources R/calendar_*.R without installing the package,
# so lintr cannot see the sibling functions.
# nolint start: object_usage_linter.
#' The date of the first lab session
#' @noRd
calendar_first_lab <- function(calendar) {
  is_lab <- vapply(calendar$days, function(day) day$kind == "lab", logical(1))
  calendar_day_dates(calendar)[is_lab] |> min()
}
# nolint end
