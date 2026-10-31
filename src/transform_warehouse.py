from pathlib import Path

from sqlalchemy import text

from src.db_connector import get_engine


BASE_DIR = Path(__file__).resolve().parent.parent
SQL_DIR = BASE_DIR / "sql"


def execute_sql_file(connection, filename):
    file_path = SQL_DIR / filename

    if not file_path.exists():
        raise FileNotFoundError(f"SQL file not found: {file_path}")

    sql = file_path.read_text(encoding="utf-8")

    # Our UPSERT scripts contain a USE dw statement.
    # The database is already selected by get_engine("dw").
    statements = [
        statement.strip()
        for statement in sql.split(";")
        if statement.strip()
    ]

    for statement in statements:
        connection.execute(text(statement))

    print(f"Executed: {filename}")


def transform_warehouse():
    engine = get_engine("dw")

    try:
        with engine.begin() as connection:
            execute_sql_file(
                connection,
                "04_upsert_dimensions.sql"
            )

            execute_sql_file(
                connection,
                "05_upsert_fact_sales.sql"
            )

        print("Warehouse transformation completed successfully.")

    finally:
        engine.dispose()


if __name__ == "__main__":
    transform_warehouse()