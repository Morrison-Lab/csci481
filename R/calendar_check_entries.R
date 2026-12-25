# The page sources R/calendar_*.R without installing the package,
# so lintr cannot see the sibling functions.
# nolint start: object_usage_linter.
#' Stop on a `released` or `due` entry with a missing field or unknown item
#' @noRd
calendar_check_entries <- function(calendar, field, items) {
  for (entry in calendar_entries(calendar, field)) {
    if (!setequal(names(entry), c("item", "number", "date"))) {
      stop(
        "every `", field, "` entry needs `item` and `number` ",
        "(in finals, `date` too), and nothing else"
      )
    }
    if (!entry$item %in% items) {
      stop("unknown `", field, "` item: ", entry$item)
    }
  }
}
# nolint end
