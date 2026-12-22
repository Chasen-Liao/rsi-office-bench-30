#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/38_1.pptx")"
cp "/solution/assets/gt_0_178e11358ccd0ee25e8d.pptx" "/home/user/Desktop/38_1.pptx"
echo "wrote /home/user/Desktop/38_1.pptx"
mkdir -p "$(dirname "/home/user/Desktop/38_1.pptx")"
cp "/solution/assets/gt_1_00015f7619c663b20437.pptx" "/home/user/Desktop/38_1.pptx"
echo "wrote /home/user/Desktop/38_1.pptx"
ls -l "/home/user/Desktop/38_1.pptx" "/home/user/Desktop/38_1.pptx"
