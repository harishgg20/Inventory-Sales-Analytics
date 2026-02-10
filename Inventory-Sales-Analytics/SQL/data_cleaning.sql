-- ================================
-- DATA CLEANING & TYPE CORRECTIONS
-- ================================

-- Ensure numeric columns are correct
ALTER TABLE beg_inventory
ALTER COLUMN onhand TYPE INT USING onhand::INT,
ALTER COLUMN price TYPE NUMERIC(10,2) USING price::NUMERIC;

ALTER TABLE end_inventory
ALTER COLUMN onhand TYPE INT USING onhand::INT,
ALTER COLUMN price TYPE NUMERIC(10,2) USING price::NUMERIC;

ALTER TABLE purchases
ALTER COLUMN quantity TYPE INT USING quantity::INT,
ALTER COLUMN purchaseprice TYPE NUMERIC(10,2) USING purchaseprice::NUMERIC,
ALTER COLUMN dollars TYPE NUMERIC(12,2) USING dollars::NUMERIC;

ALTER TABLE sales_clean
ALTER COLUMN salesquantity TYPE INT USING salesquantity::INT,
ALTER COLUMN salesdollars TYPE NUMERIC(12,2) USING salesdollars::NUMERIC;

-- Remove records with null inventoryid (data quality)
DELETE FROM sales_clean
WHERE inventoryid IS NULL;

DELETE FROM purchases
WHERE inventoryid IS NULL;
