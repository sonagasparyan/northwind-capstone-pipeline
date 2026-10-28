-- Script to create database and schemas
CREATE DATABASE northwind_analytics;

USE northwind_analytics;

CREATE SCHEMA stg;
CREATE SCHEMA dw;


CREATE TABLE DimDate (
    date_key INT PRIMARY KEY,          -- surrogate key YYYYMMDD
    full_date DATE NOT NULL,           -- actual date
    year INT,
    month INT,
    month_number CHAR(2),
    month_name_short VARCHAR(3),
    month_name_long VARCHAR(10),
    day_of_month INT,
    day_of_year INT,
    day_of_week_number INT,
    day_of_week_short VARCHAR(3),
    day_of_week_long VARCHAR(10),
    week_of_year INT,
    week_of_month INT,
    quarter CHAR(2),
    year_quarter VARCHAR(7),
    season VARCHAR(10),
    month_start DATE,
    month_end DATE,
    prior_calendar_year_date DATE,
    prior_calendar_month_date DATE,
    week_of_quarter INT,
    quarter_start DATE,
    quarter_end DATE,
    five_days_back DATE,
    fiscal_year VARCHAR(10)            -- fiscal year (Oct–Sep)
);
