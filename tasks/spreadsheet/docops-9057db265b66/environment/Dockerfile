FROM harbor-codex-base:2.1.114

COPY excelwf_002_audit_tracker_publication_seed.xlsx /root/excelwf_002_audit_tracker_publication_seed.xlsx
COPY original_task_description.txt /root/original_task_description.txt
RUN rm -rf /skills /root/.claude/skills /root/.codex/skills /root/.opencode/skill /root/.goose/skills /root/.factory/skills /root/.agents/skills /root/.gemini/skills
