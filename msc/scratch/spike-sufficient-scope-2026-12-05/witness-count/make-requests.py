#!/usr/bin/env python3
"""Rebuild req-0..2.tsv from spike 3's table: one "<path>\t<cmd_index>" line per row, dealt round-robin to three files."""
import gzip, csv, os
here = os.path.dirname(os.path.abspath(__file__))
S = os.path.normpath(os.path.join(here, "..", "..", "spike-scope-in-real-models-2026-12-05"))
outs = [open(os.path.join(here, "req-%d.tsv" % i), "w") for i in range(3)]
n = 0
for r in csv.DictReader(gzip.open(os.path.join(S, "runs", "a4f-rows.csv.gz"), "rt")):
    p = os.path.join(S, "data", "a4f-models", r["stem"], r["code"] + ".als")
    if os.path.exists(p): outs[n % 3].write("%s\t%s\n" % (p, r["cmd_index"])); n += 1
print(n, "requests")
