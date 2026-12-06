#!/usr/bin/env python3
"""Write runs/a4f-rows.csv.gz: one line per distinct (hidden check, predicate text) across all challenges, compact
enough to commit. The verbose per-row tables (runs/a4f-table-*.jsonl) are ignored by git and rebuilt by a4f_collect.py.

Columns: challenge, stem, label, code (first 12 hex of the SHA-1 of the student's code text, which names the model file
and identifies the submission in the public dataset), cmd_index, submissions, rec, orig, uses_int, authored (the hidden
check's scope text), minN, maxN, minW, minF, min_k (temporal only: fewest steps over n<=4), mono, incomplete,
m_true, m_false, atoms (sum of the per-signature vector), vec."""
import json, glob, os, csv, gzip, io
BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
names = json.load(open(f'{BASE}/data/a4f/names.json'))
fl = json.load(open(f'{BASE}/runs/a4f-floors.json')) if os.path.exists(f'{BASE}/runs/a4f-floors.json') else {}
buf = io.StringIO()
w = csv.writer(buf)
w.writerow(['challenge', 'stem', 'label', 'code', 'cmd_index', 'submissions', 'rec', 'orig', 'uses_int', 'authored', 'minN', 'maxN',
            'minW', 'minF', 'min_k', 'mono', 'incomplete', 'm_true', 'm_false', 'atoms', 'vec'])
n = 0
for f in sorted(glob.glob(f'{BASE}/runs/a4f-table-*.jsonl')):
    for l in open(f):
        r = json.loads(l)
        cmd = r['cmd'] or ''
        authored = cmd.split(' for ', 1)[1] if ' for ' in cmd else 'default'
        v = fl.get(r['stem'] + '|' + r['label'], {})
        ks = [int(k.split(',')[1]) for k, x in r['u'].items() if ',' in k and x == 1]
        vec = r['vec'] if r.get('vec_final') else None
        w.writerow([names.get(r['stem']), r['stem'], r['label'], os.path.basename(r['file'])[:-4], r['i'], r['n_entries'], r['rec'], r['orig'],
                    int(bool(r['usesInt'])), authored, r['minN'], r['maxN'], r['minW'], r['minF'], min(ks) if ks else '', int(r['mono']),
                    int(r['incomplete']), v.get('m_true'), v.get('m_false'), sum(vec.values()) if vec else '',
                    ';'.join(f"{k.replace('this/', '')}={x}" for k, x in vec.items()) if vec else ''])
        n += 1
with gzip.open(f'{BASE}/runs/a4f-rows.csv.gz', 'wt', compresslevel=9) as g:
    g.write(buf.getvalue())
print(n, 'rows;', os.path.getsize(f'{BASE}/runs/a4f-rows.csv.gz') // 1024, 'KiB')
