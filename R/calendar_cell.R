# The page sources R/calendar_*.R without installing the package,
# so lintr cannot see the sibling functions.
# nolint start: object_usage_linter.
#' The paragraphs of one class day's table cell
#' @noRd
calendar_cell <- function(day) {
  main <- switch(day$kind,
    lecture = unlist(day$topics),
    lab = {
      homework <- paste("Homework", unlist(day$homework), recycle0 = TRUE)
      activities <- c(homework, unlist(day$topics))
      paste("Lab session:", calendar_series(activities))
    },
    review = paste0("**Midterm ", day$exam, " review**"),
    exam = paste0("**Midterm ", day$exam, "**"),
    holiday = paste0("**No class: ", day$name, "**")
  )
  released <- vapply(day$released, calendar_released_text, character(1))
  due <- vapply(day$due, calendar_due_text, character(1))
  notes <- vapply(
    day$notes,
    function(note) paste0("**", note, "**"),
    character(1)
  )
  c(main, released, due, notes)
}
# nolint end
