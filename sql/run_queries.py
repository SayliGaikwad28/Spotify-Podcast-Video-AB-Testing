
import sqlite3
import pandas as pd
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent

db_path = ROOT / "sql" / "spotify_ab_testing.db"
sql_file = ROOT / "sql" / "analysis_queries.sql"

output_dir = ROOT / "reports" / "sql_results"
output_dir.mkdir(parents=True, exist_ok=True)

conn = sqlite3.connect(db_path)

queries = sql_file.read_text(encoding="utf-8").split(";")

names = [
    "experiment_group_overview",
    "podcast_conversion",
    "discovery_clicks",
    "crash_incidence",
    "region_engagement",
    "daily_engagement_trends"
]

query_number = 0

for query in queries:
    if query.strip():
        result = pd.read_sql_query(query, conn)

        filename = names[query_number] + ".csv"
        output_path = output_dir / filename

        result.to_csv(output_path, index=False)

        print(f"Saved: {output_path}")
        print(result.to_string(index=False))

        query_number += 1

conn.close()

print("\nALL SQL RESULTS EXPORTED SUCCESSFULLY!")
