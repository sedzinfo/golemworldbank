##########################################################################################
# LOAD
##########################################################################################
rm(list = ls())
cat("\014")
graphics.off()
# the folder of the package: Rscript passes the path of this script as --file=, and RStudio and
# Positron know it as the open document
script <- sub("^--file=", "", grep("^--file=", commandArgs(trailingOnly = FALSE), value = TRUE))
if (length(script) == 0) {
  script <- rstudioapi::getActiveDocumentContext()$path
}
directory <- paste0(dirname(dirname(normalizePath(script, winslash = "/"))), "/")
# download.file("https://databank.worldbank.org/data/download/WDI_CSV.zip",
#               paste0(directory,"data-raw/WDI_CSV.zip"),
#               method="libcurl",quiet=FALSE,mode="w",
#               cacheOK=FALSE,extra=getOption("download.file.extra"),headers=NULL)
unzip(
  zipfile = paste0(directory, "data-raw/WDI_CSV.zip"),
  exdir = paste0(directory, "data-raw/"),
  files = c("WDICSV.csv", "WDICountry.csv"), list = FALSE, overwrite = TRUE, junkpaths = FALSE,
  unzip = "internal", setTimes = FALSE
)
df_wdi <- read.csv(paste0(directory, "data-raw/WDICSV.csv"),
  stringsAsFactors = FALSE,
  check.names = FALSE,
  na.strings = ""
)
country_code <- read.csv(paste0(directory, "data-raw/WDICountry.csv"),
  stringsAsFactors = FALSE,
  check.names = FALSE,
  na.strings = ""
)
##########################################################################################
# BARPLOTS
##########################################################################################
indicator_code <- unique(df_wdi[, c("Indicator Name", "Indicator Code")]) # for INDICATOR INFO below
df_wdi$`Indicator Code` <- NULL
df_wdi <- df_wdi[!is.nan(as.numeric(rowMeans(df_wdi[, grep("^\\d{4}$", names(df_wdi))], na.rm = TRUE))), ]
mdf <- reshape::melt(df_wdi,
  id.vars = c("Country Name", "Country Code", "Indicator Name"),
  variable_name = "Year",
  na.rm = TRUE
)
mfi <- merge(country_code[, c("Country Code", "Region")],
  mdf,
  by = "Country Code",
  all = TRUE
)
mfi <- mfi[complete.cases(mfi), ]
mfi <- mfi[order(mfi$Year), ]
# the names of the countries as in country_code, by their code: WDICSV.csv writes some of them
# differently, such as "Korea, Rep." for "Korea"
mfi$`Country Name` <- country_code$`Short Name`[match(mfi$`Country Code`, country_code$`Country Code`)]
##########################################################################################
# PYRAMID
##########################################################################################
mfi_population <- mfi[grep("Population ages", mfi$`Indicator Name`), ]
mfi_population$sex <- mfi_population$unit <- mfi_population$age <- NA
mfi_population[grep(" female", mfi_population$`Indicator Name`), "sex"] <- "Female"
mfi_population[grep(" male", mfi_population$`Indicator Name`), "sex"] <- "Male"
mfi_population[grep(" total", mfi_population$`Indicator Name`), "sex"] <- "Total"
mfi_population[grep(" total", mfi_population$`Indicator Name`), "unit"] <- "Frequency"
mfi_population[grep(" female", mfi_population$`Indicator Name`), "unit"] <- "Frequency"
mfi_population[grep(" male", mfi_population$`Indicator Name`), "unit"] <- "Frequency"
mfi_population[grep(" of total population", mfi_population$`Indicator Name`), "unit"] <- "Percent"
mfi_population[grep(" of female population", mfi_population$`Indicator Name`), "unit"] <- "Percent"
mfi_population[grep(" of male population", mfi_population$`Indicator Name`), "unit"] <- "Percent"
mfi_population[grep(" 00-04", mfi_population$`Indicator Name`), "age"] <- "00-04"
mfi_population[grep(" 05-09", mfi_population$`Indicator Name`), "age"] <- "05-09"
mfi_population[grep(" 10-14", mfi_population$`Indicator Name`), "age"] <- "10-14"
mfi_population[grep(" 15-19", mfi_population$`Indicator Name`), "age"] <- "15-19"
mfi_population[grep(" 20-24", mfi_population$`Indicator Name`), "age"] <- "20-24"
mfi_population[grep(" 25-29", mfi_population$`Indicator Name`), "age"] <- "25-29"
mfi_population[grep(" 30-34", mfi_population$`Indicator Name`), "age"] <- "30-34"
mfi_population[grep(" 35-39", mfi_population$`Indicator Name`), "age"] <- "35-39"
mfi_population[grep(" 40-44", mfi_population$`Indicator Name`), "age"] <- "40-44"
mfi_population[grep(" 45-49", mfi_population$`Indicator Name`), "age"] <- "45-49"
mfi_population[grep(" 50-54", mfi_population$`Indicator Name`), "age"] <- "50-54"
mfi_population[grep(" 55-59", mfi_population$`Indicator Name`), "age"] <- "55-59"
mfi_population[grep(" 60-64", mfi_population$`Indicator Name`), "age"] <- "60-64"
mfi_population[grep(" 65-69", mfi_population$`Indicator Name`), "age"] <- "65-69"
mfi_population[grep(" 70-74", mfi_population$`Indicator Name`), "age"] <- "70-74"
mfi_population[grep(" 75-79", mfi_population$`Indicator Name`), "age"] <- "75-79"
mfi_population[grep(" 80 and above", mfi_population$`Indicator Name`), "age"] <- "80+"
mfi_population[grep(" 0-14", mfi_population$`Indicator Name`), "age"] <- NA
mfi_population[grep(" 15-64", mfi_population$`Indicator Name`), "age"] <- NA
mfi_population[grep(" 65 and above", mfi_population$`Indicator Name`), "age"] <- NA
mfi_population$age <- factor(mfi_population$age,
  levels = c(
    "00-04", "05-09", "10-14",
    "15-19", "20-24", "25-29",
    "30-34", "35-39", "40-44",
    "45-49", "50-54", "55-59",
    "60-64", "65-69", "70-74",
    "75-79", "80+"
  )
)
mfi_population <- mfi_population[complete.cases(mfi_population), ]
mfi_population$`Country Code` <- mfi_population$Region <- NULL
mfi_population$`2-alpha code` <- mfi_population$`Indicator Code` <- NULL
row.names(mfi_population) <- NULL
##########################################################################################
# INDICATOR INFO
##########################################################################################
# Topic and definition of each indicator, for the Index tab. Joined on the code,
# not the name: WDISeries.csv words ~100 names differently from WDICSV.csv
# ("Adjusted savings, ..." vs "Adjusted savings: ...").
series <- read.csv(unz(paste0(directory, "data-raw/WDI_CSV.zip"), "WDISeries.csv", encoding = "UTF-8-BOM"),
  stringsAsFactors = FALSE,
  check.names = FALSE,
  na.strings = ""
)
indicator_info <- indicator_code[indicator_code$`Indicator Name` %in% mfi$`Indicator Name`, ]
# the README and the About tab credit the source of the indicators that are not under CC BY 4.0:
# after an update, check that they name all of these
licenses <- series$`License Type`[match(indicator_info$`Indicator Code`, series$`Series Code`)]
others <- !grepl("^CC BY[- ]4[.]0", licenses)
cat(paste0(indicator_info$`Indicator Name`[others], ": ", licenses[others]), sep = "\n")
indicator_info <- merge(indicator_info,
  series[, c("Series Code", "Topic", "Short definition", "Long definition")],
  by.x = "Indicator Code",
  by.y = "Series Code",
  all.x = TRUE
)
# the short definition, or the long one where there is none: the November 2026
# WDISeries.csv has no short definitions at all
indicator_info$Definition <- ifelse(
  is.na(indicator_info$`Short definition`),
  indicator_info$`Long definition`,
  indicator_info$`Short definition`
)
indicator_info$`Short definition` <- indicator_info$`Long definition` <- NULL
indicator_info$`Indicator Code` <- NULL
indicator_info <- indicator_info[order(indicator_info$`Indicator Name`), ]
row.names(indicator_info) <- NULL
##########################################################################################
# SAVE
##########################################################################################
mfi$Region <- NULL
# mfi<-mfi[as.numeric(as.character(mfi$Year))>=1990,]
mfi$Year <- droplevels(mfi$Year)
row.names(mfi) <- NULL

# The names of the countries and indicators as codes (factors): the file is about 60 MB
# instead of 109 MB, small enough for GitHub without Git LFS, and loads faster.
# get_mfi_table() turns them back into text for the app.
for (col in c("Country Code", "Country Name", "Indicator Name")) {
  mfi[[col]] <- factor(mfi[[col]], levels = unique(mfi[[col]]))
}
save(mfi, file = paste0(directory, "data/mfi.rda"), version = 3, compress = "xz")
save(country_code, file = paste0(directory, "data/country_code.rda"), version = 3, compress = "xz")
save(mfi_population, file = paste0(directory, "data/mfi_population.rda"), version = 3, compress = "xz")
save(indicator_info, file = paste0(directory, "data/indicator_info.rda"), version = 3, compress = "xz")

# rwf::cdf(mfi)
# rwf::cdf(mfi_cor)
# rwf::cdf(mfi_population)
