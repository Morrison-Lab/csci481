#' Stop on a `[text][key]` link whose key `links` does not define
#' @noRd
calendar_check_links <- function(calendar) {
  texts <- lapply(calendar$days, `[`, c("topics", "notes")) |> unlist()
  keys <- regmatches(texts, gregexpr("\\]\\[[^]]+\\]", texts)) |> unlist()
  keys <- gsub("^\\]\\[|\\]$", "", keys)
  undefined <- setdiff(c(keys, "finals"), names(calendar$links))
  if (length(undefined) > 0) {
    stop("undefined link keys: ", toString(undefined))
  }
}
