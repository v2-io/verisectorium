#!/usr/bin/env python3
"""From the authored-scope run of the expert/benchmark models (runs/raw/b-auth.jsonl), build:
  runs/raw/b-shrink.tsv : checks that fail at their authored scope -> shrink each scope dimension
  runs/raw/b-raise.tsv  : checks that pass at their authored scope within MAXMS -> add 1..3 to every atom scope;
                          for temporal models also add 1..5 steps; for commands that set a bitwidth also add 1..2 bits
"""
import json, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from rawio import records
BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
MAXMS = int(sys.argv[1]) if len(sys.argv) > 1 else 20000
meta = {}
for r in records(f'{BASE}/runs/raw/b-list.jsonl'):
    if r.get('t') == 'list' and 'j' in r: meta[(r['file'], r['j'])] = r
ns = nr = 0
with open(f'{BASE}/runs/raw/b-shrink.tsv', 'w') as fs, open(f'{BASE}/runs/raw/b-raise.tsv', 'w') as fr:
    for r in records(f'{BASE}/runs/raw/b-auth.jsonl'):
        if 'sat' not in r: continue
        m = meta[(r['file'], r['i'])]
        if not m['check']: continue
        if r['sat'] == 1:
            fs.write(f"shrink\t{r['file']}\t{r['i']}\n"); ns += 1
        elif r['ms'] <= MAXMS:
            fr.write(f"raise\t{r['file']}\t{r['i']}\t1\t3\ta\n"); nr += 1
            if m['var']: fr.write(f"raise\t{r['file']}\t{r['i']}\t1\t5\ts\n")
            if m['bw'] >= 0: fr.write(f"raise\t{r['file']}\t{r['i']}\t1\t2\ti\n")
print('shrink', ns, 'raise', nr)
