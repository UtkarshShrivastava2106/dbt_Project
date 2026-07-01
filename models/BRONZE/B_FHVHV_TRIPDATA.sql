{{
  config(
    materialized='table',
    schema='BRONZE'
    )
}}

SELECT 
    "hvfhs_license_num" AS HVFHS_LICENSE_NUM,
    "dispatching_base_num" AS DISPATCHING_BASE_NUM,
    "originating_base_num" AS ORIGINATING_BASE_NUM,
    TO_TIMESTAMP_NTZ("request_datetime" / 1000000) AS REQUEST_DATETIME,
    TO_TIMESTAMP_NTZ("on_scene_datetime" / 1000000) AS ON_SCENE_DATETIME,
    TO_TIMESTAMP_NTZ("pickup_datetime" / 1000000) AS PICKUP_DATETIME,
    TO_TIMESTAMP_NTZ("dropoff_datetime" / 1000000) AS DROPOFF_DATETIME,
    COALESCE("PULocationID", 0) AS PULOCATIONID,
    COALESCE("DOLocationID", 0) AS DOLOCATIONID,
    COALESCE("trip_miles", 0) AS TRIP_MILES,
    COALESCE("trip_time", 0) AS TRIP_TIME,
    COALESCE("base_passenger_fare", 0) AS BASE_PASSENGER_FARE,
    COALESCE("tolls", 0) AS TOLLS,
    COALESCE("bcf", 0) AS BCF,
    COALESCE("sales_tax", 0) AS SALES_TAX,
    COALESCE("congestion_surcharge", 0) AS CONGESTION_SURCHARGE,
    COALESCE("airport_fee", 0) AS AIRPORT_FEE,
    COALESCE("tips", 0) AS TIPS,
    COALESCE("driver_pay", 0) AS DRIVER_PAY,
    "shared_request_flag" AS SHARED_REQUEST_FLAG,
    "shared_match_flag" AS SHARED_MATCH_FLAG,
    "access_a_ride_flag" AS ACCESS_A_RIDE_FLAG,
    "wav_request_flag" AS WAV_REQUEST_FLAG,
    "wav_match_flag" AS WAV_MATCH_FLAG,
    COALESCE("cbd_congestion_fee", 0) AS CBD_CONGESTION_FEE

FROM {{ source('staging', 'FHVHV_TRIPDATA') }} 