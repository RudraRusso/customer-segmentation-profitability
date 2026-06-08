-- Customer Segmentation & Profitability Analysis
-- Objective: identify profitable, growth, at-risk, and loss-making customer groups.

SELECT
    customer_segment,
    COUNT(customer_id) AS customer_count,
    ROUND(SUM(total_revenue), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(AVG(retention_score), 2) AS avg_retention_score
FROM customer_profitability
GROUP BY customer_segment
ORDER BY total_profit DESC;

-- High-value customer identification
SELECT
    customer_id,
    region,
    acquisition_channel,
    total_revenue,
    profit,
    retention_score
FROM customer_profitability
WHERE profit > 500
ORDER BY profit DESC;

-- At-risk customers with strong historical revenue
SELECT
    customer_id,
    region,
    total_revenue,
    profit,
    retention_score
FROM customer_profitability
WHERE retention_score < 45 AND total_revenue > 500
ORDER BY total_revenue DESC;