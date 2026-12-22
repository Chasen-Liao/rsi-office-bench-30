#!/bin/bash
# Reference solution derived from the task's expected result set.
set -euo pipefail
mkdir -p /workspace
cat > /workspace/solution.sql <<'SPIDER2_SQL'
WITH ball_runs AS (
  SELECT b.match_id AS match_id, b.innings_no AS innings_no, b.over_id AS over_id,
         COALESCE(bs.runs, 0) + COALESCE(er.runs, 0) AS runs
  FROM ball_by_ball b
  LEFT JOIN (SELECT match_id, innings_no, over_id, ball_id, SUM(runs_scored) AS runs
             FROM batsman_scored GROUP BY 1,2,3,4) bs
         ON bs.match_id=b.match_id AND bs.innings_no=b.innings_no AND bs.over_id=b.over_id AND bs.ball_id=b.ball_id
  LEFT JOIN (SELECT match_id, innings_no, over_id, ball_id, SUM(extra_runs) AS runs
             FROM extra_runs GROUP BY 1,2,3,4) er
         ON er.match_id=b.match_id AND er.innings_no=b.innings_no AND er.over_id=b.over_id AND er.ball_id=b.ball_id
), over_totals AS (
  SELECT match_id, innings_no, over_id, SUM(runs) AS total FROM ball_runs GROUP BY 1,2,3
), per_match AS (
  SELECT match_id, MAX(total) AS best FROM over_totals GROUP BY 1
)
SELECT AVG(best) AS avg_highest_over_runs FROM per_match;
SPIDER2_SQL
echo "wrote /workspace/solution.sql"
