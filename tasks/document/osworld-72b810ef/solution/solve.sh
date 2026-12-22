#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/GEOG2169_Course_Outline_2022-23.docx")"
cp "/solution/assets/gt_0_8104db6685abc284ddb2.docx" "/home/user/Desktop/GEOG2169_Course_Outline_2022-23.docx"
echo "wrote /home/user/Desktop/GEOG2169_Course_Outline_2022-23.docx"
ls -l "/home/user/Desktop/GEOG2169_Course_Outline_2022-23.docx"
