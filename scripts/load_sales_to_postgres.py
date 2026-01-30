import pandas as pd
from sqlalchemy import create_engine

# --- DB connection ---
DB_URL = "postgresql://postgres:kob345@localhost:5432/analytics_db"
engine = create_engine(DB_URL)

# --- Load CSV ---
df = pd.read_csv("D:/product-demand-forecasting/data/raw_sales.csv", parse_dates=["order_date"])

# --- Load into Postgres ---
df.to_sql(
    "sales_orders",
    engine,
    if_exists="replace",   # replace for learning; later use append/upsert
    index=False
)

print("Data loaded successfully into sales_orders")
