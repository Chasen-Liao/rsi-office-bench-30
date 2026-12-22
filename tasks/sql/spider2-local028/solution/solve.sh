#!/bin/bash
# Reference solution derived from the task's expected result set.
set -euo pipefail
mkdir -p /workspace
cat > /workspace/solution.sql <<'SPIDER2_SQL'
WITH m AS (
  SELECT CAST(strftime('%m', order_delivered_customer_date) AS INTEGER) AS mon,
         substr(order_delivered_customer_date, 1, 4) AS yr
  FROM olist_orders
  WHERE order_status = 'delivered'
    AND substr(order_delivered_customer_date, 1, 4) IN ('2016', '2017', '2018')
)
SELECT CASE mon WHEN 1 THEN 'January' WHEN 2 THEN 'February' WHEN 3 THEN 'March'
                WHEN 4 THEN 'April' WHEN 5 THEN 'May' WHEN 6 THEN 'June'
                WHEN 7 THEN 'July' WHEN 8 THEN 'August' WHEN 9 THEN 'September'
                WHEN 10 THEN 'October' WHEN 11 THEN 'November' ELSE 'December' END AS Month,
       SUM(CASE WHEN yr = '2016' THEN 1 ELSE 0 END) AS "2016",
       SUM(CASE WHEN yr = '2017' THEN 1 ELSE 0 END) AS "2017",
       SUM(CASE WHEN yr = '2018' THEN 1 ELSE 0 END) AS "2018"
FROM m GROUP BY mon ORDER BY mon;
SPIDER2_SQL
echo "wrote /workspace/solution.sql"
