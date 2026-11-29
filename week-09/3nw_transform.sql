\set ON_ERROR_STOP on
\encoding UTF8

-- ============================================================
-- GOLD vrstva – Northwind (Seminár 9, Zadanie 1b)
-- Hviezdicová schéma odvodená z riešenia Seminár 7 Zadanie 1d
-- (snehová vločka sa v gold vrstve „zplattenuje“: kategória,
-- dodávateľ a geografia sú atribútmi príslušných dimenzií).
-- Grain: 1 riadok fact_order_line = 1 položka objednávky.
-- ============================================================

CREATE SCHEMA IF NOT EXISTS gold;

DROP TABLE IF EXISTS gold.fact_order_line;
DROP TABLE IF EXISTS gold.dim_customer;
DROP TABLE IF EXISTS gold.dim_employee;
DROP TABLE IF EXISTS gold.dim_shipper;
DROP TABLE IF EXISTS gold.dim_product;
DROP TABLE IF EXISTS gold.dim_date;

CREATE TABLE gold.dim_customer (
    customer_id    INT     PRIMARY KEY,
    customer_name  TEXT    NOT NULL,
    contact_name   TEXT,
    address        TEXT,
    city           TEXT,
    postal_code    TEXT,
    country        TEXT
);
CREATE TABLE gold.dim_employee (
    employee_id  INT      PRIMARY KEY,
    full_name    TEXT     NOT NULL,
    last_name    TEXT,
    first_name   TEXT,
    birth_date   TIMESTAMP
);
CREATE TABLE gold.dim_shipper (
    shipper_id    INT    PRIMARY KEY,
    shipper_name  TEXT   NOT NULL,
    phone         TEXT
);
CREATE TABLE gold.dim_product (
    product_id     INT            PRIMARY KEY,
    product_name   TEXT           NOT NULL,
    category_name  TEXT,
    supplier_name  TEXT,
    unit           TEXT,
    unit_price     NUMERIC(10,2)  NOT NULL CHECK (unit_price >= 0)
);
CREATE TABLE gold.dim_date (
    date_id     INT     PRIMARY KEY,             -- YYYYMMDD
    full_date   DATE    NOT NULL UNIQUE,
    day         SMALLINT NOT NULL,
    month       SMALLINT NOT NULL,
    quarter     SMALLINT NOT NULL,
    year        SMALLINT NOT NULL,
    day_name    TEXT     NOT NULL,
    month_name  TEXT     NOT NULL,
    is_weekend  BOOLEAN  NOT NULL DEFAULT FALSE
);
CREATE TABLE gold.fact_order_line (
    order_line_id  INT            PRIMARY KEY,
    order_id       INT            NOT NULL,      -- degenerovaný kľúč objednávky
    date_id        INT            NOT NULL REFERENCES gold.dim_date(date_id),
    customer_id    INT            NOT NULL REFERENCES gold.dim_customer(customer_id),
    product_id     INT            NOT NULL REFERENCES gold.dim_product(product_id),
    employee_id    INT            REFERENCES gold.dim_employee(employee_id),
    shipper_id     INT            REFERENCES gold.dim_shipper(shipper_id),
    quantity       INT            NOT NULL CHECK (quantity > 0),
    unit_price     NUMERIC(10,2)  NOT NULL CHECK (unit_price >= 0),
    line_amount    NUMERIC(12,2)  NOT NULL CHECK (line_amount >= 0)
);

CREATE INDEX ON gold.fact_order_line(order_id);
CREATE INDEX ON gold.fact_order_line(date_id);
CREATE INDEX ON gold.fact_order_line(customer_id);
CREATE INDEX ON gold.fact_order_line(product_id);
CREATE INDEX ON gold.fact_order_line(employee_id);
CREATE INDEX ON gold.fact_order_line(shipper_id);

-- 1) dim_customer
INSERT INTO gold.dim_customer
SELECT customer_id, customer_name, contact_name, address, city, postal_code, country
FROM silver.stg_customers;

-- 2) dim_employee
INSERT INTO gold.dim_employee
SELECT employee_id, full_name, last_name, first_name, birth_date
FROM silver.stg_employees;

-- 3) dim_shipper
INSERT INTO gold.dim_shipper
SELECT shipper_id, shipper_name, phone
FROM silver.stg_shippers;

-- 4) dim_product – kategória a dodávateľ priamo v dimenzii (hviezda)
INSERT INTO gold.dim_product
SELECT
    p.product_id,
    p.product_name,
    COALESCE(c.category_name, 'unknown'),
    COALESCE(s.supplier_name, 'unknown'),
    p.unit,
    p.unit_price
FROM silver.stg_products p
LEFT JOIN silver.stg_categories c ON c.category_id = p.category_id
LEFT JOIN silver.stg_suppliers  s ON s.supplier_id = p.supplier_id;

-- 5) dim_date – kalendár pokrývajúci všetky objednávky
INSERT INTO gold.dim_date
SELECT
    TO_CHAR(d, 'YYYYMMDD')::INT,
    d::DATE,
    EXTRACT(DAY     FROM d)::INT,
    EXTRACT(MONTH   FROM d)::INT,
    EXTRACT(QUARTER FROM d)::INT,
    EXTRACT(YEAR    FROM d)::INT,
    TRIM(TO_CHAR(d, 'Day')),
    TRIM(TO_CHAR(d, 'Month')),
    EXTRACT(ISODOW FROM d)::INT IN (6,7)
FROM GENERATE_SERIES(
    (SELECT MIN(order_date)::DATE FROM silver.stg_orders),
    (SELECT MAX(order_date)::DATE FROM silver.stg_orders),
    INTERVAL '1 day'
) AS gs(d);

-- 6) fact_order_line – položky objednávok, unit_price z dim_product
INSERT INTO gold.fact_order_line
SELECT
    od.order_detail_id,
    od.order_id,
    TO_CHAR(o.order_date, 'YYYYMMDD')::INT AS date_id,
    o.customer_id,
    od.product_id,
    o.employee_id,
    o.shipper_id,
    od.quantity,
    p.unit_price,
    (od.quantity * p.unit_price)::NUMERIC(12,2) AS line_amount
FROM silver.stg_orderdetails od
JOIN silver.stg_orders o ON o.order_id = od.order_id
JOIN gold.dim_product   p ON p.product_id = od.product_id;

-- Kontrola výsledku
SELECT 'dim_customer' AS table_name, count(*) FROM gold.dim_customer
UNION ALL SELECT 'dim_product', count(*) FROM gold.dim_product
UNION ALL SELECT 'dim_date', count(*) FROM gold.dim_date
UNION ALL SELECT 'fact_order_line', count(*) FROM gold.fact_order_line
UNION ALL SELECT 'revenue', round(sum(line_amount),2) FROM gold.fact_order_line;
