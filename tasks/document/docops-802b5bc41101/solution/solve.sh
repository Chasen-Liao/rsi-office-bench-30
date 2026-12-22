#!/bin/bash
# Reference solution: unify the transcript heading formatting and the transcript
# body formatting while leaving the text and every other paragraph untouched.
set -euo pipefail

SRC="/root/word_004_transcript_style_consistency_seed.docx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/word_004_transcript_style_consistency_seed.docx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import copy
import shutil
import sys
from docx import Document
from docx.oxml.ns import qn

HEADINGS = ['Session 1', 'session 2', 'SESSION 3', 'Session Four', 'Wrap-Up']
BODY = [
    'Interviewer: Please describe the maintenance bottleneck you observed during the shutdown.',
    'Participant: The main problem was that valve tags did not match the drawings, so every isolation step took longer than expected.',
    'Interviewer: Did the team have enough notice before the work windows changed?',
    'Participant: Not really. The final sequence was updated the night before, and the printouts were already wrong by morning.',
    'Interviewer: What would you prioritize fixing first if the same job were repeated next month?',
]

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
doc = Document(out)


def find(text):
    for p in doc.paragraphs:
        if p.text.strip() == text:
            return p
    raise SystemExit(f"paragraph not found: {text}")


def apply_style(target, template):
    tp = template._p
    tt = target._p
    src_ppr = tp.find(qn('w:pPr'))
    dst_ppr = tt.find(qn('w:pPr'))
    if dst_ppr is not None:
        tt.remove(dst_ppr)
    if src_ppr is not None:
        tt.insert(0, copy.deepcopy(src_ppr))
    src_rpr = None
    for r in tp.findall(qn('w:r')):
        cand = r.find(qn('w:rPr'))
        if cand is not None:
            src_rpr = cand
            break
    for r in tt.findall(qn('w:r')):
        old = r.find(qn('w:rPr'))
        if old is not None:
            r.remove(old)
        if src_rpr is not None:
            r.insert(0, copy.deepcopy(src_rpr))


head_template = find(HEADINGS[0])
for text in HEADINGS[1:]:
    apply_style(find(text), head_template)

body_template = find(BODY[0])
for text in BODY[1:]:
    apply_style(find(text), body_template)

doc.save(out)
print("wrote", out)
PY
