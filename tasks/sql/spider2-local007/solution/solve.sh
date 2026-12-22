#!/bin/bash
# Reference solution derived from the task's expected result set.
set -euo pipefail
mkdir -p /workspace
cat > /workspace/solution.sql <<'SPIDER2_SQL'
WITH base AS (
  SELECT debut, final_game,
         CAST(strftime('%Y', final_game) AS INTEGER) AS fy,
         CAST(strftime('%m', final_game) AS INTEGER) AS fm,
         CAST(strftime('%d', final_game) AS INTEGER) AS fd,
         CAST(strftime('%Y', debut) AS INTEGER) AS dy,
         CAST(strftime('%m', debut) AS INTEGER) AS dm,
         CAST(strftime('%d', debut) AS INTEGER) AS dd,
         CAST(strftime('%d', date(final_game, 'start of month', '-1 day')) AS INTEGER) AS prev_month_days
  FROM player
  WHERE debut IS NOT NULL AND final_game IS NOT NULL
    AND debut <> '' AND final_game <> ''
), normalized AS (
  SELECT fy, fm, fd, dy, dm, dd,
         CASE WHEN fd < dd THEN fd + prev_month_days - dd ELSE fd - dd END AS dpart,
         CASE WHEN fd < dd THEN fm - 1 ELSE fm END AS fm_adj
  FROM base
), parts AS (
  SELECT fy, dy, dpart,
         CASE WHEN fm_adj < 0 THEN 12 ELSE fm_adj END AS mpart,
         CASE WHEN fm_adj < 0 THEN fm_adj - dm + 12 ELSE fm_adj - dm END AS mdiff
  FROM normalized
), final AS (
  SELECT CASE WHEN mdiff < 0 THEN fy - dy - 1 ELSE fy - dy END AS y,
         CASE WHEN mdiff < 0 THEN mdiff + 12 ELSE mdiff END AS m,
         dpart AS d
  FROM parts
)
SELECT AVG(ROUND(ABS(y), 2) + ROUND(ABS(m) / 12.0, 2) + ROUND(ABS(d) / 365.0, 2)) AS AVERAGE_CAREER_SPAN_YEARS
FROM final;
SPIDER2_SQL
echo "wrote /workspace/solution.sql"
