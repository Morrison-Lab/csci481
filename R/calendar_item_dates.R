#' The dates on which one kind of item is released or due, in number order
#'
#' `field` is `released` or `due`, and `item` is an entry's `item`.
#' Stops unless the items are numbered 1, 2, and so on, each listed once.
#' @noRd
calendar_item_dates <- function(calendar, field, item) {
  numbers <- numeric(0)
  dates <- character(0)
  for (day in calendar$days) {
    entries <- Filter(function(entry) entry$item == item, day[[field]])
    numbers <- c(numbers, vapply(entries, `[[`, numeric(1), "number"))
    dates <- c(dates, rep(day$date, length(entries)))
  }
  expected <- seq_along(numbers) |> as.numeric()
  if (!identical(sort(numbers), expected)) {
    stop("each ", item, " must be ", field, " exactly once")
  }
  as.Date(dates)[order(numbers)]
}
