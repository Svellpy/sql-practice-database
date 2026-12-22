-- Поиск ошибок в данных
-- Каждый запрос ищет нарушения. Если данные в порядке, он не возвращает строк.

-- Заказы без товаров
-- Строк: 0
SELECT o.id
FROM orders o
LEFT JOIN order_items oi ON oi.order_id = o.id
WHERE oi.id IS NULL;

-- Цена в заказе не совпадает с ценой в каталоге
-- Строк: 0
SELECT oi.order_id, p.id AS product_id, oi.price AS order_price, p.price AS catalog_price
FROM order_items oi
JOIN products p ON p.id = oi.product_id
WHERE oi.price <> p.price;

-- Повторяющиеся телефоны
-- Строк: 0
SELECT phone, COUNT(*) AS users_count
FROM users
GROUP BY phone
HAVING COUNT(*) > 1;

-- Недопустимые значения: статус, количество, цена, остаток
-- Строк: 0
SELECT 'orders' AS table_name, id FROM orders
WHERE status NOT IN ('new', 'processing', 'shipped', 'delivered')
UNION ALL
SELECT 'order_items', id FROM order_items WHERE quantity <= 0 OR price <= 0
UNION ALL
SELECT 'products', id FROM products WHERE price <= 0 OR stock < 0;
