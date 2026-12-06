#!/bin/bash
# Phase W (integer rows under wide bitwidth) and phase B (accepted rows at scopes 7 and 8) for every static challenge.
cd "$(dirname "$0")/.."
W=${1:-8}
for s in $(cat runs/raw/static-stems.txt); do
  python3 scripts/a4f_phase2req.py $s
  python3 scripts/pool.py runs/raw/a4f-sweepW-$s.tsv runs/raw/a4f-sweepW-$s.jsonl --workers $W --timeout 120 > runs/raw/a4f-sweepW-$s.log 2>&1
  echo "W $s $(tail -1 runs/raw/a4f-sweepW-$s.log)"
done
for s in $(cat runs/raw/static-stems.txt); do
  python3 scripts/pool.py runs/raw/a4f-sweepB-$s.tsv runs/raw/a4f-sweepB-$s.jsonl --workers $W --timeout 120 > runs/raw/a4f-sweepB-$s.log 2>&1
  echo "B $s $(tail -1 runs/raw/a4f-sweepB-$s.log)"
done
