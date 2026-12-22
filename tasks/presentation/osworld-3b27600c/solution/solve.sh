#!/bin/bash
# Reference solution: give every slide a solid blue background.
set -euo pipefail

python3 - <<'PY'
from pptx import Presentation
from pptx.dml.color import RGBColor

path = '/home/user/Desktop/lec17-gui-events.pptx'
prs = Presentation(path)
for slide in prs.slides:
    fill = slide.background.fill
    fill.solid()
    fill.fore_color.rgb = RGBColor(0, 0, 255)
prs.save(path)
print('slides filled:', len(prs.slides._sldIdLst))
PY
