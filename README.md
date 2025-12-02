# 🏡 Real Estate Data Analysis Dashboard

## Project Overview
This project performs **data analysis on real estate datasets** using **R**. It includes **data cleaning, feature engineering, exploratory data analysis (EDA), visualizations, and an interactive Shiny dashboard**.  
The dashboard allows users to explore property prices, trends by location, BHK, area, and price per square foot.

## Features
- Read real estate data from Excel files
- Clean and preprocess data (handle missing values, duplicates, and data types)
- Compute new features like **Price per Sqft** and **Age Category**
- Perform **average price analysis** by Location and BHK
- Visualize data using **ggplot2**:
  - Average Price by Location  
  - Area vs Price Scatter Plot  
  - Average Price by BHK  
  - Price per Sqft Distribution
- Interactive **Shiny Dashboard** to filter and explore data in real-time

## Technologies Used
- R programming language
- Packages:
  - `readxl` for reading Excel files
  - `dplyr` for data manipulation
  - `ggplot2` for visualization
  - `stringr` and `tidyr` for data cleaning
  - `shiny` for interactive dashboard

## How to Run
1. Clone or download this repository.
2. Ensure your dataset Excel file is in the same folder (`real_estate_dataset.xlsx`).
3. Open `app.R` in **RStudio**.
4. Install required packages (if not already installed):
```r
install.packages(c("shiny","readxl","dplyr","ggplot2","stringr","tidyr"))
