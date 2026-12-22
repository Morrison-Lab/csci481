# The page sources R/calendar_*.R without installing the package,
# so lintr cannot see the sibling functions.
# nolint start: object_usage_linter.
#' Stop unless every class day is listed once and the quarter's dates agree
#' @noRd
calendar_check_dates <- function(calendar) {
  quarter <- calendar$quarter
  dates <- calendar_day_dates(calendar)
  first <- as.Date(quarter$start)
  finals_start <- as.Date(quarter$finals_start)
  finals_end <- as.Date(quarter$finals_end)
  last <- as.Date(quarter$end)
  if (finals_start <= first || finals_end < finals_start || last < finals_end) {
    stop("`quarter` needs start < finals_start <= finals_end <= end")
  }
  every_day <- seq(first, finals_start - 1, by = "day")
  is_class_day <- weekdays(every_day) %in% calendar$class$days
  class_days <- every_day[is_class_day]
  if (!identical(format(dates), format(class_days))) {
    stop("`days` must list every class day of the quarter once, in order")
  }
}
# nolint end
