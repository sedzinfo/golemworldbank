test_that("get_mfi_table() gives the names as text and keeps the table", {
  table <- get_mfi_table()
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
  expect_identical(get_mfi_table(), table)
  expect_identical(memory$mfi, table)
})

test_that("get_dataset() gives the datasets of the package", {
  expect_identical(get_dataset(name = "mfi"), mfi)
  expect_identical(get_dataset(name = "mfi_population"), mfi_population)
  expect_identical(get_dataset(name = "country_code"), country_code)
  expect_identical(get_dataset(name = "indicator_info"), indicator_info)
})

test_that("the code doesn't get its data with golemworldbank::", {
  # renv would list the package as a dependency of itself, and
  # rsconnect::writeManifest() and rsconnect::deployApp() would stop
  functions <- Filter(
    is.function,
    as.list(asNamespace("golemworldbank"), all.names = TRUE)
  )
  expect_gt(length(functions), 0)
  code <- unlist(lapply(functions, deparse))
  expect_false(any(grepl("golemworldbank::", code, fixed = TRUE)))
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

test_that("the countries have the short names of country_code", {
  short_name <- country_code$`Short Name`[
    match(levels(mfi$`Country Code`), country_code$`Country Code`)
  ]
  expect_setequal(levels(mfi$`Country Name`), short_name)
  # each at its own code, in every row
  expect_equal(
    as.integer(mfi$`Country Name`),
    match(short_name, levels(mfi$`Country Name`))[
      as.integer(mfi$`Country Code`)
    ]
  )
  expect_true(all(mfi_population$`Country Name` %in% short_name))
})

test_that("the Index tab has the topic and definition of every indicator", {
  info <- indicator_info[
    match(levels(mfi$`Indicator Name`), indicator_info$`Indicator Name`),
  ]
  expect_false(anyNA(info$Topic))
  expect_true(all(nzchar(info$Topic)))
  # the short definition, or the long one when the World Bank gives no short
  # one (the November 2026 data has none)
  expect_false(anyNA(info$Definition))
  expect_true(all(nzchar(trimws(info$Definition))))
})

test_that("the Pyramid shows the share of each age group, by sex", {
  expect_setequal(unique(mfi_population$sex), c("Female", "Male"))
  expect_equal(unique(mfi_population$unit), "Percent")
  expect_s3_class(mfi_population$age, "factor")
  # every five-year age group, from 00-04 to 80+
  expect_equal(
    levels(mfi_population$age),
    c(sprintf("%02d-%02d", seq(0, 75, by = 5), seq(4, 79, by = 5)), "80+")
  )
  expect_true(all(mfi_population$value >= 0 & mfi_population$value <= 100))
  indicators <- unique(mfi_population$`Indicator Name`)
  expect_true(all(indicators %in% levels(mfi$`Indicator Name`)))
})

test_that("the age groups of a country, year and sex add up to 100%", {
  groups <- interaction(
    mfi_population$`Country Name`, mfi_population$Year, mfi_population$sex,
    drop = TRUE
  )
  # each country, year and sex has every age group, once
  key <- as.integer(groups) * 100 + as.integer(mfi_population$age)
  expect_equal(anyDuplicated(key), 0)
  expect_true(all(table(groups) == nlevels(mfi_population$age)))
  # a missing age group would leave a gap in the pyramid: the shares would add
  # up to less than 100%
  total <- tapply(mfi_population$value, groups, sum)
  expect_true(all(abs(total - 100) < 0.1))
})

test_that("the Scatterplot shows North Korea", {
  # its region is found by the code, not by the name
  korea <- as.character(unique(mfi$`Country Name`[mfi$`Country Code` == "PRK"]))
  built <- plotly::plotly_build(plot_cor(
    mfi = get_mfi_table(),
    country_code = country_code,
    indicator1 = "Mortality rate, adult, male (per 1,000 male adults)",
    indicator2 = "Mortality rate, infant (per 1,000 live births)",
    font_style = font_style
  ))$x
  countries <- unlist(lapply(built$frames, function(frame) {
    return(lapply(frame$data, `[[`, "ids"))
  }))
  expect_true(korea %in% countries)
})
