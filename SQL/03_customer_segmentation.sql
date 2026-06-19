-- Customer Purchase Summary

CREATE TABLE customer_purchase_summary_v2 AS
SELECT
    customer_id,
    COUNT(DISTINCT invoice_no) AS total_orders,
    ROUND(SUM(revenue),2) AS lifetime_revenue,
    ROUND(AVG(revenue),2) AS avg_order_value,
    COUNT(DISTINCT DATE_TRUNC('month',invoice_date)) AS active_months,
    CASE
        WHEN COUNT(DISTINCT invoice_no) = 1 THEN 'One-Time'
        WHEN COUNT(DISTINCT invoice_no) BETWEEN 2 AND 5 THEN 'Occasional'
        ELSE 'Loyal'
    END AS customer_segment
FROM retail_clean
GROUP BY customer_id;