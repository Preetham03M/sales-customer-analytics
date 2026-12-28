-- Sales & Customer Analytics database setup (MySQL 8)
-- Before running, enable local infile on the server and client if needed:
-- SET GLOBAL local_infile = 1;

CREATE DATABASE IF NOT EXISTS sales_customer_analytics;
USE sales_customer_analytics;

DROP TABLE IF EXISTS clean_sales_data;
DROP TABLE IF EXISTS raw_sales_data;

CREATE TABLE raw_sales_data (
    Invoice_ID VARCHAR(30),
    Invoice_Date VARCHAR(30),
    City VARCHAR(100),
    Store_Format VARCHAR(100),
    Category VARCHAR(100),
    Brand VARCHAR(100),
    Channel VARCHAR(100),
    Payment_Mode VARCHAR(100),
    Units VARCHAR(30),
    Cost_Price VARCHAR(30),
    Selling_Price VARCHAR(30),
    Revenue VARCHAR(30),
    Cost VARCHAR(30),
    Margin VARCHAR(30),
    `Margin_%` VARCHAR(30),
    Stock_On_Hand VARCHAR(30),
    Reorder_Level VARCHAR(30),
    Lead_Time_Days VARCHAR(30),
    Customer_Age VARCHAR(30),
    Customer_Gender VARCHAR(30),
    Loyalty_Flag VARCHAR(10)
);

-- Change this path to the Raw CSV location on your computer.
LOAD DATA LOCAL INFILE 'Raw/sales_customer_analytics_raw.csv'
INTO TABLE raw_sales_data
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

CREATE TABLE clean_sales_data AS
SELECT DISTINCT
    Invoice_ID,
    STR_TO_DATE(Invoice_Date, '%d-%m-%Y %H:%i') AS Invoice_Date,
    TRIM(City) AS City,
    TRIM(Store_Format) AS Store_Format,
    TRIM(Category) AS Category,
    TRIM(Brand) AS Brand,
    TRIM(Channel) AS Channel,
    TRIM(Payment_Mode) AS Payment_Mode,
    CAST(Units AS SIGNED) AS Units,
    CAST(Cost_Price AS DECIMAL(12, 4)) AS Cost_Price,
    CAST(Selling_Price AS DECIMAL(12, 4)) AS Selling_Price,
    CAST(Revenue AS DECIMAL(14, 4)) AS Revenue,
    CAST(Cost AS DECIMAL(14, 4)) AS Cost,
    CAST(Margin AS DECIMAL(14, 4)) AS Margin,
    CAST(`Margin_%` AS DECIMAL(10, 6)) AS `Margin_%`,
    CAST(Stock_On_Hand AS SIGNED) AS Stock_On_Hand,
    CAST(Reorder_Level AS SIGNED) AS Reorder_Level,
    CAST(Lead_Time_Days AS SIGNED) AS Lead_Time_Days,
    CAST(NULLIF(Customer_Age, '') AS SIGNED) AS Customer_Age,
    NULLIF(TRIM(Customer_Gender), '') AS Customer_Gender,
    CAST(Loyalty_Flag AS SIGNED) AS Loyalty_Flag
FROM raw_sales_data
WHERE Invoice_ID IS NOT NULL
  AND Invoice_ID <> '';

-- Validation checks
SELECT COUNT(*) AS clean_rows, COUNT(DISTINCT Invoice_ID) AS total_orders
FROM clean_sales_data;

SELECT
    SUM(Units) AS total_units,
    ROUND(SUM(Revenue), 2) AS total_revenue,
    ROUND(SUM(Margin), 2) AS total_profit,
    ROUND(SUM(Margin) / SUM(Revenue) * 100, 2) AS profit_margin_percent
FROM clean_sales_data;
