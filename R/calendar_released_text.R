#' The "... released" line for one `released` entry
#' @noRd
calendar_released_text <- function(entry) {
  if (entry$item == "homework") {
    paste0("Homework ", entry$number, " released")
  } else {
    paste0("Midterm ", entry$number, " practice exam and key released")
  }
}
