##########################################################################################
#
##########################################################################################
#' @title Pipe operator
#' @description Re-exported from dplyr, so that the code of the package and its users
#' can chain calls with it. See \code{magrittr::\link[magrittr:pipe]{\%>\%}} for
#' details.
#' @param lhs A value.
#' @param rhs A function call, which gets `lhs` as its first argument.
#' @return The result of the call `rhs` with `lhs` as its first argument.
#' @name %>%
#' @rdname pipe
#' @keywords internal
#' @importFrom dplyr %>%
#' @usage lhs \%>\% rhs
#' @export
NULL
##########################################################################################
#
##########################################################################################
#' @title Font of the charts
#' @description The font of every chart of the app: 20 px, bold, dark gray. The app passes
#' it as the `font_style` argument of the `plot_*()` functions, which give it
#' to `plotly::layout(font = )`, so that all the charts share one look.
#' @format A list with the elements `size`, `color` and `weight`.
#' @keywords internal
#' @export
#' @examples
#' p <- plotly::plot_ly(
#'   x = 1:3,
#'   y = c(2, 4, 3),
#'   type = "scatter",
#'   mode = "lines"
#' )
#' plotly::layout(p, font = font_style)
font_style <- list(size = 20, color = "gray25", weight = "bold")
##########################################################################################
#
##########################################################################################
#' @importFrom stats complete.cases reshape
#' @importFrom utils globalVariables
NULL
# the data frame columns that the code refers to by name. The packaged datasets are not among
# them: the code gets them with get_dataset(), as mfi alone needs library(golemworldbank)
globalVariables(c("Year", "value"))
##########################################################################################
#
##########################################################################################
#' @title Format numbers compactly to 3 significant digits
#' @description Abbreviates numbers to 3 significant digits with the suffixes k, M, B and T
#' (thousands, millions, billions, trillions); negative and small values keep
#' their sign and digits (6.02M, 1.42B, 0.0752, -5.72B).
#' Used for the labels and the hover text of the bars in [plot_bar()].
#' @param n Numeric vector of values to format.
#' @return A character vector of formatted values.
#' @export
#' @examples
#' format_value(n = c(0.0752, 950, 1520, 6020000, -5720000000, 29200000000000))
#' #> [1] "0.0752" "950" "1.52k" "6.02M" "-5.72B" "29.2T"
format_value <- function(n) {
  a <- abs(n)
  div <- ifelse(a >= 1e12, 1e12, ifelse(a >= 1e9, 1e9, ifelse(a >= 1e6, 1e6, ifelse(a >= 1e3, 1e3, 1))))
  suf <- ifelse(a >= 1e12, "T", ifelse(a >= 1e9, "B", ifelse(a >= 1e6, "M", ifelse(a >= 1e3, "k", ""))))
  paste0(trimws(formatC(signif(n / div, 3), format = "fg", digits = 3)), suf)
}
##########################################################################################
#
##########################################################################################
#' @title Generate Pause and Stop buttons for an animated plotly chart
#' @description Generates the `updatemenus` entry shown next to plotly's own Play button,
#' used by every animated chart of the app. Pause halts the animation on the
#' current frame; Stop halts it and jumps back to the first frame.
#' @param first_frame Character. Name of the first animation frame (for these
#'   charts, the first year).
#' @return A list to pass as `plotly::layout(updatemenus = ...)`.
#' @export
#' @examples
#' # an animated chart with one frame per year
#' d <- data.frame(x = 1:3, y = c(2, 4, 3), year = c("1960", "1961", "1962"))
#' p <- plotly::plot_ly(
#'   d,
#'   x = ~x,
#'   y = ~y,
#'   frame = ~year,
#'   type = "scatter",
#'   mode = "markers"
#' )
#' plotly::layout(
#'   p,
#'   updatemenus = generate_animation_buttons(first_frame = "1960")
#' )
generate_animation_buttons <- function(first_frame) {
  # duration 0 makes plotly drop the queued frames instead of finishing them
  halt <- list(mode = "immediate", frame = list(duration = 0, redraw = TRUE), transition = list(duration = 0))
  list(
    list(
      type = "buttons",
      direction = "right",
      x = 0,
      y = 0,
      showactive = FALSE,
      buttons = list(
        list(label = "Pause", method = "animate", args = list(list(NULL), halt)),
        list(label = "Stop", method = "animate", args = list(list(first_frame), halt))
      )
    )
  )
}
##########################################################################################
# MAKE THE YEAR SLIDER OF AN ANIMATED CHART JUMP TO THE YEAR
##########################################################################################
#' @title Make the year slider of an animated chart jump to the year
#' @description Makes each step of the slider go straight to its year, and takes the Pause
#' and Stop buttons off a chart of one year, which has nothing to play.
#' @details plotly gives the steps of the slider the options of Play (frames of up to a
#' second, played one after the other), so a drag across 30 years queued 30 frames and the
#' chart lagged until they had all played. Play keeps its own speed. plotly makes no slider
#' for a chart of one year.
#' @param p `plotly` object with one frame per year
#' @return `plotly` object, built
#' @importFrom plotly plotly_build
#' @noRd
#' @examples
#' \dontrun{
#' data <- data.frame(
#'   x = rep(1:3, 2),
#'   y = c(1, 2, 3, 2, 3, 4),
#'   year = rep(1:2, each = 3)
#' )
#' p <- plotly::plot_ly(
#'   data = data,
#'   x = ~x,
#'   y = ~y,
#'   frame = ~year,
#'   type = "scatter",
#'   mode = "markers"
#' )
#' # the steps of the slider go straight to their year
#' p <- jump_slider(p = p)
#' p$x$layout$sliders[[1]]$steps[[1]]$args[[2]]$mode
#' }
jump_slider <- function(p) {
  p <- plotly::plotly_build(p)
  if (length(p$x$layout$sliders) == 0) {
    p$x$layout$updatemenus <- NULL
    return(p)
  }
  p$x$layout$sliders[[1]]$steps <- lapply(p$x$layout$sliders[[1]]$steps, function(step) {
    redraw <- step$args[[2]]$frame$redraw
    step$args[[2]] <- list(
      mode = "immediate",
      frame = list(duration = 0, redraw = if (is.null(redraw)) TRUE else redraw),
      transition = list(duration = 0)
    )
    return(step)
  })
  return(p)
}
##########################################################################################
#
##########################################################################################
#' @title Keep the legend clicks of an animated plotly chart
#' @description plotly writes `visible` into every trace of every animation frame, so a
#' trace hidden with a click on the legend comes back on the next frame. This
#' removes `visible` from the frames, so the click lasts while the animation
#' plays. plotly also hides a trace, with `visible = FALSE`, in a frame where it
#' has no data, as a copy of its previous frame; that copy is emptied instead,
#' so nothing is drawn there.
#' @param p A `plotly` object with frames.
#' @return The built `plotly` object.
#' @export
#' @examples
#' p <- plot_pyramid(
#'   mfi_population = mfi_population,
#'   country = "Greece",
#'   font_style = font_style
#' )
#' keep_legend_clicks(p = p)
keep_legend_clicks <- function(p) {
  p <- plotly::plotly_build(p)
  without_visible <- function(trace) {
    if (isFALSE(trace$visible)) trace$x <- trace$y <- rep(NA, length(trace$x))
    trace$visible <- NULL
    trace
  }
  p$x$data <- lapply(p$x$data, without_visible)
  for (k in seq_along(p$x$frames)) {
    p$x$frames[[k]]$data <- lapply(p$x$frames[[k]]$data, without_visible)
  }
  p
}
##########################################################################################
#
##########################################################################################
#' @title Compute the ticks of a log color scale
#' @description Chooses round values for the colorbar of a log scale: the powers of ten
#' when the values span many of them, also 2 and 5 times them when they span a
#' few, and round numbers as on a linear scale when the largest value is less
#' than ten times the smallest. Used by [plot_map()].
#' @param low Numeric. Smallest value of the scale, above zero.
#' @param high Numeric. Largest value of the scale.
#' @return A numeric vector of tick values from `low` to `high`.
#' @noRd
#' @examples
#' compute_log_ticks(low = 2715, high = 1.46e9)
#' compute_log_ticks(low = 5, high = 500)
#' compute_log_ticks(low = 11, high = 86)
compute_log_ticks <- function(low, high) {
  if (high / low < 10) {
    ticks <- pretty(c(low, high))
  } else {
    decades <- 10^seq(floor(log10(low)), ceiling(log10(high)))
    ticks <- as.vector(outer(c(1, 2, 5), decades))
    # with many powers of ten, those alone
    if (sum(ticks >= low & ticks <= high) > 8) {
      ticks <- decades
    }
  }
  ticks <- sort(ticks[ticks >= low & ticks <= high])
  if (length(ticks) == 0) {
    ticks <- unique(c(low, high))
  }
  return(ticks)
}
