#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/Novels_Intro_Packet.docx")"
cp "/solution/assets/gt_0_1ba8257400622cc0d521.docx" "/home/user/Desktop/Novels_Intro_Packet.docx"
echo "wrote /home/user/Desktop/Novels_Intro_Packet.docx"
mkdir -p "$(dirname "/home/user/Desktop/Novels_Intro_Packet.docx")"
cp "/solution/assets/gt_1_7b766ea0c91ef1de14e4.docx" "/home/user/Desktop/Novels_Intro_Packet.docx"
echo "wrote /home/user/Desktop/Novels_Intro_Packet.docx"
ls -l "/home/user/Desktop/Novels_Intro_Packet.docx" "/home/user/Desktop/Novels_Intro_Packet.docx"
