# The page sources R/calendar_*.R without installing the package,
# so lintr cannot see the sibling functions.
# nolint start: object_usage_linter.
#' Stop unless each homework and practice exam is released once, in time
#' @noRd
calendar_check_released <- function(calendar) {
  released <- lapply(calendar$days, `[[`, "released") |>
    unlist(recursive = FALSE)
  complete <- vapply(
    released,
    function(entry) setequal(names(entry), c("item", "number")),
    logical(1)
  )
  if (!all(complete)) {
    stop("every `released` entry needs `item` and `number`, and nothing else")
  }
  items <- vapply(released, `[[`, character(1), "item")
  if (!all(items %in% c("homework", "practice exam"))) {
    stop("every `released` item must be `homework` or `practice exam`")
  }

  homework <- calendar_item_dates(calendar, "released", "homework")
  homework_due <- calendar_item_dates(calendar, "due", "homework")
  if (length(homework) != length(homework_due)) {
    stop("each homework needs a release date and a due date")
  }
  if (!all(homework < homework_due)) {
    stop("each homework must be released before it is due")
  }

  practice <- calendar_item_dates(calendar, "released", "practice exam")
  exams <- Filter(function(day) day$kind == "exam", calendar$days)
  exam_numbers <- vapply(exams, `[[`, numeric(1), "exam")
  exam_dates <- vapply(exams, `[[`, character(1), "date") |> as.Date()
  exam_dates <- exam_dates[order(exam_numbers)]
  if (length(practice) != length(exam_dates)) {
    stop("each midterm needs one practice exam")
  }
  if (!all(exam_dates - practice == 7)) {
    stop("each practice exam must be released one week before its midterm")
  }
}
# nolint end
