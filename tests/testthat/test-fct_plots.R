build <- function(chart) {
  return(plotly::plotly_build(chart)$x)
}
frame_names <- function(built) {
  return(vapply(built$frames, `[[`, "", "name"))
}
trace_names <- function(built) {
  return(vapply(built$data, `[[`, "", "name"))
}
bar_race <- function(...) {
  result <- plot_bar(
    mfi = small_mfi, indicator = gdp, font_style = font_style,
    country = "Greece", ...
  )
  return(result)
}
pyramid <- function() {
  result <- plot_pyramid(
    mfi_population = small_population, country = "Greece",
    font_style = font_style
  )
  return(result)
}
world_map <- function(mfi = small_mfi) {
  return(plot_map(mfi = mfi, indicator = gdp, font_style = font_style))
}
scatter <- function(mfi = small_mfi) {
  result <- plot_cor(
    mfi = mfi, country_code = small_country_code,
    indicator1 = adult_mortality, indicator2 = infant_mortality,
    font_style = font_style
  )
  return(result)
}

test_that("the line charts draw a line per country or per indicator", {
  # a missing value is left out, as Greece's GDP of 2021
  with_gap <- rbind(small_mfi, make_rows("Greece", gdp, "2021", NA))
  countries <- build(plot_country_comp(
    mfi = with_gap, countries = c("Greece", "Bulgaria"), indicator = gdp,
    font_style = font_style
  ))
  expect_equal(trace_names(countries), c("Bulgaria", "Greece"))
  expect_equal(as.vector(countries$data[[2]]$x), c("2020", "2022"))
  expect_equal(countries$layout$title, "Indicator: GDP (current US$)")
  indicators <- build(plot_indicator_comp(
    mfi = small_mfi, country = "Greece",
    indicators = c("Population, female", "Population, male"),
    font_style = font_style
  ))
  expect_equal(
    trace_names(indicators),
    c("Population, female", "Population, male")
  )
  expect_equal(indicators$layout$title, "Country: Greece")
})

test_that("the bar race ranks the countries of each year, the picked one red", {
  built <- build(bar_race())
  expect_equal(frame_names(built), c("2020", "2021", "2022"))
  bars <- built$frames[[3]]$data[[1]]
  expect_equal(as.vector(bars$y), c(1, 2, 3))
  expect_equal(
    as.vector(bars$text),
    c("Greece  219B", "Bulgaria  90B", "Cyprus  29B")
  )
  expect_equal(
    as.vector(bars$marker$color),
    c("#d62728", "#1f77b4", "#1f77b4")
  )
})

test_that("the bar race fills the gaps of a country, not before its start", {
  built <- build(bar_race())
  # Greece has no GDP for 2021: its bar has the mean of 2020 and 2022
  expect_equal(as.vector(built$frames[[2]]$data[[1]]$x)[1], 204e9)
  # Cyprus starts in 2021
  expect_no_match(built$frames[[1]]$data[[1]]$text, "Cyprus", fixed = TRUE)
  expect_match(built$frames[[2]]$data[[1]]$text[3], "Cyprus", fixed = TRUE)
})

test_that("the bar race shows the top_n countries of each year", {
  built <- build(bar_race(top_n = 2))
  bars <- vapply(built$frames, function(frame) length(frame$data[[1]]$y), 1)
  expect_equal(bars, c(2, 2, 2))
  expect_equal(
    as.vector(built$frames[[2]]$data[[1]]$text),
    c("Greece  204B", "Bulgaria  84B")
  )
})

test_that("the bar race uses the positive values, and needs two of them", {
  negative <- small_mfi
  negative$value[negative$`Country Name` == "Cyprus"] <- -1
  texts <- unlist(lapply(build(plot_bar(
    mfi = negative, indicator = gdp, font_style = font_style
  ))$frames, function(frame) frame$data[[1]]$text))
  expect_false(any(grepl("Cyprus", texts, fixed = TRUE)))
  one_value <- make_rows("Greece", gdp, "2020", 189e9)
  expect_null(
    plot_bar(mfi = one_value, indicator = gdp, font_style = font_style)
  )
})

