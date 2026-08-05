-- Verify that the raw table exists and contains data

SELECT COUNT(*) AS total_records
FROM public.wildfire_incidents_raw;

-- Preview the first five records

SELECT *
FROM public.wildfire_incidents_raw
LIMIT 5;

-- Verify the states included in this analysis

SELECT
    state,
    COUNT(*) AS fire_count
FROM public.wildfire_incidents_raw
WHERE state IN ('CA', 'OR', 'WA')
GROUP BY state
ORDER BY fire_count DESC;