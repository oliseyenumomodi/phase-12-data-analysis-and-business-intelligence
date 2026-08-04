CREATE VIEW IF NOT EXISTS v_monthly_region_kpi AS
SELECT
  year,
  month,
  region,
  SUM(revenue) AS revenue,
  SUM(gross_profit) AS gross_profit,
  COUNT(DISTINCT order_id) AS orders,
  SUM(units) AS units,
  SUM(revenue) / NULLIF(COUNT(DISTINCT order_id), 0) AS average_order_value
FROM fact_sales
GROUP BY year, month, region;

-- Target performance
SELECT
  k.year,
  k.month,
  k.region,
  k.revenue,
  t.revenue_target,
  k.revenue - t.revenue_target AS target_variance,
  k.revenue / NULLIF(t.revenue_target, 0) AS target_attainment
FROM v_monthly_region_kpi k
JOIN targets t USING(year, month, region)
ORDER BY k.year, k.month, k.region;

-- Region ranking and running total
WITH monthly AS (
  SELECT year, month, region, SUM(revenue) AS revenue
  FROM fact_sales
  GROUP BY year, month, region
)
SELECT
  year,
  month,
  region,
  revenue,
  DENSE_RANK() OVER(PARTITION BY year, month ORDER BY revenue DESC) AS region_rank,
  SUM(revenue) OVER(
    PARTITION BY year, region
    ORDER BY month
    ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
  ) AS year_running_revenue
FROM monthly
ORDER BY year, month, region_rank;

-- Data-quality tests
SELECT 'duplicate_order_id' AS check_name, COUNT(*) AS failures
FROM (
  SELECT order_id FROM fact_sales GROUP BY order_id HAVING COUNT(*) > 1
)
UNION ALL
SELECT 'negative_amount', COUNT(*)
FROM fact_sales
WHERE revenue < 0 OR cost < 0 OR units <= 0
UNION ALL
SELECT 'formula_difference', COUNT(*)
FROM fact_sales
WHERE ABS(gross_profit - (revenue - cost)) > 0.01;
