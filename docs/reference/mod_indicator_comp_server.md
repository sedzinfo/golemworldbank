# Run the Indicator Comparison tab server

Offers the indicators that have a value for the picked country, in
alphabetical order, and draws
[`plot_indicator_comp()`](https://sedzinfo.github.io/golemworldbank/reference/plot_indicator_comp.md).

## Usage

``` r
mod_indicator_comp_server(id, mfi)
```

## Arguments

- id:

  module namespace id, must match the id used in
  [`mod_indicator_comp_ui()`](https://sedzinfo.github.io/golemworldbank/reference/mod_indicator_comp_ui.md)

- mfi:

  data frame of World Bank indicator values in long format, with the
  columns `Country Name`, `Indicator Name`, `Year` and `value`

## Value

none; called for its side effect of registering the module server

## Details

The picked indicators stay picked when the country changes.

## Examples

``` r
if (FALSE) { # interactive()
# the module on a page of its own
ui <- shiny::fluidPage(
  golemworldbank:::mod_indicator_comp_ui(id = "indicator_comp")
)
server <- function(input, output, session) {
  golemworldbank:::mod_indicator_comp_server(
    id = "indicator_comp",
    mfi = get_mfi_table()
  )
}
shiny::shinyApp(ui = ui, server = server)
}
```
