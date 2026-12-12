test_that("mfi_table() gives the names as text and keeps the table", {
  table <- mfi_table()
  expect_named(
    table,
    c("Country Code", "Country Name", "Indicator Name", "Year", "value")
  )
  for (column in c("Country Code", "Country Name", "Indicator Name")) {
    expect_type(table[[column]], "character")
    expect_equal(table[[column]], as.character(mfi[[column]]))
  }
  expect_s3_class(table$Year, "factor")
  expect_equal(table$value, mfi$value)
  # the next calls give the table kept in memory
  expect_identical(mfi_table(), table)
  expect_identical(memory$mfi, table)
})

test_that("mfi has one value per country, indicator and year", {
  expect_false(anyNA(mfi$value))
  # the three codes as one number: duplicated() on a data frame of 7.5
  # million rows is slow
  country <- as.numeric(mfi$`Country Code`)
  indicator <- as.numeric(mfi$`Indicator Name`)
  year <- as.numeric(mfi$Year)
  key <- (country * nlevels(mfi$`Indicator Name`) + indicator) *
    nlevels(mfi$Year) + year
  expect_equal(anyDuplicated(key), 0)
  # the years run from 1960, without a gap
  expect_equal(
    levels(mfi$Year),
    as.character(seq(1960, length.out = nlevels(mfi$Year)))
  )
})

test_that("mfi has countries only, not regions or income groups", {
  # country_code leaves the region of an aggregate, such as World, empty
  region <- country_code$Region[
    match(levels(mfi$`Country Code`), country_code$`Country Code`)
  ]
  expect_false(anyNA(region))
  expect_true(all(nzchar(region)))
})

test_that("the Index tab has the topic of every indicator", {
  info <- indicator_info[
    match(levels(mfi$`Indicator Name`), indicator_info$`Indicator Name`),
  ]
  expect_false(anyNA(info$Topic))
  expect_true(all(nzchar(info$Topic)))
})

test_that("the Pyramid shows the share of each age group, by sex", {
  expect_setequal(unique(mfi_population$sex), c("Female", "Male"))
  expect_equal(unique(mfi_population$unit), "Percent")
  expect_s3_class(mfi_population$age, "factor")
  expect_equal(levels(mfi_population$age)[1], "00-04")
  expect_equal(tail(levels(mfi_population$age), 1), "80+")
  expect_true(all(mfi_population$value >= 0 & mfi_population$value <= 100))
  indicators <- unique(mfi_population$`Indicator Name`)
  expect_true(all(indicators %in% levels(mfi$`Indicator Name`)))
})

test_that("the Scatterplot finds the region of nearly every country", {
  # by the name of the country: one named differently in country_code, such
  # as North Korea, has no region there
  with_region <- country_code$`Short Name`[country_code$Region != ""]
  expect_gt(mean(levels(mfi$`Country Name`) %in% with_region), 0.95)
})
