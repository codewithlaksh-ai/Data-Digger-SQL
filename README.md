# DataDigger

A beginner-friendly SQL project that models a small e-commerce store in **MySQL**. It covers creating tables, inserting sample data, and practising the most common SQL operations: `INSERT`, `UPDATE`, `DELETE`, `SELECT`, filtering, sorting, aggregate functions and grouping.

## Contents

- [Project Structure](#project-structure)
- [Getting Started](#getting-started)
- [Database Schema](#database-schema)
- [What the Script Covers](#what-the-script-covers)
- [Example Queries](#example-queries)
- [Concepts Practised](#concepts-practised)
- [Notes on the Sample Data](#notes-on-the-sample-data)

## Project Structure

```
DataDigger/
├── DataDigger.sql   # Schema, sample data and example queries
└── README.md        # Project documentation
```

## Getting Started

**Requirements:** MySQL 8.0 or later (or MariaDB), and any client such as MySQL Workbench, DBeaver or the `mysql` command line.

**Run from the command line:**

```bash
mysql -u your_username -p < DataDigger.sql
```

**Or in MySQL Workbench:** open `DataDigger.sql` and click the lightning bolt (Execute) button.

The script creates a database called `DataDigger`, builds four tables, fills them with sample data, and then runs a series of example queries. It is safe to read top to bottom, since each section builds on the previous one.

> **Note:** The tables are created without `DROP TABLE IF EXISTS`, so running the script twice on the same database will fail on the `CREATE TABLE` statements. Drop the `DataDigger` database first if you want a fresh start: `DROP DATABASE DataDigger;`

## Database Schema

The database has four tables. `Orders` links customers to their purchases, and `OrderDetails` links each order to the products inside it.

```mermaid
erDiagram
    Customers ||--o{ Orders : places
    Orders ||--|{ OrderDetails : contains
    Products ||--o{ OrderDetails : "appears in"

    Customers {
        INT customer_id PK
        VARCHAR name
        VARCHAR email
        VARCHAR address
    }

    Orders {
        INT order_id PK
        INT customer_id FK
        DATE order_date
        DECIMAL total_amount
    }

    Products {
        INT product_id PK
        VARCHAR product_name
        DECIMAL price
        INT stock
    }

    OrderDetails {
        INT order_detail_id PK
        INT order_id FK
        INT product_id FK
        INT quantity
        DECIMAL sub_total
    }
```

**How to read it:** one customer can place many orders, one order contains one or more line items, and one product can appear in many line items.

### Customers

Stores who the buyers are.

| Column        | Type         | Description                |
|---------------|--------------|----------------------------|
| `customer_id` | INT (PK)     | Unique customer ID         |
| `name`        | VARCHAR(30)  | Customer's full name       |
| `email`       | VARCHAR(30)  | Customer's email address   |
| `address`     | VARCHAR(150) | City and state             |

### Orders

One row per order placed.

| Column         | Type         | Description                                   |
|----------------|--------------|-----------------------------------------------|
| `order_id`     | INT (PK)     | Unique order ID                               |
| `customer_id`  | INT (FK)     | References `Customers(customer_id)`           |
| `order_date`   | DATE         | Date the order was placed                     |
| `total_amount` | DECIMAL(10,2)| Total value of the order                      |

### Products

The catalogue of items for sale.

| Column         | Type         | Description                  |
|----------------|--------------|------------------------------|
| `product_id`   | INT (PK)     | Unique product ID            |
| `product_name` | VARCHAR(70)  | Name of the product          |
| `price`        | DECIMAL(10,2)| Price per unit               |
| `stock`        | INT          | Units currently in stock     |

### OrderDetails

The line items of each order (which product, how many, and the line total).

| Column            | Type          | Description                                 |
|-------------------|---------------|---------------------------------------------|
| `order_detail_id` | INT (PK)      | Unique line-item ID                         |
| `order_id`        | INT (FK)      | References `Orders(order_id)`               |
| `product_id`      | INT (FK)      | References `Products(product_id)`           |
| `quantity`        | INT           | Number of units ordered                     |
| `sub_total`       | DECIMAL(10,2) | Line total (`price × quantity`)             |

**Constraints used:** primary keys on every table, foreign keys to keep data consistent, and `NOT NULL` on all `OrderDetails` columns.

## What the Script Covers

The script is organised into six sections:

1. **Schema:** creates the database and all four tables.
2. **Sample data:** inserts 15 customers, 14 orders, 15 products and 15 order line items.
3. **Customers operations:** update an address, delete a customer, search by name.
4. **Orders operations:** range filtering, updating a total, deleting an order, date filtering, and aggregates.
5. **Products operations:** sorting, updating a price, deleting out-of-stock items, price filtering, and min/max.
6. **OrderDetails reports:** order lookup, total revenue, best-selling products and sales counts.

## Example Queries

**Update a customer's address**

```sql
UPDATE Customers
SET address = 'Surat, Gujarat'
WHERE customer_id = 1;
```

**Filter orders by a date range**

```sql
SELECT * FROM Orders
WHERE order_date BETWEEN '2026-01-05' AND '2026-01-15';
```

**Highest, lowest and average order value**

```sql
SELECT
    MAX(total_amount) AS Highest_Order,
    MIN(total_amount) AS Lowest_Order,
    AVG(total_amount) AS Average_Order
FROM Orders;
```

**Products sorted from most to least expensive**

```sql
SELECT * FROM Products
ORDER BY price DESC;
```

**Total revenue**

```sql
SELECT SUM(sub_total) AS total_revenue
FROM OrderDetails;
```

**Top 3 best-selling products by quantity**

```sql
SELECT product_id, SUM(quantity) AS total_quantity
FROM OrderDetails
GROUP BY product_id
ORDER BY total_quantity DESC
LIMIT 3;
```

## Concepts Practised

| Concept                  | Where it appears                                      |
|--------------------------|-------------------------------------------------------|
| `CREATE DATABASE / TABLE`| Schema section                                        |
| Primary and foreign keys | All four tables                                       |
| `INSERT INTO ... VALUES` | Sample data section                                   |
| `UPDATE ... WHERE`       | Customers, Orders, Products                           |
| `DELETE ... WHERE`       | Customers, Orders, Products                           |
| `SELECT` with `WHERE`    | Name lookup, order lookup                             |
| `BETWEEN`                | Order IDs, dates, product prices                      |
| `ORDER BY` / `LIMIT`     | Product sorting, top-3 report                         |
| `MAX`, `MIN`, `AVG`      | Orders and Products summaries                         |
| `SUM`, `COUNT`           | Revenue and sales counts                              |
| `GROUP BY`               | Quantity sold per product                             |
| Column aliases (`AS`)    | Report queries                                        |

## Notes on the Sample Data

This is practice data, so a few things are intentionally simple or not fully consistent:

- Order `105` and customer `5` were removed or skipped on purpose to demonstrate deletes and gaps in IDs.
- `Orders.total_amount` is stored independently and does **not** always equal the sum of that order's `OrderDetails.sub_total`. In a real system you would calculate the total from the line items instead of storing it separately.
- One `OrderDetails` row (order `108`, Smartphone) has a `sub_total` that does not equal `price × quantity`.
- The `UPDATE` on product `8` (USB Drive) raises its price from 500 to 5000 purely to demonstrate updating a value.

## License

This project is free to use for learning and practice.
