{{
  config(
    materialized='table',
    schema='BRONZE'
    )
}}

    SELECT
    "VendorID" AS VENDOR_ID,
    TO_TIMESTAMP_NTZ("lpep_pickup_datetime" / 1000000) AS LPEP_PICKUP_DATETIME,
    TO_TIMESTAMP_NTZ("lpep_dropoff_datetime" / 1000000) AS LPEP_DROPOFF_DATETIME,
    "store_and_fwd_flag" AS STORE_AND_FWD_FLAG,
    COALESCE("RatecodeID", 0) AS RATECODE_ID,
    COALESCE("PULocationID", 0) AS PULOCATION_ID,
    COALESCE("DOLocationID", 0) AS DOLOCATION_ID,
    COALESCE("passenger_count", 0) AS PASSENGER_COUNT,
    COALESCE("trip_distance", 0) AS TRIP_DISTANCE,
    COALESCE("fare_amount", 0) AS FARE_AMOUNT,
    COALESCE("extra", 0) AS EXTRA,
    COALESCE("mta_tax", 0) AS MTA_TAX,
    COALESCE("tip_amount", 0) AS TIP_AMOUNT,
    COALESCE("tolls_amount", 0) AS TOLLS_AMOUNT,
    COALESCE("ehail_fee", 0) AS EHAIL_FEE,
    COALESCE("improvement_surcharge", 0) AS IMPROVEMENT_SURCHARGE,
    COALESCE("total_amount", 0) AS TOTAL_AMOUNT,
    COALESCE("payment_type", 0) AS PAYMENT_TYPE,
    COALESCE("trip_type", 0) AS TRIP_TYPE,
    COALESCE("congestion_surcharge", 0) AS CONGESTION_SURCHARGE,
    COALESCE("cbd_congestion_fee", 0) AS CBD_CONGESTION_FEE
FROM {{ source('staging', 'GREEN_TRIPDATA') }}

