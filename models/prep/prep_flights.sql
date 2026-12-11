WITH flights_one_month AS (
    SELECT *
    FROM {{ref('staging_flights_one_month')}}
),
flights_cleaned AS (
    SELECT flight_date::DATE AS flight_date
            ,TRY_TO_TIME(LPAD(dep_time::INT::STRING, 4, '0'), 'HH24MI')       AS dep_time
            ,TRY_TO_TIME(LPAD(sched_dep_time::INT::STRING, 4, '0'), 'HH24MI') AS sched_dep_time
            ,dep_delay                                                         -- minutes
            ,TRY_TO_TIME(LPAD(arr_time::INT::STRING, 4, '0'), 'HH24MI')       AS arr_time
            ,TRY_TO_TIME(LPAD(sched_arr_time::INT::STRING, 4, '0'), 'HH24MI') AS sched_arr_time
            ,arr_delay                                                         -- minutes
            ,airline
            ,tail_number
            ,flight_number
            ,origin
            ,dest
            ,air_time                                                          -- minutes
            ,actual_elapsed_time                                               -- minutes
            ,(distance / 0.621371)::NUMBER(6,2) AS distance_km                -- see instruction hint
            ,cancelled
            ,diverted
    FROM flights_one_month
)
SELECT * FROM flights_cleaned