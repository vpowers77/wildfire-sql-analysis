import os
import pandas as pd
import matplotlib.pyplot as plt
from dotenv import load_dotenv
from sqlalchemy import create_engine

load_dotenv()

engine = create_engine(
    f"postgresql+psycopg2://{os.getenv('DB_USER')}:{os.getenv('DB_PASSWORD')}"
    f"@{os.getenv('DB_HOST')}:{os.getenv('DB_PORT')}/{os.getenv('DB_NAME')}"
)

yearly_query = """
SELECT
    fire_year,
    state,
    COUNT(*) AS fire_count,
    SUM(acres_burned) AS acres_burned
FROM public.wildfire_incidents_clean
GROUP BY fire_year, state
ORDER BY fire_year, state;
"""

state_query = """
SELECT
    state,
    COUNT(*) AS total_fires,
    SUM(acres_burned) AS total_acres,
    AVG(acres_burned) AS average_fire_size
FROM public.wildfire_incidents_clean
GROUP BY state
ORDER BY state;
"""

land_query = """
SELECT
    c.state,
    SUM(c.acres_burned) / s.land_area_acres * 100 AS percent_land_burned
FROM public.wildfire_incidents_clean c
JOIN public.state_land_area s
    ON c.state = s.state
GROUP BY c.state, s.land_area_acres
ORDER BY c.state;
"""

yearly = pd.read_sql(yearly_query, engine)
state = pd.read_sql(state_query, engine)
land = pd.read_sql(land_query, engine)

os.makedirs("images", exist_ok=True)

fire_counts = yearly.pivot(
    index="fire_year",
    columns="state",
    values="fire_count"
)

fire_counts.plot(figsize=(10, 6))
plt.title("Annual Wildfire Count by State")
plt.xlabel("Year")
plt.ylabel("Number of Fires")
plt.tight_layout()
plt.savefig("images/fire_count_by_year.png")
plt.close()

acres = yearly.pivot(
    index="fire_year",
    columns="state",
    values="acres_burned"
)

acres.plot(figsize=(10, 6))
plt.title("Annual Acres Burned by State")
plt.xlabel("Year")
plt.ylabel("Acres Burned")
plt.tight_layout()
plt.savefig("images/acres_burned_by_year.png")
plt.close()

state.plot(
    x="state",
    y="average_fire_size",
    kind="bar",
    legend=False,
    figsize=(8, 5)
)
plt.title("Average Fire Size by State")
plt.xlabel("State")
plt.ylabel("Average Acres per Fire")
plt.xticks(rotation=0)
plt.tight_layout()
plt.savefig("images/average_fire_size.png")
plt.close()

land.plot(
    x="state",
    y="percent_land_burned",
    kind="bar",
    legend=False,
    figsize=(8, 5)
)
plt.title("Cumulative Burned Acreage Relative to State Area")
plt.xlabel("State")
plt.ylabel("Equivalent Percentage of State Land Area")
plt.xticks(rotation=0)
plt.tight_layout()
plt.savefig("images/land_burned_percentage.png")
plt.close()

print("Charts saved in the images folder.")
