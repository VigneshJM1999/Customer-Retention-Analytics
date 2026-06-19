CREATE TABLE revenue_retention_metrics AS

WITH cohort_revenue AS (

    SELECT
        cohort_month,
        SUM(revenue) AS cohort_revenue
    FROM customer_cohort_analysis
    WHERE cohort_index = 0
    GROUP BY cohort_month

),

retained_revenue AS (

    SELECT
        cohort_month,
        cohort_index,
        SUM(revenue) AS retained_revenue
    FROM customer_cohort_analysis
    GROUP BY cohort_month, cohort_index

)

SELECT
    r.cohort_month,
    r.cohort_index,
    c.cohort_revenue,
    r.retained_revenue,
    ROUND(
        r.retained_revenue * 1.0 /
        c.cohort_revenue,
        4
    ) AS revenue_retention_rate
FROM retained_revenue r
JOIN cohort_revenue c
ON r.cohort_month = c.cohort_month
ORDER BY r.cohort_month, r.cohort_index;