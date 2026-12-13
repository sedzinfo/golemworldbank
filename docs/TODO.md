# TODO

## Data

- **North Korea’s long name**: in `financial_indicators.R` (line 58),
  the key “Korea, Dem. People’s Rep.” has a curly apostrophe, but
  WDICSV.csv has a straight one. The rename to “Korea, Democratic
  People’s Republic of” never happens, and the app shows “Korea, Dem.
  People’s Rep.”. Fix the key and rebuild the data, which makes a new 50
  MB `mfi.rda`.
- **Running `financial_indicators.R`**: line 7 finds the folder with
  [`rstudioapi::getActiveDocumentContext()`](https://rstudio.github.io/rstudioapi/reference/rstudio-editors.html),
  so the script runs only from the editor, not with `Rscript`. Scripts
  that make the data of a package usually go in `data-raw/`.

## Release

- **The live app**: rerun the
  [`rsconnect::writeManifest()`](https://rstudio.github.io/rsconnect/reference/writeManifest.html)
  line kept commented in `generate_package.R`, since the checksums of
  `manifest.json` are older than the R files. Then redeploy the app to
  shinyapps.io, so it gets the fixes of 2026-12-12: the 55-59 age group,
  the definitions, the log scale of the map, the Barplot message, North
  Korea in the Scatterplot and `scipen`.
- **README screenshot**: `man/figures/worldbank6.png` shows the map
  before the log scale.
- **Help pages**: the site in `docs/` was built before the changes of
  2026-12-12.

## Dark mode

- **Colors of Change (%)**
  ([R/fct_change.R](https://sedzinfo.github.io/golemworldbank/R/fct_change.R),
  line 120): DT writes the green (`#1E7B34`) and the red (`#B3261E`)
  into each cell. On the dark table (`#1e1e1e`) their contrast is only
  3.1 and 2.6, where text needs 4.5. Use colors that read on both
  backgrounds, or a CSS class that `apps.css` can recolor.
