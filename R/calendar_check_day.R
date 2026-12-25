#' Stop on a class day with a missing or misspelled field
#' @noRd
calendar_check_day <- function(day) {
  required <- switch(day$kind,
    lecture = "topics",
    lab = character(0),
    review = "exam",
    exam = c("exam", "covers"),
    holiday = "name",
    stop("unknown `kind` on ", day$date, ": ", day$kind)
  )
  missing_fields <- setdiff(required, names(day))
  if (length(missing_fields) > 0) {
    stop(day$date, " is missing: ", toString(missing_fields))
  }
  activities <- if (day$kind == "lab") c("homework", "topics")
  if (day$kind == "lab" && !any(activities %in% names(day))) {
    stop(day$date, " is missing: homework or topics")
  }
  allowed <- c("date", "kind", "released", "due", "notes", required, activities)
  unknown <- setdiff(names(day), allowed)
  if (length(unknown) > 0) {
    stop(day$date, " has unknown fields: ", toString(unknown))
  }
}
