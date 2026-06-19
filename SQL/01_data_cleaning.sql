-- Create Raw Table

CREATE TABLE online_retail (
    invoice_no VARCHAR(20),
    stock_code VARCHAR(20),
    description TEXT,
    quantity INTEGER,
    invoice_date TIMESTAMP,
    unit_price NUMERIC(10,2),
    customer_id VARCHAR(20),
    country VARCHAR(50)
);

-- Create Cleaned Table

CREATE TABLE retail_clean AS
SELECT
    *,
    quantity * unit_price AS revenue
FROM online_retail
WHERE quantity > 0
    AND unit_price > 0
    AND customer_id IS NOT NULL;

-- Clean Customer IDs

UPDATE retail_clean
SET customer_id = REPLACE(customer_id,'.0','');