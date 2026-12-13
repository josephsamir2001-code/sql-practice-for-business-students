-- Sample data for "Hofer Office Supplies GmbH" (fictional)

INSERT INTO customers VALUES
(1,  'Müller Consulting',   'Hof',        'Germany',  'B2B', '2025-01-15'),
(2,  'Anna Schmidt',        'Bayreuth',   'Germany',  'B2C', '2025-02-03'),
(3,  'Bergmann Logistik',   'Nürnberg',   'Germany',  'B2B', '2025-02-20'),
(4,  'Lukas Weber',         'Hof',        'Germany',  'B2C', '2025-03-11'),
(5,  'Alpen Design AG',     'Salzburg',   'Austria',  'B2B', '2025-04-01'),
(6,  'Sophie Fischer',      'München',    'Germany',  'B2C', '2025-05-17'),
(7,  'Zürich Data GmbH',    'Zürich',     'Switzerland', 'B2B', '2025-06-08'),
(8,  'Jonas Becker',        'Plauen',     'Germany',  'B2C', '2025-07-22'),
(9,  'Wagner Steuerbüro',   'Bayreuth',   'Germany',  'B2B', '2025-09-05'),
(10, 'Lea Hoffmann',        'Wien',       'Austria',  'B2C', '2025-11-30');

INSERT INTO products VALUES
(1, 'Notebook A4',          'Paper',       3.50,   1.20),
(2, 'Printer Paper 500',    'Paper',       6.90,   3.80),
(3, 'Ballpoint Pen (10)',   'Writing',     4.20,   1.50),
(4, 'Office Chair Basic',   'Furniture',  129.00,  78.00),
(5, 'Standing Desk',        'Furniture',  349.00, 210.00),
(6, 'USB-C Hub',            'Electronics', 39.90,  22.00),
(7, 'Wireless Mouse',       'Electronics', 24.90,  11.50),
(8, 'Desk Lamp LED',        'Electronics', 45.00,  26.00);

INSERT INTO orders VALUES
(101, 1,  '2026-01-10', 'delivered'),
(102, 2,  '2026-01-14', 'delivered'),
(103, 3,  '2026-02-02', 'delivered'),
(104, 1,  '2026-02-18', 'delivered'),
(105, 4,  '2026-03-05', 'cancelled'),
(106, 5,  '2026-03-21', 'delivered'),
(107, 6,  '2026-04-09', 'delivered'),
(108, 3,  '2026-05-12', 'delivered'),
(109, 7,  '2026-06-03', 'delivered'),
(110, 2,  '2026-06-25', 'shipped'),
(111, 9,  '2026-07-14', 'delivered'),
(112, 1,  '2026-08-30', 'delivered'),
(113, 5,  '2026-09-19', 'cancelled'),
(114, 9,  '2026-10-07', 'delivered'),
(115, 7,  '2026-11-21', 'shipped');

INSERT INTO order_items VALUES
(101, 1, 20), (101, 3, 10), (101, 2, 5),
(102, 7, 1),  (102, 1, 3),
(103, 4, 6),  (103, 6, 6),
(104, 2, 30), (104, 3, 15),
(105, 5, 1),
(106, 5, 4),  (106, 8, 4),  (106, 7, 4),
(107, 8, 1),  (107, 3, 2),
(108, 4, 10), (108, 2, 40),
(109, 6, 12), (109, 7, 12),
(110, 1, 5),
(111, 5, 2),  (111, 4, 2),  (111, 2, 10),
(112, 6, 3),  (112, 1, 50),
(113, 4, 8),
(114, 8, 6),  (114, 3, 20),
(115, 5, 3),  (115, 6, 5);
