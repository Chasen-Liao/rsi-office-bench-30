#!/bin/bash
# Reference solution: rewrite the draft opening and ask paragraphs in a
# professional tone and give them the same run style as the reference body
# paragraph that already follows the house style.
set -euo pipefail

SRC="/root/wordc_006_rewrite_letter_and_match_body_style_seed.docx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/wordc_006_rewrite_letter_and_match_body_style_seed.docx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import copy
import shutil
import sys
from docx import Document

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
doc = Document(out)

paras = doc.paragraphs
opening, ask, reference = paras[1], paras[3], paras[5]

NEW_OPENING = ("Dear Vendor Partners, we are writing to confirm the additional shift "
               "coverage required to recover lost time on the current delivery schedule.")
NEW_ASK = ("We kindly request your written approval to authorize the extra shift so we "
           "can catch up on the schedule without further delay.")

# clone the reference run formatting so all body paragraphs match
def rewrite(paragraph, text):
    template = reference.runs[0] if reference.runs else None
    for run in list(paragraph.runs):
        run._element.getparent().remove(run._element)
    run = paragraph.add_run(text)
    if template is not None:
        run.font.name = template.font.name
        run.font.size = template.font.size
        run.font.bold = template.font.bold
        run.font.italic = template.font.italic
        run.font.underline = template.font.underline
        try:
            if template.font.color is not None and template.font.color.rgb is not None:
                run.font.color.rgb = template.font.color.rgb
        except Exception:
            pass
        rpr_src = template._element.find('{http://schemas.openxmlformats.org/wordprocessingml/2006/main}rPr')
        if rpr_src is not None:
            rpr_dst = run._element.find('{http://schemas.openxmlformats.org/wordprocessingml/2006/main}rPr')
            if rpr_dst is not None:
                run._element.remove(rpr_dst)
            run._element.insert(0, copy.deepcopy(rpr_src))

rewrite(opening, NEW_OPENING)
rewrite(ask, NEW_ASK)

doc.save(out)
print("wrote", out)
PY
