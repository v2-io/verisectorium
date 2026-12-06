#!/usr/bin/env python3
"""Print rows of the A4F tables matching a Python expression over the row `r`, with the
student's predicate text and the reference predicate text.
usage: a4f_show.py 'EXPR' [max]"""
import json, sys, os, glob, re
BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
names = json.load(open(f'{BASE}/data/a4f/names.json'))
def body(code, pred):
    m = re.search(r'pred\s+' + re.escape(pred) + r'\s*(\[[^\]]*\])?\s*\{', code)
    if not m: return None
    i = m.end(); d = 1
    while i < len(code) and d:
        d += code[i] == '{'; d -= code[i] == '}'; i += 1
    t = code[m.end():i - 1]
    t = re.sub(r'/\*.*?\*/', ' ', t, flags=re.S); t = re.sub(r'//[^\n]*|--[^\n]*', ' ', t)
    return re.sub(r'\s+', ' ', t).strip()
def texts(r):
    code = open(os.path.join(BASE, r['file'])).read()
    p = re.sub(r'(OK|Ok|ok)$', '', r['label'])
    return body(code, p), body(code, p + 'o') or body(code, p + 'O')
if __name__ == '__main__':
    expr = sys.argv[1]; mx = int(sys.argv[2]) if len(sys.argv) > 2 else 50
    n = 0
    for f in sorted(glob.glob(f'{BASE}/runs/a4f-table-*.jsonl')):
        for l in open(f):
            r = json.loads(l)
            if not eval(expr): continue
            s, o = texts(r)
            n += 1
            if n <= mx:
                print(f"[{names.get(r['stem'])}] {r['label']}  cmd: {r['cmd']}  rec={r['rec']} orig={r['orig']} minN={r['minN']} minW={r['minW']} vec={r['vec']} x{r['n_entries']}")
                print('   student:  ', s)
                print('   reference:', o)
    print(n, 'rows match')
