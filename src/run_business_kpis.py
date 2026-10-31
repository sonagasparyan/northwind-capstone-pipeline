# Գործարկում ենք SQL ֆայլի բոլոր SELECT հարցումները և առանձին ցուցադրում դրանց արդյունքները։

from pathlib import Path
import pandas as pd
from sqlalchemy import text
from src.db_connector import get_engine

sql = Path("sql/06_business_kpis.sql").read_text(
    encoding="utf-8"
)

queries = [
    query.strip()
    for query in sql.split(";")
    if query.strip()
]

engine = get_engine("dw")

with engine.connect() as connection:
    for number, query in enumerate(queries, start=1):
        result = pd.read_sql(text(query), connection)

        print(f"\n{'=' * 20} QUERY {number} {'=' * 20}")
        print(result.to_string(index=False))

engine.dispose()
