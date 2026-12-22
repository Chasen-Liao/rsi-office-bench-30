#!/bin/bash
# Reference solution: insert one extra page break right after the break that
# closes page one, which adds the requested blank page.
set -euo pipefail

python3 - <<'PY'
import copy

from docx import Document
from docx.oxml.ns import qn

path = '/home/user/Desktop/Sample_Statutory_Declaration.docx'
doc = Document(path)


def page_break_runs(paragraph):
    out = []
    for run in paragraph.runs:
        for br in run._r.findall(qn('w:br')):
            if br.get(qn('w:type')) == 'page':
                out.append(run._r)
    return out


def total_breaks():
    return sum(len(page_break_runs(p)) for p in doc.paragraphs)


before = total_breaks()
anchor = None
for para in doc.paragraphs:
    if page_break_runs(para):
        anchor = para
        break
if anchor is None:
    raise SystemExit('no page break found')

# clone the anchor run so fonts/formatting stay consistent, then keep only the
# break element inside the clone
src_run = page_break_runs(anchor)[0]
new_run = copy.deepcopy(src_run)
for child in list(new_run):
    if not (child.tag == qn('w:br') and child.get(qn('w:type')) == 'page'):
        new_run.remove(child)
anchor._p.append(new_run)

doc.save(path)
print('page breaks:', before, '->', total_breaks())
PY
