-- ================================
-- ANALYTICAL QUERIES
-- ================================

-- 1. Total Sales by Brand
SELECT
    brand,
    SUM(salesdollars) AS total_sales
FROM sales_clean
GROUP BY brand
ORDER BY total_sales DESC;

-- 2. Monthly Sales Trend
SELECT
    DATE_TRUNC('month', salesdate) AS sales_month,
    SUM(salesdollars) AS monthly_sales
FROM sales_clean
GROUP BY sales_month
ORDER BY sales_month;

-- 3. Purchases vs Sales by Brand
SELECT
    s.brand,
    SUM(p.dollars) AS total_purchases,
    SUM(s.salesdollars) AS total_sales
FROM sales_clean s
JOIN purchases p
    ON s.inventoryid = p.inventoryid
GROUP BY s.brand
ORDER BY total_sales DESC;

-- 4. Inventory Movement Analysis
SELECT
    b.brand,
    b.onhand AS opening_inventory,
    e.onhand AS closing_inventory,
    (b.onhand - e.onhand) AS inventory_change
FROM beg_inventory b
JOIN end_inventory e
    ON b.inventoryid = e.inventoryid;

-- 5. Slow-Moving Inventory
SELECT
    brand,
    inventory_change
FROM (
    SELECT
        b.brand,
        (b.onhand - e.onhand) AS inventory_change
    FROM beg_inventory b
    JOIN end_inventory e
        ON b.inventoryid = e.inventoryid
) sub
WHERE inventory_change <= 0;
