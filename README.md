# SQL Data Validation

A set of SQL queries for checking that data stays consistent between a booking system, a payments table and a finance ledger. This is the kind of check I did when testing airline bookings against financial entries, rebuilt here with fictional data so I can share it.

Each query returns the rows that **break** a rule. An empty result means the rule holds.

## Files

| File | What it does |
|---|---|
| `schema.sql` | Creates four tables: customers, bookings, payments, ledger entries |
| `sample-data.sql` | Loads a small data set with deliberate problems |
| `validation-queries.sql` | 11 validation queries |

The payments and ledger tables have no foreign keys on purpose. In a real integration they usually sit in separate systems that sync with each other, and that sync is exactly what you want to test.

## How to run it

Any SQL database works. The simplest free option is SQLite:

```
sqlite3 validation.db < schema.sql
sqlite3 validation.db < sample-data.sql
sqlite3 -header -column validation.db < validation-queries.sql
```

## What each query finds in the sample data

| # | Rule | Rows returned |
|---|---|---|
| 1 | Confirmed booking has no payment | bookings 103 and 109 |
| 2 | Payment points to a booking that doesn't exist | payment 7 (booking 999) |
| 3 | Paid total differs from booking total | bookings 105 (620 vs 600) and 106 (280 vs 560) |
| 4 | Duplicate payments | booking 106 paid twice |
| 5 | Paid booking with no revenue in the ledger | booking 108 |
| 6 | Cancelled and paid, but no refund entry | booking 104 |
| 7 | Ledger revenue differs from amount paid | bookings 105 and 106 |
| 8 | Zero or negative booking amount | booking 109 |
| 9 | Payment dated before the booking | payment 8 |
| 10 | Customer with no email | Youssef Adel |
| 11 | Row counts per table | 5 customers, 9 bookings, 8 payments, 5 ledger entries |

Booking 106 shows up in two queries because one bug (the duplicate payment) causes two symptoms: a payment total that is too high and a ledger that doesn't match it. In real testing that's useful, since you can trace several failed checks back to one root cause.

## Ideas for next steps

- Add queries for currency or rounding differences
- Turn each query into a named check that reports pass or fail
- Run the checks automatically after every data load
