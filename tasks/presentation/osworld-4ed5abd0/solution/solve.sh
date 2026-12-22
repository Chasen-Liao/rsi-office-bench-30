#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/4_1.pptx")"
cp "/solution/assets/gt_0_0835ab3ffcfc9dc82abf.pptx" "/home/user/Desktop/4_1.pptx"
echo "wrote /home/user/Desktop/4_1.pptx"
mkdir -p "$(dirname "/home/user/Desktop/4_1.pptx")"
cp "/solution/assets/gt_1_7451c91aa03e695950cd.pptx" "/home/user/Desktop/4_1.pptx"
echo "wrote /home/user/Desktop/4_1.pptx"
ls -l "/home/user/Desktop/4_1.pptx" "/home/user/Desktop/4_1.pptx"
