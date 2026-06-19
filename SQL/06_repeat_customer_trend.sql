CREATE TABLE repeat_customer_trend AS
SELECT
    purchase_month,
    COUNT(DISTINCT customer_id) AS repeat_customers
FROM customer_cohort_analysis
WHERE cohort_index > 0
GROUP BY purchase_month
ORDER BY purchase_month;