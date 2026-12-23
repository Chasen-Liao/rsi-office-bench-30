# Task

This task is part of the DocumentBenchmark single-document workflow split.

## User Request

Publish an audit tracker workbook.

## Primary Input

- `excelwf_002_audit_tracker_publication_seed.xlsx`

## Instructions

Order the sheets as `Audit Tracker`, `Exception Watch`, `Archive` (keeping `Archive` hidden and unchanged), strip the `Draft: ` prefix from live cells on `Audit Tracker` and `Exception Watch`, freeze header panes at `A2` on `Audit Tracker`, convert `Audit Tracker!A1:C3` into a formal Excel table named `AuditTable`, add status dropdown validation (`Open,Late,Complete`) to `C2:C3`, highlight the `Late` row (`row 3`, `A3:C3`), and add a cell comment containing `"Published tracker"` on `Audit Tracker!A1`.

Please complete the request directly in the input document. Treat the file as a working draft with explicit draft markers. Remove the `Draft: ` prefixes, repair the requested structure, and otherwise keep the live wording unchanged.

- Put the sheets in the order `Audit Tracker`, `Exception Watch`, `Archive`, keeping `Archive` hidden and unchanged.
- Highlight row 3 (`A3:C3`) on `Audit Tracker` where status is `Late`.
- Freeze the header row at `A2` on `Audit Tracker`.
- Convert `Audit Tracker!A1:C3` into a formal Excel table named `AuditTable`.
- Add status dropdown validation only to the live status cells `C2:C3` on `Audit Tracker`, not to entire columns.
- Add a reviewer-facing cell comment containing `"Published tracker"` on `Audit Tracker!A1`.

## Output

- Write the revised document to `/root/submission/excelwf_002_audit_tracker_publication_seed.xlsx`.
- Do not output a text-only answer; the required deliverable is the revised file.
