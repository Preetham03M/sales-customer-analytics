# Sales & Customer Analytics System

This project is a sales and customer analytics system built using MySQL, Python, and Power BI.

The idea behind the project was simple: take sales data stored in a database, clean and analyze it with Python, and then turn the results into an interactive Power BI dashboard.

The project looks at overall sales performance, revenue and profit, category and city performance, sales channels, customer loyalty, and customer age groups.

## What the project covers

The project is built around a cleaned sales dataset containing 100,000 records.

The analysis covers:

- Total orders, units, revenue, profit, and profit margin
- Revenue and profit across product categories
- Monthly revenue and profit trends
- Revenue across different sales channels
- Revenue across cities
- Customer loyalty performance
- Revenue across different customer age groups

The Python analysis is used to calculate and check the business metrics, while Power BI is used to present the results through an interactive dashboard.

## Tools used

- **MySQL** - used to store and work with the sales data
- **Python** - used for data loading, cleaning, and analysis
- **Pandas** - used for working with the data and calculating the analysis results
- **SQLAlchemy** - used to connect Python to MySQL
- **MySQL Connector/Python** - used for the MySQL connection
- **python-dotenv** - used to keep database credentials in environment variables
- **Power BI** - used to build the dashboards and interactive visualizations

## Project structure

```text
Sales & Customer Analytics System/
│
├── PowerBI/
│   └── Sales_Customer_Analytics.pbix
│
├── Screenshots/
│   ├── sales-dashboard.png
│   └── customer-analysis.png
│
├── analysis.py
├── .env.example
├── .gitignore
├── requirements.txt
└── README.md

```

## Python analysis

The `analysis.py` script connects to the MySQL database and loads the `clean_sales_data` table.

Before doing the analysis, it converts the invoice date into a date format, converts customer age into numeric values, and handles missing customer gender values.

The script then calculates the main business KPIs and produces separate analyses for product categories, monthly performance, customer loyalty, and customer age groups.

The analysis is printed in the terminal so the results can be checked before using them in Power BI.

## Business KPIs

The project calculates five main business metrics:

- **Orders:** 99,938
- **Units:** 299,829
- **Revenue:** 39,335,134.29
- **Profit:** 7,873,686.87
- **Profit Margin:** 20.02%

These metrics give a quick view of the overall sales and profitability of the business.

## Power BI dashboard

The Power BI report is split into two pages.

### Page 1: Sales & Customer Analytics

This page gives an overall view of the business. It includes five KPI cards and four charts covering revenue trends, sales channels, product categories, and city performance.

### Page 2: Customer Analysis

This page focuses on customer behavior. It includes filters for city, category, and channel, along with analysis of customer loyalty and age groups.

The filters on this page can be used to explore how the customer metrics change for different parts of the business.

## Dashboard screenshots

### Sales & Customer Analytics

![Sales Dashboard](Screenshots/Sales%20Dashboard.png)

### Customer Analysis

![Customer Analysis](Screenshots/Customers%20Analysis.png)

## Key findings

A few points stood out from the analysis:

- The business generated about **39.34M in revenue** with a **20.02% profit margin**.
- **Fruits** had the highest revenue among the categories, while **Dairy** had the lowest.
- **August** recorded the highest monthly revenue, while **February** recorded the lowest.
- Revenue was fairly evenly distributed across the three sales channels.
- Customers marked as loyal had a slightly higher average revenue per order than non-loyal customers.
- The **55+** age group generated the highest revenue among the age groups with available age data.

## Setup

### 1. Install the required Python packages

```bash
pip install -r requirements.txt
```

### 2. Set up the MySQL database

Make sure MySQL is running and the sales_customer_analytics database contains the clean_sales_data table.

### 3. Configure the database connection

Create a .env file in the project folder and add your MySQL details:

```bash
DB_USER=root
DB_PASSWORD=your_mysql_password
DB_HOST=localhost
DB_NAME=sales_customer_analytics
```

Use .env.example as a reference.

### 4. Run the Python analysis

```
python analysis.py
```

## Security

Database credentials are kept in the `.env` file and are not included in the GitHub repository.

The repository contains `.env.example` with placeholder values so the required variables are clear without exposing any credentials.

## Project outcome

This project brings together database management, Python-based analysis, and Power BI reporting in one workflow.

The final report makes it easier to look at overall business performance and then explore customer behavior through interactive filters.

The main workflow is:

MySQL → Python → Power BI
