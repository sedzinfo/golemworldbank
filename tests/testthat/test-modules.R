# what the servers send to the select boxes, by input: the browser shows it
sent_to <- function(env = parent.frame()) {
  sent <- new.env()
  local_mocked_bindings(
    updateSelectizeInput = function(session, inputId, choices = NULL,
                                    selected = NULL, ...) {
      assign(inputId, list(choices = choices, selected = selected), sent)
    },
    .env = env
  )
  return(sent)
}

test_that("the Country Comparison tab sorts the indicators of its countries", {
  sent <- sent_to()
  testServer(mod_country_comp_server, args = list(mfi = small_mfi), {
    session$setInputs(
      multiple_country_comp = "Cyprus", indicator_country_comp = gdp
    )
    expect_equal(
      sent$indicator_country_comp$choices,
      sort(c("Population, total", gdp, adult_mortality, infant_mortality))
    )
    expect_match(output$plot_country_comp, "Cyprus", fixed = TRUE)
    session$setInputs(multiple_country_comp = c("Greece", "Cyprus"))
    expect_true(
      "Population, female" %in% sent$indicator_country_comp$choices
    )
    # the indicator stays picked
    expect_equal(sent$indicator_country_comp$selected, gdp)
  })
})

test_that("the Indicator Comparison tab sorts the indicators of its country", {
  sent <- sent_to()
  picked <- c("Population, female", "Population, male")
  testServer(mod_indicator_comp_server, args = list(mfi = small_mfi), {
    session$setInputs(
      country_indicator_comp = "Greece", multiple_indicator_comp = picked
    )
    expect_equal(
      sent$multiple_indicator_comp$choices,
      sort(unique(small_mfi$`Indicator Name`))
    )
    expect_equal(sent$multiple_indicator_comp$selected, picked)
    expect_match(output$plot_indicator_comp, "Country: Greece", fixed = TRUE)
  })
})

test_that("the tabs of one indicator offer every indicator, sorted", {
  sent <- sent_to()
  testServer(mod_bar_server, args = list(mfi = small_mfi), {})
  testServer(mod_map_server, args = list(mfi = small_mfi), {})
  testServer(
    mod_scatter_server,
    args = list(mfi = small_mfi, country_code = small_country_code),
    {}
  )
  indicators <- sort(unique(small_mfi$`Indicator Name`))
  for (input in c("indicator_bar", "indicator_map", "indicator_cor1")) {
    expect_equal(sent[[input]]$choices, indicators)
  }
  expect_equal(sent$indicator_bar$selected, gdp)
  expect_equal(sent$indicator_map$selected, "Population, total")
  expect_equal(sent$indicator_cor1$selected, adult_mortality)
  expect_equal(sent$indicator_cor2$selected, infant_mortality)
})

test_that("the tabs of one indicator draw their charts", {
  testServer(mod_bar_server, args = list(mfi = small_mfi), {
    session$setInputs(
      indicator_bar = gdp, top_n_bar = "30", country_bar = "Greece"
    )
    expect_match(output$plot_bar, "Greece  219B", fixed = TRUE)
    session$setInputs(top_n_bar = "1")
    expect_no_match(output$plot_bar, "Bulgaria", fixed = TRUE)
  })
  testServer(mod_map_server, args = list(mfi = small_mfi), {
    session$setInputs(indicator_map = gdp)
    expect_match(output$plot_map, "GRC", fixed = TRUE)
  })
  testServer(
    mod_scatter_server,
    args = list(mfi = small_mfi, country_code = small_country_code),
    {
      session$setInputs(
        indicator_cor1 = adult_mortality, indicator_cor2 = infant_mortality
      )
      expect_match(output$plot_cor, "Europe & Central Asia", fixed = TRUE)
    }
  )
  testServer(
    mod_pyramid_server,
    args = list(mfi_population = small_population),
    {
      session$setInputs(indicator_pyramid_country = "Greece")
      expect_match(output$plot_pyramid, "Country: Greece", fixed = TRUE)
    }
  )
})

test_that("the Barplot tab says why an indicator with one value has no chart", {
  one_value <- make_rows("Greece", gdp, "2020", 189e9)
  testServer(mod_bar_server, args = list(mfi = one_value), {
    session$setInputs(
      indicator_bar = gdp, top_n_bar = "30", country_bar = "Greece"
    )
    # a message in place of an empty chart
    expect_error(
      output$plot_bar,
      "ranks positive values only, and this indicator has fewer than two",
      class = "validation"
    )
  })
})

test_that("the Change (%) tab sums up its tables, and says what is wrong", {
  testServer(mod_change_server, args = list(mfi = change_mfi), {
    session$setInputs(
      country_change = "Greece", year1_change = "2000",
      year2_change = "2020", rates_change = FALSE, sign_change = FALSE
    )
    expect_equal(
      output$summary_change,
      paste(
        "3 indicators increased and 1 decreased from 2000 to 2020",
        "(only indicators with a value in both years)."
      )
    )
    # the tables get their rows from the server, when the browser asks
    expect_equal(nrow(res()$increased), 3)
    expect_equal(res()$decreased$Indicator, "Population, total")
    expect_match(output$increased_change, '"name":"Change %"', fixed = TRUE)
    expect_match(output$decreased_change, '"name":"Change %"', fixed = TRUE)
    session$setInputs(rates_change = TRUE, sign_change = TRUE)
    expect_match(output$summary_change, "^6 indicators increased and 2 ")
    session$setInputs(year2_change = "2000")
    expect_error(output$summary_change, "Choose two different years.")
    session$setInputs(country_change = "Cyprus", year2_change = "2020")
    expect_error(output$summary_change, "No data for Cyprus")
  })
})

test_that("the Index tab draws its table", {
  testServer(
    mod_index_table_server,
    args = list(mfi = small_mfi, indicator_info = small_indicator_info),
    {
      # the rows come from the server, when the browser asks
      for (column in c("Indicator", "Topic", "Definition")) {
        expect_match(
          output$index_table, paste0('"name":"', column, '"'),
          fixed = TRUE
        )
      }
    }
  )
})

test_that("the About tab credits the data and the packages", {
  about <- as.character(mod_about_ui("about"))
  expect_match(about, "World Bank Open Data", fixed = TRUE)
  expect_match(about, "Creative Commons Attribution 4.0", fixed = TRUE)
  # the indicators of SIPRI are under its own terms
  expect_match(
    about, "https://www.sipri.org/about/terms-and-conditions",
    fixed = TRUE
  )
  expect_match(about, "Military Expenditure Database", fixed = TRUE)
  expect_match(about, ">Acknowledgments<", fixed = TRUE)
  expect_match(about, "GNU General Public License v3", fixed = TRUE)
})
