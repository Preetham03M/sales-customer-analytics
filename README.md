# Sales & Customer Analytics System

Sales and customer analytics project built with MySQL, Python, Pandas, and Power BI.

The workflow is simple: sales data is stored in MySQL, checked and analysed with Python, and presented in an interactive Power BI dashboard.

## What the project covers

The dataset contains 100,000 sales records. The analysis covers:

- Orders, units, revenue, profit, and profit margin
- Monthly revenue trend
- Revenue by category, city, and sales channel
- Profit margin by category, city, and channel
- Average order value for loyal and non-loyal customers
- Revenue by customer age group, including unknown age

## Tools used

- **MySQL** for storing and preparing the sales data
- **Python and Pandas** for checking and analysing the data
- **SQLAlchemy and MySQL Connector/Python** for connecting Python to MySQL
- **python-dotenv** for keeping database credentials outside the code
- **Power BI** for the interactive dashboard

## Project structure

```text
sales-customer-analytics/
├── PowerBI/
│   └── Sales_Customer_Analytics.pbix
├── Raw/
│   └── sales_customer_analytics_raw.csv
├── Screenshots/
│   ├── Screenshot-1.png
│   ├── Screenshot-2.png
│   └── Screenshot-3.png
├── analysis.py
├── setup_database.sql
├── requirements.txt
├── .env.example
├── .gitignore
└── README.md
```

## Business KPIs

- **Orders:** 99,938
- **Units sold:** 299,829
- **Revenue:** 39,335,134.29
- **Profit:** 7,873,686.87
- **Profit margin:** 20.02%

## Power BI dashboard

### Page 1: Sales Overview

Shows the main KPIs, monthly revenue trend, and revenue by channel, category, and city.

### Page 2: Customer Analysis

Shows average order value for loyal and non-loyal customers and revenue by age group. Category, city, and channel slicers allow the customer results to be filtered.

### Page 3: Profit Analysis

Compares profit margin by category, city, and channel, with a category table showing revenue, profit, and margin.

## Dashboard screenshots

### Sales Overview

![Sales Dashboard](Screenshots/Screenshot-1.png)

### Customer Analysis

![Customers Analysis](Screenshots/Screenshot-2.png)

### Profit Analysis

![Profit Analysis](Screenshots/Screenshot-3.png)

## Key findings

- The business generated **39.34M revenue** with a **20.02% profit margin**.
- **Fruits** had the highest category revenue at about **4.99M**, while **Dairy** had the lowest at about **4.79M**.
- **Grocery** had the highest profit margin at **20.14%**. **Beverages** had the lowest at **19.90%**.
- **August** had the highest monthly revenue and **February** the lowest.
- Revenue was almost evenly split across Omnichannel, Online, and Offline channels.
- Channel profit margin was also stable: Omnichannel **20.04%**, Online **20.02%**, and Offline **19.99%**.
- **Pune** had the highest city profit margin at **20.15%**; **Ahmedabad** had the lowest at **19.92%**.
- Loyal customers had a slightly higher average order value than non-loyal customers: **396 vs 393**.
- Among customers with known age, revenue was similar across the 25–54 and 55+ groups at about **5.0M–5.1M** each.
- Age was missing for about **15.8M revenue**, so improving age data collection is important before making strong age-based decisions.

## Python analysis

`analysis.py` connects to MySQL, loads the `clean_sales_data` table, checks missing values, and calculates:

- Business KPIs
- Category revenue, profit, and margin
- Monthly revenue and profit
- Loyalty orders, units, revenue, and average revenue per order
- Age-group orders and revenue

## Setup

### 1. Install Python packages

```bash
pip install -r requirements.txt
```

### 2. Create the MySQL database

Open `setup_database.sql` in MySQL Workbench. Update the CSV path if needed, then run the script. It creates the `sales_customer_analytics` database, imports the raw CSV, cleans the data types, and creates the `clean_sales_data` table.

### 3. Configure the database connection

Create a `.env` file using `.env.example` as a reference:

```text
DB_USER=root
DB_PASSWORD=your_mysql_password
DB_HOST=localhost
DB_NAME=sales_customer_analytics
```

### 4. Run the Python analysis

```bash
python analysis.py
```

### 5. Open the dashboard

Open `PowerBI/Sales_Customer_Analytics.pbix` in Power BI Desktop.

## Security

Database credentials are stored in a local `.env` file and are not included in this repository. `.env.example` contains placeholder values only.

## Limitations

- The dataset appears synthetic, so category, city, channel, and margin differences are very small.
- Customer age is missing for a large share of revenue.
- Revenue and profit values are shown in the dataset's currency units; the source does not state a currency code.
