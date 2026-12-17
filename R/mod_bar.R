##########################################################################################
#
##########################################################################################
#' @title Barplot tab - UI
#' @description A picker for the indicator, one for the number of countries (top 30, 50
#' or 100) and one for the country to follow (its bar is red), above the
#' bar chart race of [plot_bar()].
#' @param id Character. Module namespace id.
#' @return A `tagList` of Shiny UI elements.
#' @keywords internal
#' @examples
#' \dontrun{
#' shiny::fluidPage(mod_bar_ui(id = "bar"))
#' }
mod_bar_ui <- function(id) {
  ns <- NS(id)
  tagList(
    fluidRow(
      column(5, selectizeInput(ns("indicator_bar"),
        label = NULL,
        choices = "GDP (current US$)",
        selected = "GDP (current US$)",
        width = "100%"
      )),
      column(2, selectInput(ns("top_n_bar"),
        label = NULL,
        choices = c("Top 30" = 30, "Top 50" = 50, "Top 100" = 100),
        selected = 30,
        width = "100%"
      )),
      # the country whose bar is drawn red
      column(3, selectizeInput(ns("country_bar"),
        label = NULL,
        choices = sort(unique(as.character(get_mfi_table()$`Country Name`))),
        selected = "Greece",
        width = "100%"
      ))
    ),
    plotly::plotlyOutput(ns("plot_bar"), width = "100%", height = "100%")
  )
}
##########################################################################################
#
##########################################################################################
#' @title Barplot tab - server
#' @description Fills the indicator picker with every indicator of `mfi` (on the server,
#' as the list is long) and draws [plot_bar()] for the chosen indicator,
#' number of countries and country to follow. An indicator with fewer than two
#' positive values gets a message instead of an empty chart.
#' @param id Character. Module namespace id, must match the id used in
#'   [mod_bar_ui()].
#' @param mfi Data frame of World Bank indicator values (long format, with
#'   `Indicator Name`, `Country Name`, `Year`, `value` columns).
#' @return None. Called for its side effect of registering the module server.
#' @keywords internal
#' @examples
#' \dontrun{
#' # inside app_server():
#' function(input, output, session) {
#'   mod_bar_server(id = "bar", mfi = mfi)
#' }
#' }
mod_bar_server <- function(id, mfi) {
  moduleServer(id, function(input, output, session) {
    updateSelectizeInput(session,
      inputId = "indicator_bar",
      label = "",
      choices = sort(unique(mfi$`Indicator Name`)),
      selected = "GDP (current US$)",
      server = TRUE
    )
    output$plot_bar <- plotly::renderPlotly({
      req(input$indicator_bar, input$top_n_bar, cancelOutput = TRUE)
      plot <- plot_bar(mfi, input$indicator_bar, font_style,
        top_n = as.integer(input$top_n_bar),
        country = input$country_bar
      )
      # plot_bar() gives NULL when there are fewer than two bars to rank
      validate(need(
        !is.null(plot),
        "The Barplot ranks positive values only, and this indicator has fewer than two."
      ))
      plot
    })
  })
}
