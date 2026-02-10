-- ================================
-- CREATE TABLES FOR INVENTORY & SALES ANALYTICS
-- Database: PostgreSQL
-- ================================

-- Beginning Inventory
CREATE TABLE beg_inventory (
    inventoryid TEXT PRIMARY KEY,
    store INT,
    city TEXT,
    brand TEXT,
    description TEXT,
    size TEXT,
    onhand INT,
    price NUMERIC(10,2),
    startdate DATE
);

-- Ending Inventory
CREATE TABLE end_inventory (
    inventoryid TEXT PRIMARY KEY,
    store INT,
    city TEXT,
    brand TEXT,
    description TEXT,
    size TEXT,
    onhand INT,
    price NUMERIC(10,2),
    enddate DATE
);

-- Purchases
CREATE TABLE purchases (
    purchaseid INT,
    inventoryid TEXT,
    vendorname TEXT,
    quantity INT,
    purchaseprice NUMERIC(10,2),
    dollars NUMERIC(12,2),
    purchasedate DATE
);

-- Sales
CREATE TABLE sales_clean (
    salesid INT,
    inventoryid TEXT,
    brand TEXT,
    description TEXT,
    salesquantity INT,
    salesdollars NUMERIC(12,2),
    salesdate DATE
);
