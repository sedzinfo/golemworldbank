##########################################################################################
#
##########################################################################################
#' @title Country Comparison tab - UI
#' @description A picker for one or more countries, one for the indicator, and the line
#' chart of [plot_country_comp()].
#' @param id Character. Module namespace id.
#' @return A `tagList` of Shiny UI elements.
#' @keywords internal
#' @examples
#' \dontrun{
#' shiny::fluidPage(mod_country_comp_ui(id = "country_comp"))
#' }
mod_country_comp_ui <- function(id) {
  ns <- NS(id)
  tagList(
    selectizeInput(ns("multiple_country_comp"),
      label = "Country",
      choices = sort(unique(as.character(get_mfi_table()$`Country Name`))),
      selected = c("Greece", "Bulgaria"),
      multiple = TRUE,
      width = "100%"
    ),
    selectizeInput(ns("indicator_country_comp"),
      label = "Indicator",
      choices = "Population, total",
      selected = "Population, total",
      width = "100%"
    ),
    plotly::plotlyOutput(ns("plot_country_comp"), width = "100%", height = "100%")
  )
}
##########################################################################################
# RUN THE COUNTRY COMPARISON TAB SERVER
##########################################################################################
#' @title Run the Country Comparison tab server
#' @description Offers the indicators that have a value for at least one of the picked
#' countries, in alphabetical order, and draws [plot_country_comp()].
#' @details The picked indicator stays picked when the countries change.
#' @param id module namespace id, must match the id used in [mod_country_comp_ui()]
#' @param mfi data frame of World Bank indicator values in long format, with the columns
#'   `Country Name`, `Indicator Name`, `Year` and `value`
#' @return none; called for its side effect of registering the module server
#' @importFrom plotly renderPlotly
#' @importFrom stats complete.cases
#' @keywords internal
#' @examplesIf interactive()
#' # the module on a page of its own
#' ui <- shiny::fluidPage(
#'   golemworldbank:::mod_country_comp_ui(id = "country_comp")
#' )
#' server <- function(input, output, session) {
#'   golemworldbank:::mod_country_comp_server(
#'     id = "country_comp",
#'     mfi = get_mfi_table()
#'   )
#' }
#' shiny::shinyApp(ui = ui, server = server)
mod_country_comp_server <- function(id, mfi) {
  result <- moduleServer(id, function(input, output, session) {
    observeEvent(input$multiple_country_comp, {
      temp_choice <- mfi[mfi$`Country Name` %in% input$multiple_country_comp, ]
      updateSelectizeInput(session,
        inputId = "indicator_country_comp",
        choices = sort(unique(temp_choice[stats::complete.cases(temp_choice), "Indicator Name"])),
        selected = input$indicator_country_comp,
        server = TRUE
      )
    })

    output$plot_country_comp <- plotly::renderPlotly({
      req(input$multiple_country_comp, input$indicator_country_comp, cancelOutput = TRUE)
      plot_country_comp(
        mfi = mfi,
        countries = input$multiple_country_comp,
        indicator = input$indicator_country_comp,
        font_style = font_style
      )
    })
  })
  return(result)
}
