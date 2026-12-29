# Get World Bank indicator values with the names as text

Gets the values of the World Development Indicators in long format, one
row per country, indicator and year:
[mfi](https://sedzinfo.github.io/golemworldbank/reference/mfi.md) with
the names of its countries and indicators as text.

## Usage

``` r
get_mfi_table()
```

## Value

data frame with 5 columns: `Country Code`, `Country Name` and
`Indicator Name` (character), `Year` (factor) and `value`

## Details

The package stores
[mfi](https://sedzinfo.github.io/golemworldbank/reference/mfi.md) with
these names as codes (factors), which keeps its file small enough for
GitHub without Git LFS and quick to load. The first call turns them back
into text, and the table stays in memory for the next calls. This is the
data of every tab of the app except the Pyramid.

## Examples

``` r
head(get_mfi_table())
#>   Country Code Country Name                                                Indicator Name Year     value
#> 1          ABW        Aruba Adolescent fertility rate (births per 1,000 women ages 15-19) 1960 44.732000
#> 2          ABW        Aruba            Age dependency ratio (% of working-age population) 1960 83.046159
#> 3          ABW        Aruba       Age dependency ratio, old (% of working-age population) 1960  5.229128
#> 4          ABW        Aruba     Age dependency ratio, young (% of working-age population) 1960 77.817030
#> 5          ABW        Aruba                          Aquaculture production (metric tons) 1960  0.000000
#> 6          ABW        Aruba                          Birth rate, crude (per 1,000 people) 1960 32.043000
```
