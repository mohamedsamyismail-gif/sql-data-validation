-- Data validation queries for bookings, payments and the finance ledger.
-- Each query returns the rows that BREAK a rule. An empty result means the rule holds.

-- 1. Confirmed bookings with no payment at all
SELECT b.booking_id, b.total_amount
FROM bookings b
LEFT JOIN payments p ON p.booking_id = b.booking_id
WHERE b.status = 'CONFIRMED'
  AND p.payment_id IS NULL;

-- 2. Orphan payments: payment points to a booking that does not exist
SELECT p.payment_id, p.booking_id, p.amount
FROM payments p
LEFT JOIN bookings b ON b.booking_id = p.booking_id
WHERE b.booking_id IS NULL;

-- 3. Amount mismatch: confirmed booking total differs from what was paid
SELECT b.booking_id, b.total_amount, SUM(p.amount) AS paid
FROM bookings b
JOIN payments p ON p.booking_id = b.booking_id
WHERE b.status = 'CONFIRMED'
GROUP BY b.booking_id, b.total_amount
HAVING SUM(p.amount) <> b.total_amount;

-- 4. Possible duplicate payments: same booking, date, amount and method
SELECT booking_id, payment_date, amount, method, COUNT(*) AS times_seen
FROM payments
GROUP BY booking_id, payment_date, amount, method
HAVING COUNT(*) > 1;

-- 5. Paid, confirmed bookings with no revenue entry in the ledger
SELECT b.booking_id, SUM(p.amount) AS paid
FROM bookings b
JOIN payments p ON p.booking_id = b.booking_id
LEFT JOIN ledger_entries l ON l.booking_id = b.booking_id AND l.entry_type = 'REVENUE'
WHERE b.status = 'CONFIRMED'
  AND l.entry_id IS NULL
GROUP BY b.booking_id;

-- 6. Cancelled bookings that were paid but have no refund entry
SELECT b.booking_id, SUM(p.amount) AS paid
FROM bookings b
JOIN payments p ON p.booking_id = b.booking_id
LEFT JOIN ledger_entries l ON l.booking_id = b.booking_id AND l.entry_type = 'REFUND'
WHERE b.status = 'CANCELLED'
  AND l.entry_id IS NULL
GROUP BY b.booking_id;

-- 7. Ledger revenue differs from the amount actually paid
SELECT l.booking_id, l.amount AS ledger_revenue, SUM(p.amount) AS paid
FROM ledger_entries l
JOIN payments p ON p.booking_id = l.booking_id
WHERE l.entry_type = 'REVENUE'
GROUP BY l.booking_id, l.amount
HAVING SUM(p.amount) <> l.amount;

-- 8. Invalid values: zero or negative booking amounts
SELECT booking_id, total_amount
FROM bookings
WHERE total_amount <= 0;

-- 9. Payment dated before its booking
SELECT p.payment_id, p.booking_id, p.payment_date, b.booking_date
FROM payments p
JOIN bookings b ON b.booking_id = p.booking_id
WHERE p.payment_date < b.booking_date;

-- 10. Customers with no email on file
SELECT customer_id, full_name
FROM customers
WHERE email IS NULL OR TRIM(email) = '';

-- 11. Quick summary: row counts per table
SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM customers
UNION ALL SELECT 'bookings', COUNT(*) FROM bookings
UNION ALL SELECT 'payments', COUNT(*) FROM payments
UNION ALL SELECT 'ledger_entries', COUNT(*) FROM ledger_entries;
