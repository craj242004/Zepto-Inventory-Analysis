# Zepto Inventory Analysis Using PostgreSQL

## Project Overview

This project analyzes the Zepto Inventory Dataset from Kaggle using PostgreSQL. The objective was to clean raw inventory data, perform exploratory data analysis (EDA), and generate business insights using SQL.

## Dataset

**Dataset Name:** Zepto Inventory Dataset

**Source:** Kaggle

The dataset contains information about product categories, prices, discounts, inventory levels, stock availability, and product weights.

## Tools Used

* PostgreSQL
* SQL
* Kaggle Dataset

## Data Cleaning

The following data cleaning steps were performed:

* Created a structured table with appropriate data types.
* Checked for missing (NULL) values.
* Identified duplicate products.
* Detected invalid records where MRP or selling price was zero.
* Removed invalid records.
* Standardized price values by converting paise to rupees.

## Exploratory Data Analysis

Performed basic exploration including:

* Total number of records.
* Sample data inspection.
* Distinct product categories.
* Stock availability analysis.
* Duplicate product identification.

## Business Questions Solved

### 1. Top 10 Products with Highest Discount Percentage

Identified products offering the maximum discounts.

### 2. High MRP Products That Are Out of Stock

Found premium products currently unavailable.

### 3. Estimated Revenue by Category

Calculated category-wise potential revenue using available inventory.

### 4. Premium Products with Low Discounts

Identified products with MRP above ₹500 and discount below 10%.

### 5. Categories with Highest Average Discount

Ranked categories based on average discount percentage.

### 6. Best Value Products by Price Per Gram

Calculated price per gram for products weighing more than 100 grams.

### 7. Product Segmentation by Weight

Classified products into:

* Low
* Medium
* Bulk

### 8. Total Inventory Weight by Category

Calculated category-wise inventory weight in kilograms.

## Key Skills Demonstrated

* SQL
* PostgreSQL
* Data Cleaning
* Data Validation
* Data Transformation
* Exploratory Data Analysis (EDA)
* Aggregations
* CASE Statements
* GROUP BY & HAVING
* Business Analytics

## Key Insights

* Some categories offered significantly higher discounts than others.
* Several premium products were out of stock despite high MRP values.
* Price-per-gram analysis identified products offering the best value.
* Inventory weight distribution varied across categories.
* Revenue contribution differed significantly between product categories.

## Project Structure

Zepto-Inventory-Analysis/

├── zepto_analysis.sql

├── README.md

├── zepto_inventory_dataset.xlsx

└── screenshots/

```
├── data_cleaning.png

├── business_queries.png

└── results.png
```

## Author

**Charan Raj**

Aspiring Data Analyst | SQL | PostgreSQL | Data Analytics
