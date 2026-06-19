-- Revenue Recovery Opportunity

CREATE TABLE revenue_recovery_opportunity AS

SELECT
    COUNT(*) AS churned_customers,
    ROUND(AVG(lifetime_revenue),2) AS avg_revenue_per_customer,
    ROUND(COUNT(*) * 0.05) AS recoverable_customers,
    ROUND(
        ROUND(AVG(lifetime_revenue),2)
        *
        ROUND(COUNT(*) * 0.05),
        2
    ) AS potential_recovered_revenue

FROM churn_analysis

WHERE customer_status = 'Churned';


-- Recovery Scenarios

CREATE TABLE recovery_scenarios AS

SELECT
    '1% Recovery' AS scenario,
    41636.45 AS recoverable_revenue

UNION ALL

SELECT
    '3% Recovery',
    124909.35

UNION ALL

SELECT
    '5% Recovery',
    208182.26

UNION ALL

SELECT
    '10% Recovery',
    416364.52;