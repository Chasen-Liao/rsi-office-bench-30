#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/script.docx")"
cp "/solution/assets/gt_0_6c7e88d23d932ffd7402.docx" "/home/user/Desktop/script.docx"
echo "wrote /home/user/Desktop/script.docx"
ls -l "/home/user/Desktop/script.docx"
