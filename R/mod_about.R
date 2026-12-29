##########################################################################################
# BUILD THE ABOUT TAB
##########################################################################################
#' @title Build the About tab
#' @description Builds a static page: what the app shows, where the data comes from, the
#' acknowledgments, and the license and links of the package.
#' @details The page has no inputs, so it has no module server.
#' @param id module namespace id
#' @return `div` of Shiny UI elements
#' @keywords internal
#' @examples
#' shiny::fluidPage(golemworldbank:::mod_about_ui(id = "about"))
mod_about_ui <- function(id) {
  ns <- NS(id)
  # .noWS: no space between a link and the punctuation after it
  link <- function(href, text) {
    return(tags$a(href = href, target = "_blank", rel = "noopener", text, .noWS = "outside"))
  }
  result <- div(
    id = ns("page"),
    # centered in the tab: auto side margins, and width 100% since the tab is a flex
    # column, where auto margins would otherwise shrink the page to its text
    style = "width: 100%; max-width: 860px; margin: 0 auto; padding: 1.5rem 1rem;",
    h2("About"),
    p(
      strong("golemworldbank"), " is an interactive application for exploring the development",
      " indicators of the World Bank: how one indicator changes over time across countries, how",
      " several indicators change for one country, population pyramids, ranked bar charts,",
      " scatterplots of two indicators, choropleth maps, the change between two years, and an",
      " index of every indicator with its definition."
    ),
    h3("Data"),
    p(
      "All the data comes from ", link(href = "https://data.worldbank.org", text = "World Bank Open Data"),
      " (the World Development Indicators), published by the World Bank under the ",
      link(href = "https://creativecommons.org/licenses/by/4.0/", text = "Creative Commons Attribution 4.0"),
      " license, except for six indicators: the arms imports, the arms exports and the four of",
      " military expenditure come from the Stockholm International Peace Research Institute",
      " (SIPRI), whose own ",
      link(href = "https://www.sipri.org/about/terms-and-conditions", text = "terms and conditions"),
      " apply to them."
    ),
    p(
      "The World Bank updates these figures about once a year; values missing from its data are",
      " missing from the charts too, except in the Barplot, which fills a gap in the years of a",
      " country with a straight line between the values around it, so that the country stays in",
      " the race. The app shows only countries, by their short names, and leaves out the regions",
      " and income groups. The definitions in the Index tab are the World Bank's own."
    ),
    h3("Acknowledgments"),
    p(
      "Thanks to the ", strong("World Bank"), " for making its data open and free to reuse, and to ",
      strong("SIPRI"), " for the data on arms and military expenditure: information from the",
      " Stockholm International Peace Research Institute (SIPRI) ",
      link(href = "https://doi.org/10.55163/SAFC1241", text = "Arms Transfers Database"), " and ",
      link(href = "https://doi.org/10.55163/CQGC9685", text = "Military Expenditure Database"), "."
    ),
    p(
      "The app is built with ",
      link(href = "https://shiny.posit.co/", text = "Shiny"), " and ",
      link(href = "https://thinkr-open.github.io/golem/", text = "golem"), "; the charts are drawn with ",
      link(href = "https://plotly.com/r/", text = "plotly"), " (whose world map uses the country borders of ",
      link(href = "https://www.naturalearthdata.com/", text = "Natural Earth"), "), the tables with ",
      link(href = "https://rstudio.github.io/DT/", text = "DT"), " (DataTables), and the data is prepared with ",
      link(href = "https://dplyr.tidyverse.org/", text = "dplyr"), ". Thanks to their authors and to the R community."
    ),
    p(
      "The borders and names of the countries are those of the World Bank and Natural Earth,",
      " and do not imply any judgment on the legal status of any territory."
    ),
    h3("License and source"),
    p(
      "golemworldbank is free software under the ",
      link(href = "https://www.gnu.org/licenses/gpl-3.0.html", text = "GNU General Public License v3"), ".",
      " Source code: ", link(href = "https://github.com/sedzinfo/golemworldbank", text = "github.com/sedzinfo/golemworldbank"),
      "; documentation: ", link(href = "https://sedzinfo.github.io/golemworldbank/", text = "sedzinfo.github.io/golemworldbank"),
      "; issues and suggestions: ", link(href = "https://github.com/sedzinfo/golemworldbank/issues", text = "the issues page"), "."
    ),
    p("Author and maintainer: Dimitrios Zacharatos.")
  )
  return(result)
}
