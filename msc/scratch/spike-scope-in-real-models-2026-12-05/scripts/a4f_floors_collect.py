#!/usr/bin/env python3
"""runs/raw/a4f-floors.jsonl -> runs/a4f-floors.json : per exercise, m_true and m_false (see a4f_floors.py)."""
import json, os, sys, collections
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from rawio import records
BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
fl = collections.defaultdict(dict)
for r in records(f'{BASE}/runs/raw/a4f-floors.jsonl'):
    if r.get('t') == 'u2' and 'sat' in r:
        stem = r['file'].split('/')[-2]; v = 'T' if r['file'].endswith('_true.als') else 'F'
        fl[(stem, r['label'])].setdefault(v, {})[r['n']] = r['sat']
out = {}
for (stem, lab), d in sorted(fl.items()):
    mt = min([n for n, s in d.get('T', {}).items() if s == 1], default=None)
    mf = min([n for n, s in d.get('F', {}).items() if s == 1], default=None)
    out[stem + '|' + lab] = {'m_true': mt, 'm_false': mf, 'max_n_true': max(d.get('T', {0: 0})), 'max_n_false': max(d.get('F', {0: 0}))}
json.dump(out, open(f'{BASE}/runs/a4f-floors.json', 'w'), indent=0)
c = collections.Counter((v['m_true'], v['m_false']) for v in out.values())
print(len(out), 'exercises; (m_true, m_false):', sorted(c.items(), key=str))
