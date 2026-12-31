# The page sources R/calendar_*.R without installing the package,
# so lintr cannot see the sibling functions.
# nolint start: object_usage_linter.
#' Stop on a lecture topic with no link to the page that teaches it
#' @noRd
calendar_check_topics <- function(calendar) {
  lectures <- Filter(function(day) day$kind == "lecture", calendar$days)
  for (day in lectures) {
    for (topic in day$topics) {
      if (length(calendar_link_keys(topic)) == 0) {
        stop("the lecture topic on ", day$date, " needs a link: ", topic)
      }
    }
  }
}
# nolint end
