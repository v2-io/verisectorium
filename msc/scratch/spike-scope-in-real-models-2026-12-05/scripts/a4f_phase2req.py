#!/usr/bin/env python3
"""After phase A: build the follow-up requests for one challenge.
  runs/raw/a4f-sweepW-STEM.tsv : integer-using rows, scopes 0..6 again under wide bitwidth (regime u), with per-sig lowering
  runs/raw/a4f-sweepB-STEM.tsv : rows the platform accepted, scopes 7..8 (wide bitwidth if the row uses integers)
usage: a4f_phase2req.py STEM..."""
import json, sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from usesint import uses_int
from rawio import records
BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
for stem in sys.argv[1:]:
    groups = json.load(open(f'{BASE}/runs/raw/a4f-groups-{stem}.json'))
    uses = {}
    for r in records(f'{BASE}/runs/raw/a4f-sweepA-{stem}.jsonl'):
        if r.get('t') == 'orig': uses[(r['file'], r['i'])] = r.get('usesInt', False)
    nw = nb = 0
    with open(f'{BASE}/runs/raw/a4f-sweepW-{stem}.tsv', 'w') as fw, open(f'{BASE}/runs/raw/a4f-sweepB-{stem}.tsv', 'w') as fb:
        for g in groups.values():
            k = (g['file'], g['i'])
            if k not in uses: continue
            ui = uses_int(open(g['file']).read())
            if ui:
                fw.write(f"sweepwide\t{g['file']}\t{g['i']}\t0\t6\t-\t1\n"); nw += 1
            if g['rec_sat'][1] == 0:
                fb.write(f"{'sweepwide' if ui else 'sweep'}\t{g['file']}\t{g['i']}\t7\t8\t-\t0\n"); nb += 1
    print(stem, 'wide', nw, 'phaseB', nb)
