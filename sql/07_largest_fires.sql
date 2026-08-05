WITH ranked_fires AS (
    SELECT
        fire_year,
        state,
        incident_name,
        acres_burned,
        DENSE_RANK() OVER (
            PARTITION BY state
            ORDER BY acres_burned DESC
        ) AS size_rank
    FROM public.wildfire_incidents_clean
)
SELECT
    fire_year,
    state,
    incident_name,
    acres_burned,
    size_rank
FROM ranked_fires rf
WHERE size_rank <= 10
  AND EXISTS (
      SELECT 1
      FROM public.wildfire_incidents_clean wf
      WHERE wf.fire_year = rf.fire_year
        AND wf.state = rf.state
        AND wf.acres_burned >= 100000
  )
ORDER BY state, size_rank;