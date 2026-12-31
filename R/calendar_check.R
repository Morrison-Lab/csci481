# The page sources R/calendar_*.R without installing the package,
# so lintr cannot see the sibling functions.
# nolint start: object_usage_linter.
#' Stop if the calendar data would draw a wrong or incomplete calendar
#' @noRd
calendar_check <- function(calendar) {
  calendar_check_dates(calendar)
  lapply(calendar$days, calendar_check_day)
  calendar_check_due(calendar)
  calendar_check_released(calendar)
  calendar_check_labs(calendar)
  calendar_check_reviews(calendar)
  calendar_check_links(calendar)
  calendar_check_topics(calendar)
  calendar_check_grading(calendar)
  invisible(calendar)
}
# nolint end
