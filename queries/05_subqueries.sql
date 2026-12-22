-- Подзапросы и оконные функции

-- Товары дороже средней цены
-- Строк: 8
SELECT name, price
FROM products
WHERE price > (SELECT AVG(price) FROM products)
ORDER BY price DESC;

-- Товары, которые ни разу не заказывали
-- Строк: 13
SELECT p.id, p.name
FROM products p
WHERE NOT EXISTS (SELECT 1 FROM order_items oi WHERE oi.product_id = p.id);

-- Последний заказ каждого покупателя
-- Строк: 15
SELECT user_id, id AS order_id, order_date
FROM (
  SELECT o.*, ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY order_date DESC, id DESC) AS rn
  FROM orders o
) ranked
WHERE rn = 1;
