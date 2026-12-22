#!/bin/bash
# Reference solution derived from the task's expected result set.
set -euo pipefail
mkdir -p /workspace
cat > /workspace/solution.sql <<'SPIDER2_SQL'
WITH in_window AS (
  SELECT DISTINCT d.company_id AS company_id, i.industry AS industry
  FROM companies_dates d
  JOIN companies_industries i ON i.company_id = d.company_id
  WHERE substr(d.date_joined, 1, 4) IN ('2019', '2020', '2021')
), top_industry AS (
  SELECT industry FROM in_window GROUP BY 1 ORDER BY COUNT(*) DESC LIMIT 1
)
SELECT ROUND(COUNT(*) / 3.0, 6) AS AVG_NEW_UNICORNS_PER_YEAR
FROM in_window
WHERE industry = (SELECT industry FROM top_industry);
SPIDER2_SQL
echo "wrote /workspace/solution.sql"
