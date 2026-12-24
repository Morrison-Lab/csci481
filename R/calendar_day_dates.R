#' The dates of the calendar's class days
#' @noRd
calendar_day_dates <- function(calendar) {
  dates <- vapply(calendar$days, `[[`, character(1), "date")
  as.Date(dates)
}
