#' The keys of the `[text][key]` links in some text
#' @noRd
calendar_link_keys <- function(texts) {
  keys <- regmatches(texts, gregexpr("\\]\\[[^]]+\\]", texts)) |> unlist()
  gsub("^\\]\\[|\\]$", "", keys)
}
