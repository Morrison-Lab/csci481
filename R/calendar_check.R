# The page sources R/calendar_*.R without installing the package,
# so lintr cannot see the sibling functions.
# nolint start: object_usage_linter.
#' Stop if the calendar data would draw a wrong or incomplete calendar
#' @noRd
calendar_check <- function(calendar) {
  quarter <- calendar$quarter
  dates <- calendar_day_dates(calendar)
  first <- as.Date(quarter$start)
  before_finals <- as.Date(quarter$finals_start) - 1
  every_day <- seq(first, before_finals, by = "day")
  is_class_day <- weekdays(every_day) %in% calendar$class$days
  class_days <- every_day[is_class_day]
  if (!identical(format(dates), format(class_days))) {
    stop("`days` must list every class day of the quarter once, in order")
  }

  kinds <- vapply(calendar$days, `[[`, character(1), "kind")
  unknown <- setdiff(kinds, c("lecture", "lab", "review", "exam", "holiday"))
  if (length(unknown) > 0) {
    stop("unknown `kind`: ", toString(unknown))
  }

  days_due <- lapply(calendar$days, calendar_day_due)
  due <- unlist(c(days_due, list(calendar$finals$due)), recursive = FALSE)
  due_dates <- vapply(due, `[[`, character(1), "date") |> as.Date()
  items <- vapply(due, `[[`, character(1), "item")
  if (!all(items %in% c("homework", "self-grade"))) {
    stop("every `due` item must be `homework` or `self-grade`")
  }
  homework_dates <- due_dates[items == "homework"]
  if (!all(weekdays(homework_dates) == "Friday")) {
    stop("every homework must be due on a Friday")
  }

  topics <- lapply(calendar$days, `[[`, "topics") |> unlist()
  keys <- regmatches(topics, gregexpr("\\]\\[[^]]+\\]", topics)) |> unlist()
  keys <- gsub("^\\]\\[|\\]$", "", keys)
  undefined <- setdiff(c(keys, "finals"), names(calendar$links))
  if (length(undefined) > 0) {
    stop("undefined link keys: ", toString(undefined))
  }
  invisible(calendar)
}
# nolint end
