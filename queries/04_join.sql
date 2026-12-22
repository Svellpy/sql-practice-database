-- Соединение таблиц

-- Заказы с именами покупателей
-- Строк: 31
SELECT orders.id, users.fio, orders.order_date, orders.status
FROM orders
JOIN users ON orders.user_id = users.id;

-- Состав заказов: покупатель, товар, количество, сумма
-- Строк: 31
SELECT o.id AS order_id, u.fio, p.name, oi.quantity, oi.quantity * oi.price AS total
FROM orders o
JOIN users u ON u.id = o.user_id
JOIN order_items oi ON oi.order_id = o.id
JOIN products p ON p.id = oi.product_id
ORDER BY o.id;

-- Пользователи без заказов
-- Строк: 13
SELECT u.id, u.fio
FROM users u
LEFT JOIN orders o ON o.user_id = u.id
WHERE o.id IS NULL;

-- Пять покупателей, которые потратили больше всех
-- Строк: 5
SELECT u.fio, SUM(oi.quantity * oi.price) AS spent
FROM users u
JOIN orders o ON o.user_id = u.id
JOIN order_items oi ON oi.order_id = o.id
GROUP BY u.id, u.fio
ORDER BY spent DESC
LIMIT 5;
