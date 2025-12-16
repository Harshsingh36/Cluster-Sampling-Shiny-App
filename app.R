# R Shiny App
# Cluster Sampling - Estimation of Population Mean

library(shiny)
library(ggplot2)

ui <- fluidPage(
  
  titlePanel("Cluster Sampling - Estimation of Population Mean"),
  
  sidebarLayout(
    
    sidebarPanel(
      
      numericInput("N", "Total Population Size:",
                   value = 1000, min = 100),
      
      numericInput("M", "Average Cluster Size:",
                   value = 50, min = 5),
      
      numericInput("bias", "Sampling Bias (Allowable Error):",
                   value = 2, min = 0.1),
      
      numericInput("cost", "Cost per Cluster:",
                   value = 500, min = 1),
      
      numericInput("time", "Time per Cluster (hours):",
                   value = 4, min = 0.5),
      
      actionButton("calc", "Calculate")
    ),
    
    mainPanel(
      
      h4("Calculated Results"),
      verbatimTextOutput("result"),
      
      h4("Design of the Experiment"),
      plotOutput("clusterPlot")
    )
  )
)

server <- function(input, output) {
  
  observeEvent(input$calc, {
    
    # Fixed parameters (student-level assumption)
    Z <- 1.96          # 95% confidence
    sigma <- 10        # population SD (assumed)
    
    # Sample size for population mean
    n <- (Z^2 * sigma^2) / (input$bias^2)
    
    # Required number of clusters
    C <- ceiling(n / input$M)
    
    # Total cost and time
    total_cost <- C * input$cost
    total_time <- C * input$time
    
    # Output text
    output$result <- renderText({
      paste(
        "Required number of clusters =", C, "\n",
        "Total sample size =", ceiling(n), "\n",
        "Total survey cost =", total_cost, "\n",
        "Total survey time (hours) =", total_time
      )
    })
    
    # Data for experiment design plot
    design_data <- data.frame(
      Cluster = paste("Cluster", 1:C),
      SampleSize = rep(input$M, C)
    )
    
    # Plot
    output$clusterPlot <- renderPlot({
      ggplot(design_data, aes(x = Cluster, y = SampleSize)) +
        geom_bar(stat = "identity", fill = "steelblue") +
        labs(
          title = "Design of the Experiment: Cluster Sampling",
          x = "Clusters",
          y = "Sample Size per Cluster"
        ) +
        theme_minimal()
    })
  })
}

shinyApp(ui = ui, server = server)