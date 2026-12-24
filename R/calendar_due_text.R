#' The bold "... due" line for one `due` entry
#' @noRd
calendar_due_text <- function(entry) {
  what <- if (entry$item == "homework") "" else " self-grade"
  paste0("**Homework ", entry$number, what, " due**")
}
