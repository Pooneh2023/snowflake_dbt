{{ config(materialized='view') }}

WITH flights_one_month AS (
    SELECT *
    FROM {{source('flights_data', 'flights')}}
    WHERE MONTH(flight_date) = 1
)
SELECT * FROM flights_one_month