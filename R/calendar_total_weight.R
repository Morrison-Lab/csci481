# The page sources R/calendar_*.R without installing the package,
# so lintr cannot see the sibling functions.
# nolint start: object_usage_linter.
#' The percent of the course grade from all homework, or from all self-grades
#' @noRd
calendar_total_weight <- function(calendar, item) {
  due <- calendar_item_dates(calendar, "due", item)
  length(due) * calendar$grading[[item]]
}
# nolint end
