# Global Layoffs Data Analysis (SQL)

## Project Overview
This project analyses global layoff data to identify trends across companies,
industries, countries, and time periods.

The project focuses on:
- Data cleaning and standardisation
- Identifying duplicate records
- Exploratory data analysis using SQL
- Trend and ranking analysis using window functions

## Tools Used
- MySQL (CTEs, Window Functions, Aggregations)

## Data Cleaning Summary
- Removed duplicate records using ROW_NUMBER()
- Standardised date formats
- Handled NULL and blank industry values
- Created a cleaned staging table for analysis

## Key Insights
- Tech companies accounted for the largest share of layoffs
- Layoffs peaked during specific economic downturn periods
- The US experienced the highest total layoffs
- Certain companies consistently ranked in the top 5 layoffs per year

## Files
- `01_Data_Cleaning.sql`: Data preparation and cleaning
- `02_Exploratory_Analysis.sql`: Analytical queries and insights

