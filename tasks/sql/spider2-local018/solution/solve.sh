#!/bin/bash
# Reference solution derived from the task's expected result set.
set -euo pipefail
mkdir -p /workspace
cat > /workspace/solution.sql <<'SPIDER2_SQL'
WITH yearly AS (
  SELECT CAST(substr(collision_date, 1, 4) AS INTEGER) AS collision_year,
         pcf_violation_category AS cat,
         COUNT(*) AS n
  FROM collisions
  WHERE substr(collision_date, 1, 4) IN ('2011', '2021')
  GROUP BY 1, 2
), totals AS (
  SELECT collision_year, SUM(n) AS total FROM yearly GROUP BY 1
), top2021 AS (
  SELECT cat FROM yearly WHERE collision_year = 2021 ORDER BY n DESC, cat LIMIT 1
), shares AS (
  SELECT y.collision_year,
         100.0 * y.n / t.total AS percentage_share
  FROM yearly y
  JOIN totals t USING (collision_year)
  WHERE y.cat = (SELECT cat FROM top2021)
)
SELECT MAX(CASE WHEN COLLISION_YEAR = 2011 THEN PERCENTAGE_SHARE END)
     - MAX(CASE WHEN COLLISION_YEAR = 2021 THEN PERCENTAGE_SHARE END)
       AS "MAX(CASE WHEN COLLISION_YEAR = 2011 THEN PERCENTAGE_SHARE END) - MAX(CASE WHEN COLLISION_YEAR = 2021 THEN PERCENTAGE_SHARE END)"
FROM shares;
SPIDER2_SQL
echo "wrote /workspace/solution.sql"
