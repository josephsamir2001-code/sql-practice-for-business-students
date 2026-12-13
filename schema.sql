-- SQL Practice for Business Students
-- Schema for a fictional online shop: "Hofer Office Supplies GmbH"
-- Works with SQLite, PostgreSQL and MySQL (standard SQL).

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id   INTEGER PRIMARY KEY,
    company_name  VARCHAR(100) NOT NULL,
    city          VARCHAR(50)  NOT NULL,
    country       VARCHAR(50)  NOT NULL,
    segment       VARCHAR(20)  NOT NULL,   -- 'B2B' or 'B2C'
    signup_date   DATE         NOT NULL
);

CREATE TABLE products (
    product_id    INTEGER PRIMARY KEY,
    product_name  VARCHAR(100) NOT NULL,
    category      VARCHAR(50)  NOT NULL,
    unit_price    DECIMAL(10,2) NOT NULL,  -- selling price in EUR
    unit_cost     DECIMAL(10,2) NOT NULL   -- purchase cost in EUR
);

CREATE TABLE orders (
    order_id      INTEGER PRIMARY KEY,
    customer_id   INTEGER NOT NULL REFERENCES customers(customer_id),
    order_date    DATE    NOT NULL,
    status        VARCHAR(20) NOT NULL     -- 'delivered', 'shipped', 'cancelled'
);

CREATE TABLE order_items (
    order_id      INTEGER NOT NULL REFERENCES orders(order_id),
    product_id    INTEGER NOT NULL REFERENCES products(product_id),
    quantity      INTEGER NOT NULL,
    PRIMARY KEY (order_id, product_id)
);
