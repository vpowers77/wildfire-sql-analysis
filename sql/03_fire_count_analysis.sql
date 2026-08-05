WITH yearly_fire_counts AS (
    SELECT
        fire_year,
        state,
        COUNT(*) AS fire_count
    FROM public.wildfire_incidents_clean
    GROUP BY fire_year, state
),
ranked_states AS (
    SELECT
        fire_year,
        state,
        fire_count,
        DENSE_RANK() OVER (
            PARTITION BY fire_year
            ORDER BY fire_count DESC
        ) AS fire_rank
    FROM yearly_fire_counts
)
SELECT
    fire_year,
    state,
    fire_count
FROM ranked_states
WHERE fire_rank = 1
ORDER BY fire_year;
