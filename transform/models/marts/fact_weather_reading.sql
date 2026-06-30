WITH staging AS(
    SELECT * FROM {{ ref('stg_api_data')}}
),
locations AS(
    SELECT * FROM {{ ref('dim_locations')}}
)

SELECT
    s.date_day,
    l.location_id,
    s.max_temp_c,
    s.min_temp_c,
    s.precip_mm,

    AVG(s.max_temp_c) OVER(
        PARTITION BY l.location_id
        ORDER BY s.date_day
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS rolling_3d_avg_max_temp

FROM staging s
JOIN locations l
    ON s.latitude = l.latitude
    AND s.longitude = l.longitude