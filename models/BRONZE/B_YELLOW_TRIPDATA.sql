{{
  config(
    materialized='table',
    schema='BRONZE'
    )
}}

 
SELECT
    "VendorID" AS VENDOR_ID,
    TO_TIMESTAMP_NTZ("tpep_pickup_datetime" / 1000000) AS TPEP_PICKUP_DATETIME,
    TO_TIMESTAMP_NTZ("tpep_dropoff_datetime" / 1000000) AS TPEP_DROPOFF_DATETIME,
    COALESCE("passenger_count", 0) AS PASSENGER_COUNT,
    COALESCE("trip_distance", 0) AS TRIP_DISTANCE,
    COALESCE("RatecodeID", 0) AS RATECODE_ID,
    "store_and_fwd_flag" AS STORE_AND_FWD_FLAG,
    COALESCE("PULocationID", 0) AS PULOCATION_ID,
    COALESCE("DOLocationID", 0) AS DOLOCATION_ID,
    COALESCE("payment_type", 0) AS PAYMENT_TYPE,
    COALESCE("fare_amount", 0) AS FARE_AMOUNT,
    COALESCE("extra", 0) AS EXTRA,
    COALESCE("mta_tax", 0) AS MTA_TAX,
    COALESCE("tip_amount", 0) AS TIP_AMOUNT,
    COALESCE("tolls_amount", 0) AS TOLLS_AMOUNT,
    COALESCE("improvement_surcharge", 0) AS IMPROVEMENT_SURCHARGE,
    COALESCE("total_amount", 0) AS TOTAL_AMOUNT,
    COALESCE("congestion_surcharge", 0) AS CONGESTION_SURCHARGE,
    COALESCE("Airport_fee", 0) AS AIRPORT_FEE,
    COALESCE("cbd_congestion_fee", 0) AS CBD_CONGESTION_FEE
FROM {{ source('staging', 'YELLOW_TRIPDATA') }}