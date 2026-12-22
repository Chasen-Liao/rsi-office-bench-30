#!/bin/bash
# Reference solution derived from the task's expected result set.
set -euo pipefail
mkdir -p /workspace
cat > /workspace/solution.sql <<'SPIDER2_SQL'
WITH per_product AS (
  SELECT p.division AS division, s.product_code AS product_code,
         SUM(s.sold_quantity) AS qty
  FROM hardware_fact_sales_monthly s
  JOIN hardware_dim_product p ON p.product_code = s.product_code
  WHERE s.date >= '2021-01-01' AND s.date <= '2021-12-31'
  GROUP BY 1, 2
), ranked AS (
  SELECT division, qty,
         ROW_NUMBER() OVER (PARTITION BY division ORDER BY qty DESC) AS rn
  FROM per_product
)
SELECT division AS division, AVG(qty) AS OVERALL_AVG_QUANTITY_SOLD
FROM ranked WHERE rn <= 3 GROUP BY 1;
SPIDER2_SQL
echo "wrote /workspace/solution.sql"
