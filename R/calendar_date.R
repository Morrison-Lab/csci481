#' Format dates, such as "Monday, April 26" or (abbreviated) "Apr 26"
#' @noRd
calendar_date <- function(date, weekday = FALSE, abbreviate = FALSE) {
  date <- as.Date(date)
  month <- format(date, if (abbreviate) "%b" else "%B")
  day <- format(date, "%d") |> as.integer()
  text <- paste(month, day)
  if (weekday) {
    text <- paste0(weekdays(date), ", ", text)
  }
  text
}
