#' Launch the BestModel Shiny App
#'
#' This wrapper launches an interactive Shiny application for comparing linear and quadratic models
#' fitted to tree height data. Users can brush points to exclude them from the model and observe
#' how the fitted equations and plots update dynamically.
#'
#' @name launchBestModel
#' @description Wrapper to launch the \code{BestModel} Shiny app.
#'
#' @returns Runs the Shiny app in a browser or viewer pane.
#'
#' @details
#' This app is designed for model comparison and diagnostics using tree data from "SPRUCE.csv".
#' It includes LOESS, linear, and quadratic fits, and supports interactive brushing to explore
#' model sensitivity.
#'
#' @seealso \code{\link[shiny]{shinyAppDir}}
#'
#' @importFrom shiny shinyAppDir
#' @export
#'
#' @examples
#' \dontrun{
#' # Launch the BestModel app
#' launchBestModel()
#' }
utils::globalVariables(c("ui", "server"))

launchBestModel <- function() {
  app_dir <- system.file("BestModel", package = "Math4753KORBLab12")
  shinyAppDir(appDir = app_dir)
}
