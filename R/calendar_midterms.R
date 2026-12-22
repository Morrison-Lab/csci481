# The page sources R/calendar_*.R without installing the package,
# so lintr cannot see the sibling functions.
# nolint start: object_usage_linter.
#' The list of midterms, with each one's date and coverage
#' @noRd
calendar_midterms <- function(calendar) {
  exams <- Filter(function(day) day$kind == "exam", calendar$days)
  bullets <- vapply(
    exams,
    function(day) {
      date <- calendar_date(day$date, weekday = TRUE)
      paste0("- Midterm ", day$exam, ", ", date, ": ", day$covers, ".")
    },
    character(1)
  )
  paste(bullets, collapse = "\n")
}
# nolint end
