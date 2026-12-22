#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/22_6.pptx")"
cp "/solution/assets/gt_0_11875ad1f87d3a34175d.pptx" "/home/user/Desktop/22_6.pptx"
echo "wrote /home/user/Desktop/22_6.pptx"
mkdir -p "$(dirname "/home/user/Desktop/22_6.pptx")"
cp "/solution/assets/gt_1_685b473cf2ec2d93537a.pptx" "/home/user/Desktop/22_6.pptx"
echo "wrote /home/user/Desktop/22_6.pptx"
ls -l "/home/user/Desktop/22_6.pptx" "/home/user/Desktop/22_6.pptx"
