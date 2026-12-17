# Get World Bank indicator values with the names as text

Gets the values of the World Development Indicators in long format, one
row per country, indicator and year:
[mfi](https://sedzinfo.github.io/golemworldbank/reference/mfi.md) with
the names of its countries and indicators as text. The package stores
[mfi](https://sedzinfo.github.io/golemworldbank/reference/mfi.md) with
these names as codes (factors), which keeps its file small enough for
GitHub without Git LFS and quick to load; this turns them back into text
the first time it is called, and keeps the table in memory for the next
calls. This is the data of every tab of the app except the Pyramid.

## Usage

``` r
get_mfi_table()
```

## Value

A data frame with 5 columns: `Country Code`, `Country Name` and
`Indicator Name` (character), `Year` (factor) and `value`.

## Examples

``` r
head(get_mfi_table())
#>   Country Code Country Name                                         Indicator Name Year        value
#> 1          ABW        Aruba                          Population ages 15-64, female 1960 15424.000000
#> 2          ABW        Aruba Population ages 15-64, female (% of female population) 1960    55.230695
#> 3          ABW        Aruba     Population ages 25-29, male (% of male population) 1960     6.602952
#> 4          ABW        Aruba Population ages 30-34, female (% of female population) 1960     6.142911
#> 5          ABW        Aruba     Population ages 30-34, male (% of male population) 1960     5.699098
#> 6          ABW        Aruba Population ages 35-39, female (% of female population) 1960     5.072243
```
