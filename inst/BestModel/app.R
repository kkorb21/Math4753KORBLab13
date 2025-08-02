#
# This is a Shiny web application. You can run the application by clicking
# the 'Run App' button above.
#
# Find out more about building applications with Shiny here:
#
#    https://shiny.posit.co/
#

library(shiny)
library(ggplot2)

df <- read.csv("SPRUCE.csv")

ui <- fluidPage(
  titlePanel("Korb: Interactive Model Comparison"),
  sidebarLayout(
    sidebarPanel(
      width = 2,
      h4("Instructions"),
      p("Brush points on any plot to exclude them from all models."),
      actionButton("reset", "Reset Data")
    ),
    mainPanel(
      fluidRow(
        column(4, plotOutput("loessPlot", brush = brushOpts(id = "plot_brush"))),
        column(4, plotOutput("linearPlot")),
        column(4, plotOutput("quadPlot"))
      ),
      verbatimTextOutput("formulas")
    )
  )
)

server <- function(input, output, session) {
  rv <- reactiveValues(data = df)

  observeEvent(input$plot_brush, {
    brushed <- brushedPoints(rv$data, input$plot_brush)
    if (nrow(brushed) > 0) {
      rv$data <- rv$data[!rownames(rv$data) %in% rownames(brushed), ]
    }
  })

  observeEvent(input$reset, {
    rv$data <- df
  })

  output$loessPlot <- renderPlot({
    ggplot(rv$data, aes(x = BHDiameter, y = Height)) +
      geom_point() +
      geom_smooth(method = "loess", se = FALSE, color = "blue") +
      ggtitle("LOESS Curve")
  })

  output$linearPlot <- renderPlot({
    ggplot(rv$data, aes(x = BHDiameter, y = Height)) +
      geom_point() +
      geom_smooth(method = "lm", formula = y ~ x, se = FALSE, color = "red") +
      ggtitle("Linear Fit")
  })

  output$quadPlot <- renderPlot({
    ggplot(rv$data, aes(x = BHDiameter, y = Height)) +
      geom_point() +
      geom_smooth(method = "lm", formula = y ~ x + I(x^2), se = FALSE, color = "darkgreen") +
      ggtitle("Quadratic Fit")
  })

  output$formulas <- renderText({
    # Linear model
    lin_mod <- lm(Height ~ BHDiameter, data = rv$data)
    lin_coef <- coef(lin_mod)

    # Quadratic model
    quad_mod <- lm(Height ~ BHDiameter + I(BHDiameter^2), data = rv$data)
    quad_coef <- coef(quad_mod)

    paste0(
      "Linear Model:\n",
      "Height = ", round(lin_coef[1], 5), " + ", round(lin_coef[2], 5), " * BHDiameter\n\n",
      "Quadratic Model:\n",
      "Height = ", round(quad_coef[1], 5), " + ", round(quad_coef[2], 5), " * BHDiameter + ",
      round(quad_coef[3], 5), " * BHDiameter^2"
    )
  })
}

shinyApp(ui, server)
