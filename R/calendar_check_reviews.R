#' Stop unless each midterm has its review on the Friday before it
#' @noRd
calendar_check_reviews <- function(calendar) {
  exams <- Filter(function(day) day$kind == "exam", calendar$days)
  reviews <- Filter(function(day) day$kind == "review", calendar$days)
  for (exam in exams) {
    date <- as.Date(exam$date)
    weekday <- format(date, "%u") |> as.integer()
    friday <- date - ((weekday + 1) %% 7 + 1)
    matching <- Filter(
      function(day) day$exam == exam$exam && day$date == format(friday),
      reviews
    )
    if (length(matching) != 1) {
      stop("midterm ", exam$exam, " needs its review on ", format(friday))
    }
  }
}
