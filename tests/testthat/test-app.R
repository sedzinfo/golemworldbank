page <- function(analytics = FALSE) {
  return(htmltools::renderTags(app_ui(NULL, analytics = analytics)))
}
# the values picked in the select boxes of an html page
picked <- function(html) {
  options <- regmatches(html, gregexpr('<option value="[^"]*" selected>', html))
  return(sub('<option value="([^"]*)" selected>', "\\1", options[[1]]))
}

test_that("the page has the nine tabs, in their order", {
  html <- page()$html
  tabs <- regmatches(
    html,
    gregexpr('data-toggle="tab" data-bs-toggle="tab" data-value="[^"]+"', html)
  )[[1]]
  tabs <- sub('.*data-value="([^"]+)"', "\\1", tabs)
  # without the tables inside the Change (%) tab
  expect_equal(
    tabs[!tabs %in% c("Increased", "Decreased")],
    c(
      "Country Comparison", "Indicator Comparison", "Pyramid", "Barplot",
      "Scatterplot", "Choropleth", "Change (%)", "Index", "About"
    )
  )
})

test_that("the page is on Bootstrap 5, as the other apps", {
  deps <- htmltools::resolveDependencies(page()$dependencies)
  bootstrap <- Filter(function(d) d$name == "bootstrap", deps)
  expect_length(bootstrap, 1)
  expect_match(bootstrap[[1]]$version, "^5\\.")
})

test_that("the tabs open with countries, indicators and years of the data", {
  table <- get_mfi_table()
  # what the page picks when it opens, and what the servers then pick
  values <- picked(page()$html)
  local_mocked_bindings(
    updateSelectizeInput = function(session, inputId, choices = NULL,
                                    selected = NULL, ...) {
      values <<- c(values, selected)
    }
  )
  testServer(mod_bar_server, args = list(mfi = table), {})
  testServer(mod_map_server, args = list(mfi = table), {})
  testServer(
    mod_scatter_server,
    args = list(mfi = table, country_code = country_code),
    {}
  )
  known <- c(
    unique(table$`Country Name`), unique(table$`Indicator Name`),
    levels(table$Year), "30"
  )
  expect_gt(length(values), 8)
  expect_equal(setdiff(values, known), character(0))
})

test_that("the Change (%) tab opens with two tables to show", {
  values <- picked(as.character(mod_change_ui("change")))
  res <- compute_indicator_change(
    mfi = get_mfi_table(), country = values[1], year1 = values[2],
    year2 = values[3]
  )
  expect_gt(nrow(res$increased), 0)
  expect_gt(nrow(res$decreased), 0)
})

test_that("Google Analytics and its cookie banner are there only if asked", {
  with <- page(analytics = TRUE)
  expect_match(with$head, "https://sedzinfo.github.io/consent.js", fixed = TRUE)
  expect_match(
    with$head, "https://sedzinfo.github.io/shiny/analytics.js",
    fixed = TRUE
  )
  # analytics.css styles the cookie banner on Bootstrap 3 only: Bootstrap 5 has the classes it uses
  expect_no_match(with$head, "analytics.css", fixed = TRUE)
  expect_match(with$html, "#cookie-settings", fixed = TRUE)
  without <- page()
  expect_no_match(without$head, "consent.js", fixed = TRUE)
  expect_no_match(without$html, "cookie-settings", fixed = TRUE)
  # run_app() leaves it off: only the deployed app.R turns it on
  expect_false(formals(run_app)$analytics)
})

test_that("the page describes the app to search engines and link previews", {
  head <- page()$head
  expect_match(
    head, '<meta name="description" content="Explore World Bank',
    fixed = TRUE
  )
  url <- "https://sedzinfo.shinyapps.io/golemworldbank/"
  expect_match(
    head,
    paste0('<meta property="og:url" content="', url, '"'),
    fixed = TRUE
  )
  expect_match(head, 'property="og:image"', fixed = TRUE)
  expect_lte(nchar(app_meta$description), 160)
})

test_that("the stylesheet shared by the apps comes before the app's own", {
  rendered <- page()
  # as shiny draws the head: the dependencies first (the shared stylesheet is
  # one; those with only a local folder, such as jQuery, shiny serves itself),
  # then the rest of the head
  deps <- Filter(
    function(d) !is.null(d$src$href),
    htmltools::resolveDependencies(rendered$dependencies)
  )
  html <- paste(htmltools::renderDependencies(deps, "href"), rendered$head)
  shared <- regexpr(
    pattern = "https://sedzinfo.github.io/shiny/apps.css",
    text = html,
    fixed = TRUE
  )
  expect_gt(shared, 0)
  own <- regexpr("href=\"www/[A-Za-z0-9_.-]+\\.css\"", html)
  if (own > 0) expect_lt(shared, own)
})

test_that("the page loads the shared files, and the files it names exist", {
  head <- page(analytics = TRUE)$head
  for (file in c("dark_mode.js", "layout.css", "layout.js")) {
    expect_match(
      head, paste0("https://sedzinfo.github.io/shiny/", file),
      fixed = TRUE
    )
    expect_false(file.exists(app_sys("app/www", file)))
  }
  # the files of inst/app/www are added by name, so a renamed or missing one
  # would go unnoticed
  files <- unique(regmatches(head, gregexpr("www/[A-Za-z0-9_.-]+", head))[[1]])
  expect_gt(length(files), 0)
  absent <- files[!file.exists(file.path(app_sys("app"), files))]
  expect_equal(absent, character())
})

test_that("run_app() returns a shiny app with the golem options", {
  scipen <- getOption("scipen")
  app <- run_app(greeting = "hello")
  expect_s3_class(app, "shiny.appobj")
  expect_equal(app$appOptions$golem_options$greeting, "hello")
  # building the app leaves the options of the session alone
  expect_equal(getOption("scipen"), scipen)
})

test_that("the app writes numbers in full while it runs, and only then", {
  withr::local_options(scipen = 0)
  stops <- list()
  local_mocked_bindings(onStop = function(fun, session = NULL) {
    stops[[length(stops) + 1]] <<- fun
  })
  started <- FALSE
  app <- run_app(onStart = function() started <<- TRUE)
  # what shiny does when the app starts
  app$onStart()
  expect_equal(getOption("scipen"), 999)
  expect_true(started)
  # and when it stops
  for (callback in stops) callback()
  expect_equal(getOption("scipen"), 0)
})

test_that("the server starts every module", {
  expect_no_error(testServer(app_server, {}))
})
