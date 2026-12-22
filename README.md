# sql-practice-database

[![SQL check](https://github.com/Svellpy/sql-practice-database/actions/workflows/check.yml/badge.svg)](https://github.com/Svellpy/sql-practice-database/actions/workflows/check.yml)

[English](#english) | [Русский](#русский)

## English

A small online shop database for SQL practice: users, products, orders and order items, plus 21 queries from simple selects to window functions.
Comments in the SQL files are in Russian.

**Stack:** MySQL 8, GitHub Actions

### Database schema

```mermaid
erDiagram
    users ||--o{ orders : places
    orders ||--|{ order_items : contains
    products ||--o{ order_items : "is ordered in"
    users {
        int id PK
        varchar fio
        int age
        varchar email
        varchar phone
    }
    orders {
        int id PK
        int user_id FK
        date order_date
        varchar status
    }
    order_items {
        int id PK
        int order_id FK
        int product_id FK
        int quantity
        decimal price
    }
    products {
        int id PK
        varchar name
        text description
        decimal price
        int stock
    }
```

### Queries

| File | Topics |
|------|--------|
| [01_select.sql](queries/01_select.sql) | `WHERE`, `LIKE`, `BETWEEN` |
| [02_sort_and_limit.sql](queries/02_sort_and_limit.sql) | `ORDER BY`, `LIMIT`, `OFFSET` |
| [03_aggregation.sql](queries/03_aggregation.sql) | `COUNT`, `AVG`, `GROUP BY`, `HAVING` |
| [04_join.sql](queries/04_join.sql) | `JOIN`, `LEFT JOIN`, joining four tables |
| [05_subqueries.sql](queries/05_subqueries.sql) | subqueries, `NOT EXISTS`, `ROW_NUMBER` |
| [06_data_checks.sql](queries/06_data_checks.sql) | searching for errors in the data |

### Data errors that were found and fixed

The first version of the database had mistakes that queries like those in [06_data_checks.sql](queries/06_data_checks.sql) can find:

| Problem | Where |
|---------|-------|
| the price in the order differed from the catalogue | orders 2, 5, 18, 21 |
| an order without items | order 31 |

### How to run

You need MySQL 8. The script deletes the `public_home` database if it exists and creates it again.

```bash
git clone https://github.com/Svellpy/sql-practice-database.git
cd sql-practice-database
mysql -u root -p < database.sql
mysql -u root -p --table public_home < queries/04_join.sql
```

You can also import `database.sql` in phpMyAdmin and paste the queries there.

On every push GitHub Actions loads the database into MySQL 8.4, runs all queries and compares the number of rows with the expected one.

---

## Русский

Небольшая база данных интернет-магазина для практики SQL: пользователи, товары, заказы и позиции заказов, а также 21 запрос от простых выборок до оконных функций.

**Стек:** MySQL 8, GitHub Actions

### Схема базы

Схема со связями между таблицами показана [выше](#database-schema).

| Таблица | Содержание |
|---------|------------|
| `users` | пользователи |
| `products` | товары |
| `orders` | заказы |
| `order_items` | позиции заказов: какой товар, сколько и по какой цене |

### Запросы

| Файл | Темы |
|------|------|
| [01_select.sql](queries/01_select.sql) | `WHERE`, `LIKE`, `BETWEEN` |
| [02_sort_and_limit.sql](queries/02_sort_and_limit.sql) | `ORDER BY`, `LIMIT`, `OFFSET` |
| [03_aggregation.sql](queries/03_aggregation.sql) | `COUNT`, `AVG`, `GROUP BY`, `HAVING` |
| [04_join.sql](queries/04_join.sql) | `JOIN`, `LEFT JOIN`, соединение четырёх таблиц |
| [05_subqueries.sql](queries/05_subqueries.sql) | подзапросы, `NOT EXISTS`, `ROW_NUMBER` |
| [06_data_checks.sql](queries/06_data_checks.sql) | поиск ошибок в данных |

### Найденные и исправленные ошибки в данных

В первой версии базы были ошибки, которые находят запросы вроде тех, что лежат в [06_data_checks.sql](queries/06_data_checks.sql):

| Проблема | Где |
|----------|-----|
| цена в заказе отличалась от цены в каталоге | заказы 2, 5, 18, 21 |
| заказ без товаров | заказ 31 |

### Как запустить

Нужен MySQL 8. Скрипт удаляет базу `public_home`, если она уже есть, и создаёт её заново.

```bash
git clone https://github.com/Svellpy/sql-practice-database.git
cd sql-practice-database
mysql -u root -p < database.sql
mysql -u root -p --table public_home < queries/04_join.sql
```

Ещё можно импортировать `database.sql` в phpMyAdmin и выполнять запросы там.

При каждом push GitHub Actions загружает базу в MySQL 8.4, выполняет все запросы и сверяет количество строк с ожидаемым.
