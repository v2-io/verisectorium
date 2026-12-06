#!/bin/bash
# Phase A: uniform sweep `for 0` .. `for 6` plus per-signature lowering, for every static challenge.
cd "$(dirname "$0")/.."
W=${1:-10}
for s in $(cat runs/raw/static-stems.txt); do
  sed 's/\t0\t8\t-\t1$/\t0\t6\t-\t1/' runs/raw/a4f-sweep-$s.tsv > runs/raw/a4f-sweepA-$s.tsv
  python3 scripts/pool.py runs/raw/a4f-sweepA-$s.tsv runs/raw/a4f-sweepA-$s.jsonl --workers $W --timeout 120 > runs/raw/a4f-sweepA-$s.log 2>&1
  echo "$s $(tail -1 runs/raw/a4f-sweepA-$s.log)"
done
