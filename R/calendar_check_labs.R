# The page sources R/calendar_*.R without installing the package,
# so lintr cannot see the sibling functions.
# nolint start: object_usage_linter.
#' Stop unless each homework has a lab session between its release and due date
#' @noRd
calendar_check_labs <- function(calendar) {
  released <- calendar_item_dates(calendar, "released", "homework")
  due <- calendar_item_dates(calendar, "due", "homework")
  for (number in seq_along(due)) {
    in_lab <- vapply(
      calendar$days,
      function(day) number %in% day$homework,
      logical(1)
    )
    labs <- calendar_day_dates(calendar)[in_lab]
    if (any(labs < released[[number]])) {
      stop("homework ", number, " has a lab session before its release")
    }
    if (!any(labs < due[[number]])) {
      stop("homework ", number, " needs a lab session before its due date")
    }
  }
}
# nolint end
