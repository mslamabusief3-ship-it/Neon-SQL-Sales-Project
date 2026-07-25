INSERT INTO customers (full_name, email, phone) VALUES 
('أحمد الشمري', 'ahmed@example.com', '0501234567'),
('سارة علي', 'sara@example.com', '0507654321'),
('محمد العتيبي', 'mohammed@example.com', '0551122334'),
('ريم الدوسري', 'reem@example.com', '0549988776');
INSERT INTO products (product_name, price, stock_quantity) VALUES 
('حاسوب محمول (Laptop)', 1200.00, 15),
('فأرة لاسلكية (Mouse)', 25.50, 50),
('شاشة 27 بوصة (Monitor)', 300.00, 20),
('لوحة مفاتيح (Keyboard)', 85.00, 30);
INSERT INTO orders (customer_id, total_amount) VALUES 
(1, 1225.50), 
(2, 300.00),
(1, 85.00);  
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES 
(1, 1, 1, 1200.00), 
(1, 2, 1, 25.50),   
(2, 3, 1, 300.00), 
(3, 4, 1, 85.00);    