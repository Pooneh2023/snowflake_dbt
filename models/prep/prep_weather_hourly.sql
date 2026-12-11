WITH hourly_data AS (
    SELECT *
    FROM {{ref('staging_weather_hourly')}}
),
add_features AS (
    SELECT *
        , timestamp::DATE              AS date        -- only date (year-month-day) as DATE data type
        , timestamp::TIME              AS time        -- only time (hours:minutes:seconds) as TIME data type
        , TO_CHAR(timestamp, 'HH24:MI') AS hour       -- time (hours:minutes) as TEXT data type
        , TO_CHAR(timestamp, 'MMMM')   AS month_name  -- month name as TEXT
        , DAYNAME(timestamp)           AS weekday     -- weekday name as TEXT
        , DAY(timestamp)               AS date_day
        , MONTH(timestamp)             AS date_month
        , YEAR(timestamp)              AS date_year
        , WEEKISO(timestamp)           AS cw
    FROM hourly_data
),
add_more_features AS (
    SELECT *
        , (CASE
            WHEN HOUR(timestamp) BETWEEN 0 AND 5   THEN 'night'
            WHEN HOUR(timestamp) BETWEEN 6 AND 18  THEN 'day'
            WHEN HOUR(timestamp) BETWEEN 19 AND 23 THEN 'evening'
        END) AS day_part
    FROM add_features
)

SELECT *
FROM add_more_features