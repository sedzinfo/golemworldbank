##########################################################################################
# RUN THE SERVER OF THE APP
##########################################################################################
#' @title Run the server of the app
#' @description Starts the server of each tab's module, giving it the packaged datasets it
#' needs: [mfi] as [get_mfi_table()] gives it, [mfi_population], [country_code] and
#' [indicator_info].
#' @param input,output,session internal parameters for `{shiny}`; do not remove
#' @return none; called for its side effect of registering the modules
#' @noRd
#' @examples
#' shiny::testServer(app = golemworldbank:::app_server, expr = {
#'   # the modules register without error
#'   session$flushReact()
#' })
app_server <- function(input, output, session) {
  # mfi with the names of its countries and indicators as text (the package stores them as codes)
  mfi <- get_mfi_table()
  mod_country_comp_server(id = "country_comp", mfi = mfi)
  mod_indicator_comp_server(id = "indicator_comp", mfi = mfi)
  mod_pyramid_server(id = "pyramid", mfi_population = get_dataset(name = "mfi_population"))
  mod_bar_server(id = "bar", mfi = mfi)
  mod_scatter_server(
    id = "scatter",
    mfi = mfi,
    country_code = get_dataset(name = "country_code")
  )
  mod_map_server(id = "map", mfi = mfi)
  mod_change_server(id = "change", mfi = mfi)
  result <- mod_index_table_server(
    id = "index_table",
    mfi = mfi,
    indicator_info = get_dataset(name = "indicator_info")
  )
  return(result)
}
