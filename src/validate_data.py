from sqlalchemy import text

from src.db_connector import get_engine


def validate_data():
    engine = get_engine("dw")

    checks = {
        "Fact and staging row counts match": """
            SELECT
                (SELECT COUNT(*) FROM dw.fact_sales) =
                (SELECT COUNT(*) FROM stg.order_details)
        """,

        "No duplicate order-product pairs": """
            SELECT COUNT(*) = 0
            FROM (
                SELECT order_id, product_key
                FROM dw.fact_sales
                GROUP BY order_id, product_key
                HAVING COUNT(*) > 1
            ) AS duplicates
        """,

        "No missing required keys": """
            SELECT COUNT(*) = 0
            FROM dw.fact_sales
            WHERE order_id IS NULL
               OR product_key IS NULL
               OR date_key IS NULL
        """,

        "No negative quantities": """
            SELECT COUNT(*) = 0
            FROM dw.fact_sales
            WHERE quantity < 0
        """,

        "No negative net sales": """
            SELECT COUNT(*) = 0
            FROM dw.fact_sales
            WHERE net_sales < 0
        """
    }

    failed_checks = []

    try:
        with engine.connect() as connection:
            for check_name, query in checks.items():
                result = connection.execute(
                    text(query)
                ).scalar()

                if result == 1:
                    print(f"PASS: {check_name}")
                else:
                    print(f"FAIL: {check_name}")
                    failed_checks.append(check_name)

        if failed_checks:
            raise ValueError(
                f"{len(failed_checks)} data quality checks failed."
            )

        print("\nAll data quality checks passed!")

    finally:
        engine.dispose()


if __name__ == "__main__":
    validate_data()
