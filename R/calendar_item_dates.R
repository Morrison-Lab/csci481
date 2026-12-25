# The page sources R/calendar_*.R without installing the package,
# so lintr cannot see the sibling functions.
# nolint start: object_usage_linter.
#' The dates on which one kind of item is released or due, in number order
#'
#' Stops unless the items are numbered 1, 2, and so on, each listed once.
#' @noRd
calendar_item_dates <- function(calendar, field, item) {
  entries <- calendar_entries(calendar, field)
  entries <- Filter(function(entry) entry$item == item, entries)
  numbers <- vapply(entries, `[[`, numeric(1), "number")
  dates <- vapply(entries, `[[`, character(1), "date") |> as.Date()
  expected <- seq_along(numbers) |> as.numeric()
  if (!identical(sort(numbers), expected)) {
    stop("each ", item, " must be ", field, " exactly once")
  }
  dates[order(numbers)]
}
# nolint end
