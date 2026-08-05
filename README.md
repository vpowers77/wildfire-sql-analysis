# Wildfire Trends Analysis (2000–2018)

## Project Overview

This project analyzes wildfire activity in California, Oregon, and Washington between 2000 and 2018 using PostgreSQL. The goal was to investigate wildfire frequency, wildfire severity, and long-term trends while demonstrating fundamental and advanced SQL concepts used in data analytics.

---

## Business Questions

1. Which state experienced the most wildfires each year?
2. Which state had the greatest acreage burned each year?
3. Does a higher number of fires result in more acres burned?
4. Are wildfire size and severity increasing over time?
5. Which individual wildfires were the largest?
6. What percentage of each state's land area was affected by cumulative wildfire acreage?

---

## SQL Concepts Demonstrated

- SELECT
- GROUP BY
- ORDER BY
- COUNT
- SUM
- AVG
- CASE WHEN
- Common Table Expressions (CTEs)
- ROW_NUMBER()
- DENSE_RANK()
- LAG()
- Window Functions
- JOIN
- EXISTS
- CREATE INDEX
- EXPLAIN ANALYZE

---

## Project Structure

01_import_data.sql

02_clean_data.sql

03_fire_count_analysis.sql

04_acres_burned_analysis.sql

05_fire_vs_acres.sql

06_window_trends.sql

07_largest_fires.sql

08_join_and_optimization.sql

09_insights.sql

10_land_burned_percentage.sql

---

## Key Findings

- California recorded the highest number of wildfire incidents (4,418) during the study period.
- California also had the greatest cumulative acreage burned (13.38 million acres).
- Oregon experienced the largest individual wildfire (Long Draw Fire, 558,055 acres).
- Washington had the largest average wildfire size (7,812.67 acres per fire).
- More fires did not necessarily result in more acres burned. States with fewer fires often experienced much larger average fire sizes.
- Oregon had the highest cumulative burned acreage relative to state land area (15.14%), followed by California (13.35%) and Washington (12.67%).

---

## Tools Used

- PostgreSQL
- pgAdmin
- Visual Studio Code

---

## Future Improvements

- Create Python visualizations using pandas and matplotlib.
- Explore statistical relationships between wildfire frequency and wildfire severity.
- Build an interactive dashboard using Power BI or Tableau.