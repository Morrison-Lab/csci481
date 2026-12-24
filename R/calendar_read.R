# The page sources R/calendar_*.R without installing the package,
# so lintr cannot see the sibling functions.
# nolint start: object_usage_linter.
#' Read the calendar data file, stopping on data that would draw a wrong table
#' @noRd
calendar_read <- function(path) {
  calendar <- yaml::read_yaml(path)
  calendar_check(calendar)
  calendar
}
# nolint end
