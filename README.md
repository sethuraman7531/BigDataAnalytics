# Matrimonial Pattern Analysis Using R

A very small beginner-level R Shiny project that analyzes matrimonial profile data.

## Features

- View matrimonial profiles
- Filter profiles by location
- Filter profiles by education
- Calculate total profiles
- Calculate average age
- Calculate average income
- Count successful matches
- Display age distribution
- Display match status

## Technology

- R
- Shiny

## How to Run

1. Install R from https://cran.r-project.org/
2. Open RStudio.
3. Install Shiny once:

```r
install.packages("shiny")
```

4. Open `app.R`.
5. Run:

```r
shiny::runApp()
```

The application will open in your browser.

## Project Structure

```text
matrimonial_pattern_analysis/
├── app.R
├── README.md
└── data/
    └── profiles.csv
```

## Dataset

The project uses a small sample dataset containing:

- Age
- Gender
- Education
- Income
- Location
- Religion
- Match status

This is a demonstration project and does not use real user data.
