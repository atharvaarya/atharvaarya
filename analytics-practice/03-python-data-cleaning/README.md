# Customer Data Quality | Python & pandas

**AI-assisted practice project** using 10 fictional customer records.

## Run
`pip install -r requirements.txt` then `python clean.py`. Outputs cleaned_customers.csv and region_summary.csv.

## Business questions
How do duplicated customers, missing values and inconsistent categories affect reporting?

## Tested findings
- 10 input rows, 9 unique customers after one duplicated ID is removed.
- Normalized region case/whitespace; missing/invalid age replaced using the valid-age median of 29.
- Missing spend is left unknown, not treated as a true zero. North has the highest recorded spend (INR 4,800).

## Interview practice
1. Why not replace an unknown transaction value with zero?
2. When is median better than mean for imputation?
3. How would you decide which record to retain if two duplicate IDs have different information?

Modify the input data and compare the output. The adult age bounds are a sample project assumption.
