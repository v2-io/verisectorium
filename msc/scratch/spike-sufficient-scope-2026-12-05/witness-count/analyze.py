#!/usr/bin/env python3
"""Join WCount's output with spike 3's measured minimum scopes and tabulate. Usage: analyze.py > report.txt"""
import gzip, csv, collections, glob, os, sys
S = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "spike-scope-in-real-models-2026-12-05")
cnt = {}
PREFIX = sys.argv[1] if len(sys.argv) > 1 else "out"     # "out" or "out-stripped"
for f in sorted(glob.glob(os.path.join(os.path.dirname(os.path.abspath(__file__)), PREFIX + "-[0-9].tsv"))):
    for l in open(f):
        p = l.rstrip("\n").split("\t")
        key = (p[0].split("/")[-2], p[0].split("/")[-1][:-4], p[1])
        cnt[key] = None if p[2].startswith("ERR") else dict(hi=int(p[2]), lo=int(p[3]), fl=p[4], hivec=p[5], kind=p[7])
rows = []; skipped = collections.Counter()
for r in csv.DictReader(gzip.open(os.path.join(S, "runs", "a4f-rows.csv.gz"), "rt")):
    c = cnt.get((r["stem"], r["code"], r["cmd_index"]))
    if c is None: skipped["no count (parse error)"] += 1; continue
    if c["kind"] != "check": skipped["a student's own `run` command with a hidden check's name (found by the outside audit)"] += 1; continue
    if "TEMP" in c["fl"]: skipped["temporal operator in the check"] += 1; continue
    if r["minN"] == "": skipped["no counterexample found at any scope 0..6 (accepted, or timed out)"] += 1; continue
    rows.append(dict(ch=r["challenge"], label=r["label"], need=int(r["minN"]), orig=r["orig"], subs=int(r["submissions"]), **c))
print("rows of spike 3's table: 63014; used here: %d" % len(rows))
for k, v in skipped.items(): print("  left out, %s: %d" % (k, v))

def line(name, pred, rs):
    n = len(rs)
    cov = [r for r in rs if r["need"] <= pred(r)]
    ex = sum(1 for r in rs if r["need"] == pred(r))
    waste = sum(pred(r) - r["need"] for r in cov) / max(1, len(cov))
    print("  %-34s covers %5.1f%%   exactly right %5.1f%%   mean scope wasted where it covers %.2f" % (name, 100 * len(cov) / n, 100 * ex / n, waste))

def table(title, rs):
    print("\n%s  (%d rows)" % (title, len(rs)))
    if not rs: return
    line("constant 2", lambda r: 2, rs); line("constant 3", lambda r: 3, rs)
    line("count, larger branch (hi)", lambda r: r["hi"], rs)
    line("count, cheaper branch (lo)", lambda r: r["lo"], rs)
    line("hi, but at least 1", lambda r: max(1, r["hi"]), rs)
    line("hi capped at 3", lambda r: min(3, r["hi"]), rs)

table("ALL static rows with a counterexample", rows)
plain = [r for r in rows if r["fl"] == ""]
table("rows whose count carries no flag (no for-all-exists, no closure asserted, no integers, no multiplicity arrow)", plain)
for fl in ("FE", "CL", "CARD", "MULT"):
    table("rows flagged %s" % fl, [r for r in rows if fl in r["fl"].split()])

print("\nMeasured need against the count (hi), all rows: rows are need 0..4, columns are hi 0,1,2,3,4,5,6+")
m = collections.Counter((r["need"], min(r["hi"], 6)) for r in rows)
for need in range(5): print("  need %d: %s" % (need, "  ".join("%6d" % m[(need, h)] for h in range(7))))

def spearman(xs, ys):
    def rank(v):
        o = sorted(range(len(v)), key=lambda i: v[i]); rk = [0.0] * len(v); i = 0
        while i < len(o):
            j = i
            while j + 1 < len(o) and v[o[j + 1]] == v[o[i]]: j += 1
            for k in range(i, j + 1): rk[o[k]] = (i + j) / 2.0
            i = j + 1
        return rk
    a, b = rank(xs), rank(ys); n = len(a); ma, mb = sum(a) / n, sum(b) / n
    cov = sum((x - ma) * (y - mb) for x, y in zip(a, b)); va = sum((x - ma) ** 2 for x in a); vb = sum((y - mb) ** 2 for y in b)
    return cov / (va * vb) ** 0.5 if va and vb else float("nan")
print("\nRank correlation (Spearman) of need with hi: %.3f ; with lo: %.3f ; unflagged rows, with hi: %.3f" %
      (spearman([r["need"] for r in rows], [r["hi"] for r in rows]), spearman([r["need"] for r in rows], [r["lo"] for r in rows]),
       spearman([r["need"] for r in plain], [r["hi"] for r in plain])))

print("\nWhere the count (hi) falls short of the need, by exercise (top 15), with the flags seen there:")
short = [r for r in rows if r["need"] > r["hi"]]
by = collections.defaultdict(list)
for r in short: by[(r["ch"], r["label"])].append(r)
for (ch, lab), rs in sorted(by.items(), key=lambda kv: -len(kv[1]))[:15]:
    fl = collections.Counter(r["fl"] or "none" for r in rs).most_common(3)
    gap = collections.Counter(r["need"] - r["hi"] for r in rs).most_common(3)
    print("  %5d  %-22s %-12s flags %s  shortfall %s" % (len(rs), ch, lab, fl, gap))
print("  total short: %d of %d; of those, unflagged: %d" % (len(short), len(rows), sum(1 for r in short if r["fl"] == "")))
