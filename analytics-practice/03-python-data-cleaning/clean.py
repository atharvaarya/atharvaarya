from pathlib import Path
import pandas as pd

base = Path(__file__).parent
raw = pd.read_csv(base / "customers.csv")
clean = raw.drop_duplicates(subset="customer_id").copy()
clean["region"] = clean["region"].str.strip().str.title()
clean["age"] = clean["age"].where(clean["age"].between(18, 100))
clean["age"] = clean["age"].fillna(clean["age"].median())
# Unknown spend stays missing; it is not a real zero.
clean.to_csv(base / "cleaned_customers.csv", index=False)
summary = clean.groupby("region").agg(customers=("customer_id", "nunique"), recorded_spend=("spend", "sum"), known_spend_rows=("spend", "count"))
summary.to_csv(base / "region_summary.csv")
print(f"Raw rows: {len(raw)}; unique customers: {len(clean)}")
print(summary)
