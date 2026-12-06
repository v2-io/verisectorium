#!/usr/bin/env python3
"""Build pass-1 (key) requests for the given stems: one per distinct (file, cmd_i)
among execution entries that ran without error (sat in 0,1)."""
import json, sys, os
BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
for stem in sys.argv[1:]:
    seen = set()
    with open(f'{BASE}/runs/raw/a4f-key-{stem}.tsv', 'w') as f:
        for l in open(f'{BASE}/data/a4f-index/{stem}.jsonl'):
            r = json.loads(l)
            if r['sat'] not in (0, 1): continue
            k = (r['file'], r['cmd_i'])
            if k in seen: continue
            seen.add(k)
            f.write(f"key\t{r['file']}\t{r['cmd_i']}\n")
    print(stem, len(seen))
