-- Customer Cohort Base

CREATE TABLE customer_cohort_base AS
SELECT
    customer_id,
    invoice_date,
    DATE_TRUNC('month', invoice_date) AS purchase_month,
    revenue
FROM retail_clean;

-- Customer First Purchase

CREATE TABLE customer_first_purchase AS
SELECT
    customer_id,
    MIN(purchase_month) AS cohort_month
FROM customer_cohort_base
GROUP BY customer_id;

-- Customer Cohort Analysis

CREATE TABLE customer_cohort_analysis AS
SELECT
    c.customer_id,
    f.cohort_month,
    c.purchase_month,
    (
        EXTRACT(YEAR FROM AGE(c.purchase_month, f.cohort_month))*12
        +
        EXTRACT(MONTH FROM AGE(c.purchase_month, f.cohort_month))
    ) AS cohort_index,
    c.revenue
FROM customer_cohort_base c
JOIN customer_first_purchase f
ON c.customer_id = f.customer_id;

-- Cohort Retention

CREATE TABLE cohort_retention AS
SELECT
    cohort_month,
    cohort_index,
    COUNT(DISTINCT customer_id) AS customers_retained
FROM customer_cohort_analysis
GROUP BY cohort_month, cohort_index
ORDER BY cohort_month, cohort_index;

-- Cohort Size

CREATE TABLE cohort_size AS
SELECT
    cohort_month,
    COUNT(DISTINCT customer_id) AS total_customers
FROM customer_first_purchase
GROUP BY cohort_month;

-- Retention Metrics

CREATE TABLE retention_metrics AS
SELECT
    r.cohort_month,
    r.cohort_index,
    s.total_customers,
    r.customers_retained,
    ROUND(
        r.customers_retained * 1.0 /
        s.total_customers,
        4
    ) AS retention_rate
FROM cohort_retention r
JOIN cohort_size s
ON r.cohort_month = s.cohort_month
ORDER BY r.cohort_month, r.cohort_index;