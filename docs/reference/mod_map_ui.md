# Choropleth tab - UI

A picker for the indicator and the animated choropleth map of
[`plot_map()`](https://sedzinfo.github.io/golemworldbank/reference/plot_map.md).

## Usage

``` r
mod_map_ui(id)
```

## Arguments

- id:

  Character. Module namespace id.

## Value

A `tagList` of Shiny UI elements.

## Examples

``` r
if (FALSE) { # \dontrun{
shiny::fluidPage(mod_map_ui(id = "map"))
} # }
```
