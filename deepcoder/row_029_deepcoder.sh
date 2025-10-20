# ===== ROW 029 - DEEPCODER CODE =====
# Original Prompt: "Develop a Python script to execute SQL queries in an AWS Aurora database, fetch the results, and perform an analysis using Pandas. The query should retrieve not only sales data, but also related customer and region info from the last two quarters from tables 'sales', 'customers', and 'region'."
# Total Code Blocks: 2
# Dominant Language: bash
# ==================================================

# --- Block 00 (bash) ---
pip install psycopg2 pandas

# ----------------------------------------

# --- Block 01 (python) ---
import psycopg2
import pandas as pd
from datetime import datetime, timedelta

# Database connection parameters
db_params = {
    "dbname": "your_database_name",
    "user": "your_username",
    "password": "your_password",
    "host": "your_aurora_endpoint",  # e.g., endpoint from AWS RDS console
    "port": "5432"  # default PostgreSQL port for Aurora on AWS
}

# Function to execute a query and return the results as a DataFrame
def fetch_data(query):
    conn = psycopg2.connect(**db_params)
    cursor = conn.cursor()
    cursor.execute(query)
    columns = [desc[0] for desc in cursor.description]
    data = cursor.fetchall()
    df = pd.DataFrame(data, columns=columns)
    cursor.close()
    conn.close()
    return df

# Define the SQL query to fetch sales and related data from the last two quarters
today = datetime.now()
two_quarters_ago = today - timedelta(weeks=26)  # approximately 6 months ago
query = f"""
SELECT s.sale_id, s.amount, c.customer_name, r.region_name, s.sale_date
FROM sales s
JOIN customers c ON s.customer_id = c.customer_id
JOIN region r ON c.region_id = r.region_id
WHERE s.sale_date >= '{two_quarters_ago.date()}' AND s.sale_date <= '{today.date()}';
"""

# Fetch data from the database
data = fetch_data(query)

# Display basic information and the first few rows of the DataFrame
print(data.info())
print(data.head())

# Perform analysis (example: aggregate sales by region)
sales_by_region = data.groupby('region_name')['amount'].sum()
print("\nSales by Region:")
print(sales_by_region)

# You can extend this script to include more complex analyses, visualizations, or even machine learning tasks using the retrieved data.

# ----------------------------------------

