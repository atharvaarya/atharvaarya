# Mini exercise: weighted resolution rate

AI-assisted learning exercise using fictional queue-level data. This is a separate scenario from the ticket-level dashboard, suitable for Excel or Google Sheets.

## Business question

What percentage of all received tickets was resolved? Avoid averaging queue percentages when the queues have different volumes.

Paste the following tab-separated data into cell A1 of a new sheet:

```tsv
Queue	Received	Resolved
North	100	80
South	20	18
East	0	0
```

## Practice steps

1. Enter **Resolution rate** in D1. In D2 enter `=IF(B2=0,"",C2/B2)` and fill down to D4. Format D2:D4 as percentages with two decimal places. A zero-volume queue is not applicable, not a 0% outcome.
2. In F1 enter **Unweighted average**; in F2 use `=AVERAGE(D2:D4)`.
3. In G1 enter **Overall resolution rate**; in G2 use `=IF(SUM(B2:B4)=0,"",SUM(C2:C4)/SUM(B2:B4))`. Format F2 and G2 as percentages with two decimal places.
4. Build a simple column chart comparing the two non-empty queue rates. Explain why South's higher rate does not imply that it resolved more tickets.

## Verified answer key

| Metric | Expected result |
| --- | ---: |
| North resolution rate | 80.00% |
| South resolution rate | 90.00% |
| East resolution rate | Not applicable |
| Unweighted average of active queues | 85.00% |
| Total tickets received | 120 |
| Total tickets resolved | 98 |
| Overall resolution rate | 81.67% |

The overall rate is 98 / 120, because each ticket has equal weight. The simple average gives each active queue equal weight. Both metrics have definitions, but only the weighted rate answers the business question. For operational data, confirm that the received and resolved counts refer to the same ticket cohort and time period.

## Interview questions

- Why should you aggregate counts before dividing?
- How would you handle a queue with zero received tickets?
- If a ticket is resolved in a later period, how would you define the cohort to avoid misleading resolution rates?

Try the exercise independently in Excel or Sheets before checking the answer key.
