WITH yearly_acres AS (
    SELECT
        fire_year,
        state,
        SUM(acres_burned) AS total_acres_burned
    FROM public.wildfire_incidents_clean
    GROUP BY fire_year, state
),
ranked_states AS (
    SELECT
        fire_year,
        state,
        total_acres_burned,
        DENSE_RANK() OVER (
            PARTITION BY fire_year
            ORDER BY total_acres_burned DESC
        ) AS acres_rank
    FROM yearly_acres
)
SELECT
    fire_year,
    state,
    ROUND(total_acres_burned, 2) AS total_acres_burned
FROM ranked_states
WHERE acres_rank = 1
ORDER BY fire_year;