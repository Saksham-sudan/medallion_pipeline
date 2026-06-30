with staging AS(
    SELECT DISTINCT date_day
    FROM{{ref('stg_api_data')}}
)
SELECT
    date_day,
    EXTRACT(YEAR FROM date_day) AS Year,
    EXTRACT(MONTH FROM date_day) AS Month,
    EXTRACT(DAY FROM date_day) AS DAY,
    DAYNAME(date_day) AS day_of_week
FROM staging