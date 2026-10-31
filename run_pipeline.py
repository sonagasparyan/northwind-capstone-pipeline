from datetime import datetime

from src.stage_raw_data import load_csv_to_staging
from src.transform_warehouse import transform_warehouse
from src.validate_data import validate_data


def run_pipeline():
    start_time = datetime.now()

    print("=" * 50)
    print("NORTHWIND ETL PIPELINE STARTED")
    print(f"Start time: {start_time}")
    print("=" * 50)

    try:
        print("\nSTEP 1: Loading CSV files into staging...")
        load_csv_to_staging()

        print("\nSTEP 2: Updating Data Warehouse...")
        transform_warehouse()

        print("\nSTEP 3: Validating data quality...")
        validate_data()

        end_time = datetime.now()
        duration = end_time - start_time

        print("\n" + "=" * 50)
        print("PIPELINE COMPLETED SUCCESSFULLY")
        print(f"End time: {end_time}")
        print(f"Duration: {duration}")
        print("=" * 50)

    except Exception as error:
        print("\nPIPELINE FAILED")
        print(f"Error: {error}")
        raise


if __name__ == "__main__":
    run_pipeline()
