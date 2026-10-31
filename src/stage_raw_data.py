# Script to load raw CSVs into staging schema
from pathlib import Path

import pandas as pd

from src.db_connector import get_engine


BASE_DIR = Path(__file__).resolve().parent.parent
RAW_DATA_DIR = BASE_DIR / "data" / "raw"


def load_csv_to_staging():
    engine = get_engine("stg")

    csv_files = sorted(RAW_DATA_DIR.glob("*.csv"))

    if not csv_files:
        raise FileNotFoundError(
            f"No CSV files found in {RAW_DATA_DIR}"
        )

    print(f"Found {len(csv_files)} CSV files.")

    for csv_file in csv_files:
        table_name = csv_file.stem

        print(f"Loading {csv_file.name}...")

        df = pd.read_csv(csv_file)

        df.to_sql(
            name=table_name,
            con=engine,
            if_exists="replace",
            index=False
        )

        print(
            f"Loaded {len(df)} rows into stg.{table_name}"
        )

    engine.dispose()

    print("Staging load completed successfully.")


if __name__ == "__main__":
    load_csv_to_staging()
