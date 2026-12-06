#!/bin/bash
# Regenerate every text report in runs/ from the collected tables. Run after the collectors.
cd "$(dirname "$0")/.."
python3 scripts/a4f_floors_collect.py > runs/a4f-floors.txt
python3 scripts/a4f_report.py $(cat runs/raw/static-stems.txt) > runs/a4f-report.txt
python3 scripts/a4f_floor_test.py > runs/a4f-floor-test.txt
python3 scripts/a4f_authored.py > runs/a4f-authored.txt
python3 scripts/a4f_report_temporal.py $(cat runs/raw/temporal-stems.txt) > runs/a4f-temporal.txt
python3 scripts/a4f_compact.py > runs/a4f-compact.txt
python3 scripts/b_report.py > runs/b-report.txt
python3 scripts/b_shrink_table.py > runs/b-shrink-summary.txt
python3 scripts/d_report.py > runs/d-report.txt
wc -l runs/*.txt
gzip -9 -k -f runs/b-table.jsonl runs/d-table.jsonl
python3 scripts/a4f_altered.py > /dev/null
python3 scripts/a4f_authored.py > runs/a4f-authored.txt
python3 scripts/a4f_refmut_test.py > runs/a4f-refmut-test.txt
python3 scripts/e_llm_scores.py > /dev/null
python3 scripts/d_report.py > runs/d-report.txt
gzip -9 -k -f runs/b-table.jsonl runs/d-table.jsonl
