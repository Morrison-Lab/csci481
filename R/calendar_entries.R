#' All `released` or `due` entries, each with its date
#'
#' `field` is `released` or `due`.
#' An entry of a class day gets that day's date; one in `finals` has its own.
#' @noRd
calendar_entries <- function(calendar, field) {
  by_day <- lapply(calendar$days, function(day) {
    lapply(day[[field]], function(entry) c(entry, date = day$date))
  })
  unlist(c(by_day, list(calendar$finals[[field]])), recursive = FALSE)
}
