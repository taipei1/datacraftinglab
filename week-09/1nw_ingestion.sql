\set ON_ERROR_STOP on
\encoding UTF8

-- ============================================================
-- BRONZE vrstva – Northwind (Seminár 9, Zadanie 1b)
-- Zdroj: Dataset v kurze (priečinok Northwind), oddeľovač ';'.
-- Všetky zdrojové stĺpce sú TEXT, pridané sú technické metadáta.
-- Spustenie: psql -h localhost -U postgres -d northwind_elt -f 1nw_ingestion.sql
-- ============================================================

-- Pred spustením skriptu vytvorť databázu samostatne:
-- CREATE DATABASE northwind_elt;

CREATE SCHEMA IF NOT EXISTS bronze;

CREATE TABLE IF NOT EXISTS bronze.categories (
    categoryid TEXT, categoryname TEXT, description TEXT,
    _source_file TEXT DEFAULT 'categories.csv', _loaded_at TIMESTAMPTZ DEFAULT now()
);
CREATE TABLE IF NOT EXISTS bronze.customers (
    customerid TEXT, customername TEXT, contactname TEXT, address TEXT,
    city TEXT, postalcode TEXT, country TEXT,
    _source_file TEXT DEFAULT 'customers.csv', _loaded_at TIMESTAMPTZ DEFAULT now()
);
CREATE TABLE IF NOT EXISTS bronze.employees (
    employeeid TEXT, lastname TEXT, firstname TEXT, birthdate TEXT, photo TEXT, notes TEXT,
    _source_file TEXT DEFAULT 'employees.csv', _loaded_at TIMESTAMPTZ DEFAULT now()
);
CREATE TABLE IF NOT EXISTS bronze.orderdetails (
    orderdetailid TEXT, orderid TEXT, productid TEXT, quantity TEXT,
    _source_file TEXT DEFAULT 'orderdetails.csv', _loaded_at TIMESTAMPTZ DEFAULT now()
);
CREATE TABLE IF NOT EXISTS bronze.orders (
    orderid TEXT, customerid TEXT, employeeid TEXT, orderdate TEXT, shipperid TEXT,
    _source_file TEXT DEFAULT 'orders.csv', _loaded_at TIMESTAMPTZ DEFAULT now()
);
CREATE TABLE IF NOT EXISTS bronze.products (
    productid TEXT, productname TEXT, supplierid TEXT, categoryid TEXT, unit TEXT, price TEXT,
    _source_file TEXT DEFAULT 'products.csv', _loaded_at TIMESTAMPTZ DEFAULT now()
);
CREATE TABLE IF NOT EXISTS bronze.shippers (
    shipperid TEXT, shippername TEXT, phone TEXT,
    _source_file TEXT DEFAULT 'shippers.csv', _loaded_at TIMESTAMPTZ DEFAULT now()
);
CREATE TABLE IF NOT EXISTS bronze.suppliers (
    supplierid TEXT, suppliername TEXT, contactname TEXT, address TEXT,
    city TEXT, postalcode TEXT, country TEXT, phone TEXT,
    _source_file TEXT DEFAULT 'suppliers.csv', _loaded_at TIMESTAMPTZ DEFAULT now()
);

BEGIN;

TRUNCATE bronze.categories, bronze.customers, bronze.employees, bronze.orderdetails,
         bronze.orders, bronze.products, bronze.shippers, bronze.suppliers;

\COPY bronze.categories    (categoryid, categoryname, description) FROM 'week-09/data/northwind/categories.csv'    WITH (FORMAT csv, HEADER true, DELIMITER ';')
\COPY bronze.customers     (customerid, customername, contactname, address, city, postalcode, country) FROM 'week-09/data/northwind/customers.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';')
\COPY bronze.employees     (employeeid, lastname, firstname, birthdate, photo, notes) FROM 'week-09/data/northwind/employees.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';')
\COPY bronze.orderdetails  (orderdetailid, orderid, productid, quantity) FROM 'week-09/data/northwind/orderdetails.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';')
\COPY bronze.orders        (orderid, customerid, employeeid, orderdate, shipperid) FROM 'week-09/data/northwind/orders.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';')
\COPY bronze.products      (productid, productname, supplierid, categoryid, unit, price) FROM 'week-09/data/northwind/products.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';')
\COPY bronze.shippers      (shipperid, shippername, phone) FROM 'week-09/data/northwind/shippers.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';')
\COPY bronze.suppliers     (supplierid, suppliername, contactname, address, city, postalcode, country, phone) FROM 'week-09/data/northwind/suppliers.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';')

COMMIT;

SELECT 'orders' AS table_name, count(*) AS rows FROM bronze.orders
UNION ALL SELECT 'orderdetails', count(*) FROM bronze.orderdetails
UNION ALL SELECT 'products', count(*) FROM bronze.products
UNION ALL SELECT 'customers', count(*) FROM bronze.customers;
