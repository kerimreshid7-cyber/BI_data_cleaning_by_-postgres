-- Insert customers
INSERT INTO customers (full_name, email, phone, city) VALUES
('Kerim Ibrahim', 'kerim@gmail.com', '0912345678', 'Addis Ababa'),
('Abel Tesfaye', NULL, '0923456789', 'Adama'),
('Sara Mohammed', 'sara@yahoo.com', NULL, 'Hawassa'),
('Daniel Bekele', NULL, NULL, 'Bahir Dar'),
('Marta Alemu', 'marta@gmail.com', '0934567890', NULL);

-- Insert orders
INSERT INTO orders (customer_id, order_date, shipped_date, quantity, total_amount, discount) VALUES
(1, '2025-01-01', '2025-01-03', 2, 500, NULL),
(2, '2025-01-02', NULL, 1, 300, 20),
(3, '2025-01-03', '2025-01-05', 0, 0, NULL),
(4, '2025-01-04', NULL, 5, 1200, 100),
(5, '2025-01-05', '2025-01-06', 3, 750, NULL);