test_that("the bar race prints the year of each frame large", {
  built <- build(bar_race())
  expect_equal(built$layout$annotations[[1]]$text, "2020")
  years <- vapply(
    built$frames, function(frame) frame$layout$annotations[[1]]$text, ""
  )
  expect_equal(years, c("2020", "2021", "2022"))
  # and the page changes it while the race plays
  hook <- bar_race()$jsHooks$render[[1]]$code
  expect_match(hook, "plotly_animatingframe", fixed = TRUE)
})

test_that("the pyramid puts the men left and the women right", {
  built <- build(pyramid())
  expect_equal(trace_names(built), c("Female", "Male"))
  expect_equal(as.vector(built$data[[1]]$x), c(4.1, 4.6, 5.0))
  expect_equal(as.vector(built$data[[2]]$x), c(-4.4, -4.9, -5.3))
  # the bars of the men and the axis show the values positive
  expect_equal(as.vector(built$data[[2]]$text), c(4.4, 4.9, 5.3))
  axis <- built$layout$xaxis
  expect_equal(axis$ticktext[axis$tickvals %in% c(-5, 5)], c("5%", "5%"))
  expect_equal(frame_names(built), c("2021", "2022"))
  expect_equal(built$layout$title, "Country: Greece")
})

test_that("the map colors every year on one scale, by the country code", {
  built <- build(world_map())
  # the smallest and the largest GDP of all the years, on a log scale
  expect_equal(
    10^c(built$data[[1]]$zmin, built$data[[1]]$zmax),
    c(28e9, 219e9)
  )
  expect_equal(frame_names(built), c("2020", "2021", "2022"))
  expect_equal(
    as.vector(built$frames[[1]]$data[[1]]$locations),
    c("GRC", "BGR")
  )
  expect_equal(built$layout$title, "Indicator: GDP (current US$)")
})

test_that("the map's colorbar and hover text give the values, not their logs", {
  built <- build(world_map())
  colorbar <- built$data[[1]]$colorbar
  expect_equal(colorbar$title, "log scale")
  # the GDPs span less than tenfold: round numbers, placed at their logs
  expect_equal(10^as.vector(colorbar$tickvals), c(50e9, 100e9, 150e9, 200e9))
  expect_equal(as.vector(colorbar$ticktext), c("50B", "100B", "150B", "200B"))
  expect_setequal(
    as.vector(built$frames[[3]]$data[[1]]$text),
    c("Greece<br>219B", "Bulgaria<br>90B", "Cyprus<br>29B")
  )
})

test_that("a zero takes the smallest color, and negatives a linear scale", {
  rows <- rbind(
    make_rows("Greece", gdp, "2020", 0),
    make_rows("Bulgaria", gdp, "2020", 70e9),
    make_rows("Cyprus", gdp, "2020", 28e9)
  )
  zero <- build(world_map(mfi = rows))$data[[1]]
  # Greece gets the color of Cyprus, the smallest positive value, but its
  # hover text says 0
  expect_equal(10^as.vector(zero$z), c(28e9, 70e9, 28e9))
  expect_equal(
    as.vector(zero$text),
    c("Greece<br>0", "Bulgaria<br>70B", "Cyprus<br>28B")
  )
  rows$value[1] <- -5e9
  linear <- build(world_map(mfi = rows))$data[[1]]
  expect_equal(as.vector(linear$z), c(-5e9, 70e9, 28e9))
  expect_equal(c(linear$zmin, linear$zmax), c(-5e9, 70e9))
  expect_null(linear$colorbar$tickvals)
  expect_equal(as.vector(linear$text)[1], "Greece<br>-5B")
})

test_that("the ticks of a log scale are round values", {
  # population: the powers of ten alone
  expect_equal(compute_log_ticks(low = 2715, high = 1.46e9), 10^(4:9))
  # a hundredfold range: also 2 and 5 times them
  expect_equal(
    compute_log_ticks(low = 5, high = 500),
    c(5, 10, 20, 50, 100, 200, 500)
  )
  # less than tenfold, as life expectancy: round numbers
  expect_equal(compute_log_ticks(low = 11, high = 86), c(20, 40, 60, 80))
  expect_equal(compute_log_ticks(low = 7, high = 7), 7)
})

