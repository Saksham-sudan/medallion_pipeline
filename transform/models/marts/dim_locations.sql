WITH staging AS(
    SELECT DISTINCT latitude, longitude
    FROM{{ref('stg_api_data')}}
)
SELECT
    ROW_NUMBER() OVER(ORDER BY latitude, longitude) AS location_id,
    latitude,
    longitude,
    'London' AS city_name
FROM staging