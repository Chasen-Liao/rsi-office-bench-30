#!/bin/bash
# Reference solution: reorder the sections and insert three prefixed summary
# bullets under a new Executive Summary heading.
set -euo pipefail

SRC="/root/wordc_002_reorder_sections_then_generate_summary_seed.docx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/wordc_002_reorder_sections_then_generate_summary_seed.docx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import copy
import shutil
import sys

from docx import Document
from docx.oxml.ns import qn

ORDER = ['Executive Summary', 'Findings', 'Next Steps', 'Appendix Materials']
BULLETS = [
    'Permit: permit approval is still delayed by one cycle.',
    'Supplier: the supplier backlog is pushing valve-kit arrival into the second '
    'half of June.',
    'Safety: teams are relying on a temporary safety workaround to keep '
    'inspections moving.',
]

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
doc = Document(out)
body = doc.element.body
children = list(body)


def text_of(el):
    if not el.tag.endswith('}p'):
        return ''
    return ''.join(n.text or '' for n in el.iter() if n.tag.endswith('}t')).strip()


heads = {}
for i, el in enumerate(children):
    t = text_of(el)
    if t in ORDER and t not in heads:
        heads[t] = i

starts = sorted(heads.values())
blocks = {}
for i, s in enumerate(starts):
    e = starts[i + 1] if i + 1 < len(starts) else len(children)
    blocks[text_of(children[s])] = children[s:e]

for blk in blocks.values():
    for el in blk:
        if el.getparent() is body:
            body.remove(el)

# build Executive Summary block from the Findings heading/body templates
heading_tpl = blocks['Findings'][0]
body_tpl = blocks['Findings'][1]

summary_heading = copy.deepcopy(heading_tpl)
for t in summary_heading.findall('.//' + qn('w:t')):
    t.text = 'Executive Summary'
if not summary_heading.findall('.//' + qn('w:t')):
    summary_heading.append(body_tpl.makeelement(qn('w:r'), {}))
head_runs = summary_heading.findall('.//' + qn('w:r'))
head_runs[0].find(qn('w:t')).text = 'Executive Summary'
for r in head_runs[1:]:
    r.getparent().remove(r)

body.append(summary_heading)
for bullet in BULLETS:
    p = copy.deepcopy(body_tpl)
    runs = p.findall('.//' + qn('w:r'))
    runs[0].find(qn('w:t')).text = bullet
    for r in runs[1:]:
        r.getparent().remove(r)
    body.append(p)

for key in ['Findings', 'Next Steps', 'Appendix Materials']:
    for el in blocks[key]:
        body.append(el)

doc.save(out)
print("wrote", out)
PY
