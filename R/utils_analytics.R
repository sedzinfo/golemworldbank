##########################################################################################
#
##########################################################################################
#' @title Address of the cookie banner shared by the sites of sedzinfo.github.io
#' @noRd
#' @examples
#' \dontrun{
#' consent_script
#' }
consent_script <- "https://sedzinfo.github.io/consent.js"
##########################################################################################
#
##########################################################################################
#' Address of the files shared by the Shiny apps, on sedzinfo.github.io
#'
#' The scripts and stylesheets that several apps use (the Google Analytics events, the
#' stylesheet of the apps, the dark mode, the layout) are kept once,
#' in the shiny folder of the sedzinfo.github.io repository, and each app loads
#' them from there: a fix reaches every app without deploying it again.
#'
#' @noRd
#' @examples
#' \dontrun{
#' shared_url
#' paste0(shared_url, "apps.css")
#' }
shared_url <- "https://sedzinfo.github.io/shiny/"
##########################################################################################
#
##########################################################################################
#' The stylesheet shared by the Shiny apps
#'
#' \code{https://sedzinfo.github.io/shiny/apps.css}, as a link for the head of the page, before
#' the app's own stylesheets. Shiny puts the head after the stylesheets of Bootstrap and of the
#' inputs, so the page loads those, then this, then the app's own, which can override it.
#'
#' @noRd
#' @examples
#' \dontrun{
#' # a link tag for the head of the page
#' shared_css()
#' }
shared_css <- function() {
  tags$link(rel = "stylesheet", href = paste0(shared_url, "apps.css"))
}
##########################################################################################
#
##########################################################################################
#' The layout shared with golemeurostat
#'
#' \code{layout.css}: tabs that fill the window, with charts that stretch to its bottom; on
#' phones, a page that scrolls, with entries big enough for a finger.
#' \code{layout.js}: the charts laid out for a phone. Both from sedzinfo.github.io
#' (\code{shared_url}), for the head of the page, after \code{shared_css()}.
#'
#' @noRd
#' @examples
#' \dontrun{
#' shared_layout()
#' shiny::tags$head(shared_layout())
#' }
shared_layout <- function() {
  tagList(
    tags$link(rel = "stylesheet", href = paste0(shared_url, "layout.css")),
    tags$script(src = paste0(shared_url, "layout.js"))
  )
}
##########################################################################################
#
##########################################################################################
#' @title Google Analytics for the public deployment
#' @description Loads the cookie banner shared with the sites of sedzinfo.github.io, which
#' loads Google Analytics only after the visitor accepts, and the script shared
#' by the apps that reports the tabs as pages (`analytics.js`). The banner is
#' styled with the classes of Bootstrap 5, the Bootstrap of the page.
#' @return A `tagList` for the head of the page.
#' @keywords internal
#' @examples
#' golemworldbank:::analytics_resources()
analytics_resources <- function() {
  tagList(
    tags$script(src = consent_script, defer = NA),
    tags$script(src = paste0(shared_url, "analytics.js"))
  )
}
##########################################################################################
#
##########################################################################################
#' @title Footer with the links of the cookie banner
#' @description "Cookie settings" opens the banner again, so that visitors can change their
#' choice at any time, as the privacy note promises; "Privacy" opens that
#' note. The links are centered in small text by the layout shared with
#' golemeurostat (`shared_layout()`).
#' @return A `div` for the bottom of the page.
#' @keywords internal
#' @examples
#' golemworldbank:::analytics_footer()
analytics_footer <- function() {
  div(
    class = "analytics-footer",
    tags$a(href = "#cookie-settings", "Cookie settings"),
    HTML(" &middot; "),
    tags$a(href = "https://sedzinfo.github.io/privacy.html", "Privacy")
  )
}
