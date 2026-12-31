# The page sources R/calendar_*.R without installing the package,
# so lintr cannot see the sibling functions.
# nolint start: object_usage_linter.
#' Stop on a `[text][key]` link whose key `links` does not define
#' @noRd
calendar_check_links <- function(calendar) {
  texts <- lapply(calendar$days, `[`, c("topics", "notes")) |> unlist()
  keys <- calendar_link_keys(texts)
  undefined <- setdiff(c(keys, "finals"), names(calendar$links))
  if (length(undefined) > 0) {
    stop("undefined link keys: ", toString(undefined))
  }
}
# nolint end
