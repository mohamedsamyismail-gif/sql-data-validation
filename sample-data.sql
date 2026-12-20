-- Sample data with a few deliberate problems, so the validation queries have something to find.

INSERT INTO customers VALUES
 (1, 'Amira Hassan',  'amira@example.com',  'Egypt'),
 (2, 'Omar Khaled',   'omar@example.com',   'Egypt'),
 (3, 'Layla Nasser',  'layla@example.com',  'Kuwait'),
 (4, 'Youssef Adel',  NULL,                 'Egypt'),
 (5, 'Sara Mostafa',  'sara@example.com',   'Kuwait');

INSERT INTO bookings VALUES
 (101, 1, '2026-03-01', 'CONFIRMED',  500),
 (102, 2, '2026-03-02', 'CONFIRMED',  750),
 (103, 3, '2026-03-03', 'CONFIRMED',  300),
 (104, 1, '2026-03-04', 'CANCELLED',  400),
 (105, 4, '2026-03-04', 'CONFIRMED',  620),
 (106, 5, '2026-03-05', 'CONFIRMED',  280),
 (107, 2, '2026-03-05', 'PENDING',    150),
 (108, 3, '2026-03-05', 'CONFIRMED',  900),
 (109, 4, '2026-03-06', 'CONFIRMED',  -50);

INSERT INTO payments VALUES
 (1, 101, '2026-03-01', 500, 'CARD'),
 (2, 102, '2026-03-02', 750, 'CARD'),
 (3, 104, '2026-03-04', 400, 'CARD'),
 (4, 105, '2026-03-04', 600, 'CASH'),
 (5, 106, '2026-03-05', 280, 'CARD'),
 (6, 106, '2026-03-05', 280, 'CARD'),
 (7, 999, '2026-03-06', 200, 'CARD'),
 (8, 108, '2026-03-01', 900, 'CARD');

INSERT INTO ledger_entries VALUES
 (1, 101, '2026-03-01', 'REVENUE', 500),
 (2, 102, '2026-03-02', 'REVENUE', 750),
 (3, 104, '2026-03-04', 'REVENUE', 400),
 (4, 105, '2026-03-04', 'REVENUE', 620),
 (5, 106, '2026-03-05', 'REVENUE', 280);
