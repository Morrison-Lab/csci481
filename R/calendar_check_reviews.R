#' Stop unless each midterm has one review, on the last class day before it
#' @noRd
calendar_check_reviews <- function(calendar) {
  days <- Filter(function(day) day$kind != "holiday", calendar$days)
  kinds <- vapply(days, `[[`, character(1), "kind")
  if (sum(kinds == "review") != sum(kinds == "exam")) {
    stop("`days` needs one review for each midterm")
  }
  for (i in which(kinds == "exam")) {
    exam <- days[[i]]$exam
    before <- if (i > 1) days[[i - 1]]
    is_review <- identical(before$kind, "review") && before$exam == exam
    if (!is_review) {
      stop("midterm ", exam, " needs its review on the class day before it")
    }
  }
}
