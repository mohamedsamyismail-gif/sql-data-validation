-- Schema for a small booking and payments system (fictional data).
-- Payments and ledger entries have no foreign keys on purpose: in real
-- integrations these tables often live in different systems that sync
-- with each other, and the sync is exactly what we want to validate.

DROP TABLE IF EXISTS ledger_entries;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id  INTEGER PRIMARY KEY,
    full_name    TEXT NOT NULL,
    email        TEXT,
    country      TEXT
);

CREATE TABLE bookings (
    booking_id    INTEGER PRIMARY KEY,
    customer_id   INTEGER NOT NULL REFERENCES customers(customer_id),
    booking_date  TEXT NOT NULL,
    status        TEXT NOT NULL CHECK (status IN ('CONFIRMED', 'CANCELLED', 'PENDING')),
    total_amount  NUMERIC NOT NULL
);

CREATE TABLE payments (
    payment_id    INTEGER PRIMARY KEY,
    booking_id    INTEGER NOT NULL,
    payment_date  TEXT NOT NULL,
    amount        NUMERIC NOT NULL,
    method        TEXT NOT NULL
);

CREATE TABLE ledger_entries (
    entry_id    INTEGER PRIMARY KEY,
    booking_id  INTEGER NOT NULL,
    entry_date  TEXT NOT NULL,
    entry_type  TEXT NOT NULL CHECK (entry_type IN ('REVENUE', 'REFUND')),
    amount      NUMERIC NOT NULL
);
