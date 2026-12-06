#!/bin/bash
# Everything after phase A, in one chain: wide-bitwidth re-run of integer rows, scopes 7-8 for accepted rows,
# the two temporal challenges (atom scope 0..4 by steps 1..12), collection, and the final per-signature pass.
cd "$(dirname "$0")/.."
W=${1:-9}
scripts/a4f_phase2.sh $W
for s in $(cat runs/raw/temporal-stems.txt); do
  python3 scripts/pool.py runs/raw/a4f-sweepT-$s.tsv runs/raw/a4f-sweepT-$s.jsonl --workers $W --timeout 240 > runs/raw/a4f-sweepT-$s.log 2>&1
  echo "T $s $(tail -1 runs/raw/a4f-sweepT-$s.log)"
  python3 - "$s" <<'PY'
import sys, os
sys.path.insert(0, 'scripts')
from usesint import uses_int
s = sys.argv[1]; n = 0
with open(f'runs/raw/a4f-sweepTW-{s}.tsv', 'w') as f:
    for l in open(f'runs/raw/a4f-sweepT-{s}.tsv'):
        a = l.rstrip('\n').split('\t')
        if uses_int(open(a[1]).read()):
            a[0] = 'sweepwide'; f.write('\t'.join(a) + '\n'); n += 1
print('temporal integer rows', s, n)
PY
  python3 scripts/pool.py runs/raw/a4f-sweepTW-$s.tsv runs/raw/a4f-sweepTW-$s.jsonl --workers $W --timeout 240 > runs/raw/a4f-sweepTW-$s.log 2>&1
  echo "TW $s $(tail -1 runs/raw/a4f-sweepTW-$s.log)"
done
ALL="$(cat runs/raw/static-stems.txt runs/raw/temporal-stems.txt)"
python3 scripts/a4f_collect.py $ALL
python3 scripts/a4f_vecreq.py $(cat runs/raw/static-stems.txt)
for s in $(cat runs/raw/static-stems.txt); do
  python3 scripts/pool.py runs/raw/a4f-sweepV-$s.tsv runs/raw/a4f-sweepV-$s.jsonl --workers $W --timeout 120 > runs/raw/a4f-sweepV-$s.log 2>&1
  echo "V $s $(tail -1 runs/raw/a4f-sweepV-$s.log)"
done
python3 scripts/a4f_collect.py $ALL
echo DONE
