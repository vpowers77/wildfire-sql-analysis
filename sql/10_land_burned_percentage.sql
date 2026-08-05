DROP TABLE IF EXISTS public.state_land_area;

CREATE TABLE public.state_land_area (
    state TEXT PRIMARY KEY,
    land_area_acres NUMERIC
);

INSERT INTO public.state_land_area VALUES
('CA', 100206720),
('OR', 62912256),
('WA', 42969344);

SELECT
    c.state,
    COUNT(*) AS total_fires,
    ROUND(SUM(c.acres_burned),2) AS total_acres_burned,
    ROUND(
        SUM(c.acres_burned) /
        s.land_area_acres * 100,
        2
    ) AS percent_land_burned
FROM public.wildfire_incidents_clean c
JOIN public.state_land_area s
    ON c.state = s.state
GROUP BY
    c.state,
    s.land_area_acres
ORDER BY percent_land_burned DESC;