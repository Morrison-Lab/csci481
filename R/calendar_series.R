#' Join words into an English list, with a serial comma
#' @noRd
calendar_series <- function(words) {
  n <- length(words)
  if (n < 3) {
    return(paste(words, collapse = " and "))
  }
  start <- paste(words[-n], collapse = ", ")
  paste0(start, ", and ", words[[n]])
}
