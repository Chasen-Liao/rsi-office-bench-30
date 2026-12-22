#!/bin/bash
# Reference solution: highlight the two contradicting approval statements only.
set -euo pipefail

SRC="/root/wordc_003_find_conflict_and_highlight_evidence_seed.docx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/wordc_003_find_conflict_and_highlight_evidence_seed.docx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import shutil
import sys

from docx import Document
from docx.enum.text import WD_COLOR_INDEX

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
doc = Document(out)

TARGETS = [
    'Standard purchases above $50,000 require CFO approval before release.',
    'Emergency purchases above $50,000 may proceed with COO approval only and '
    'do not require CFO approval.',
]

for para in doc.paragraphs:
    if para.text.strip() in TARGETS:
        for run in para.runs:
            run.font.highlight_color = WD_COLOR_INDEX.YELLOW

doc.save(out)
print("wrote", out)
PY