test_that("the scatterplot finds regions by the code and drops aggregates", {
  # North Korea is named differently in country_code, but its code matches;
  # the region of the euro area, an aggregate, is empty
  euro_area <- rbind(
    make_rows("Euro area", "Population, total", years, 3.5e8),
    make_rows("Euro area", adult_mortality, years, 80),
    make_rows("Euro area", infant_mortality, years, 3)
  )
  built <- build(scatter(mfi = rbind(small_mfi, euro_area)))
  expect_equal(
    trace_names(built),
    c("East Asia & Pacific", "Europe & Central Asia")
  )
  expect_equal(frame_names(built), c("2020", "2021", "2022"))
  countries <- unlist(lapply(built$frames, function(frame) {
    return(lapply(frame$data, `[[`, "ids"))
  }))
  # by their names in mfi
  expect_setequal(countries, c("Bulgaria", "Cyprus", "Greece", north_korea))
  expect_equal(built$layout$xaxis$title$text, adult_mortality)
  expect_equal(built$layout$yaxis$title, infant_mortality)
})

test_that("the sliders of the animations jump to the year", {
  for (chart in list(pyramid(), bar_race(), world_map(), scatter())) {
    for (step in build(chart)$layout$sliders[[1]]$steps) {
      expect_equal(step$args[[2]]$mode, "immediate")
      expect_equal(step$args[[2]]$frame$duration, 0)
      expect_equal(step$args[[2]]$transition$duration, 0)
    }
  }
  # the scatterplot keeps its frames without a redraw
  step <- build(scatter())$layout$sliders[[1]]$steps[[1]]
  expect_false(step$args[[2]]$frame$redraw)
})

test_that("the animations have Pause and Stop next to Play", {
  buttons <- generate_animation_buttons(first_frame = "1960")[[1]]$buttons
  expect_equal(vapply(buttons, `[[`, "", "label"), c("Pause", "Stop"))
  # Stop goes back to the first year; both stop at once
  expect_equal(buttons[[2]]$args[[1]], list("1960"))
  for (button in buttons) {
    expect_equal(button$args[[2]]$mode, "immediate")
    expect_equal(button$args[[2]]$frame$duration, 0)
  }
  for (chart in list(pyramid(), bar_race(), world_map(), scatter())) {
    labels <- unlist(lapply(build(chart)$layout$updatemenus, function(menu) {
      return(vapply(menu$buttons, `[[`, "", "label"))
    }))
    expect_setequal(labels, c("Pause", "Stop", "Play"))
  }
})

test_that("a click on the legend lasts while the animation plays", {
  for (chart in list(pyramid(), scatter())) {
    built <- build(chart)
    frames <- unlist(lapply(built$frames, `[[`, "data"), recursive = FALSE)
    traces <- c(built$data, frames)
    expect_false(any(vapply(traces, function(trace) {
      return("visible" %in% names(trace))
    }, TRUE)))
  }
  # a trace without data in a frame, which plotly hides there as a copy of
  # its previous frame, is emptied instead: group b has no point in 2021
  data <- data.frame(
    x = c(1, 2, 3), y = c(1, 2, 3), group = c("a", "a", "b"),
    year = c("2020", "2021", "2020")
  )
  chart <- plotly::plot_ly(
    data,
    x = ~x, y = ~y, color = ~group, frame = ~year,
    type = "scatter", mode = "markers"
  )
  hidden <- plotly::plotly_build(chart)$x$frames[[2]]$data
  expect_true(any(vapply(hidden, function(trace) isFALSE(trace$visible), TRUE)))
  second <- keep_legend_clicks(p = chart)$x$frames[[2]]$data
  emptied <- vapply(second, function(trace) all(is.na(trace$x)), TRUE)
  expect_equal(sum(emptied), 1)
})

test_that("format_value() gives 3 significant digits and a suffix", {
  expect_equal(
    format_value(n = c(0.0752, 950, 1520, 6020000, -5.72e9, 2.92e13)),
    c("0.0752", "950", "1.52k", "6.02M", "-5.72B", "29.2T")
  )
})

test_that("the Index table lists every indicator once, with its topic", {
  table <- render_index_table(
    mfi = small_mfi, indicator_info = small_indicator_info
  )
  expect_s3_class(table, "datatables")
  expect_equal(table$x$data$Indicator, unique(small_mfi$`Indicator Name`))
  expect_equal(table$x$data$Topic[2], small_indicator_info$Topic[1])
  expect_false(table$x$options$paging)
})
