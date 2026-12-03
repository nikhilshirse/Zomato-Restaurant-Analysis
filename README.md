#  Zomato Restaurant Analysis

## 1. Project Overview

The Zomato Restaurant Analysis** project is an end-to-end Data Analytics project focused on analyzing restaurant data to discover meaningful business insights and understand restaurant industry trends.

Zomato is a popular restaurant discovery and food delivery platform that provides information about restaurants, including their locations, cuisines, customer ratings, average cost, online delivery availability, and table booking facilities.

In this project, I analyzed a dataset containing **9,551 restaurant records and 21 columns** to understand restaurant distribution across countries and cities, customer preferences, restaurant ratings, popular cuisines, pricing patterns, and service availability.

The project follows a complete data analytics workflow using **Python, PostgreSQL, and Microsoft Power BI.

- Python was used for data cleaning, preprocessing, exploratory data analysis (EDA), and visualizations.
- PostgreSQL was used to store the cleaned data and perform SQL queries for business analysis.
- Power BI was used to create an interactive dashboard with KPIs, charts, and slicers.

The main purpose of this project is to transform raw restaurant data into useful insights that can help understand restaurant performance, customer preferences, and market trends.

## 2. Tools & Technologies Used

### Python
Python was used for data cleaning, preprocessing, exploratory data analysis, and visualization.

Libraries used:
- Pandas – Data manipulation and analysis.
- NumPy – Numerical operations.
- Matplotlib – Data visualization.
- Seaborn – Statistical data visualization.
- OpenPyXL – Reading Excel files.

Tasks performed:
- Loaded and explored the raw dataset.
- Checked and handled missing values.
- Checked duplicate records.
- Merged country information using country codes.
- Performed exploratory data analysis.
- Analyzed ratings, votes, cuisines, pricing, and restaurant distribution.
- Created charts to understand important trends.
- Exported the cleaned dataset for SQL and Power BI.

### PostgreSQL
PostgreSQL was used as the relational database for storing and analyzing restaurant data.

Tool used: pgAdmin 4

SQL concepts used:
- SELECT, WHERE, ORDER BY
- GROUP BY and HAVING
- Aggregate functions (COUNT, SUM, AVG, MIN, MAX)
- CASE statements
- Subqueries
- JOIN operations (INNER JOIN)
- String functions
- REGEXP_SPLIT_TO_TABLE

Tasks performed:
- Created the project database.
- Created restaurant and country-code tables.
- Imported cleaned CSV data.
- Verified the imported records.
- Joined restaurant data with country information.
- Performed business analysis using SQL queries.

### Microsoft Power BI
Power BI Desktop was used to build an interactive dashboard.

Features used:
- KPI Cards
- Clustered Bar Chart
- Clustered Column Chart
- Donut Chart
- Pie Chart
- Slicers
- Visual-level filters
- Data aggregation

Dashboard highlights:
- Total Restaurants
- Average Restaurant Rating
- Total Votes
- Online Delivery Restaurants
- Average Cost for Two (India)
- Top 10 Cities
- Rating Distribution
- Cuisine Analysis
- Price Range Distribution
- Online Delivery Distribution

## 3. Project Objectives

The major objectives of this project are:

1. Country-wise Restaurant Analysis:** Identify the countries with the highest number of restaurants.

2. City-wise Restaurant Analysis: Find the cities with the maximum restaurant presence.

3. Rating Analysis: Understand restaurant rating distribution and calculate average ratings.

4. Cuisine Analysis: Identify the most popular cuisines available in the dataset.

5. Price Range Analysis: Understand the distribution of restaurants across different price categories.

6. Online Delivery Analysis: Analyze the availability and percentage of restaurants providing online delivery.

7. Table Booking Analysis: Study how many restaurants provide table booking facilities.

8. Customer Engagement Analysis: Analyze restaurant votes to identify highly popular restaurants.

9. Restaurant Chain Analysis: Identify restaurant brands with the highest number of outlets.

10. Dashboard Development: Build an interactive Power BI dashboard to present important business insights.

## 4. Dataset Information

### Dataset Source

The dataset used in this project is the Zomato Restaurants Dataset**, obtained from Kaggle.

Dataset platform: Kaggle

