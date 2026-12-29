# World Bank indicator values

The values of the World Development Indicators in long format, one row
per country, indicator and year: 217 countries, 1,497 indicators, the
years 1960 to 2025. Regions and income groups (such as "World") are not
included, and neither are missing values. This is the data of every tab
except the Pyramid.

The names of the countries and indicators are stored as codes (factors),
which keeps the file small enough for GitHub without Git LFS and quick
to load;
[`get_mfi_table()`](https://sedzinfo.github.io/golemworldbank/reference/get_mfi_table.md)
gives the table with them as text, as the app uses it.

## Usage

``` r
mfi
```

## Format

A data frame with 7,510,137 rows and 5 columns:

- Country Code:

  Three-letter World Bank code of the country, e.g. "GRC" (factor).

- Country Name:

  Country name, e.g. "Greece", the `Short Name` of
  [country_code](https://sedzinfo.github.io/golemworldbank/reference/country_code.md)
  (factor).

- Indicator Name:

  Indicator name, e.g. "Population, total" (factor).

- Year:

  Year of observation (factor).

- value:

  Value of the indicator for that country and year.

## Source

World Development Indicators of the World Bank
(<https://data.worldbank.org>), under the CC BY 4.0 license
(<https://creativecommons.org/licenses/by/4.0/>). The arms imports, the
arms exports and the four indicators of military expenditure come from
the Stockholm International Peace Research Institute (SIPRI,
<https://www.sipri.org/databases>), whose terms and conditions apply to
them (<https://www.sipri.org/about/terms-and-conditions>).

## Examples

``` r
# \donttest{
head(mfi)
#>   Country Code Country Name                                                Indicator Name Year     value
#> 1          ABW        Aruba Adolescent fertility rate (births per 1,000 women ages 15-19) 1960 44.732000
#> 2          ABW        Aruba            Age dependency ratio (% of working-age population) 1960 83.046159
#> 3          ABW        Aruba       Age dependency ratio, old (% of working-age population) 1960  5.229128
#> 4          ABW        Aruba     Age dependency ratio, young (% of working-age population) 1960 77.817030
#> 5          ABW        Aruba                          Aquaculture production (metric tons) 1960  0.000000
#> 6          ABW        Aruba                          Birth rate, crude (per 1,000 people) 1960 32.043000
# }
```
