# WDI Worldbank Visualizations

**[Open the live app](https://sedzinfo.shinyapps.io/golemworldbank/)** ·
[Help pages](https://sedzinfo.github.io/golemworldbank/reference/)

## What it does

A Shiny application, built as a
[golem](https://thinkr-open.github.io/golem/) package, for exploring
World Bank development indicators through interactive country
comparison, indicator comparison, population pyramid, ranked bar chart,
correlation scatter and choropleth map views, and tables of the
indicators that rose and fell between two years.

## Features

Each feature below is a Shiny module rendered as its own tab in the app:

- 📊 **Country Comparison**: plot one indicator’s value over time as one
  line per selected country
- 📈 **Indicator Comparison**: plot several indicators’ values over time
  for a single country
- 👥 **Pyramid**: animated population pyramid by age group and sex, for
  a selected country, over time
- 📉 **Barplot**: animated bar chart race of one indicator: the
  countries with the largest values, ranked again in every year
- 🔍 **Scatterplot**: animated bubble scatter correlating two
  indicators, bubble size by population, colored by region
- 🗺️ **Choropleth**: animated choropleth map of one indicator by
  country, over time
- 🔺 **Change (%)**: tables of the indicators that rose and fell for a
  country between two years, by percent change
- 📋 **Index**: searchable table listing every indicator name available
  in the data
- ℹ️ **About**: what the app shows, the source and license of the data,
  and the acknowledgments

## Installation

### 1. Install R

Download R from [CRAN](https://cran.r-project.org/), for Windows, macOS
or Linux, and run the installer.

### 2. Install RStudio or Positron

An editor makes R easier to use. It is optional, and both are free, from
Posit:

- [RStudio Desktop](https://posit.co/download/rstudio-desktop/)
- [Positron](https://positron.posit.co/download.html), which also runs
  Python

### 3. Install golemworldbank

Run one of these in RStudio, Positron or the R console. Each one also
installs the packages golemworldbank needs.

#### From R-universe (recommended)

``` r
install.packages(
  "golemworldbank",
  repos = c("https://sedzinfo.r-universe.dev", "https://cloud.r-project.org")
)
```

[R-universe](https://sedzinfo.r-universe.dev/golemworldbank) builds
golemworldbank from this repository after every change, ready to install
on Windows, macOS and Linux, and CRAN provides the packages it needs.

#### From GitHub

``` r
install.packages("pak")   # once
pak::pak("sedzinfo/golemworldbank")
```

#### From the release tarball

The [latest
release](https://github.com/sedzinfo/golemworldbank/releases/tag/latest)
has the source tarball and the PDF manual, rebuilt from `main` on every
change:

``` r
install.packages("pak")   # once
pak::pak("url::https://github.com/sedzinfo/golemworldbank/releases/download/latest/golemworldbank_0.0.1.tar.gz")
```

#### From a clone of the repository

**1. Install [Git](https://git-scm.com/downloads)**, once per computer.

**2. Clone the repository:**

``` bash
git clone https://github.com/sedzinfo/golemworldbank.git
```

**3. Install the package from the clone:**

``` r
install.packages("pak")   # once
pak::local_install("path/to/golemworldbank")
```

To update it later, run `git pull` in the clone, and install again.

## Usage

    library(golemworldbank)
    run_app()

## Screenshots

![Country Comparison tab](reference/figures/worldbank1.png)![Indicator
Comparison tab](reference/figures/worldbank2.png)![Pyramid
tab](reference/figures/worldbank3.png)![Barplot
tab](reference/figures/worldbank4.png)![Scatterplot
tab](reference/figures/worldbank5.png)![Choropleth
tab](reference/figures/worldbank6.png)![Change (%)
tab](reference/figures/worldbank7.png)![Index
tab](reference/figures/worldbank8.png)

## Update data

In order to update the data: 1. download
[WDI_CSV.zip](https://databank.worldbank.org/data/download/WDI_CSV.zip)
(about 280 MB) into `data-raw/`: the raw World Bank files are kept out
of the repository (they are over GitHub’s 100 MB file limit) 2. run
`data-raw/financial_indicators.R`, with
`Rscript data-raw/financial_indicators.R` or from RStudio or Positron.
It takes about 5 minutes and prints the indicators that are not under CC
BY 4.0: check that the [Acknowledgments](#acknowledgments) and the About
tab credit their source 3. run the generate_package.R script

The data updates almost yearly so there is no need for frequent updates

## Data

The package ships four lazy-loaded datasets, sourced from [World Bank
Open Data](https://data.worldbank.org):

- `mfi` — long-format indicator values, one row per
  country/indicator/year (`Country Code`, `Country Name`,
  `Indicator Name`, `Year`, `value`), with the names of the countries
  and indicators stored as codes to keep the file small;
  [`get_mfi_table()`](https://sedzinfo.github.io/golemworldbank/reference/get_mfi_table.md)
  gives it with the names as text, as the app uses it.
- `mfi_population` — the share of each five-year age group in the male
  and in the female population, in percent, in long format, used by the
  Pyramid tab.
- `country_code` — country/region reference metadata (region, income
  group, and other World Bank classifications), used to join region info
  in the Scatterplot tab.
- `indicator_info` — the World Bank topic and definition of every
  indicator in `mfi`, shown in the Index tab.

Full column-level documentation is available via
[`?mfi`](https://sedzinfo.github.io/golemworldbank/reference/mfi.md),
[`?get_mfi_table`](https://sedzinfo.github.io/golemworldbank/reference/get_mfi_table.md),
[`?mfi_population`](https://sedzinfo.github.io/golemworldbank/reference/mfi_population.md),
[`?country_code`](https://sedzinfo.github.io/golemworldbank/reference/country_code.md),
and
[`?indicator_info`](https://sedzinfo.github.io/golemworldbank/reference/indicator_info.md).

## Acknowledgments

The data comes from the [World Development
Indicators](https://datatopics.worldbank.org/world-development-indicators/)
of the World Bank, published under the [Creative Commons Attribution
4.0](https://creativecommons.org/licenses/by/4.0/) license.
golemworldbank puts it in long format, uses the short names of the
countries, and leaves out the missing values and the regions and income
groups, such as “World”.

Six indicators are not under that license: the arms imports, the arms
exports and the four of military expenditure. They are information from
the Stockholm International Peace Research Institute (SIPRI) [Arms
Transfers Database](https://doi.org/10.55163/SAFC1241) and [Military
Expenditure Database](https://doi.org/10.55163/CQGC9685). SIPRI’s [terms
and conditions](https://www.sipri.org/about/terms-and-conditions) apply
to them, and commercial use needs a license from SIPRI.

Thanks to the World Bank and SIPRI for the data, and to the authors of
Shiny, golem, plotly, DT and dplyr.

------------------------------------------------------------------------

[![R-universe](https://sedzinfo.r-universe.dev/golemworldbank/badges/version)](https://sedzinfo.r-universe.dev/golemworldbank)
![Stars](https://img.shields.io/github/stars/sedzinfo/golemworldbank)![Watchers](https://img.shields.io/github/watchers/sedzinfo/golemworldbank)![Repo
Size](https://img.shields.io/github/repo-size/sedzinfo/golemworldbank)![Open
Issues](https://img.shields.io/github/issues/sedzinfo/golemworldbank)![Forks](https://img.shields.io/github/forks/sedzinfo/golemworldbank)![Last
Commit](https://img.shields.io/github/last-commit/sedzinfo/golemworldbank)![Contributors](https://img.shields.io/github/contributors/sedzinfo/golemworldbank)![License](https://img.shields.io/github/license/sedzinfo/golemworldbank)![Workflow
Status](https://img.shields.io/github/actions/workflow/status/sedzinfo/golemworldbank/build-tarball.yml)![R-CMD-check](https://github.com/sedzinfo/golemworldbank/actions/workflows/R-CMD-check.yaml/badge.svg)