Dataset link: [Zomato Restaurants Dataset](https://www.kaggle.com/datasets/shrutimehta/zomato-restaurants-data)

The dataset contains restaurant-related information collected from Zomato, including restaurant names, locations, cuisines, ratings, votes, pricing, and service availability.

### Dataset Details

| Description | Details |
|---|---|
| Dataset Name | Zomato Restaurants Dataset |
| Total Records | 9,551 |
| Total Columns | 21 |
| File Format | CSV |
| Additional File | Country-Code.xlsx |
| Main File | zomato.csv |
| Data Type | Structured Data |

### Important Dataset Columns

| Column Name | Description |
|---|---|
| Restaurant ID | Unique restaurant identifier |
| Restaurant Name | Name of the restaurant |
| Country Code | Unique country identifier |
| City | City where the restaurant is located |
| Address | Restaurant address |
| Locality | Restaurant locality |
| Locality Verbose | Detailed locality information |
| Longitude | Geographical longitude |
| Latitude | Geographical latitude |
| Cuisines | Types of cuisines served |
| Average Cost for two | Approximate cost for two people |
| Currency | Currency used for pricing |
| Has Table Booking | Table booking availability |
| Has Online Delivery | Online delivery availability |
| Is Delivering Now | Current delivery status in the dataset |
| Switch to Order Menu | Order menu availability indicator |
| Price Range | Restaurant price category |
| Aggregate Rating | Overall restaurant rating |
| Rating Color | Color assigned to the rating |
| Rating Text | Rating category |
| Votes | Number of customer votes |

### Additional Dataset

The project also uses `Country-Code.xlsx`, which contains country codes and their corresponding country names.

This file was used to map country codes to country names and create country-wise analysis.


## 5. Project Workflow

1. Data Collection: Downloaded the Zomato restaurant dataset from Kaggle.
2. Data Exploration: Loaded the dataset into Python and examined its structure.
3. Data Cleaning: Handled missing values, checked duplicates, and prepared the dataset.
4. Data Transformation: Mapped country codes to country names using the country-code Excel file.
5. Exploratory Data Analysis: Analyzed restaurant distribution, ratings, cuisines, votes, and pricing.
6. Data Export: Saved the cleaned dataset as a CSV file.
7. SQL Analysis: Imported the cleaned dataset into PostgreSQL and performed business queries.
8. Dashboard Development: Connected the cleaned data to Power BI and created an interactive dashboard.
9. Insights Generation: Identified important patterns and trends from the analysis.

## 6. Key Business Questions

- Which country has the highest number of restaurants?
- Which cities have the most restaurants?
- What is the average restaurant rating?
- Which cuisines are most popular?
- What is the distribution of restaurants by price range?
- How many restaurants offer online delivery?
- How many restaurants provide table booking?
- Which restaurants have received the highest number of votes?
- Which restaurant chains have the most outlets?
- How does restaurant pricing vary across price categories?

## 7. Key Findings

- The dataset contains 9,551 restaurants across 15 countries.
- India has the highest number of restaurants, with 8,652 restaurants (90.59%).
- New Delhi has the highest number of restaurants, with 5,473 restaurants.
- The average restaurant rating, excluding unrated restaurants, is approximately 3.44.
- North Indian is the most frequently listed cuisine.
- Approximately 25.66% of restaurants offer online delivery.
- Approximately 12.12% of restaurants provide table booking.
- Price Range 1 contains the highest number of restaurants, with 4,444 restaurants.
- The dataset contains approximately 1.50 million customer votes.

## 8. Skills Demonstrated

Through this project, I demonstrated practical skills in:

- Data Cleaning and Preprocessing
- Exploratory Data Analysis (EDA)
- Python Programming
- Pandas and NumPy
- Data Visualization
- SQL Query Writing
- PostgreSQL Database Management
- Data Integration using JOIN
- Business Analysis
- Power BI Dashboard Development
- Data Interpretation and Insight Generation

## 9. Project Conclusion

This project provided practical experience in performing an end-to-end data analytics workflow, starting from raw data collection and cleaning to SQL-based analysis and interactive dashboard development.

By using Python, PostgreSQL, and Power BI, the project transformed raw Zomato restaurant data into meaningful business insights.

The analysis helped identify restaurant distribution patterns, customer rating trends, popular cuisines, pricing categories, and service availability.

This project demonstrates how data analytics tools can be used to explore real-world datasets and support data-driven business understanding.

---

Author : Nikhil Shirse

Project Category: Data Analytics

Tools: Python | PostgreSQL | Power BI

Dataset: Zomato Restaurants Dataset