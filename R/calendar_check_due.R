# The page sources R/calendar_*.R without installing the package,
# so lintr cannot see the sibling functions.
# nolint start: object_usage_linter.
#' Stop unless every homework and self-grade is due once, on the right day
#' @noRd
calendar_check_due <- function(calendar) {
  calendar_check_entries(calendar, "due", c("homework", "self-grade"))
  homework <- calendar_item_dates(calendar, "due", "homework")
  self_grade <- calendar_item_dates(calendar, "due", "self-grade")
  if (length(homework) != length(self_grade)) {
    stop("each homework needs one self-grade")
  }
  worked_on <- lapply(calendar$days, `[[`, "homework") |> unlist()
  if (!all(worked_on %in% seq_along(homework))) {
    stop("a lab session names a homework that has no due date")
  }
  if (!all(weekdays(homework) == "Friday")) {
    stop("every homework must be due on a Friday")
  }
  if (!all(self_grade - homework == 7)) {
    stop("each self-grade must be due one week after its homework")
  }
}
# nolint end
