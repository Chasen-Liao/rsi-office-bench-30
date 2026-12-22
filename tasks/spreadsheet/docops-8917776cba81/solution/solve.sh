#!/bin/bash
# Reference solution: insert an Owner column into the plan and fill it from the
# lookup sheet.
set -euo pipefail

SRC="/root/excelc_009_insert_owner_column_from_lookup_seed.xlsx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/excelc_009_insert_owner_column_from_lookup_seed.xlsx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import shutil
import sys

import openpyxl

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
wb = openpyxl.load_workbook(out)

lookup = {}
ws_lookup = wb['Owner Lookup']
for row in range(2, ws_lookup.max_row + 1):
    milestone, owner = ws_lookup.cell(row, 1).value, ws_lookup.cell(row, 2).value
    if milestone:
        lookup[str(milestone).strip()] = owner

ws = wb['Plan']
ws.insert_cols(2)
ws.cell(row=1, column=2, value='Owner')
for row in range(2, ws.max_row + 1):
    milestone = ws.cell(row, 1).value
    if milestone:
        ws.cell(row, 2, lookup.get(str(milestone).strip()))

wb.save(out)
print([ws.cell(r, c).value for r in range(1, 5) for c in (1, 2, 3)])
PY
