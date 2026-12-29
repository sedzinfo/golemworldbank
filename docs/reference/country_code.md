# Country and region reference table

The World Bank metadata of each country and aggregate: its names,
region, income group and statistical practices. The app uses `Region`
(empty for the aggregates), matched to
[mfi](https://sedzinfo.github.io/golemworldbank/reference/mfi.md) by
`Country Code`, to color the bubbles of the Scatterplot tab by region.

## Usage

``` r
country_code
```

## Format

A data frame with 265 rows and 31 columns, including `Country Code`,
`Short Name`, `Table Name`, `Long Name`, `Region`, and `Income Group`.

## Source

World Development Indicators of the World Bank
(<https://data.worldbank.org>), under the CC BY 4.0 license
(<https://creativecommons.org/licenses/by/4.0/>).

## Examples

``` r
# \donttest{
head(country_code)
#>   Country Code                  Short Name                  Table Name                    Long Name 2-alpha code  Currency Unit
#> 1          ABW                       Aruba                       Aruba                        Aruba           AW  Aruban florin
#> 2          AFE Africa Eastern and Southern Africa Eastern and Southern  Africa Eastern and Southern           ZH           <NA>
#> 3          AFG                 Afghanistan                 Afghanistan Islamic State of Afghanistan           AF Afghan afghani
#> 4          AFW  Africa Western and Central  Africa Western and Central   Africa Western and Central           ZI           <NA>
#> 5          AGO                      Angola                      Angola  People's Republic of Angola           AO Angolan kwanza
#> 6          ALB                     Albania                     Albania          Republic of Albania           AL   Albanian lek
#>                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        Special Notes
#> 1                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               <NA>
#> 2                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 26 countries, stretching from the Red Sea in the North to the Cape of Good Hope in the South (https://www.worldbank.org/en/region/afr/eastern-and-southern-africa)
#> 3 The reporting period for national accounts data is designated as either calendar year basis (CY) or fiscal year basis (FY). For this country, it is fiscal year-based (fiscal year-end: March 20). Also, an estimate (PA.NUS.ATLS) of the exchange rate covers the same period and thus differs from the official exchange rate (CY).\n\nIn addition, the World Bank systematically assesses the appropriateness of official exchange rates as conversion factors. In this country, multiple or dual exchange rate activity exists and must be accounted for appropriately in underlying statistics. An alternative estimate (“alternative conversion factor” - PA.NUS.ATLS) is thus calculated as a weighted average of the different exchange rates in use in the country. Doing so better reflects economic reality and leads to more accurate cross-country comparisons and country classifications by income level. For this country, this applies to the period 1960-2006. Alternative conversion factors are used in the Atlas methodology and elsewhere in World Development Indicators as single-year conversion factors.
#> 4                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                22 countries, stretching from the westernmost point of Africa, across the equator, and partly along the Atlantic Ocean till the Republic of Congo in the South (https://www.worldbank.org/en/region/afr/western-and-central-africa)
#> 5                                                                                                                                                                                                                                                                                                                                                       The World Bank systematically assesses the appropriateness of official exchange rates as conversion factors. In this country, multiple or dual exchange rate activity exists and must be accounted for appropriately in underlying statistics. An alternative estimate (“alternative conversion factor” - PA.NUS.ATLS) is thus calculated as a weighted average of the different exchange rates in use in the country. Doing so better reflects economic reality and leads to more accurate cross-country comparisons and country classifications by income level. For this country, this applies to the period 1994-2025. Alternative conversion factors are used in the Atlas methodology and elsewhere in World Development Indicators as single-year conversion factors.
#> 6                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               <NA>
#>                       Region        Income Group WB-2 code                        National accounts base year National accounts reference year               SNA price valuation Lending category
#> 1  Latin America & Caribbean         High income        AW                                               2013                               NA Value added at basic prices (VAB)             <NA>
#> 2                       <NA>                <NA>        ZH                                               <NA>                               NA                                 0             <NA>
#> 3 Middle East & North Africa          Low income        AF                                               2016                               NA Value added at basic prices (VAB)              IDA
#> 4                       <NA>                <NA>        ZI                                               <NA>                               NA                                 0             <NA>
#> 5         Sub-Saharan Africa Lower middle income        AO                                               2015                               NA Value added at basic prices (VAB)             IBRD
#> 6      Europe & Central Asia Upper middle income        AL Original chained constant price data are rescaled.                             2020 Value added at basic prices (VAB)             IBRD
#>   Other groups                                   System of National Accounts Alternative conversion factor PPP survey year Balance of Payments Manual in use External debt Reporting status
#> 1         <NA> Country uses the 1993 System of National Accounts methodology                            NA              NA                              BPM6                           <NA>
#> 2         <NA>                                                          <NA>                            NA              NA                              <NA>                           <NA>
#> 3         HIPC Country uses the 2008 System of National Accounts methodology                            NA              NA                              BPM6                       Estimate
#> 4         <NA>                                                          <NA>                            NA              NA                              <NA>                           <NA>
#> 5         <NA> Country uses the 2008 System of National Accounts methodology                            NA              NA                              BPM6                         Actual
#> 6         <NA> Country uses the 2008 System of National Accounts methodology                            NA              NA                              BPM6                         Actual
#>        System of trade   Government Accounting concept                     IMF data dissemination standard Latest population census                               Latest household survey
#> 1 General trade system                            <NA> Enhanced General Data Dissemination System (e-GDDS)          2020 (expected)                                                  <NA>
#> 2                 <NA>                            <NA>                                                <NA>                     <NA>                                                  <NA>
#> 3 General trade system Consolidated central government Enhanced General Data Dissemination System (e-GDDS)                     1979           Multiple Indicator Cluster Survey 2022-2023
#> 4                 <NA>                            <NA>                                                <NA>                     <NA>                                                  <NA>
#> 5 General trade system    Budgetary central government Enhanced General Data Dissemination System (e-GDDS)                     2014 Inquérito de Indicadores Múltiplos e de Saúde 2015-16
#> 6 Special trade system Consolidated central government Enhanced General Data Dissemination System (e-GDDS)                     2023             Demographic and Health Survey 2017 - 2018
#>        Source of most recent Income and expenditure data Vital registration complete Latest agricultural census Latest industrial data Latest trade data Latest water withdrawal data
#> 1                                                   <NA>                         Yes                         NA                     NA              2018                           NA
#> 2                                                   <NA>                        <NA>                         NA                     NA                NA                           NA
#> 3             Integrated household survey (IHS), 2016/17                        <NA>                       2003                     NA              2018                           NA
#> 4                                                   <NA>                        <NA>                         NA                     NA                NA                           NA
#> 5             Integrated household survey (IHS), 2008/09                        <NA>                       2023                     NA              2018                           NA
#> 6 Living Standards Measurement Study Survey (LSMS), 2012                         Yes                       2020                   2013              2018                           NA
# }
```
