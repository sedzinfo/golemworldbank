##########################################################################################
#
##########################################################################################
#' @title Indicator Comparison tab - UI
#' @description A picker for one or more indicators, one for the country, and the line
#' chart of [plot_indicator_comp()].
#' @param id Character. Module namespace id.
#' @return A `tagList` of Shiny UI elements.
#' @keywords internal
#' @examples
#' \dontrun{
#' shiny::fluidPage(mod_indicator_comp_ui(id = "indicator_comp"))
#' }
mod_indicator_comp_ui <- function(id) {
  ns <- NS(id)
  tagList(
    selectizeInput(ns("multiple_indicator_comp"),
      label = "Indicator",
      choices = c("Population, female", "Population, male"),
      selected = c("Population, female", "Population, male"),
      multiple = TRUE,
      width = "100%"
    ),
    selectizeInput(ns("country_indicator_comp"),
      label = "Country",
      choices = sort(unique(get_mfi_table()$`Country Name`)),
      selected = c("Greece"),
      width = "100%"
    ),
    plotly::plotlyOutput(ns("plot_indicator_comp"), width = "100%", height = "100%")
  )
}
##########################################################################################
# RUN THE INDICATOR COMPARISON TAB SERVER
##########################################################################################
#' @title Run the Indicator Comparison tab server
#' @description Offers the indicators that have a value for the picked country, in
#' alphabetical order, and draws [plot_indicator_comp()].
#' @details The picked indicators stay picked when the country changes.
#' @param id module namespace id, must match the id used in [mod_indicator_comp_ui()]
#' @param mfi data frame of World Bank indicator values in long format, with the columns
#'   `Country Name`, `Indicator Name`, `Year` and `value`
#' @return none; called for its side effect of registering the module server
#' @importFrom plotly renderPlotly
#' @importFrom stats complete.cases
#' @keywords internal
#' @examplesIf interactive()
#' # the module on a page of its own
#' ui <- shiny::fluidPage(
#'   golemworldbank:::mod_indicator_comp_ui(id = "indicator_comp")
#' )
#' server <- function(input, output, session) {
#'   golemworldbank:::mod_indicator_comp_server(
#'     id = "indicator_comp",
#'     mfi = get_mfi_table()
#'   )
#' }
#' shiny::shinyApp(ui = ui, server = server)
mod_indicator_comp_server <- function(id, mfi) {
  result <- moduleServer(id, function(input, output, session) {
    observeEvent(input$country_indicator_comp, {
      temp_choice <- mfi[mfi$`Country Name` %in% input$country_indicator_comp, ]
      updateSelectizeInput(session,
        inputId = "multiple_indicator_comp",
        choices = sort(unique(temp_choice[stats::complete.cases(temp_choice), "Indicator Name"])),
        selected = input$multiple_indicator_comp,
        server = TRUE
      )
    })

    output$plot_indicator_comp <- plotly::renderPlotly({
      req(input$country_indicator_comp, input$multiple_indicator_comp, cancelOutput = TRUE)
      plot_indicator_comp(
        mfi = mfi,
        country = input$country_indicator_comp,
        indicators = input$multiple_indicator_comp,
        font_style = font_style
      )
    })
  })
  return(result)
}
