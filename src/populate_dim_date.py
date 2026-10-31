from datetime import date, timedelta
from calendar import monthrange

from sqlalchemy import text

from src.db_connector import get_engine


START_DATE = date(1996, 7, 4)
END_DATE = date(9999, 12, 31)
BATCH_SIZE = 5000


def populate_dim_date():
    engine = get_engine("dw")

    insert_sql = text("""
        INSERT INTO dw.dim_date (
            date_key,
            full_date,
            year_number,
            quarter_number,
            month_number,
            month_name,
            day_number,
            day_of_week,
            day_name,
            day_of_year,
            week_number,
            iso_week_number,
            is_weekend,
            is_month_start,
            is_month_end,
            is_quarter_start,
            is_quarter_end,
            is_year_start,
            is_year_end
        )
        VALUES (
            :date_key,
            :full_date,
            :year_number,
            :quarter_number,
            :month_number,
            :month_name,
            :day_number,
            :day_of_week,
            :day_name,
            :day_of_year,
            :week_number,
            :iso_week_number,
            :is_weekend,
            :is_month_start,
            :is_month_end,
            :is_quarter_start,
            :is_quarter_end,
            :is_year_start,
            :is_year_end
        )
        ON DUPLICATE KEY UPDATE
            full_date = VALUES(full_date)
    """)

    current_date = START_DATE
    batch = []
    total_processed = 0

    try:
        while current_date <= END_DATE:
            year = current_date.year
            month = current_date.month
            day = current_date.day

            last_day = monthrange(year, month)[1]

            row = {
                "date_key": year * 10000 + month * 100 + day,
                "full_date": current_date,
                "year_number": year,
                "quarter_number": (month - 1) // 3 + 1,
                "month_number": month,
                "month_name": current_date.strftime("%B"),
                "day_number": day,
                "day_of_week": current_date.isoweekday(),
                "day_name": current_date.strftime("%A"),
                "day_of_year": current_date.timetuple().tm_yday,
                "week_number": (
                    (current_date.timetuple().tm_yday - 1) // 7 + 1
                ),
                "iso_week_number": current_date.isocalendar().week,
                "is_weekend": current_date.weekday() >= 5,
                "is_month_start": day == 1,
                "is_month_end": day == last_day,
                "is_quarter_start": month in (1, 4, 7, 10) and day == 1,
                "is_quarter_end": month in (3, 6, 9, 12) and day == last_day,
                "is_year_start": month == 1 and day == 1,
                "is_year_end": month == 12 and day == 31,
            }

            batch.append(row)

            if len(batch) >= BATCH_SIZE:
                with engine.begin() as connection:
                    connection.execute(insert_sql, batch)

                total_processed += len(batch)
                print(f"Processed {total_processed:,} dates")
                batch.clear()

            if current_date == END_DATE:
                break

            current_date += timedelta(days=1)

        if batch:
            with engine.begin() as connection:
                connection.execute(insert_sql, batch)

            total_processed += len(batch)

        print(f"Completed: {total_processed:,} dates")

    finally:
        engine.dispose()


if __name__ == "__main__":
    populate_dim_date()

END_DATE = date(9999, 12, 31)
END_DATE = date(1996, 7, 8)