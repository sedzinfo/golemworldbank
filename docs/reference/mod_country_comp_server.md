# Run the Country Comparison tab server

Offers the indicators that have a value for at least one of the picked
countries, in alphabetical order, and draws
[`plot_country_comp()`](https://sedzinfo.github.io/golemworldbank/reference/plot_country_comp.md).

## Usage

``` r
mod_country_comp_server(id, mfi)
```

## Arguments

- id:

  module namespace id, must match the id used in
  [`mod_country_comp_ui()`](https://sedzinfo.github.io/golemworldbank/reference/mod_country_comp_ui.md)

- mfi:

  data frame of World Bank indicator values in long format, with the
  columns `Country Name`, `Indicator Name`, `Year` and `value`

## Value

none; called for its side effect of registering the module server

## Details

The picked indicator stays picked when the countries change.

## Examples

``` r
if (FALSE) { # interactive()
# the module on a page of its own
ui <- shiny::fluidPage(
  golemworldbank:::mod_country_comp_ui(id = "country_comp")
)
server <- function(input, output, session) {
  golemworldbank:::mod_country_comp_server(
    id = "country_comp",
    mfi = get_mfi_table()
  )
}
shiny::shinyApp(ui = ui, server = server)
}
```
