-- Агрегация и группировка

-- Средний возраст пользователей (29.9286)
-- Строк: 1
SELECT AVG(age) AS avg_age FROM users;

-- Количество заказов в каждом статусе
-- Строк: 4
SELECT status, COUNT(*) AS orders_count
FROM orders
GROUP BY status
ORDER BY orders_count DESC, status;

-- Пользователи, у которых больше двух заказов
-- Строк: 2
SELECT user_id, COUNT(*) AS orders_count
FROM orders
GROUP BY user_id
HAVING COUNT(*) > 2;
