# launch.R: start a biostat-methods Shiny app on this computer only.
#   Rscript launch.R evidence_and_design [--port N] [--no-browser]
# Binds to 127.0.0.1 and nowhere else; no option exists to change it. Needs a
# desktop session: the cloud workspace has no browser and no localhost for the user.

args <- commandArgs(trailingOnly = TRUE)
self <- sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1])
here <- dirname(normalizePath(gsub("~+~", " ", self, fixed = TRUE)))  # R encodes a space in --file= as ~+~
`%||%` <- function(a, b) if (is.null(a)) b else a
flag_val <- function(name) { i <- match(name, args); if (is.na(i)) NULL else args[i + 1] }
port <- as.integer(flag_val("--port") %||% NA)
browse <- !("--no-browser" %in% args)
pos <- args[!args %in% c("--no-browser", "--port", flag_val("--port"))]
if (!length(pos)) pos <- "evidence_and_design"
app <- file.path(here, pos[1])
if (!file.exists(file.path(app, "app.R"))) stop("No app named '", pos[1], "' in ", here)
shiny::runApp(app, host = "127.0.0.1", port = if (is.na(port)) getOption("shiny.port") else port,
              launch.browser = browse)
