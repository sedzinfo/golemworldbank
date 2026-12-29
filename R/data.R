##########################################################################################
# WORLD BANK INDICATOR VALUES
##########################################################################################
#' @title World Bank indicator values
#' @description The values of the World Development Indicators in long format, one row
#' per country, indicator and year: 217 countries, 1,497 indicators, the years
#' 1960 to 2025. Regions and income groups (such as "World") are not included,
#' and neither are missing values. This is the data of every tab except the
#' Pyramid.
#'
#' The names of the countries and indicators are stored as codes (factors),
#' which keeps the file small enough for GitHub without Git LFS and quick to
#' load; [get_mfi_table()] gives the table with them as text, as the app uses it.
#' @format A data frame with 7,510,137 rows and 5 columns:
#' \describe{
#'   \item{Country Code}{Three-letter World Bank code of the country, e.g. "GRC" (factor).}
#'   \item{Country Name}{Country name, e.g. "Greece", the `Short Name` of [country_code]
#'   (factor).}
#'   \item{Indicator Name}{Indicator name, e.g. "Population, total" (factor).}
#'   \item{Year}{Year of observation (factor).}
#'   \item{value}{Value of the indicator for that country and year.}
#' }
#' @source World Development Indicators of the World Bank
#' (\url{https://data.worldbank.org}), under the CC BY 4.0 license
#' (\url{https://creativecommons.org/licenses/by/4.0/}). The arms imports, the arms exports
#' and the four indicators of military expenditure come from the Stockholm International
#' Peace Research Institute (SIPRI, \url{https://www.sipri.org/databases}), whose terms and
#' conditions apply to them (\url{https://www.sipri.org/about/terms-and-conditions}).
#' @examples
#' \donttest{
#' head(mfi)
#' }
"mfi"
##########################################################################################
# POPULATION BY AGE GROUP AND SEX
##########################################################################################
#' @title Population by age group and sex
#' @description The share of each five-year age group in the male and in the female
#' population, per country and year: the 34 indicators of [mfi] such as
#' "Population ages 40-44, male (% of male population)", with their age group
#' and sex in columns of their own. This is the data of the Pyramid tab.
#' @format A data frame with 486,948 rows and 7 columns:
#' \describe{
#'   \item{Country Name}{Country name.}
#'   \item{Indicator Name}{Indicator name, as in [mfi].}
#'   \item{Year}{Year of observation (factor).}
#'   \item{value}{Percent of the male or of the female population.}
#'   \item{age}{Age group (factor, "00-04" to "80+").}
#'   \item{unit}{Unit of `value`: always "Percent".}
#'   \item{sex}{"Male" or "Female".}
#' }
#' @source World Development Indicators of the World Bank
#' (\url{https://data.worldbank.org}), under the CC BY 4.0 license
#' (\url{https://creativecommons.org/licenses/by/4.0/}).
#' @examples
#' \donttest{
#' head(mfi_population)
#' }
"mfi_population"
##########################################################################################
# COUNTRY AND REGION REFERENCE TABLE
##########################################################################################
#' @title Country and region reference table
#' @description The World Bank metadata of each country and aggregate: its names, region,
#' income group and statistical practices. The app uses `Region` (empty for the
#' aggregates), matched to [mfi] by `Country Code`, to color the bubbles of the
#' Scatterplot tab by region.
#' @format A data frame with 265 rows and 31 columns, including
#' `Country Code`, `Short Name`, `Table Name`, `Long Name`, `Region`, and
#' `Income Group`.
#' @source World Development Indicators of the World Bank
#' (\url{https://data.worldbank.org}), under the CC BY 4.0 license
#' (\url{https://creativecommons.org/licenses/by/4.0/}).
#' @examples
#' \donttest{
#' head(country_code)
#' }
"country_code"
##########################################################################################
# INDICATOR TOPICS AND DEFINITIONS
##########################################################################################
#' @title Indicator topics and definitions
#' @description World Bank topic and definition of every indicator in [mfi], shown in the
#' Index tab.
#' @format A data frame with 1,497 rows and 3 columns:
#' \describe{
#'   \item{Indicator Name}{Indicator name, as in [mfi].}
#'   \item{Topic}{World Bank topic, e.g. "Health: Population: Structure".}
#'   \item{Definition}{Short definition of the indicator, or the long one when
#'   the World Bank gives no short one.}
#' }
#' @source WDISeries.csv in the World Development Indicators of the World Bank
#' (\url{https://data.worldbank.org}), under the licenses given in [mfi].
#' @examples
#' \donttest{
#' head(indicator_info)
#' }
"indicator_info"
