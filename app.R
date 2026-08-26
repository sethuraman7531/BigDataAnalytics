library(shiny)

profiles <- data.frame(
  Profile_ID = 101:110,
  Age = c(25, 30, 28, 26, 29, 27, 24, 31, 26, 28),
  Gender = c("Female", "Female", "Male", "Female", "Male",
             "Male", "Female", "Male", "Female", "Male"),
  Education = c("Graduate", "Postgraduate", "Graduate", "Graduate",
                "Postgraduate", "Graduate", "Graduate", "Postgraduate",
                "Graduate", "Graduate"),
  Income = c(40000, 60000, 45000, 42000, 50000,
             48000, 38000, 70000, 44000, 52000),
  Location = c("Chennai", "Bangalore", "Chennai", "Chennai",
               "Bangalore", "Chennai", "Bangalore", "Chennai",
               "Chennai", "Bangalore"),
  Religion = c("Hindu", "Hindu", "Christian", "Hindu", "Hindu",
               "Christian", "Hindu", "Hindu", "Christian", "Hindu"),
  Match = c("Yes", "No", "Yes", "Yes", "No",
            "Yes", "Yes", "No", "Yes", "No")
)

ui <- fluidPage(
  titlePanel("Matrimonial Pattern Analysis"),

  sidebarLayout(
    sidebarPanel(
      selectInput(
        "location",
        "Location",
        choices = c("All", sort(unique(profiles$Location)))
      ),
      selectInput(
        "education",
        "Education",
        choices = c("All", sort(unique(profiles$Education)))
      )
    ),

    mainPanel(
      h3("Profile Summary"),
      tableOutput("summary"),

      h3("Profiles"),
      tableOutput("profiles"),

      h3("Age Distribution"),
      plotOutput("agePlot"),

      h3("Match Status"),
      plotOutput("matchPlot")
    )
  )
)

server <- function(input, output) {

  filtered_data <- reactive({
    data <- profiles

    if (input$location != "All") {
      data <- data[data$Location == input$location, ]
    }

    if (input$education != "All") {
      data <- data[data$Education == input$education, ]
    }

    data
  })

  output$summary <- renderTable({
    data <- filtered_data()

    data.frame(
      Total_Profiles = nrow(data),
      Average_Age = round(mean(data$Age), 1),
      Average_Income = round(mean(data$Income), 0),
      Successful_Matches = sum(data$Match == "Yes")
    )
  })

  output$profiles <- renderTable({
    filtered_data()
  })

  output$agePlot <- renderPlot({
    hist(
      filtered_data()$Age,
      main = "Age Distribution",
      xlab = "Age",
      ylab = "Number of Profiles"
    )
  })

  output$matchPlot <- renderPlot({
    barplot(
      table(filtered_data()$Match),
      main = "Match Status",
      xlab = "Match",
      ylab = "Number of Profiles"
    )
  })
}

shinyApp(ui = ui, server = server)
