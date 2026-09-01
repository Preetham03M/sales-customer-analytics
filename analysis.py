import os
import pandas as pd
from sqlalchemy import create_engine
from sqlalchemy.engine import URL
from dotenv import load_dotenv

load_dotenv()

password = os.getenv("DB_PASSWORD")
url = URL.create(
    "mysql+mysqlconnector",
    username=os.getenv("DB_USER", "root"),
    password=password,
    host=os.getenv("DB_HOST", "localhost"),
    database=os.getenv("DB_NAME", "sales_customer_analytics")
)
engine = create_engine(url)

try:
    df = pd.read_sql("select * from clean_sales_data", engine)
except Exception as e:
    print(f"Error loading data: {e}")
    exit()

df["Invoice_Date"] = pd.to_datetime(df["Invoice_Date"])
df["Customer_Age"] = pd.to_numeric(df["Customer_Age"], errors="coerce")
df["Customer_Gender"] = df["Customer_Gender"].replace("nan", pd.NA)

print(f"Rows: {len(df)}, Columns: {len(df.columns)}")
print("\nMissing values:\n", df.isnull().sum())

# Business KPIs
total_orders = df["Invoice_ID"].nunique()
total_units = df["Units"].sum()
total_revenue = df["Revenue"].sum()
total_profit = df["Margin"].sum()
profit_margin = (total_profit / total_revenue * 100) if total_revenue else 0

print("\nBusiness KPIs")
print(f"Orders: {total_orders}")
print(f"Units: {total_units}")
print(f"Revenue: {total_revenue:.2f}")
print(f"Profit: {total_profit:.2f}")
print(f"Profit Margin: {profit_margin:.2f}%")

# Category Analysis
category_analysis = df.groupby("Category").agg(
    Revenue=("Revenue", "sum"),
    Profit=("Margin", "sum")
).reset_index()
category_analysis["Profit_Margin"] = category_analysis["Profit"] / category_analysis["Revenue"] * 100
category_analysis = category_analysis.sort_values("Revenue", ascending=False)
print("\nCategory Analysis\n", category_analysis)

# Monthly Analysis
monthly_analysis = df.groupby(df["Invoice_Date"].dt.month).agg(
    Revenue=("Revenue", "sum"),
    Profit=("Margin", "sum")
).reset_index().rename(columns={"Invoice_Date": "Month"})
print("\nMonthly Analysis\n", monthly_analysis)

# Customer Loyalty
customer_analysis = df.groupby("Loyalty_Flag").agg(
    Orders=("Invoice_ID", "nunique"),
    Units=("Units", "sum"),
    Revenue=("Revenue", "sum")
).reset_index()
customer_analysis["Avg_Revenue_Per_Order"] = customer_analysis["Revenue"] / customer_analysis["Orders"]
print("\nCustomer Loyalty Analysis\n", customer_analysis)

# Age Group Analysis
age_df = df.dropna(subset=["Customer_Age"]).copy()
age_df["Age_Group"] = pd.cut(
    age_df["Customer_Age"],
    bins=[0, 24, 34, 44, 54, float("inf")],
    labels=["Under 25", "25-34", "35-44", "45-54", "55+"]
)
age_analysis = age_df.groupby("Age_Group", observed=False).agg(
    Orders=("Invoice_ID", "nunique"),
    Revenue=("Revenue", "sum")
).reset_index()
print("\nAge Group Analysis\n", age_analysis)