# Script to transform staging data into warehouse tables

from db_connector import get_engine

def run_sql_script(engine, script_path):
    """Կարդում է SQL ֆայլը և աշխատեցնում տվյալների բազայում"""
    with open(script_path, "r") as file:
        sql_commands = file.read()
    with engine.connect() as conn:
        for command in sql_commands.split(";"):
            if command.strip():
                conn.execute(command)

def run_transformations():
    engine = get_engine()

    # 1․ Dimensions update
    run_sql_script(engine, "sql/04_upsert_dimensions.sql")

    # 2․ FactSales populate
    run_sql_script(engine, "sql/05_upsert_fact_sales.sql")

    print("✅ Warehouse transformations completed successfully.")

if __name__ == "__main__":
    run_transformations()

