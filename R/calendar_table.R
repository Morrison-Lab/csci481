# The page sources R/calendar_*.R without installing the package,
# so lintr cannot see the sibling functions.
# nolint start: object_usage_linter.
#' The calendar as Markdown: a ruled grid table and its link definitions
#' @noRd
calendar_table <- function(calendar) {
  columns <- calendar$class$days
  widths <- c(26, rep(30, length(columns)))
  dashes <- strrep("-", widths)
  border <- paste0("+", paste(dashes, collapse = "+"), "+")
  colons <- paste0(":", strrep("=", widths - 1))
  header_border <- paste0("+", paste(colons, collapse = "+"), "+")
  header <- calendar_grid_row(c(list("Week"), as.list(columns)), widths)

  dates <- calendar_day_dates(calendar)
  first <- as.Date(calendar$quarter$start)
  first_sunday <- first - as.integer(format(first, "%w"))
  week <- as.integer(dates - first_sunday) %/% 7 + 1

  rows <- lapply(unique(week), function(number) {
    days <- calendar$days[week == number]
    names(days) <- dates[week == number] |> weekdays()
    sunday <- first_sunday + 7 * (number - 1)
    from <- calendar_date(sunday, abbreviate = TRUE)
    to <- calendar_date(sunday + 6, abbreviate = TRUE)
    label <- c(paste0("**Week ", number, "**"), paste(from, "--", to))
    cells <- lapply(columns, function(column) {
      day <- days[[column]]
      if (is.null(day)) "" else calendar_cell(day)
    })
    c(calendar_grid_row(c(list(label), cells), widths), border)
  })

  # Finals week is one cell spanning every class-day column.
  quarter <- calendar$quarter
  from <- calendar_date(quarter$finals_start, abbreviate = TRUE)
  to <- calendar_date(quarter$finals_end, abbreviate = TRUE)
  finals <- calendar$finals
  due <- vapply(
    finals$due,
    function(entry) {
      day <- as.Date(entry$date)
      date_text <- calendar_date(day, abbreviate = TRUE)
      when <- paste0(weekdays(day), ", ", date_text)
      paste0(calendar_due_text(entry), " (", when, ")")
    },
    character(1)
  )
  finals_cell <- c(
    "**Optional final exam**",
    paste0(
      "Day and time", if (finals$exam_time == "TBD") " " else ": ",
      finals$exam_time, ", per the [WWU finals schedule][finals]"
    ),
    paste0(
      "Review session: ",
      if (finals$review_time == "TBD") "during finals week, time ",
      finals$review_time
    ),
    due
  )
  span <- sum(widths[-1]) + length(columns) - 1
  finals_row <- calendar_grid_row(
    list(c("**Finals week**", paste(from, "--", to)), finals_cell),
    c(widths[[1]], span)
  )
  finals_border <- paste0("+", dashes[[1]], "+", strrep("-", span), "+")

  links <- paste0("[", names(calendar$links), "]: ", unlist(calendar$links))
  c(
    "::: {.ruled-rows}", "",
    border, header, header_border,
    unlist(rows),
    finals_row, finals_border, "",
    ":::", "",
    links
  ) |>
    paste(collapse = "\n")
}
# nolint end
