# The page sources R/calendar_*.R without installing the package,
# so lintr cannot see the sibling functions.
# nolint start: object_usage_linter.
#' Stop unless the grading weights fit the calendar's items and add up to 100%
#' @noRd
calendar_check_grading <- function(calendar) {
  grading <- calendar$grading
  if (!setequal(names(grading), c("homework", "self-grade", "midterms"))) {
    stop("`grading` needs homework, self-grade, and midterms, and nothing else")
  }
  exams <- Filter(function(day) day$kind == "exam", calendar$days)
  if (length(grading$midterms) != length(exams)) {
    stop("`grading$midterms` needs one weight for each midterm")
  }
  total <- calendar_total_weight(calendar, "homework") +
    calendar_total_weight(calendar, "self-grade") +
    sum(grading$midterms)
  if (!isTRUE(all.equal(total, 100))) {
    stop("the `grading` weights add up to ", total, "%, not 100%")
  }
}
# nolint end
