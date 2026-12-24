#' Stop on a `[text][key]` link whose key `links` does not define
#' @noRd
calendar_check_links <- function(calendar) {
  topics <- lapply(calendar$days, `[[`, "topics") |> unlist()
  keys <- regmatches(topics, gregexpr("\\]\\[[^]]+\\]", topics)) |> unlist()
  keys <- gsub("^\\]\\[|\\]$", "", keys)
  undefined <- setdiff(c(keys, "finals"), names(calendar$links))
  if (length(undefined) > 0) {
    stop("undefined link keys: ", toString(undefined))
  }
}
