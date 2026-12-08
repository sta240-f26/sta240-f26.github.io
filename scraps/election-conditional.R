
library(shiny)
library(ggplot2)

ui <- fluidPage(
  titlePanel("Conditional density of Trump vote share"),
  
  sliderInput(
    inputId = "x",
    label = "Brexit Leave vote share (x)",
    min = 0,
    max = 1,
    value = 0.75,
    step = 0.01
  ),
  
  plotOutput("density_plot", height = "400px")
)

server <- function(input, output, session) {
  
  output$density_plot <- renderPlot({
    
    x <- input$x
    
    df <- data.frame(
      y = seq(0, 1, length.out = 501)
    )
    
    df$density <- 1 + (2*x - 1)*(2*df$y - 1)
    
    ggplot(df, aes(x = y, y = density)) +
      geom_area(fill = "steelblue", alpha = 0.2) +
      geom_line(color = "steelblue", linewidth = 1.2) +
      geom_hline(yintercept = 1, linetype = "dashed", 
                 color = "gray50") +
      scale_x_continuous(
        limits = c(0, 1),
        breaks = seq(0, 1, 0.25)
      ) +
      scale_y_continuous(
        limits = c(0, 2),
        breaks = seq(0, 2, 0.5)
      ) +
      labs(
        title = paste0("Conditional density given X = ", 
                       sprintf("%.2f", x)),
        x = "Trump vote share (y)",
        y = "Conditional density"
      ) +
      theme_minimal(base_size = 15)
  })
}

shinyApp(ui = ui, server = server)
