#' Stop on a class day with a missing or misspelled field
#' @noRd
calendar_check_day <- function(day) {
  required <- switch(day$kind,
    lecture = "topics",
    lab = "homework",
    review = "exam",
    exam = c("exam", "covers"),
    holiday = "name",
    stop("unknown `kind` on ", day$date, ": ", day$kind)
  )
  missing_fields <- setdiff(required, names(day))
  if (length(missing_fields) > 0) {
    stop(day$date, " is missing: ", toString(missing_fields))
  }
  allowed <- c("date", "kind", "due", "notes", required)
  unknown <- setdiff(names(day), allowed)
  if (length(unknown) > 0) {
    stop(day$date, " has unknown fields: ", toString(unknown))
  }
}
