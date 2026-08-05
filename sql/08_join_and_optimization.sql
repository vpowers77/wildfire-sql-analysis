DROP TABLE IF EXISTS public.state_lookup;

CREATE TABLE public.state_lookup (
    state_code TEXT PRIMARY KEY,
    state_name TEXT,
    region TEXT
);

INSERT INTO public.state_lookup VALUES
('CA', 'California', 'West'),
('OR', 'Oregon', 'Pacific Northwest'),
('WA', 'Washington', 'Pacific Northwest');

SELECT
    s.state_name,
    s.region,
    f.fire_year,
    COUNT(*) AS total_fires,
    ROUND(SUM(f.acres_burned), 2) AS total_acres_burned
FROM public.wildfire_incidents_clean f
JOIN public.state_lookup s
    ON f.state = s.state_code
GROUP BY s.state_name, s.region, f.fire_year
ORDER BY f.fire_year, total_acres_burned DESC;

EXPLAIN ANALYZE
SELECT *
FROM public.wildfire_incidents_clean
WHERE state = 'CA'
  AND fire_year = 2008;


CREATE INDEX idx_wildfire_state_year
ON public.wildfire_incidents_clean(state, fire_year);

EXPLAIN ANALYZE
SELECT *
FROM public.wildfire_incidents_clean
WHERE state = 'CA'
  AND fire_year = 2008;