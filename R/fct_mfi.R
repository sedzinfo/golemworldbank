##########################################################################################
#
##########################################################################################
#' @title What the package keeps in memory
#' @description The table of [get_mfi_table()], once built.
#' @noRd
#' @examples
#' \dontrun{
#' # empty until get_mfi_table() is called for the first time
#' ls(memory)
#' get_mfi_table()
#' exists("mfi", envir = memory)
#' }
memory <- new.env(parent = emptyenv())
##########################################################################################
# GET A DATASET OF THE PACKAGE
##########################################################################################
#' @title Get a dataset of the package
#' @description Gets a packaged dataset by its name, also when the package is not attached.
#' @details `golemworldbank::mfi` gives the same table, but the code of the package must not
#' use it: renv, which `rsconnect::writeManifest()` and `rsconnect::deployApp()` call, would
#' list golemworldbank as a dependency of itself, and both would stop with "packages
#' installed from an unknown source" when the package is installed locally.
#' @param name name of the dataset: "mfi", "mfi_population", "country_code" or
#'   "indicator_info"
#' @return data frame
#' @noRd
#' @examples
#' head(golemworldbank:::get_dataset(name = "indicator_info"))
get_dataset <- function(name) {
  result <- getExportedValue("golemworldbank", name)
  return(result)
}
##########################################################################################
# GET WORLD BANK INDICATOR VALUES WITH THE NAMES AS TEXT
##########################################################################################
#' @title Get World Bank indicator values with the names as text
#' @description Gets the values of the World Development Indicators in long format, one row
#' per country, indicator and year: [mfi] with the names of its countries and indicators as
#' text.
#' @details The package stores [mfi] with these names as codes (factors), which keeps its
#' file small enough for GitHub without Git LFS and quick to load. The first call turns them
#' back into text, and the table stays in memory for the next calls. This is the data of
#' every tab of the app except the Pyramid.
#' @return data frame with 5 columns: `Country Code`, `Country Name` and `Indicator Name`
#'   (character), `Year` (factor) and `value`
#' @export
#' @examples
#' head(get_mfi_table())
get_mfi_table <- function() {
  if (is.null(memory$mfi)) {
    table <- get_dataset(name = "mfi")
    for (column in c("Country Code", "Country Name", "Indicator Name")) {
      table[[column]] <- as.character(table[[column]])
    }
    memory$mfi <- table
  }
  return(memory$mfi)
}
