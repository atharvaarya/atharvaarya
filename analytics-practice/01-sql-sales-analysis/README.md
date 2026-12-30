# Retail Sales Analysis | SQL

**AI-assisted practice project** using 12 fictional retail orders. No real customer data.

## Business question
Which region and products generate the most revenue? How did monthly revenue change?

## Run
`python run.py` (standard Python 3; no extra packages). The script imports the CSV into SQLite and runs `analysis.sql`.

## Verified findings
- Total revenue: INR 60,000. North leads with INR 21,000 (35%).
- Keyboard generated INR 24,000, the highest product revenue.
- Monthly revenue rose from INR 15,500 to INR 19,000 to INR 25,500; December grew 34.21% vs November.

## Interview practice
1. Why multiply quantity by unit price before grouping?
2. What is the difference between GROUP BY and a window function?
3. How would you calculate profit if cost per unit were available?

Try adding a new region and month to the CSV, then rerun.
