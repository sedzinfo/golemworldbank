##########################################################################################
# BUILD A COUNTRY COMPARISON LINE CHART
##########################################################################################
#' @title Build a country comparison line chart
#' @description Plots one indicator over the years, one line per country, for the Country
#' Comparison tab.
#' @details The hover text gives the country, indicator, year and value. The legend is under
#' the chart, where it covers no line. Rows with a missing value are left out.
#' @param mfi data frame of World Bank indicator values in long format, with the columns
#'   `Country Name`, `Indicator Name`, `Year` and `value`
#' @param countries names of the countries to plot
#' @param indicator name of the indicator to plot
#' @param font_style `plotly` font list for the layout of the chart; the app passes
#'   [font_style]
#' @return `plotly` htmlwidget
#' @importFrom plotly config layout plot_ly
#' @importFrom stats complete.cases
#' @export
#' @examples
#' plot_country_comp(
#'   mfi = get_mfi_table(),
#'   countries = c("Greece", "Bulgaria"),
#'   indicator = "Population, total",
#'   font_style = font_style
#' )
plot_country_comp <- function(mfi, countries, indicator, font_style) {
  temp <- mfi[mfi$`Country Name` %in% countries & mfi$`Indicator Name` %in% indicator, ]
  temp <- temp[stats::complete.cases(temp), ]
  temp$Year <- droplevels(temp$Year)
  result <- plotly::plot_ly(temp,
    x = ~ temp$Year,
    y = ~ temp$value,
    text = ~ paste0(
      "\nCountry=", temp$`Country Name`,
      "\nIndicator=", temp$`Indicator Name`,
      "\nYear=", temp$Year,
      "\nValue=", temp$value
    ),
    color = ~ temp$`Country Name`,
    mode = "lines+markers",
    type = "scatter",
    showlegend = TRUE
  ) %>%
    plotly::layout(
      autosize = TRUE,
      margin = list(l = 50, r = 50, b = 0, t = 100, pad = 0),
      # under the chart, where plotly makes room for all its rows: in the plot it covers the lines
      legend = list(orientation = "h", x = 0.5, xanchor = "center", y = 0, yanchor = "bottom", yref = "container"),
      title = paste("Indicator:", indicator),
      xaxis = list(title = "", tickangle = -90),
      yaxis = list(title = ""),
      showlegend = TRUE,
      font = font_style
    ) %>%
    plotly::config(responsive = TRUE)
  return(result)
}
##########################################################################################
# BUILD AN INDICATOR COMPARISON LINE CHART
##########################################################################################
#' @title Build an indicator comparison line chart
#' @description Plots several indicators over the years for one country, one line per
#' indicator, for the Indicator Comparison tab.
#' @details The indicators share one y axis, so they compare well only when they have the
#' same unit and a similar scale, such as the female and the male population. The legend is
#' under the chart, where it covers no line. Rows with a missing value are left out.
#' @param mfi data frame of World Bank indicator values in long format, with the columns
#'   `Country Name`, `Indicator Name`, `Year` and `value`
#' @param country name of the country to plot
#' @param indicators names of the indicators to plot
#' @param font_style `plotly` font list for the layout of the chart; the app passes
#'   [font_style]
#' @return `plotly` htmlwidget
#' @importFrom plotly config layout plot_ly
#' @importFrom stats complete.cases
#' @export
#' @examples
#' plot_indicator_comp(
#'   mfi = get_mfi_table(),
#'   country = "Greece",
#'   indicators = c("Population, female", "Population, male"),
#'   font_style = font_style
#' )
plot_indicator_comp <- function(mfi, country, indicators, font_style) {
  temp <- mfi[mfi$`Country Name` %in% country & mfi$`Indicator Name` %in% indicators, ]
  temp <- temp[stats::complete.cases(temp), ]
  temp$Year <- droplevels(temp$Year)
  result <- plotly::plot_ly(temp,
    x = ~ temp$Year,
    y = ~ temp$value,
    color = ~ temp$`Indicator Name`,
    mode = "lines+markers",
    type = "scatter",
    showlegend = TRUE
  ) %>%
    plotly::layout(
      autosize = TRUE,
      margin = list(l = 50, r = 50, b = 0, t = 100, pad = 0),
      # under the chart, as in plot_country_comp()
      legend = list(orientation = "h", x = 0.5, xanchor = "center", y = 0, yanchor = "bottom", yref = "container"),
      title = paste("Country:", country),
      xaxis = list(title = "", tickangle = -90),
      yaxis = list(title = ""),
      showlegend = TRUE,
      font = font_style
    ) %>%
    plotly::config(responsive = TRUE)
  return(result)
}
##########################################################################################
# BUILD AN ANIMATED POPULATION PYRAMID
##########################################################################################
#' @title Build an animated population pyramid
#' @description Plots, for one country, the share of each five-year age group in the male
#' population (bars to the left) and in the female population (to the right), animated over
#' `Year`, for the Pyramid tab.
#' @details The share is
#' \deqn{\frac{n_{ast}}{\sum_a n_{ast}} \times 100}
#' for age group \eqn{a}, sex \eqn{s} and year \eqn{t}, where \eqn{n_{ast}} is the
#' population. The male values are negated so that the two sexes stand back to back; the
#' labels on the bars show them positive, and so do the axis ticks (-4 reads "4%"). The axis
#' stays the same for all the years, and leaves room for the labels of the longest bars.
#' @param mfi_population data frame of population shares by age group and sex in long
#'   format, with the columns `Country Name`, `sex`, `age`, `Year` and `value`, see
#'   [mfi_population]
#' @param country name of the country to plot
#' @param font_style `plotly` font list for the layout of the chart; the app passes
#'   [font_style]
#' @return `plotly` htmlwidget
#' @importFrom plotly animation_opts config layout plot_ly
#' @importFrom stats complete.cases
#' @export
#' @examples
#' plot_pyramid(
#'   mfi_population = mfi_population,
#'   country = "Greece",
#'   font_style = font_style
#' )
plot_pyramid <- function(mfi_population, country, font_style) {
  temp <- mfi_population[mfi_population$`Country Name` %in% country, ]
  temp <- temp[stats::complete.cases(temp), ]
  temp[temp$sex %in% "Male", "value"] <- temp[temp$sex %in% "Male", "value"] * -1
  temp$value <- round(temp$value, 2)
  temp$Year <- droplevels(temp$Year)
  temp$display_value <- NA
  temp[temp$sex %in% "Male", "display_value"] <- temp[temp$sex %in% "Male", "value"] * -1
  temp[temp$sex %in% "Female", "display_value"] <- temp[temp$sex %in% "Female", "value"]
  # room for the labels at the end of the longest bars
  longest <- max(temp$display_value)
  widest <- 1.2 * longest
  # at most six ticks a side, which leaves them level, where one for each percent stood on end;
  # the last is short of the end of the axis, where the Stop button would cover it
  steps <- c(1, 2, 5, 10, 20, 50)
  step <- steps[1.1 * longest / steps <= 6][1]
  last <- floor(1.1 * longest / step)
  ticks <- seq(-last, last) * step
  result <- plotly::plot_ly(temp,
    x = ~ temp$value,
    y = ~ temp$age,
    color = ~ temp$sex,
    ids = ~ temp$age,
    type = "bar",
    frame = ~Year,
    orientation = "h",
    hoverinfo = "text",
    textposition = "outside",
    text = ~ temp$display_value
  ) %>%
    plotly::layout(
      autosize = TRUE,
      bargap = .1,
      barmode = "overlay",
      title = paste("Country:", country),
      margin = list(l = 50, r = 50, b = 100, t = 100, pad = 0),
      # with a standoff, plotly puts the title beside the age groups, not over them
      yaxis = list(title = list(text = "Age Group", standoff = 10), automargin = TRUE),
      xaxis = list(
        title = list(text = "Population", standoff = 3),
        range = c(-widest, widest),
        tickmode = "array",
        tickvals = ticks,
        ticktext = paste0(abs(ticks), "%")
      ),
      font = font_style
    ) %>%
    plotly::animation_opts(frame = 100, transition = 100, easing = "linear", redraw = TRUE, mode = "afterall") %>%
    plotly::layout(updatemenus = generate_animation_buttons(first_frame = levels(temp$Year)[1])) %>%
    plotly::config(responsive = TRUE) %>%
    jump_slider() %>%
    keep_legend_clicks()
  return(result)
}
##########################################################################################
# BUILD AN ANIMATED RANKED BAR CHART
##########################################################################################
#' @title Build an animated ranked bar chart
#' @description Plots the `top_n` countries with the largest value of one indicator as
#' horizontal bars, animated over `Year` (a "bar chart race"), for the Barplot tab.
#' @details In every frame the bars are ranked again, so a country that overtakes another
#' moves up. A country's missing years between two observed ones are filled by linear
#' interpolation, so that it does not drop out of the race for a year and come back: for a
#' year \eqn{t} between the observed years \eqn{t_0} and \eqn{t_1} with the values
#' \eqn{v_0} and \eqn{v_1},
#' \deqn{v_t = v_0 + \frac{t - t_0}{t_1 - t_0} (v_1 - v_0)}
#' Nothing is filled before its first or after its last observed year. Only rows with a
#' positive value are used.
#'
#' The bars start at 0, so their lengths are in proportion to the values. Each bar carries
#' the country name and its value, to 3 significant digits (1.52k, 6.02M), and its rank is
#' on the axis. Where the bars are too close to each other for that, only every second,
#' third, ... bar has its rank and name; the hover text has them for every bar. The bar of
#' `country` is red and always has its name, so that it can be followed through the race.
#' The year of the frame is printed large and gray in the bottom right corner. The names,
#' the ranks and the year get a size that fits the plot.
#' @param mfi data frame of World Bank indicator values in long format, with the columns
#'   `Country Name`, `Indicator Name`, `Year` and `value`
#' @param indicator name of the indicator to plot
#' @param font_style `plotly` font list for the layout of the chart; the app passes
#'   [font_style]
#' @param top_n number of countries shown in each year
#' @param country name of the country whose bar is drawn red (`NULL` for none)
#' @return `plotly` htmlwidget, or `NULL` when the indicator has fewer than two positive
#'   values
#' @importFrom htmlwidgets onRender
#' @importFrom plotly animation_opts config layout plot_ly
#' @importFrom stats approx ave complete.cases
#' @export
#' @examples
#' plot_bar(
#'   mfi = get_mfi_table(),
#'   indicator = "GDP (current US$)",
#'   font_style = font_style,
#'   country = "Greece",
#'   top_n = 50
#' )
plot_bar <- function(mfi, indicator, font_style, top_n = 20, country = NULL) {
  temp <- mfi[mfi$`Indicator Name` %in% indicator, ]
  temp <- temp[stats::complete.cases(temp), ]
  temp <- temp[temp$value > 0, ]
  if (nrow(temp) <= 1) {
    return(NULL)
  }
  temp$Year <- droplevels(temp$Year)
  years <- as.numeric(levels(temp$Year))
  # fill each country's gaps between its first and last observed year (no extrapolation)
  temp <- do.call(rbind, lapply(split(temp, temp$`Country Name`), function(d) {
    y <- as.numeric(as.character(d$Year))
    span <- years[years >= min(y) & years <= max(y)]
    v <- if (length(y) < 2) d$value else stats::approx(y, d$value, xout = span)$y
    filled <- data.frame(
      `Country Name` = d$`Country Name`[1], `Indicator Name` = d$`Indicator Name`[1],
      Year = factor(span, levels = levels(temp$Year)), value = v, check.names = FALSE
    )
    return(filled)
  }))
  # rank within each year (1 = largest), keep the top_n
  temp <- temp[order(temp$Year, -temp$value), ]
  temp$rank <- stats::ave(temp$value, temp$Year, FUN = seq_along)
  temp <- data.frame(temp[temp$rank <= top_n, ], check.names = FALSE)
  # the space at the start keeps a name off the end of its bar
  temp$label <- paste0(" ", temp$`Country Name`, "  ", format_value(n = temp$value))
  # plotly's default blue for every bar, red for the followed country
  temp$color <- ifelse(temp$`Country Name` %in% country, "#d62728", "#1f77b4")

  p <- plotly::plot_ly(temp,
    x = ~value,
    y = ~rank,
    frame = ~Year,
    ids = ~`Country Name`,
    type = "bar",
    orientation = "h",
    marker = list(color = ~color),
    text = ~label,
    # fit_names() gives the names their size and place: plotly shrinks them in thin bars
    textposition = "auto",
    constraintext = "none",
    cliponaxis = FALSE,
    hovertext = ~ paste0("Rank=", rank, "\nCountry=", `Country Name`, "\nValue=", format_value(n = value)),
    hoverinfo = "text"
  ) %>%
    plotly::layout(
      autosize = TRUE,
      # thicker bars, for their names
      bargap = 0.1,
      title = paste0(unique(temp$`Indicator Name`)),
      margin = list(l = 50, r = 50, b = 100, t = 100, pad = 0),
      # rank 1 at the top; ranks instead of names on the axis (the names are on the bars). It has room for
      # the ranks of every year, where plotly fits an automatic axis to the first one, and at its end for
      # the last rank to be clear of the buttons
      yaxis = list(title = "", range = c(max(temp$rank) + 0.9, 0.5), dtick = 1, ticksuffix = " ", zeroline = FALSE),
      # from 0, so that the bars are in proportion: plotly fixes the axis of an animation at the span of
      # the values
      xaxis = list(title = "", range = c(0, 1.05 * max(temp$value)), showticklabels = FALSE, zeroline = FALSE, showgrid = FALSE),
      font = font_style,
      showlegend = FALSE
    ) %>%
    plotly::animation_opts(frame = 1000, transition = 0, easing = "linear", redraw = TRUE, mode = "afterall") %>%
    plotly::layout(updatemenus = generate_animation_buttons(first_frame = levels(temp$Year)[1])) %>%
    plotly::config(responsive = TRUE) %>%
    jump_slider()

  # the frame's year, big and gray in the bottom right corner (the shortest bars); the first one is not
  # taken from the frames, as plotly makes none for a single year
  p$x$layout$annotations <- list(list(
    text = levels(temp$Year)[1], xref = "paper", yref = "paper", x = 1, y = 0, xanchor = "right", yanchor = "bottom",
    showarrow = FALSE, font = list(size = 480, color = "rgba(128,128,128,0.35)")
  ))
  # a frame changes its text only, so that it keeps the size that fit_year() gives it
  for (k in seq_along(p$x$frames)) {
    p$x$frames[[k]]$layout <- list(annotations = list(list(text = p$x$frames[[k]]$name)))
  }
  result <- htmlwidgets::onRender(p, "function(el) {
    el.on('plotly_animatingframe', function(e) {
      var year = el.querySelector('.annotation-text');
      if (year) year.textContent = e.name;
    });
  }") %>%
    fit_year() %>%
    fit_names(country = country)
  return(result)
}
##########################################################################################
# FIT THE YEAR OF THE BAR RACE IN ITS PLOT
##########################################################################################
#' @title Fit the year of the bar race in its plot
#' @description Sizes the year of the bar race by its plot, in the browser, so that it stays
#' in the bottom right corner of a window of any size.
#' @details The size of the font is
#' \deqn{\max(12, \min(480, (w - 150) / 2.55, 0.7 h))}
#' pixels, where \eqn{w} is the width and \eqn{h} the height of the plot. A year is up to
#' 2.55 times as wide as its font size, so this leaves at least 150 pixels at the left for
#' the labels of the shortest bars. In a full window of 1920 x 1080 pixels it is 480. The
#' year is fitted again when the plot changes size.
#' @param p `plotly` object of [plot_bar()], with the year as its first annotation
#' @return `plotly` object
#' @importFrom htmlwidgets onRender
#' @noRd
#' @examples
#' \dontrun{
#' p <- plotly::plot_ly(
#'   x = c(3, 2),
#'   y = c("a", "b"),
#'   type = "bar",
#'   orientation = "h"
#' )
#' p <- plotly::layout(p, annotations = list(
#'   text = "1960",
#'   xref = "paper",
#'   yref = "paper",
#'   x = 1,
#'   y = 0,
#'   xanchor = "right",
#'   yanchor = "bottom",
#'   showarrow = FALSE,
#'   font = list(size = 480)
#' ))
#' fit_year(p = p)
#' }
fit_year <- function(p) {
  result <- htmlwidgets::onRender(p, "function(el) {
    function fit() {
      var plot = el._fullLayout && el._fullLayout._size, year = el.layout.annotations && el.layout.annotations[0];
      if (!plot || !year) return;
      var size = Math.round(Math.max(12, Math.min(480, (plot.w - 150) / 2.55, 0.7 * plot.h)));
      if (Math.abs(year.font.size - size) > 1) Plotly.relayout(el, {'annotations[0].font.size': size});
    }
    fit();
    el.on('plotly_afterplot', fit);
  }")
  return(result)
}
##########################################################################################
# FIT THE NAMES AND RANKS OF THE BAR RACE TO ITS BARS
##########################################################################################
#' @title Fit the names and ranks of the bar race to its bars
#' @description Sizes the names and the ranks of the bar race by the distance between its
#' bars, in the browser, so that they can be read in a window of any size.
#' @details Where the bars are \eqn{d < 8} pixels apart, only every \eqn{k}-th bar has its
#' rank and its name, with \eqn{k = \lceil 10 / d \rceil}; elsewhere \eqn{k = 1}. The bar of
#' `country` always has its name, in place of the names that are too close to it. The size
#' of the font is
#' \deqn{\min(s, \max(0.7 k d, \min(10, k d)))}
#' pixels, where \eqn{s} is the size of the font of the chart: 70% of the distance fits in a
#' bar with the tails of its letters, and thin bars get 10 pixels, or as many as there are to
#' the next name.
#'
#' The names are inside the bars that are long enough for the longest of them, and beyond the
#' ends of the others, so that they change place once from the longest bar to the shortest,
#' not from one bar to the next. In bars that are too thin for 10 pixels, and in a plot less
#' than twice as wide as the longest name, all are beyond the ends. The axis of the values
#' then ends at
#' \deqn{\max\left(1.05 \max_i v_i, \max_i \frac{v_i w}{\max(w / 3, w + r - l_i)}\right)}
#' where \eqn{v_i} is the value of a bar in any year, \eqn{l_i} the width of its name,
#' \eqn{w} the width of the plot and \eqn{r} the margin at its right. This leaves room for
#' the names, but the longest bar keeps a third of the plot. An axis that the visitor has
#' zoomed in stays as it is. All are fitted again when the bars change size.
#' @param p `plotly` object of [plot_bar()], with the names as the `text`, the ranks as the
#'   `y` and the countries as the `ids` of the bars, in the chart and in each frame
#' @param country name of the country whose bar always has its name (`NULL` for none)
#' @return `plotly` object
#' @importFrom htmlwidgets onRender
#' @noRd
#' @examples
#' \dontrun{
#' p <- plotly::plot_ly(
#'   x = c(3, 2),
#'   y = c(1, 2),
#'   ids = c("Greece", "Bulgaria"),
#'   text = c("Greece  3", "Bulgaria  2"),
#'   type = "bar",
#'   orientation = "h"
#' )
#' fit_names(p = p, country = "Greece")
#' }
fit_names <- function(p, country = NULL) {
  result <- htmlwidgets::onRender(p, "function(el, chart, country) {
    var canvas = document.createElement('canvas').getContext('2d'), fitted;
    el.on('plotly_afterplot', function() {
      // plotly hides the names that zooming puts out of sight, but would then measure them as empty and
      // leave them out for good; without them it makes them anew
      el.querySelectorAll('.bartext[display=none]').forEach(function(name) { name.remove(); });
      var full = el._fullLayout, size = full._size, x = full.xaxis.range, y = full.yaxis.range;
      var state = [Math.round(size.w), Math.round(size.h)].concat(y);
      if (state.concat(x).join() === fitted) return;
      var apart = size.h / Math.abs(y[1] - y[0]), every = apart < 8 ? Math.ceil(10 / apart) : 1;
      var font = Math.round(Math.min(full.font.size, Math.max(0.7 * every * apart, Math.min(10, every * apart))));
      // the frames carry the places of the names too, and would put back plotly's
      var traces = (el._transitionData._frames || []).reduce(function(all, f) { return all.concat(f.data); }, el.data);
      var largest = 0, longest = 0, room = 0;
      canvas.font = font + 'px ' + full.font.family;
      traces.forEach(function(trace) {
        [].concat(trace.text).forEach(function(name, i) {
          var width = canvas.measureText(name).width + 8;
          largest = Math.max(largest, trace.x[i]);
          longest = Math.max(longest, width);
          room = Math.max(room, trace.x[i] * size.w / Math.max(size.w / 3, size.w + size.r - width));
        });
      });
      var beyond = 0.7 * apart < 10 || size.w < 2 * longest;
      // an axis that shows the longest bar from 0 to its end is not zoomed in
      if (x[0] === 0 && x[1] >= largest) x = [0, Math.max(1.05 * largest, beyond ? room : 0)];
      traces.forEach(function(trace) {
        var picked = trace.y[[].concat(trace.ids).indexOf(country)];
        // changed in place: the frames that Play has put in its queue share this array
        if (!Array.isArray(trace.textposition)) trace.textposition = [];
        trace.x.forEach(function(value, i) {
          var rank = trace.y[i], seen = (value - Math.max(0, x[0])) * size.w / (x[1] - x[0]);
          var named = rank === picked || ((rank - 1) % every === 0 && !(Math.abs(rank - picked) < every));
          trace.textposition[i] = !named ? 'none' : beyond || seen < longest ? 'outside' : 'inside';
        });
      });
      fitted = state.concat(x).join();
      Plotly.update(el, {'textfont.size': font}, {
        'xaxis.range': x, 'yaxis.tick0': 1, 'yaxis.dtick': every, 'yaxis.tickfont.size': font
      });
    });
  }", data = country)
  return(result)
}
##########################################################################################
#
##########################################################################################
#' @title Build an animated choropleth map
#' @description Colors every country of a world map by the value of one indicator, from
#' dark red (lowest) through white (the middle of the range) to dark blue
#' (highest), animated over `Year`, for the Choropleth tab. The colors keep the
#' same scale in every year. When no value is negative the scale is a log
#' scale, so that skewed indicators such as population spread over all the
#' colors: a zero gets the color of the smallest positive value, and the
#' colorbar and the hover text give the values, not their logs. With negative
#' values the scale is linear. Countries are placed by their `Country Code`.
#' Rows with a missing value are left out.
#' @param mfi Data frame of World Bank indicator values (long format, with
#'   `Country Name`, `Country Code`, `Indicator Name`, `Year`, `value`
#'   columns).
#' @param indicator Character. Indicator name to plot.
#' @param font_style A `plotly` font list for the layout of the chart; the app
#'   passes [font_style].
#' @return A `plotly` htmlwidget.
#' @export
#' @examples
#' plot_map(
#'   mfi = get_mfi_table(),
#'   indicator = "Population, total",
#'   font_style = font_style
#' )
plot_map <- function(mfi, indicator, font_style) {
  g <- list(showframe = FALSE, showcoastlines = TRUE, projection = list(type = "Mercator"))
  temp <- mfi[mfi$`Indicator Name` %in% indicator, ]
  temp <- temp[complete.cases(temp), ]
  temp$Year <- droplevels(temp$Year)
  # a log scale spreads skewed indicators, such as population, over all the
  # colors; it needs values of zero or more
  log_scale <- all(temp$value >= 0) && any(temp$value > 0)
  colorbar <- list(tickprefix = "", title = "")
  if (log_scale) {
    smallest <- min(temp$value[temp$value > 0])
    # a zero gets the color of the smallest positive value
    temp$z <- log10(pmax(temp$value, smallest))
    # the colorbar gives the values, not their logs
    ticks <- compute_log_ticks(low = smallest, high = max(temp$value))
    colorbar <- list(
      title = "log scale",
      tickmode = "array",
      tickvals = log10(ticks),
      ticktext = format_value(ticks)
    )
  } else {
    temp$z <- temp$value
  }
  z_min <- min(temp$z, na.rm = TRUE)
  z_max <- max(temp$z, na.rm = TRUE)
  z_mid <- (z_min + z_max) / 2
  temp$hover <- paste0(temp$`Country Name`, "<br>", format_value(temp$value))
  plotly::plot_ly(temp,
    z = ~z,
    frame = ~Year,
    text = ~hover,
    hoverinfo = "text",
    locations = ~ temp$`Country Code`,
    color = ~z,
    type = "choropleth",
    colorbar = colorbar,
    zmin = z_min,
    zmax = z_max,
    zmid = z_mid,
    colors = grDevices::colorRampPalette(c("#B2182B", "#FFFFFF", "#08306b"))(1000)
  ) %>%
    plotly::layout(
      autosize = TRUE,
      showlegend = TRUE,
      margin = list(l = 50, r = 50, b = 100, t = 100, pad = 0),
      legend = list(orientation = "h", xanchor = "center", x = .5, y = 1),
      title = paste("Indicator:", indicator),
      xaxis = list(title = ""),
      yaxis = list(title = ""),
      geo = g,
      font = font_style
    ) %>%
    plotly::animation_opts(frame = 100, transition = 100, easing = "linear", redraw = TRUE, mode = "afterall") %>%
    plotly::layout(updatemenus = generate_animation_buttons(levels(temp$Year)[1])) %>%
    plotly::config(responsive = TRUE) %>%
    jump_slider()
}
##########################################################################################
# BUILD AN ANIMATED CORRELATION BUBBLE SCATTER PLOT
##########################################################################################
#' @title Build an animated correlation bubble scatter plot
#' @description Plots every country as a bubble, at its value of `indicator1` (x) and of
#' `indicator2` (y), animated over `Year`, for the Scatterplot tab.
#' @details A bubble is sized by the population of the country and colored by its region,
#' which is found in `country_code` by the `Country Code`. A country without a region, such as
#' an aggregate, is left out, as is a country-year without both values and the population.
#' @param mfi data frame of World Bank indicator values in long format, with the columns
#'   `Country Code`, `Country Name`, `Indicator Name`, `Year` and `value`; its indicator
#'   `"Population, total"` sizes the bubbles
#' @param country_code data frame with the region of each country, in the columns
#'   `Country Code` and `Region`, see [country_code]
#' @param indicator1 name of the indicator on the x axis
#' @param indicator2 name of the indicator on the y axis
#' @param font_style `plotly` font list for the layout of the chart; the app passes
#'   [font_style]
#' @return `plotly` htmlwidget
#' @importFrom plotly animation_opts config layout plot_ly
#' @importFrom stats complete.cases reshape
#' @export
#' @examples
#' plot_cor(
#'   mfi = get_mfi_table(),
#'   country_code = country_code,
#'   indicator1 = "Mortality rate, adult, male (per 1,000 male adults)",
#'   indicator2 = "Mortality rate, infant (per 1,000 live births)",
#'   font_style = font_style
#' )
plot_cor <- function(mfi, country_code, indicator1, indicator2, font_style) {
  mfi_temp <- mfi[mfi$`Indicator Name` %in% c(indicator1, indicator2, "Population, total"), ]
  columns <- c("Country Code", "Country Name", "Indicator Name", "Year", "value")
  mfi_cor <- stats::reshape(mfi_temp[, columns],
    timevar = "Indicator Name",
    idvar = c("Country Code", "Country Name", "Year"),
    direction = "wide"
  )
  names(mfi_cor) <- gsub("value.", "", names(mfi_cor), fixed = TRUE)
  row.names(mfi_cor) <- NULL

  # the region of each country, by its code
  mfi_cor <- merge(country_code[, c("Country Code", "Region")], mfi_cor,
    by = "Country Code",
    all.y = TRUE
  )

  factorlist <- c("Year", "Country Name", "Region", "Population, total")
  temp <- mfi_cor[, c(indicator1, indicator2, factorlist)]
  temp <- temp[stats::complete.cases(temp), ]
  temp$Region[temp$Region == ""] <- NA
  temp <- temp[!is.na(temp$Region), ]
  temp$Year <- droplevels(temp$Year)
  result <- plotly::plot_ly(temp,
    x = temp[, 1],
    y = temp[, 2],
    color = ~ temp$Region,
    size = ~ temp$`Population, total`,
    frame = ~Year,
    ids = ~ temp$`Country Name`,
    text = ~ paste(
      "\nRegion=", temp$Region,
      "\nCountry=", temp$`Country Name`
    ),
    type = "scatter",
    mode = "markers",
    fill = ~"",
    marker = list(sizemode = "diameter")
  ) %>%
    plotly::layout(
      autosize = TRUE,
      showlegend = TRUE,
      margin = list(l = 50, r = 50, b = 100, t = 100, pad = 0),
      title = "",
      xaxis = list(title = list(text = unique(indicator1), standoff = 3)),
      yaxis = list(title = unique(indicator2)),
      font = font_style
    ) %>%
    plotly::animation_opts(frame = 500, easing = "linear", redraw = FALSE, mode = "afterall") %>%
    plotly::layout(updatemenus = generate_animation_buttons(first_frame = levels(temp$Year)[1])) %>%
    plotly::config(responsive = TRUE) %>%
    jump_slider() %>%
    keep_legend_clicks()
  return(result)
}
##########################################################################################
# RENDER THE INDEX OF THE INDICATORS
##########################################################################################
#' @title Render the index of the indicators
#' @description Renders the indicators of `mfi`, in alphabetical order, with their World Bank
#' topics and definitions, as a DataTable for the Index tab.
#' @details The table is one long page, which can be searched and sorted.
#' @param mfi data frame of World Bank indicator values, with the column `Indicator Name`
#' @param indicator_info data frame with the columns `Indicator Name`, `Topic` and
#'   `Definition`, see [indicator_info]
#' @return `DT::datatable` htmlwidget
#' @importFrom DT datatable
#' @export
#' @examples
#' render_index_table(mfi = get_mfi_table(), indicator_info = indicator_info)
render_index_table <- function(mfi, indicator_info) {
  indicator <- sort(as.character(unique(mfi$`Indicator Name`)))
  info <- indicator_info[match(indicator, indicator_info$`Indicator Name`), ]
  data <- data.frame(Indicator = indicator, Topic = info$Topic, Definition = info$Definition)
  result <- DT::datatable(data,
    options = list(
      paging = FALSE, autoWidth = FALSE,
      columnDefs = list(
        list(width = "20%", targets = 1),
        list(width = "10%", targets = 2)
      )
    )
  )
  # DT::formatStyle(result, "Topic", fontSize = "80%", lineHeight = "1")
  # DT::formatStyle(result, "Definition", fontSize = "80%", lineHeight = "1")
  return(result)
}
