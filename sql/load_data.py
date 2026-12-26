
import sqlite3
import pandas as pd
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DATA = ROOT / "data" / "cleaned"

users = pd.read_csv(DATA / "users_cleaned.csv")
activity = pd.read_csv(DATA / "activity_cleaned.csv")
user_level = pd.read_csv(DATA / "user_level_kpis.csv")

db_path = ROOT / "sql" / "spotify_ab_testing.db"

conn = sqlite3.connect(db_path)

users.to_sql("users", conn, if_exists="replace", index=False)
activity.to_sql("activity", conn, if_exists="replace", index=False)
user_level.to_sql("user_level", conn, if_exists="replace", index=False)

print("DATABASE UPDATED SUCCESSFULLY!")

print("\nTABLE ROW COUNTS:")
for table in ["users", "activity", "user_level"]:
    count = pd.read_sql_query(
        f"SELECT COUNT(*) AS total FROM {table}", conn
    )
    print(f"{table}: {count.iloc[0, 0]}")

print("\nDISCOVERY COLUMNS:")
print([
    row[1] for row in conn.execute("PRAGMA table_info(user_level)")
    if "Discovery" in row[1]
])

conn.close()
