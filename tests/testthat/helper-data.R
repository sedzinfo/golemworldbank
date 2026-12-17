# Small data shaped like the data of the package, so that most tests run
# without the 7.5 million rows of mfi

country_codes <- c(
  Greece = "GRC",
  Bulgaria = "BGR",
  Cyprus = "CYP",
  `Korea, Dem. People's Rep.` = "PRK",
  `Euro area` = "EMU"
)

# rows of get_mfi_table(): the years are a factor with a level that no row uses,
# as in mfi
make_rows <- function(country, indicator, years, values,
                      year_levels = c("2019", "2020", "2021", "2022")) {
  rows <- data.frame(
    `Country Code` = unname(country_codes[country]),
    `Country Name` = country,
    `Indicator Name` = indicator,
    Year = factor(years, levels = year_levels),
    value = values,
    check.names = FALSE
  )
  return(rows)
}

years <- c("2020", "2021", "2022")
north_korea <- "Korea, Dem. People's Rep."
gdp <- "GDP (current US$)"
adult_mortality <- "Mortality rate, adult, male (per 1,000 male adults)"
infant_mortality <- "Mortality rate, infant (per 1,000 live births)"

small_mfi <- rbind(
  make_rows("Greece", "Population, total", years, c(10.70, 10.57, 10.43) * 1e6),
  make_rows("Bulgaria", "Population, total", years, c(6.93, 6.88, 6.47) * 1e6),
  make_rows("Cyprus", "Population, total", years, c(1.24, 1.24, 1.25) * 1e6),
  make_rows(north_korea, "Population, total", years, c(25.9, 26, 26.1) * 1e6),
  # Greece has no GDP for 2021, which the bar race fills in, and Cyprus
  # starts in 2021
  make_rows("Greece", gdp, c("2020", "2022"), c(189, 219) * 1e9),
  make_rows("Bulgaria", gdp, years, c(70, 84, 90) * 1e9),
  make_rows("Cyprus", gdp, c("2021", "2022"), c(28, 29) * 1e9),
  make_rows("Greece", "Population, female", years, c(5.48, 5.42, 5.35) * 1e6),
  make_rows("Greece", "Population, male", years, c(5.22, 5.15, 5.08) * 1e6),
  make_rows("Greece", adult_mortality, years, c(98, 104, 101)),
  make_rows("Bulgaria", adult_mortality, years, c(221, 247, 228)),
  make_rows("Cyprus", adult_mortality, years, c(71, 75, 72)),
  make_rows(north_korea, adult_mortality, years, c(190, 192, 188)),
  make_rows("Greece", infant_mortality, years, c(3.5, 3.4, 3.3)),
  make_rows("Bulgaria", infant_mortality, years, c(5.1, 5.0, 4.8)),
  make_rows("Cyprus", infant_mortality, years, c(2.1, 2.0, 2.0)),
  make_rows(north_korea, infant_mortality, years, c(11.2, 10.9, 10.6))
)

# the World Bank names North Korea differently in country_code, but the
# Scatterplot finds its region by the code; the region of an aggregate is empty
small_country_code <- data.frame(
  `Country Code` = c("GRC", "BGR", "CYP", "PRK", "EMU"),
  `Short Name` = c(
    "Greece", "Bulgaria", "Cyprus", "Dem. People's Rep. Korea", "Euro area"
  ),
  Region = c(rep("Europe & Central Asia", 3), "East Asia & Pacific", ""),
  check.names = FALSE
)

small_indicator_info <- data.frame(
  `Indicator Name` = c(gdp, "Population, total", adult_mortality),
  Topic = c(
    "Economic Policy & Debt: National accounts",
    "Health: Population: Structure",
    "Health: Mortality"
  ),
  Definition = c(
    "Gross domestic product at purchaser's prices.",
    "All residents regardless of legal status or citizenship.",
    "Probability of dying between the ages of 15 and 60."
  ),
  check.names = FALSE
)

# mfi_population for Greece: three age groups, two years
small_population <- expand.grid(
  age = factor(c("00-04", "05-09", "10-14")),
  sex = c("Female", "Male"),
  Year = factor(c("2021", "2022"), levels = c("2020", "2021", "2022")),
  stringsAsFactors = FALSE
)
small_population$`Country Name` <- "Greece"
small_population$`Indicator Name` <- paste0(
  "Population ages ", small_population$age, ", ",
  tolower(small_population$sex), " (% of ", tolower(small_population$sex),
  " population)"
)
small_population$unit <- "Percent"
small_population$value <- c(
  4.1, 4.6, 5.0, 4.4, 4.9, 5.3,
  4.0, 4.5, 5.0, 4.3, 4.8, 5.2
)

# values of Greece and Bulgaria in 2000 and 2020, for the Change (%) tab:
# increases and a decrease, a percentage, rates of change ("annual %",
# "% change", "growth"), a change of sign, a value of 0 in 2000, a value that
# did not change, and one with a value in 2000 only
co2 <- paste(
  "Carbon dioxide (CO2) emissions (total) excluding LULUCF",
  "(% change from 1990)"
)
change_indicators <- c(
  gdp, "Exports of goods and services (current US$)",
  "Urban population (% of total population)", "Population, total",
  "Inflation, consumer prices (annual %)", "Population growth (annual %)",
  co2, "Net migration", "Battle-related deaths (number of people)",
  "Forest area (sq. km)"
)
change_years <- c("2000", "2010", "2020")
change_mfi <- rbind(
  make_rows(
    country = "Greece", indicator = change_indicators, years = "2000",
    values = c(100, 10, 60, 200, 2, 1, 10, -100, 0, 30),
    year_levels = change_years
  ),
  make_rows(
    country = "Greece", indicator = change_indicators, years = "2020",
    values = c(150, 12, 66, 190, 4, 0.5, 20, 50, 5, 30),
    year_levels = change_years
  ),
  make_rows(
    country = "Greece", indicator = "Access to electricity (% of population)",
    years = "2000", values = 99, year_levels = change_years
  ),
  # Bulgaria's values must stay out of the tables of Greece
  make_rows(
    country = "Bulgaria", indicator = change_indicators, years = "2000",
    values = 7, year_levels = change_years
  ),
  make_rows(
    country = "Bulgaria", indicator = change_indicators, years = "2020",
    values = 8, year_levels = change_years
  )
)
