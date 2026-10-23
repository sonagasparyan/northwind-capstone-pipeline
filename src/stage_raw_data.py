# Script to load raw CSVs into staging schema
import pandas as pd
from sqlalchemy import create_engine
from db_connector import get_engine

def load_csv_to_staging():
    engine = get_engine()

    csv_files = {
        "orders": "data/raw/orders.csv",
        "customers": "data/raw/customers.csv",
        "products": "data/raw/products.csv",
        "categories": "data/raw/categories.csv",
        "suppliers": "data/raw/suppliers.csv",
        "employees": "data/raw/employees.csv",
        "order_details": "data/raw/order_details.csv",
        "shippers": "data/raw/shippers.csv",
        "regions": "data/raw/regions.csv",
        "territories": "data/raw/territories.csv",
        "employee_territories": "data/raw/employee_territories.csv",
        "customer_demographics": "data/raw/customer_demographics.csv",
        "customer_customer_demo": "data/raw/customer_customer_demo.csv"
    }

    for table, path in csv_files.items():
        df = pd.read_csv(path)
        df.to_sql(table, engine, schema="stg", if_exists="replace", index=False)
        print(f"Loaded {table} into staging schema.")

if __name__ == "__main__":
    load_csv_to_staging()
