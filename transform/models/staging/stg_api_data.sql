WITH raw_data AS(
    SELECT * FROM {{source('bronze', 'bronze_raw_api_data')}}
),
extracted AS(
    SELECT
        ingestion_timestamp,

        CAST(json_extract_string(raw_json, '$.latitude')AS DOUBLE) AS latitude,
        CAST(json_extract_string(raw_json, '$.longitude')AS DOUBLE) AS longitude,
        UNNEST(CAST(json_extract_string(raw_json, '$.daily.time')AS VARCHAR[])) AS valid_date,
        UNNEST(CAST(json_extract_string(raw_json, '$.daily.temperature_2m_max')AS DOUBLE[])) AS max_temp_c,
        UNNEST(CAST(json_extract_string(raw_json, '$.daily.temperature_2m_min')AS DOUBLE[])) AS min_temp_c,
        UNNEST(CAST(json_extract_string(raw_json, '$.daily.precipitation_sum')AS DOUBLE[])) AS precip_mm
    FROM raw_data
)
SELECT
    CAST(valid_date AS DATE) AS date_day,
    latitude,
    longitude,
    max_temp_c,
    min_temp_c,
    precip_mm,
    ingestion_timestamp
FROM extracted