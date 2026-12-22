#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/price.docx")"
cp "/solution/assets/gt_0_5c65bc3d0ac493052986.docx" "/home/user/Desktop/price.docx"
echo "wrote /home/user/Desktop/price.docx"
ls -l "/home/user/Desktop/price.docx"
