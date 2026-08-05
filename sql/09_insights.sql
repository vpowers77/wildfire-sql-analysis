SELECT
    state,
    COUNT(*) AS total_fires,
    ROUND(SUM(acres_burned),2) AS total_acres,
    ROUND(AVG(acres_burned),2) AS average_fire_size,
    MAX(acres_burned) AS largest_fire
FROM public.wildfire_incidents_clean
GROUP BY state
ORDER BY total_acres DESC;