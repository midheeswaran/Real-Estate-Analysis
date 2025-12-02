# ----------------------------------------------------------
# INSTALL (if not installed)
# ----------------------------------------------------------
# install.packages("shiny")
# install.packages("readxl")
# install.packages("dplyr")
# install.packages("ggplot2")
# install.packages("stringr")
# install.packages("tidyr")

library(shiny)
library(readxl)
library(dplyr)
library(ggplot2)
library(stringr)
library(tidyr)

# ----------------------------------------------------------
# UI
# ----------------------------------------------------------

ui <- fluidPage(
  titlePanel("Real Estate Data Analysis Dashboard"),
  
  sidebarLayout(
    sidebarPanel(
      fileInput("file", "Upload Excel File", accept = ".xlsx"),
      selectInput("location", "Filter by Location", choices = NULL, multiple = TRUE),
      selectInput("bhk", "Filter by BHK", choices = NULL, multiple = TRUE)
    ),
    
    mainPanel(
      h3("Cleaned Data Preview"),
      tableOutput("data_head"),
      
      hr(),
      h3("Plots"),
      tabsetPanel(
        tabPanel("Avg Price by Location", plotOutput("plot1")),
        tabPanel("Area vs Price", plotOutput("plot2")),
        tabPanel("Avg Price by BHK", plotOutput("plot3")),
        tabPanel("Price per Sqft Distribution", plotOutput("plot4"))
      )
    )
  )
)

# ----------------------------------------------------------
# SERVER
# ----------------------------------------------------------

server <- function(input, output, session) {
  
  data <- reactive({
    req(input$file)
    
    df <- read_excel(input$file$datapath)
    
    df <- df %>%
      rename_all(~ gsub(" ", "_", .)) %>%
      mutate(
        Location = str_to_title(Location),
        Amenities = str_trim(Amenities),
        Area_sqft = as.numeric(Area_sqft),
        BHK = as.numeric(BHK),
        Price = as.numeric(Price),
        Age = as.numeric(Age)
      ) %>%
      distinct() %>%
      drop_na(Area_sqft, Price, BHK) %>%
      mutate(
        Price_per_sqft = Price / Area_sqft,
        Age_Category = case_when(
          Age <= 5 ~ "New (0-5 yrs)",
          Age <= 15 ~ "Medium (6-15 yrs)",
          TRUE ~ "Old (15+ yrs)"
        )
      )
    
    updateSelectInput(session, "location", choices = unique(df$Location))
    updateSelectInput(session, "bhk", choices = unique(df$BHK))
    
    df
  })
  
  # Preview cleaned data
  output$data_head <- renderTable({
    head(data())
  })
  
  # ----------- PLOTS ---------------
  
  output$plot1 <- renderPlot({
    df <- data()
    if (length(input$location) > 0) df <- df %>% filter(Location %in% input$location)
    
    ggplot(df, aes(x = reorder(Location, Price), y = Price)) +
      stat_summary(fun = mean, geom = "bar", fill = "skyblue") +
      coord_flip() +
      labs(title = "Average Property Price by Location", x = "Location", y = "Average Price")
  })
  
  output$plot2 <- renderPlot({
    df <- data()
    if (length(input$bhk) > 0) df <- df %>% filter(BHK %in% input$bhk)
    
    ggplot(df, aes(x = Area_sqft, y = Price)) +
      geom_point(color = "blue") +
      labs(title = "Area vs Price", x = "Area (sqft)", y = "Price")
  })
  
  output$plot3 <- renderPlot({
    df <- data()
    
    ggplot(df, aes(x = factor(BHK), y = Price)) +
      stat_summary(fun = mean, geom = "bar", fill = "orange") +
      labs(title = "Average Price by BHK", x = "BHK", y = "Average Price")
  })
  
  output$plot4 <- renderPlot({
    df <- data()
    
    ggplot(df, aes(x = Price_per_sqft)) +
      geom_histogram(fill = "green", bins = 20) +
      labs(title = "Distribution of Price per Sqft", x = "Price per Sqft", y = "Count")
  })
}

# ----------------------------------------------------------
# RUN APP
# ----------------------------------------------------------

shinyApp(ui = ui, server = server)

