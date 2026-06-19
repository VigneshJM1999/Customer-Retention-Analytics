CREATE TABLE churn_analysis AS

WITH last_purchase AS (

    SELECT
        customer_id,
        MAX(purchase_month) AS last_purchase_month
    FROM customer_cohort_base
    GROUP BY customer_id

),

dataset_end AS (

    SELECT
        MAX(purchase_month) AS max_month
    FROM customer_cohort_base

)

SELECT
    l.customer_id,
    l.last_purchase_month,
    s.lifetime_revenue,

    CASE
        WHEN AGE(
            d.max_month,
            l.last_purchase_month
        ) >= INTERVAL '3 months'
        THEN 'Churned'
        ELSE 'Active'
    END AS customer_status

FROM last_purchase l

CROSS JOIN dataset_end d

JOIN customer_purchase_summary_v2 s
ON l.customer_id = s.customer_id;