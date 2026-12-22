#!/bin/bash
# Reference solution: set the document font to Times New Roman throughout.
set -euo pipefail

DOC="/home/user/Desktop/Dublin_Zoo_Intro.docx"

python3 - "$DOC" <<'PY'
import sys
from docx import Document
from docx.oxml.ns import qn

FONT = 'Times New Roman'
path = sys.argv[1]
doc = Document(path)


def apply_font(style):
    font = style.font
    font.name = FONT
    rpr = style.element.get_or_add_rPr()
    rfonts = rpr.find(qn('w:rFonts'))
    if rfonts is None:
        rfonts = rpr.makeelement(qn('w:rFonts'), {})
        rpr.append(rfonts)
    for attr in ('w:ascii', 'w:hAnsi', 'w:eastAsia', 'w:cs'):
        rfonts.set(qn(attr), FONT)


for style in doc.styles:
    try:
        if style.type is not None and hasattr(style, 'font'):
            apply_font(style)
    except (AttributeError, KeyError):
        pass

for paragraph in doc.paragraphs:
    for run in paragraph.runs:
        run.font.name = FONT
        rpr = run._element.get_or_add_rPr()
        rfonts = rpr.find(qn('w:rFonts'))
        if rfonts is None:
            rfonts = rpr.makeelement(qn('w:rFonts'), {})
            rpr.append(rfonts)
        for attr in ('w:ascii', 'w:hAnsi', 'w:eastAsia', 'w:cs'):
            rfonts.set(qn(attr), FONT)

for table in doc.tables:
    for row in table.rows:
        for cell in row.cells:
            for paragraph in cell.paragraphs:
                for run in paragraph.runs:
                    run.font.name = FONT

doc.save(path)
print("font set to", FONT, "in", path)
PY
