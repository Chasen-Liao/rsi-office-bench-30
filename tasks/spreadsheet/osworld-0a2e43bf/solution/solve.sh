#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/SalesRep.xlsx")"
cp "/solution/assets/gt_0_0743abb17eca1b03b0bd.xlsx" "/home/user/SalesRep.xlsx"
echo "wrote /home/user/SalesRep.xlsx"
ls -l "/home/user/SalesRep.xlsx"
