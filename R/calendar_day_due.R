#' One class day's `due` entries, each stamped with that day's date
#' @noRd
calendar_day_due <- function(day) {
  lapply(day$due, function(entry) c(entry, date = day$date))
}
