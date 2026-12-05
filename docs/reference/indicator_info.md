# Indicator topics and definitions

World Bank topic and definition of every indicator in
[mfi](https://sedzinfo.github.io/golemworldbank/reference/mfi.md), shown
in the Index tab.

## Usage

``` r
indicator_info
```

## Format

A data frame with 1,497 rows and 3 columns:

- Indicator Name:

  Indicator name, as in
  [mfi](https://sedzinfo.github.io/golemworldbank/reference/mfi.md).

- Topic:

  World Bank topic, e.g. "Health: Population: Structure".

- Definition:

  Short definition of the indicator.

## Source

World Bank Open Data (<https://data.worldbank.org>), WDISeries.csv.

## Examples

``` r
# \donttest{
head(indicator_info)
#>                                                                      Indicator Name                                Topic Definition
#> 1              Access to clean fuels and technologies for cooking (% of population) Environment: Energy production & use         NA
#> 2 Access to clean fuels and technologies for cooking, rural (% of rural population) Environment: Energy production & use         NA
#> 3 Access to clean fuels and technologies for cooking, urban (% of urban population) Environment: Energy production & use         NA
#> 4                                           Access to electricity (% of population) Environment: Energy production & use         NA
#> 5                              Access to electricity, rural (% of rural population) Environment: Energy production & use         NA
#> 6                              Access to electricity, urban (% of urban population) Environment: Energy production & use         NA
# }
```
