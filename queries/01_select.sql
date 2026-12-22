-- Простые выборки

-- Новые заказы
-- Строк: 8
SELECT * FROM orders WHERE status = 'new';

-- Товары дороже 1000
-- Строк: 7
SELECT * FROM products WHERE price > 1000;

-- Пользователи с почтой на Gmail
-- Строк: 10
SELECT fio, email FROM users WHERE email LIKE '%@gmail.com';

-- Заказы за 2017 год
-- Строк: 13
SELECT * FROM orders WHERE order_date BETWEEN '2017-01-01' AND '2017-12-31';
