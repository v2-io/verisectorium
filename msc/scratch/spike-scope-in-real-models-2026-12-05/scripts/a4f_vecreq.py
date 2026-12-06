#!/usr/bin/env python3
"""Requests for the final per-signature lowering: one per table row that has a counterexample at minN >= 1.
usage: a4f_vecreq.py STEM...   -> runs/raw/a4f-sweepV-STEM.tsv"""
import json, sys, os
BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
for stem in sys.argv[1:]:
    n = 0
    with open(f'{BASE}/runs/raw/a4f-sweepV-{stem}.tsv', 'w') as f:
        for l in open(f'{BASE}/runs/a4f-table-{stem}.jsonl'):
            r = json.loads(l)
            if r['minN'] and r['minN'] >= 1:
                f.write(f"vec\t{BASE}/{r['file']}\t{r['i']}\t{r['minN']}\n"); n += 1
    print(stem, n)
