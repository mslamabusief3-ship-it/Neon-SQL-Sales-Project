SELECT 
    c.full_name AS "اسم العميل",
    o.order_id AS "رقم الطلب",
    o.order_date AS "تاريخ الطلب",
    o.total_amount AS "المبلغ الإجمالي"
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
ORDER BY o.order_date DESC;

SELECT 
    c.full_name AS "اسم العميل",
    COUNT(o.order_id) AS "عدد الطلبات",
    SUM(o.total_amount) AS "إجمالي المشتريات"
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.full_name;

SELECT 
    o.order_id AS "رقم الطلب",
    c.full_name AS "العميل",
    p.product_name AS "المنتج",
    oi.quantity AS "الكمية",
    oi.unit_price AS "سعر الوحدة"
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id;

SELECT product_name, price, stock_quantity 
FROM products 
WHERE stock_quantity < 25;