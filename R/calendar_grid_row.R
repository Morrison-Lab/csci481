#' One row of a Pandoc grid table, without its closing border
#'
#' `cells` holds one character vector of paragraphs per column,
#' and `widths` the number of characters between each column's borders.
#' @noRd
calendar_grid_row <- function(cells, widths) {
  wrapped <- Map(
    function(paragraphs, width) {
      lines <- lapply(
        paragraphs,
        function(text) c(strwrap(text, width - 2), "")
      )
      lines <- unlist(lines)
      lines[-length(lines)]
    },
    cells, widths
  )
  height <- max(1, lengths(wrapped))
  columns <- Map(
    function(lines, width) {
      padded <- c(lines, rep("", height - length(lines)))
      formatC(paste0(" ", padded), width = -width)
    },
    wrapped, widths
  )
  joined <- do.call(paste, c(unname(columns), sep = "|"))
  paste0("|", joined, "|")
}
