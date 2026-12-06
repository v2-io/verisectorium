#!/usr/bin/env python3
"""Assemble Alloy4Fun execution entries into complete models.

For each challenge file data/a4f/<stem>.json: the root entry (_id == stem) holds
the full model with paragraphs marked //SECRET. A student entry's `code` lacks
those paragraphs. Full model = student code + the root's secret paragraphs
(this is my reconstruction of what the platform does; it is validated later by
re-running the original command and comparing with the recorded `sat`).

Writes data/a4f-models/<stem>/<sha12>.als (one per distinct code text) and
data/a4f-index/<stem>.jsonl with one line per execution entry:
  {id, stem, cmd_i, cmd_n, cmd_c, sat, file, time}
"""
import json, sys, os, re, hashlib, glob

BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
A4F = os.path.join(BASE, 'data', 'a4f')
OUT = os.path.join(BASE, 'data', 'a4f-models')
IDX = os.path.join(BASE, 'data', 'a4f-index')


def secret_paragraphs(code):
    """Return the text of each paragraph that follows a //SECRET line."""
    lines = code.split('\n')
    out = []
    i = 0
    while i < len(lines):
        if lines[i].strip() == '//SECRET':
            j = i + 1
            depth = 0
            seen_brace = False
            buf = []
            first = lines[j].strip() if j < len(lines) else ''
            kw = first.split()[0] if first.split() else ''
            while j < len(lines):
                ln = lines[j]
                if ln.strip() == '//SECRET':
                    break
                buf.append(ln)
                # count braces outside comments (roots have no braces in comments on these lines, checked by eye)
                s = re.sub(r'//.*$|--.*$', '', ln)
                for ch in s:
                    if ch == '{':
                        depth += 1; seen_brace = True
                    elif ch == '}':
                        depth -= 1
                j += 1
                if depth == 0 and (seen_brace or kw in ('check', 'run', 'open')):
                    # a sig may be followed by an appended fact block on the next line; roots do not do this
                    break
            out.append('\n'.join(buf))
            i = j
        else:
            i += 1
    return out


def main():
    os.makedirs(IDX, exist_ok=True)
    stems = [os.path.basename(f)[:-5] for f in sorted(glob.glob(os.path.join(A4F, '*.json'))) if not f.endswith('record.json')]
    if len(sys.argv) > 1:
        stems = sys.argv[1:]
    for stem in stems:
        rows = [json.loads(l) for l in open(os.path.join(A4F, stem + '.json'))]
        root = [r for r in rows if r['_id'] == stem]
        if not root:
            print(stem, 'NO ROOT', file=sys.stderr); continue
        secrets = secret_paragraphs(root[0]['code'])
        tail = '\n\n// ---- secrets from root ----\n' + '\n'.join(secrets) + '\n'
        d = os.path.join(OUT, stem)
        os.makedirs(d, exist_ok=True)
        open(os.path.join(d, '_root.als'), 'w').write(root[0]['code'])
        open(os.path.join(d, '_secrets.txt'), 'w').write(tail)
        n = 0; seen = set()
        with open(os.path.join(IDX, stem + '.jsonl'), 'w') as idx:
            for r in rows:
                if 'sat' not in r or r['_id'] == stem:
                    continue
                h = hashlib.sha1(r['code'].encode()).hexdigest()[:12]
                p = os.path.join(d, h + '.als')
                if h not in seen:
                    seen.add(h)
                    with open(p, 'w') as f:
                        f.write(r['code'] + tail)
                idx.write(json.dumps({'id': r['_id'], 'stem': stem, 'cmd_i': r.get('cmd_i'), 'cmd_n': r.get('cmd_n'),
                                      'cmd_c': r.get('cmd_c'), 'sat': r['sat'], 'file': p, 'time': r.get('time')}) + '\n')
                n += 1
        print(stem, 'entries', n, 'distinct code', len(seen), 'secret paragraphs', len(secrets))


if __name__ == '__main__':
    main()
