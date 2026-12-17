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
- **License of the shipped indicators** (checked 2026-12-15 against
  `WDISeries.csv` in `data-raw/WDI_CSV.zip`): of the 1,497 indicators in
  `indicator_info`, 1,387 are CC BY 4.0 and 3 (Women, Business and the
  Law) CC BY 3.0 IGO, which allow shipping them with credit. 6 come from
  SIPRI under “SIPRI terms and conditions” (arms imports, arms exports
  and 4 of military expenditure): read those terms before shipping them.
  101 were not found in `WDISeries.csv` by name (45 differ only in
  punctuation), so their license was not checked.
- **Credit for the data**: the README has no `## Acknowledgments`
  section naming the World Development Indicators and their licenses.

## Release

- **The live app**: `manifest.json` is current (2026-12-12 23:45), but
  the last deploy to shinyapps.io was on 2026-11-18. Redeploy, so the
  app gets the fixes of 2026-12-12: the 55-59 age group, the
  definitions, the log scale of the map, the Barplot message, North
  Korea in the Scatterplot and `scipen`.
- **README screenshot**: `man/figures/worldbank6.png` shows the map
  before the log scale.

## Dark mode

- **Colors of Change (%)**
  ([R/fct_change.R](https://sedzinfo.github.io/golemworldbank/R/fct_change.R),
  line 120): DT writes the green (`#1E7B34`) and the red (`#B3261E`)
  into each cell. On the dark table (`#1e1e1e`) their contrast is only
  3.1 and 2.6, where text needs 4.5. Use colors that read on both
  backgrounds, or a CSS class that `apps.css` can recolor.

## Articles

- **Map text** (`animated.Rmd`, line 90): it doesn’t say that
  [`plot_map()`](https://sedzinfo.github.io/golemworldbank/reference/plot_map.md)
  has used a log color scale since 2026-12-12 (1ae8d78) when no value is
  negative, though the map on the page has a colorbar titled “log
  scale”. Say when the scale is log and when it is linear.
- **Year of the bar chart race** (`animated.Rmd`, lines 39-49): the year
  label, 480 px in
  [`plot_bar()`](https://sedzinfo.github.io/golemworldbank/reference/plot_bar.md)
  (`R/fct_plots.R`, line 252), is wider than the 7-in chart. It is cut
  off at the left, stands in the middle rather than in the bottom right
  corner that line 39 describes, and covers bars 25 to 45. On a phone
  only a “0” shows, over the bars.
- **Legends over the lines** (`golemworldbank.Rmd`, lines 81-101): the
  legend of
  [`plot_country_comp()`](https://sedzinfo.github.io/golemworldbank/reference/plot_country_comp.md)
  and
  [`plot_indicator_comp()`](https://sedzinfo.github.io/golemworldbank/reference/plot_indicator_comp.md)
  (`y = 1` with no `yanchor`, `R/fct_plots.R`, lines 44 and 92) sits
  inside the plot and hides the top of the lines: Greece’s population
  from about 1999 to 2007, and its female population from about 2004
  to 2017. On a phone the 20 px title of the first is cut off as well.
- **Animated charts on a phone** (`animated.Rmd`): at 390 px the labels
  of the pyramid are cut off and its 21 axis ticks overlap, the x-axis
  title of the bubble chart is cut off and covered by Pause and Stop,
  and the map is about 140 px wide.
- **Change tables** (`tables.Rmd`, lines 52-60):
  [`render_change_table()`](https://sedzinfo.github.io/golemworldbank/reference/render_change_table.md)
  sets the line height to 80% (`R/fct_change.R`, line 124), so indicator
  names that wrap onto two lines overlap, on a laptop as on a phone.
- **Bubble colors** (`golemworldbank.Rmd`, line 52): “its region and
  income group, which give the bubble chart its colors”, but only the
  region colors the bubbles.
- **Sort order** (`tables.Rmd`, lines 31 and 48): “the largest change
  first” and “the largest changes”, but the tables are sorted by
  `Change %`, not by `Change`: in the first table on the page, row 1
  changed by 596M and row 5 by 13.8B.
- **Captions**: no chart or table has a caption or alt text (3 in
  `golemworldbank.Rmd`, 4 in `animated.Rmd`, 3 in `tables.Rmd`). The
  widgets ignore `fig.alt`, but knitr puts a `fig.cap` under them.
- **Code style**: lines over 80 characters (`animated.Rmd`, lines 32 and
  109; `tables.Rmd`, lines 26, 77 and 87) and calls without one argument
  per line (`golemworldbank.Rmd`, lines 22-24 and 42-43; `animated.Rmd`,
  lines 98-101).
- **README against the articles**: its “Features” and DESCRIPTION leave
  out the Change (%) tab, which `tables.Rmd` shows; the Barplot is not
  “ranked by value in the most recent year”, as
  [`plot_bar()`](https://sedzinfo.github.io/golemworldbank/reference/plot_bar.md)
  ranks the countries again in every year (`animated.Rmd`, line 39); and
  `mfi_population` holds the share of each age group in percent, not
  “population counts” (`golemworldbank.Rmd`, line 51).
- **TODO on the site**: pkgdown 2.2.1 renders every `.md` file at the
  root, so `docs/TODO.html`, a copy of this file at the last build, is
  published and listed in `docs/sitemap.xml` and `docs/search.json`.

## Site
