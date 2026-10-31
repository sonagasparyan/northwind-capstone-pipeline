# Functions to connect to the database

from sqlalchemy import create_engine
from sqlalchemy.engine import URL

from src.config import (
    DB_HOST,
    DB_PORT,
    DB_USER,
    DB_PASSWORD,
)


def get_engine(database):
    connection_url = URL.create(
        drivername="mysql+pymysql",
        username=DB_USER,
        password=DB_PASSWORD,
        host=DB_HOST,
        port=DB_PORT,
        database=database,
    )

    engine = create_engine(
        connection_url,
        pool_pre_ping=True,
    )

    return engine