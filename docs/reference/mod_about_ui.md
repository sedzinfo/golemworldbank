# Build the About tab

Builds a static page: what the app shows, where the data comes from, the
acknowledgments, and the license and links of the package.

## Usage

``` r
mod_about_ui(id)
```

## Arguments

- id:

  module namespace id

## Value

`div` of Shiny UI elements

## Details

The page has no inputs, so it has no module server.

## Examples

``` r
shiny::fluidPage(golemworldbank:::mod_about_ui(id = "about"))
#> <div class="container-fluid">
#>   <div id="about-page" style="width: 100%; max-width: 860px; margin: 0 auto; padding: 1.5rem 1rem;">
#>     <h2>About</h2>
#>     <p>
#>       <strong>golemworldbank</strong>
#>        is an interactive application for exploring the development
#>        indicators of the World Bank: how one indicator changes over time across countries, how
#>        several indicators change for one country, population pyramids, ranked bar charts,
#>        scatterplots of two indicators, choropleth maps, the change between two years, and an
#>        index of every indicator with its definition.
#>     </p>
#>     <h3>Data</h3>
#>     <p>
#>       All the data comes from <a href="https://data.worldbank.org" target="_blank" rel="noopener">World Bank Open Data</a> (the World Development Indicators), published by the World Bank under the <a href="https://creativecommons.org/licenses/by/4.0/" target="_blank" rel="noopener">Creative Commons Attribution 4.0</a> license, except for six indicators: the arms imports, the arms exports and the four of
#>        military expenditure come from the Stockholm International Peace Research Institute
#>        (SIPRI), whose own <a href="https://www.sipri.org/about/terms-and-conditions" target="_blank" rel="noopener">terms and conditions</a> apply to them.
#>     </p>
#>     <p>
#>       The World Bank updates these figures about once a year; values missing from its data are
#>        missing from the charts too, except in the Barplot, which fills a gap in the years of a
#>        country with a straight line between the values around it, so that the country stays in
#>        the race. The app shows only countries, by their short names, and leaves out the regions
#>        and income groups. The definitions in the Index tab are the World Bank's own.
#>     </p>
#>     <h3>Acknowledgments</h3>
#>     <p>
#>       Thanks to the 
#>       <strong>World Bank</strong>
#>        for making its data open and free to reuse, and to 
#>       <strong>SIPRI</strong>
#>        for the data on arms and military expenditure: information from the
#>        Stockholm International Peace Research Institute (SIPRI) <a href="https://doi.org/10.55163/SAFC1241" target="_blank" rel="noopener">Arms Transfers Database</a> and <a href="https://doi.org/10.55163/CQGC9685" target="_blank" rel="noopener">Military Expenditure Database</a>.
#>     </p>
#>     <p>
#>       The app is built with <a href="https://shiny.posit.co/" target="_blank" rel="noopener">Shiny</a> and <a href="https://thinkr-open.github.io/golem/" target="_blank" rel="noopener">golem</a>; the charts are drawn with <a href="https://plotly.com/r/" target="_blank" rel="noopener">plotly</a> (whose world map uses the country borders of <a href="https://www.naturalearthdata.com/" target="_blank" rel="noopener">Natural Earth</a>), the tables with <a href="https://rstudio.github.io/DT/" target="_blank" rel="noopener">DT</a> (DataTables), and the data is prepared with <a href="https://dplyr.tidyverse.org/" target="_blank" rel="noopener">dplyr</a>. Thanks to their authors and to the R community.
#>     </p>
#>     <p>
#>       The borders and names of the countries are those of the World Bank and Natural Earth,
#>        and do not imply any judgment on the legal status of any territory.
#>     </p>
#>     <h3>License and source</h3>
#>     <p>
#>       golemworldbank is free software under the <a href="https://www.gnu.org/licenses/gpl-3.0.html" target="_blank" rel="noopener">GNU General Public License v3</a>.
#>        Source code: <a href="https://github.com/sedzinfo/golemworldbank" target="_blank" rel="noopener">github.com/sedzinfo/golemworldbank</a>; documentation: <a href="https://sedzinfo.github.io/golemworldbank/" target="_blank" rel="noopener">sedzinfo.github.io/golemworldbank</a>; issues and suggestions: <a href="https://github.com/sedzinfo/golemworldbank/issues" target="_blank" rel="noopener">the issues page</a>.
#>     </p>
#>     <p>Author and maintainer: Dimitrios Zacharatos.</p>
#>   </div>
#> </div>
```
