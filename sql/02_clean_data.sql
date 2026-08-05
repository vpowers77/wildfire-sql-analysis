SELECT COUNT(*)
FROM public.wildfire_incidents_raw;

SELECT *
FROM public.wildfire_incidents_raw
LIMIT 5;

SELECT state, COUNT(*) AS fire_count
FROM public.wildfire_incidents_raw
WHERE state IN ('CA', 'OR', 'WA')
GROUP BY state
ORDER BY fire_count DESC;
