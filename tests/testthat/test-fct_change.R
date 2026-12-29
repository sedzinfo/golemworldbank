greece_change <- function(...) {
  result <- compute_indicator_change(
    mfi = change_mfi, country = "Greece", year1 = 2000, year2 = 2020, ...
  )
  return(result)
}
in_tables <- function(res) {
  return(c(res$increased$Indicator, res$decreased$Indicator))
}
exports <- "Exports of goods and services (current US$)"
urban <- "Urban population (% of total population)"
rates <- c(
  "Inflation, consumer prices (annual %)", "Population growth (annual %)", co2
)

test_that("compute_indicator_change() ranks the rises and the falls, largest first", {
  res <- greece_change()
  expect_named(res, c("increased", "decreased", "zero_base", "sign_change"))
  expect_named(
    res$increased,
    c("Indicator", "2000", "2020", "Change", "Change %")
  )
  expect_equal(res$increased$Indicator, c(gdp, exports, urban))
  expect_equal(res$increased$Change, c(50, 2, 6))
  expect_equal(res$increased$`Change %`, c(50, 20, 10))
  expect_equal(res$decreased$Indicator, "Population, total")
  expect_equal(res$decreased$`Change %`, -5)
  # in neither table: a value that did not change, and one without 2020
  left_out <- c(
    "Forest area (sq. km)", "Access to electricity (% of population)"
  )
  expect_false(any(left_out %in% in_tables(res)))
})

test_that("compute_indicator_change() leaves out the rates of change unless asked", {
  res <- greece_change()
  expect_false(any(rates %in% in_tables(res)))
  with_rates <- greece_change(include_rates = TRUE)
  expect_setequal(intersect(with_rates$increased$Indicator, rates), rates[-2])
  expect_equal(intersect(with_rates$decreased$Indicator, rates), rates[2])
})

test_that("compute_indicator_change() lists the changes of sign and the zero bases", {
  res <- greece_change()
  expect_equal(res$sign_change, "Net migration")
  expect_false("Net migration" %in% res$increased$Indicator)
  # a percent change from 0 is undefined
  zero <- "Battle-related deaths (number of people)"
  expect_equal(res$zero_base, zero)
  with_sign <- greece_change(include_sign_change = TRUE)
  expect_equal(with_sign$increased$Indicator[1], "Net migration")
  expect_equal(with_sign$increased$`Change %`[1], 150)
  expect_false(zero %in% with_sign$increased$Indicator)
})

test_that("compute_indicator_change() takes the years as numbers or as text", {
  as_text <- compute_indicator_change(
    mfi = change_mfi, country = "Greece", year1 = "2000", year2 = "2020"
  )
  expect_identical(as_text, greece_change())
})

test_that("compute_indicator_change() says when the country has no values", {
  expect_error(
    compute_indicator_change(
      mfi = change_mfi, country = "Cyprus", year1 = 2000, year2 = 2020
    ),
    "No data for Cyprus in 2000 or 2020"
  )
  # without values in one of the years, the tables are empty
  res <- compute_indicator_change(
    mfi = change_mfi, country = "Greece", year1 = 2000, year2 = 2010
  )
  expect_equal(nrow(res$increased), 0)
  expect_equal(nrow(res$decreased), 0)
})

test_that("render_change_table() keeps the numbers, so that they sort", {
  table <- render_change_table(tab = greece_change()$increased)
  expect_s3_class(table, "datatables")
  expect_equal(table$x$data$`2000`, c(100, 10, 60))
  expect_false(table$x$options$paging)
  # the change in bold, green for a rise and red for a fall
  style <- paste(unlist(table$x$options), collapse = " ")
  expect_match(style, "#1E7B34", fixed = TRUE)
  expect_match(style, "#B3261E", fixed = TRUE)
  # compact rows by their padding: with a small line height the lines of a
  # long name would run into each other
  expect_match(table$x$container, "compact", fixed = TRUE)
  expect_no_match(style, "line-height", fixed = TRUE)
})
