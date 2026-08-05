WITH yearly_summary AS (
    SELECT
        fire_year,
        state,
        COUNT(*) AS total_fires,
        SUM(acres_burned) AS total_acres_burned
    FROM public.wildfire_incidents_clean
    GROUP BY fire_year, state
)
SELECT
    fire_year,
    state,
    total_fires,
    total_acres_burned,
    LAG(total_fires) OVER (
        PARTITION BY state
        ORDER BY fire_year
    ) AS previous_year_fires,
    LAG(total_acres_burned) OVER (
        PARTITION BY state
        ORDER BY fire_year
    ) AS previous_year_acres
FROM yearly_summary
ORDER BY state, fire_year;