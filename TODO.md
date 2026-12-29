# TODO

## Charts

- **Preview card** (`pkgdown/assets/card.png`): its chart is older than the app's: the
  legend is at the top, cut off by the edge, and the y axis has a title. Make it again
  from `man/figures/worldbank1.png`.
- **First chart drawn twice**: the page opens with one indicator in the picker. Then the
  server fills the list, which empties the picker for a moment and selects the same
  indicator again, so the open chart is drawn a second time, about 1.5 seconds after the
  first. A click on Play in between is lost. In golemeurostat the pickers start empty
  (`choices = NULL`) and the first chart is drawn once.

## Release

- **The live app**: the last deploy to shinyapps.io was on 2026-11-18. Redeploy it: the
  app then gets the 55-59 age group, the definitions, the log scale of the map, the
  Barplot message, North Korea in the Scatterplot, `scipen`, the new names of the
  countries and regions, the indicators in alphabetical order, the credit to SIPRI, the
  legends under the line charts, a Barplot with bars that start at 0, every country in
  sight and names that can be read, the pyramid with room for its labels, and rows in
  the Change (%) tables that don't overlap.

## Dark mode

- **Colors of Change (%)** ([R/fct_change.R](R/fct_change.R), line 134): DT writes the
  green (`#1E7B34`) and the red (`#B3261E`) into each cell. On the dark table
  (`#1e1e1e`) their contrast is only 3.1 and 2.6, where text needs 4.5. Use colors
  that read on both backgrounds, or a CSS class that `apps.css` can recolor.
