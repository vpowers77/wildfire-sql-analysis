SELECT
    fire_year,
    state,
    COUNT(*) AS total_fires,
    ROUND(SUM(acres_burned), 2) AS total_acres_burned,
    ROUND(AVG(acres_burned), 2) AS average_fire_size,
    CASE
        WHEN AVG(acres_burned) > 1000 THEN 'High Severity'
        WHEN AVG(acres_burned) > 300 THEN 'Moderate Severity'
        ELSE 'Low Severity'
    END AS severity_level
FROM public.wildfire_incidents_clean
GROUP BY fire_year, state
ORDER BY fire_year, state;