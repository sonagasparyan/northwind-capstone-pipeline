-- Script to create database and schemas
CREATE DATABASE northwind_analytics;

USE northwind_analytics;

CREATE SCHEMA stg;
CREATE SCHEMA dw;


CREATE TABLE DimDate (
    date_key INT PRIMARY KEY AUTO_INCREMENT,
    full_date DATE,
    year INT,
    month INT,
    day INT,
    weekday VARCHAR(20),
    quarter INT
);
