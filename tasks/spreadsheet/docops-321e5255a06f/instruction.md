# Task

This task is part of the DocumentBenchmark cross-document document-ops V7 realworld split.

## Goal

Rebuild the `Current Decisions` and `Current Exceptions` sheets from their template sheets and populate them from the meeting packet materials.

## Primary Input

- `excelxr_001_board_action_register_from_minutes_packet_and_aliases_seed.xlsx`

## Supporting Inputs

- `board_packet_extract.pdf`
- `decision_note.docx`
- `owner_map.xlsx`

## Required Edit

Rebuild `Current Decisions` (from `Decision Template`, for Primary items `BD-01`..`BD-03`) and `Current Exceptions` (from `Exception Template`, for Secondary items `EX-01`..`EX-03`) using `board_packet_extract.pdf`, `decision_note.docx`, and `owner_map.xlsx`. Keep the workbook sheet order (`Cover`, `Decision Template`, `Current Decisions`, `Exception Template`, `Current Exceptions`, `Dashboard`, `Lookup` with `Lookup` hidden), convert the populated `A1:H4` ranges into formal Excel tables named `primary_live_table` and `secondary_live_table`, preserve template header styles, freeze panes at `A2`, keep `H2:H4` escalation formulas (`=IF(F2="Late","Yes","No")`), data validations (`F2:F4`), conditional formatting (`A2:H4`), and `H2` comments (`"Escalate to program lead when status is Late."`), and highlight row 2 on `Current Exceptions`.

## Output

- Write the revised document to `/root/submission/excelxr_001_board_action_register_from_minutes_packet_and_aliases_seed.xlsx`
- Preserve non-target structure and formatting unless the task explicitly asks you to change it.

## Notes

- Keep the template sheets (`Decision Template` and `Exception Template`) and `Dashboard` formulas unchanged
- Do not replace formulas with hardcoded text
