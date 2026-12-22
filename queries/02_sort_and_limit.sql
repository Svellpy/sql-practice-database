-- Сортировка и лимиты

-- Три самых молодых пользователя
-- Строк: 3
SELECT fio, age FROM users ORDER BY age ASC, fio ASC LIMIT 3;

-- Пять самых дорогих товаров
-- Строк: 5
SELECT name, price FROM products ORDER BY price DESC LIMIT 5;

-- Вторая страница каталога, по 10 товаров на странице
-- Строк: 10
SELECT id, name FROM products ORDER BY id LIMIT 10 OFFSET 10;
