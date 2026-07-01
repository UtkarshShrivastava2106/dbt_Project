{{ config(
    materialized='table',
    schema='BRONZE'
) }}
SELECT
    "dispatching_base_num",
    TO_TIMESTAMP_NTZ("pickup_datetime" / 1000000) AS pickup_datetime,
    TO_TIMESTAMP_NTZ("dropOff_datetime" / 1000000) AS dropoff_datetime,
    CASE
        WHEN "PUlocationID" IS NULL THEN ''
        ELSE "PUlocationID"::STRING
    END AS PUlocationID,
    "DOlocationID",
    "SR_Flag",
    "Affiliated_base_number"
FROM {{ source('staging', 'FHV_TRIPDATA') }}