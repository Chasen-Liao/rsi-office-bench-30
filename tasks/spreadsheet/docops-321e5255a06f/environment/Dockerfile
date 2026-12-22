FROM harbor-codex-base:2.1.114

COPY excelxr_001_board_action_register_from_minutes_packet_and_aliases_seed.xlsx /root/excelxr_001_board_action_register_from_minutes_packet_and_aliases_seed.xlsx
COPY board_packet_extract.pdf /root/board_packet_extract.pdf
COPY decision_note.docx /root/decision_note.docx
COPY owner_map.xlsx /root/owner_map.xlsx
COPY original_task_description.txt /root/original_task_description.txt
RUN rm -rf /skills /root/.claude/skills /root/.codex/skills /root/.opencode/skill /root/.goose/skills /root/.factory/skills /root/.agents/skills /root/.gemini/skills
