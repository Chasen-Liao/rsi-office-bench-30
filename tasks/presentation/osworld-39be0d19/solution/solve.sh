#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/41_3.pptx")"
cp "/solution/assets/gt_0_b4351edcf404b6a19269.pptx" "/home/user/Desktop/41_3.pptx"
echo "wrote /home/user/Desktop/41_3.pptx"
ls -l "/home/user/Desktop/41_3.pptx"
