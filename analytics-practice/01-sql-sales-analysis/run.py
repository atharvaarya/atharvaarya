import csv
import sqlite3
from pathlib import Path
base = Path(__file__).parent
with sqlite3.connect(":memory:") as conn:
    conn.execute("CREATE TABLE sales (order_id INTEGER, order_date TEXT, region TEXT, product TEXT, quantity INTEGER, unit_price REAL)")
    with (base / "sales.csv").open(newline="") as f:
        reader = csv.reader(f)
        next(reader)
        conn.executemany("INSERT INTO sales VALUES(?,?,?,?,?,?)", reader)
    for query in (base/"analysis.sql").read_text().split(";"):
        if query.strip():
            cursor = conn.execute(query)
            print([col[0] for col in cursor.description])
            for row in cursor:
                print(row)
            print()
