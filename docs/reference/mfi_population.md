# Population by age group and sex

The share of each five-year age group in the male and in the female
population, per country and year: the 34 indicators of
[mfi](https://sedzinfo.github.io/golemworldbank/reference/mfi.md) such
as "Population ages 40-44, male (% of male population)", with their age
group and sex in columns of their own. This is the data of the Pyramid
tab.

## Usage

``` r
mfi_population
```

## Format

A data frame with 486,948 rows and 7 columns:

- Country Name:

  Country name.

- Indicator Name:

  Indicator name, as in
  [mfi](https://sedzinfo.github.io/golemworldbank/reference/mfi.md).

- Year:

  Year of observation (factor).

- value:

  Percent of the male or of the female population.

- age:

  Age group (factor, "00-04" to "80+").

- unit:

  Unit of `value`: always "Percent".

- sex:

  "Male" or "Female".

## Source

World Development Indicators of the World Bank
(<https://data.worldbank.org>), under the CC BY 4.0 license
(<https://creativecommons.org/licenses/by/4.0/>).

## Examples

``` r
# \donttest{
head(mfi_population)
#>   Country Name                                         Indicator Name Year    value   age    unit    sex
#> 1        Aruba Population ages 00-04, female (% of female population) 1960 14.57218 00-04 Percent Female
#> 2        Aruba     Population ages 00-04, male (% of male population) 1960 15.63224 00-04 Percent   Male
#> 3        Aruba Population ages 05-09, female (% of female population) 1960 14.28213 05-09 Percent Female
#> 4        Aruba     Population ages 05-09, male (% of male population) 1960 15.23402 05-09 Percent   Male
#> 5        Aruba Population ages 10-14, female (% of female population) 1960 12.57050 10-14 Percent Female
#> 6        Aruba     Population ages 10-14, male (% of male population) 1960 12.77065 10-14 Percent   Male
# }
```
