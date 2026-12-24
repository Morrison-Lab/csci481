# The page sources R/calendar_*.R without installing the package,
# so lintr cannot see the sibling functions.
# nolint start: object_usage_linter.
#' Stop unless every homework and self-grade is due once, on the right day
#' @noRd
calendar_check_due <- function(calendar) {
  days_due <- lapply(calendar$days, calendar_day_due)
  due <- unlist(c(days_due, list(calendar$finals$due)), recursive = FALSE)
  complete <- vapply(
    due,
    function(entry) all(c("item", "number", "date") %in% names(entry)),
    logical(1)
  )
  if (!all(complete)) {
    stop("every `due` entry needs `item` and `number` (in finals, `date` too)")
  }
  items <- vapply(due, `[[`, character(1), "item")
  numbers <- vapply(due, `[[`, numeric(1), "number")
  dates <- vapply(due, `[[`, character(1), "date") |> as.Date()
  if (!all(items %in% c("homework", "self-grade"))) {
    stop("every `due` item must be `homework` or `self-grade`")
  }

  is_homework <- items == "homework"
  homework <- numbers[is_homework]
  self_grade <- numbers[!is_homework]
  expected <- seq_along(homework) |> as.numeric()
  once_each <- identical(sort(homework), expected) &&
    identical(sort(self_grade), expected)
  if (!once_each) {
    stop("each homework and each self-grade must be due exactly once")
  }
  worked_on <- lapply(calendar$days, `[[`, "homework") |> unlist()
  if (!all(worked_on %in% homework)) {
    stop("a lab session names a homework that has no due date")
  }

  homework_dates <- dates[is_homework][order(homework)]
  self_grade_dates <- dates[!is_homework][order(self_grade)]
  if (!all(weekdays(homework_dates) == "Friday")) {
    stop("every homework must be due on a Friday")
  }
  if (!all(self_grade_dates - homework_dates == 7)) {
    stop("each self-grade must be due one week after its homework")
  }
}
# nolint end
