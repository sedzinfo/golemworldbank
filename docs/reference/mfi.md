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

  Country name, e.g. "Greece" (factor).

- Indicator Name:

  Indicator name, e.g. "Population, total" (factor).

- Year:

  Year of observation (factor).

- value:

  Value of the indicator for that country and year.

## Source

World Bank Open Data (<https://data.worldbank.org>).

## Examples

``` r
# \donttest{
head(mfi)
#>   Country Code Country Name                                         Indicator Name Year        value
#> 1          ABW        Aruba                          Population ages 15-64, female 1960 15424.000000
#> 2          ABW        Aruba Population ages 15-64, female (% of female population) 1960    55.230695
#> 3          ABW        Aruba     Population ages 25-29, male (% of male population) 1960     6.602952
#> 4          ABW        Aruba Population ages 30-34, female (% of female population) 1960     6.142911
#> 5          ABW        Aruba     Population ages 30-34, male (% of male population) 1960     5.699098
#> 6          ABW        Aruba Population ages 35-39, female (% of female population) 1960     5.072243
# }
```
