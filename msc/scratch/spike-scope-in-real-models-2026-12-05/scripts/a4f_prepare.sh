#!/bin/bash
# Assemble, key and build sweep requests for every downloaded challenge not yet prepared.
# usage: a4f_prepare.sh [workers]
cd "$(dirname "$0")/.."
W=${1:-4}
for s in $(awk '{print $2}' data/a4f/download.log | sed 's/.json//'); do
  [ -f runs/raw/a4f-sweep-$s.tsv ] && continue
  python3 scripts/a4f_assemble.py $s
  python3 scripts/a4f_keyreq.py $s
  rm -f runs/raw/a4f-key-$s.jsonl*
  python3 scripts/pool.py runs/raw/a4f-key-$s.tsv runs/raw/a4f-key-$s.jsonl --workers $W --timeout 60 | tail -1
  python3 scripts/a4f_sweepreq.py $s 8 - 1
done
