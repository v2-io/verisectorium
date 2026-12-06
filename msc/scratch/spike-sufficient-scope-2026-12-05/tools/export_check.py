#!/usr/bin/env python3
"""
Does Alloy agree with tools/prune_check.py about what an instance is?

prune_check.py tests the pruning construction in its own representation of udon's tree. This script closes
the gap to Alloy: it takes random instances M and their pruned versions M' from that code, writes each one
out as an exact Alloy description (these nodes, these signatures, exactly these attributes/children/kind
tuples), and asks Alloy, against the generated model specimens/u0core.als, whether such an instance exists.
Expected: yes for every M and every M'. As a control it also writes out the light pruning applied where the
lemma does not allow it (several attributes named), keeping only cases where prune_check.py says a rule is
broken; Alloy should say no to every one of those.

  export_check.py COUNT SEED
Writes runs/export/<seed>-<i>-{M,Mp,bad}.als and prints a tally.
"""
import os, random, re, subprocess, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import prune_check as pc

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(ROOT, "runs", "export")
SIGEXPR = {"Root": "Root", "Element": "Element - Root", "Attribute": "Attribute", "Text": "Text", "Nil": "Nil",
           "IntNode": "IntNode", "Float": "Float", "Bool": "Bool"}


def alloy_of(inst, name):
    ids = sorted(inst.n)
    v = {x: "n%d" % x for x in ids}
    names = sorted({d["name"] for d in inst.n.values() if d["sig"] == "Attribute"})
    kinds = sorted({d["kind"] for d in inst.n.values() if d.get("kind") not in (None, "RootKind")})
    lines = ["Node = " + " + ".join(v[x] for x in ids)]
    lines += ["%s in %s" % (v[x], SIGEXPR[inst.n[x]["sig"]]) for x in ids]
    attrs = ["%s->nm_%s->%s" % (v[d["parent"]], d["name"], v[x]) for x, d in inst.n.items() if d["sig"] == "Attribute" and d["parent"] is not None]
    kids = ["%s->%d->%s" % (v[d["parent"]], d["pos"], v[x]) for x, d in inst.n.items() if d["sig"] != "Attribute" and d["parent"] is not None]
    kd = ["%s->%s" % (v[x], "RootKind" if d["kind"] == "RootKind" else "kd_" + d["kind"]) for x, d in inst.n.items() if d.get("kind")]
    lines.append("attributes = " + (" + ".join(attrs) if attrs else "none->none->none"))
    lines.append("children = " + (" + ".join(kids) if kids else "none->none->none"))
    lines.append("kind = " + (" + ".join(kd) if kd else "none->none"))
    q = ["disj %s : Node" % ", ".join(v[x] for x in ids)]
    if names: q.append("disj %s : Name" % ", ".join("nm_" + n for n in names))
    if kinds: q.append("disj %s : Kind - RootKind" % ", ".join("kd_" + k for k in kinds))
    width = max([d["pos"] + 1 for d in inst.n.values() if d.get("pos") is not None and d["sig"] != "Attribute"] + [1])
    return "%s : run { some %s |\n    %s\n} for %d but %d seq, %d Kind\n" % (name, ", ".join(q), "\n    and ".join(lines), max(len(ids), 3), width, len(kinds) + 1)


def ask(path, name):
    p = subprocess.run(["alloy", "exec", "-f", "-s", "glucose", "-c", name, "-o", path[:-4] + "-out", "-t", "text", path],
                       capture_output=True, text=True, timeout=600, cwd=OUT)
    out = p.stdout + p.stderr
    m = re.search(r"\b(UNSAT|SAT)\b", "\n".join(l for l in out.splitlines() if re.match(r"^\s*\d+\.\s+run", l)))
    return m.group(1) if m else "ERROR:\n" + out[-600:]


def main():
    count, seed = int(sys.argv[1]), int(sys.argv[2])
    rng = random.Random(seed); pc.MAXN = 9
    os.makedirs(OUT, exist_ok=True)
    link = os.path.join(OUT, "u0core.als")
    if not os.path.exists(link): os.symlink(os.path.join(ROOT, "specimens", "u0core.als"), link)
    tally = dict(M_yes=0, M_no=0, Mp_yes=0, Mp_no=0, bad_yes=0, bad_no=0, error=0)
    for i in range(count):
        m = pc.random_inst(rng)
        if any(len([k for k in m.kids(y) if m.n[k].get("pos") is not None]) > 7 for y in m.n): continue
        W = tuple(rng.sample(sorted(m.n), min(len(m.n), rng.randint(1, 3))))
        _, K = pc.kept_set(m, W, True)
        mp = pc.prune(m, K)
        cases = [("M", m), ("Mp", mp)]
        if sum(1 for w in W if m.n[w]["sig"] == "Attribute") > 1:
            bad = pc.prune_light(m, set(W) | {m.top(w) for w in W})
            if bad.violations(): cases.append(("bad", bad))
        # a second control, added after the first run produced no `bad` case at all: break M' in one place
        held = [x for x, d in mp.n.items() if d["parent"] is not None and d["sig"] != "Element"]
        if held:
            brk = pc.Inst({x: dict(d) for x, d in mp.n.items()})
            x = rng.choice(held); brk.n[x]["parent"] = None      # an attribute or a value with no holder
            assert brk.violations(); cases.append(("bad", brk))
        for tag, inst in cases:
            path = os.path.join(OUT, "%d-%d-%s.als" % (seed, i, tag))
            with open(path, "w") as f:
                f.write("open u0core\n-- W = %r\n" % (W,) + alloy_of(inst, "it"))
            r = ask(path, "it")
            key = "%s_%s" % (tag, "yes" if r == "SAT" else "no") if r in ("SAT", "UNSAT") else "error"
            tally[key] += 1
            if key in ("M_no", "Mp_no", "bad_yes", "error"): print("UNEXPECTED %s: %s %s" % (key, path, r if key == "error" else ""), flush=True)
    print("TALLY export_check.py %d %d : %r" % (count, seed, tally))
    print("expected: every M and Mp yes (Alloy accepts the instance), every bad no (Alloy rejects it), no errors")


if __name__ == "__main__":
    main()
