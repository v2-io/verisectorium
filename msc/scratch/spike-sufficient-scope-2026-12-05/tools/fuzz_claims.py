#!/usr/bin/env python3
"""
Alloy-side test of the pruning lemma's consequence (10-the-pruning-lemma.md):
for a random claim whose failure is "some k nodes such that psi", with psi built only from
what the lemma preserves, a check at the computed scope must agree with a check at a larger one.

  fuzz_claims.py ARM K COUNT SEED [WIDE_EXTRA]
    ARM   exact    psi uses only facts preserved exactly (signature, top-ness, ancestry, names, kinds, equality)
          holder   also "x is directly inside y" where x is a named node (either sign), and, positively only,
                   "y is directly inside x" for a for-all variable y
          outside  CONTROL: also the negation of "y is directly inside x" under a for-all, which the lemma does NOT preserve
          light    `exact` atoms only, every named node but the first said not to be an attribute; tight scope 2K,
                   and (after the independent reader's finding) the Kind scope one more than the node scope
          hard     the named nodes are forced to be distinct same-named attributes, none above another, under the
                   same tops, none directly inside a top (the shape of specimens/u9), plus random `holder` literals
    K     how many named nodes (1, 2 or 3)
    WIDE_EXTRA  how much larger the comparison scope is (default 2)

The tight scope is 4K-1 for `exact` and 5K-1 for `holder`/`outside`, applied to every signature, sequences
held at 3 in both runs (the lemma never lengthens a sequence). Model: specimens/u0core.als, which is udon's
generated Alloy. Each claim is also run at every scope below the tight one, to see how much slack there is.
Everything is written to runs/fuzz/<arm>-k<K>-<seed>-<i>.{als,log}; the tally is printed.
"""
import os, random, re, subprocess, sys, time

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
OUT = os.path.join(ROOT, "runs", "fuzz")
TIMEOUT = int(os.environ.get("FUZZ_TIMEOUT", "900"))

SIGS = ["Attribute", "Element", "Root", "Text", "IntNode", "ComplexNode", "SimpleNode"]


def nm(x): return "(ComplexNode.attributes).%s" % x


def exact_atoms(rng, vs):
    x = rng.choice(vs)
    y = rng.choice(vs)
    c = rng.random()
    if c < 0.18: return "%s in %s" % (x, rng.choice(SIGS))
    if c < 0.32: return "no inside.%s" % x
    if c < 0.55 and x != y: return "%s in %s.^inside" % (y, x)
    if c < 0.65 and x != y: return "%s = %s" % (x, y)
    if c < 0.80 and x != y: return "(some %s and %s = %s)" % (nm(x), nm(x), nm(y))
    if c < 0.90 and x != y: return "(some %s.kind and %s.kind = %s.kind)" % (x, x, y)
    u = rng.random()                                # unary, also the fall-through when x and y coincide
    if u < 0.35: return "%s in %s" % (x, rng.choice(SIGS))
    if u < 0.60: return "no inside.%s" % x
    if u < 0.85: return "some %s" % nm(x)
    return "no %s.kind" % x


def lit(rng, arm, wit, univ):
    """A literal, with its sign chosen so that the lemma preserves it (except in the control arm)."""
    vs = wit + univ
    c = rng.random()
    if arm != "exact" and c < 0.30:
        held = rng.choice(wit)                      # a named node on the held side: exact, either sign
        holder = rng.choice([v for v in vs if v != held] or vs)
        a = "%s in %s.inside" % (held, holder)
        return a if rng.random() < 0.5 else "not (%s)" % a
    if arm != "exact" and univ and c < 0.45:
        y = rng.choice(univ); x = rng.choice([v for v in vs if v != y])
        a = "%s in %s.inside" % (y, x)              # a for-all variable on the held side: positive only...
        if arm == "outside" and rng.random() < 0.7: return "not (%s)" % a     # ...except in the control
        return a
    a = exact_atoms(rng, vs)
    return a if rng.random() < 0.55 else "not (%s)" % a


def formula(rng, arm, wit, univ, depth):
    if depth == 0 or rng.random() < 0.25: return lit(rng, arm, wit, univ)
    op = " and " if rng.random() < 0.6 else " or "
    return "(" + op.join(formula(rng, arm, wit, univ, depth - 1) for _ in range(rng.randint(2, 3))) + ")"


def hard_base(wit):
    """Named nodes that are distinct attributes with one name, none above another, under the same tops,
    none directly inside a top: the shape that needs the meeting points and step nodes."""
    xs = " + ".join(wit)
    parts = ["(%s) in Attribute" % xs, "no (%s) & (%s).^inside" % (xs, xs)]
    parts += ["%s = %s" % (nm(wit[0]), nm(w)) for w in wit[1:]]
    parts += ["(all y : Node | no inside.y implies (%s in y.^inside iff %s in y.^inside))" % (wit[0], w) for w in wit[1:]]
    parts.append("(all y : Node | no inside.y implies no (%s) & y.inside)" % xs)
    return parts


def psi(rng, arm, k):
    wit = ["x%d" % i for i in range(1, k + 1)]
    if arm == "hard":
        parts = hard_base(wit)
        for _ in range(rng.choice([0, 1, 1, 2])): parts.append(lit(rng, "holder", wit, []))
        for _ in range(rng.choice([0, 1, 1])): parts.append("(all y : Node | %s)" % formula(rng, "holder", wit, ["y"], 1))
        parts.append("(disj[%s])" % ", ".join(wit)) if k > 2 else parts.append("x1 != x2")
        return " and ".join(parts), wit
    if arm == "light":
        parts = [formula(rng, "exact", wit, [], 2)] + ["not (%s in Attribute)" % w for w in wit[1:]]
        for _ in range(rng.choice([0, 1, 1, 2])):
            parts.append("(all y : Node | %s)" % formula(rng, "exact", wit, ["y"], 2))
        if k > 1: parts.append("(disj[%s])" % ", ".join(wit))
        return " and ".join(parts), wit
    parts = [formula(rng, arm, wit, [], 2)]
    for _ in range(rng.choice([0, 1, 1, 2])):
        parts.append("(all y : Node | %s)" % formula(rng, arm, wit, ["y"], 2))
    if k > 1 and rng.random() < 0.7: parts.append("(disj[%s])" % ", ".join(wit)) if k > 2 else parts.append("x1 != x2")
    return " and ".join(parts), wit


def run_cmd(path, name):
    t = time.time()
    try:
        p = subprocess.run(["alloy", "exec", "-f", "-s", "glucose", "-c", name, "-o", path[:-4] + "-out", "-t", "text", path],
                           capture_output=True, text=True, timeout=TIMEOUT, cwd=os.path.join(ROOT, "specimens"))
        out = p.stdout + p.stderr
    except subprocess.TimeoutExpired:
        return "TIMEOUT", time.time() - t, ""
    m = re.search(r"\b(UNSAT|SAT)\b", "\n".join(l for l in out.splitlines() if re.match(r"^\s*\d+\.\s+check", l)))
    return (m.group(1) if m else "ERROR"), time.time() - t, out


def main():
    arm, k, count, seed = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4])
    extra = int(sys.argv[5]) if len(sys.argv) > 5 else 2
    tight = 2 * k if arm == "light" else (4 * k - 1) if arm == "exact" else (5 * k - 1)
    kind = (lambda n: ", %d Kind" % (n + 1)) if arm == "light" else (lambda n: "")
    wide = tight + extra
    rng = random.Random(seed)
    os.makedirs(OUT, exist_ok=True)
    tally = dict(same_sat=0, same_unsat=0, MISSED=0, timeout=0, error=0)
    first_sat = {}
    for i in range(count):
        body, wit = psi(rng, arm, k)
        stem = "%s-k%d-%d-%d" % (arm, k, seed, i)
        path = os.path.join(OUT, stem + ".als")
        scopes = list(range(1, tight + 1)) + [wide]
        with open(path, "w") as f:
            f.write("open u0core\n-- the claim fails where: some %s such that\n--   %s\n" % (", ".join(wit), body))
            f.write("pred bad[%s : Node] { %s }\n" % (", ".join(wit), body))
            for s in scopes:
                f.write("check s%d { no %s : Node | bad[%s] } for %d but 3 seq%s\n" % (s, ", ".join(wit), ", ".join(wit), s, kind(s)))
        # the model file has to be beside it for `open`
        link = os.path.join(OUT, "u0core.als")
        if not os.path.exists(link): os.symlink(os.path.join(ROOT, "specimens", "u0core.als"), link)
        res = {}; log = []
        for s in scopes:
            if s < tight and any(res.get(t) == "SAT" for t in res): res[s] = "SAT(implied)"; continue
            r, secs, out = run_cmd(path, "s%d" % s)
            res[s] = r; log.append("s%d %s %.1fs" % (s, r, secs))
            if r == "ERROR": log.append(out)
        with open(os.path.join(OUT, stem + ".log"), "w") as f: f.write("\n".join(log) + "\n")
        t, w = res[tight], res[wide]
        if "ERROR" in (t, w) or any(v == "ERROR" for v in res.values()): tally["error"] += 1; verdict = "error"
        elif "TIMEOUT" in (t, w): tally["timeout"] += 1; verdict = "timeout"
        elif t.startswith("SAT") and w == "SAT": tally["same_sat"] += 1; verdict = "same_sat"
        elif t == "UNSAT" and w == "UNSAT": tally["same_unsat"] += 1; verdict = "same_unsat"
        elif t == "UNSAT" and w == "SAT": tally["MISSED"] += 1; verdict = "MISSED"
        else: tally["error"] += 1; verdict = "non-monotone %s/%s" % (t, w)
        fs = next((s for s in scopes if res[s].startswith("SAT")), None)
        first_sat[fs] = first_sat.get(fs, 0) + 1
        print("%s %s first_sat=%s  %s" % (stem, verdict, fs, " ".join(log if verdict not in ("error",) else log[:3])), flush=True)
    print("TALLY arm=%s k=%d count=%d seed=%d tight=%d wide=%d seq=3 : %r" % (arm, k, count, seed, tight, wide, tally))
    print("smallest scope with a counterexample -> how many claims (None = none found up to wide): %r" %
          dict(sorted(first_sat.items(), key=lambda kv: (kv[0] is None, kv[0]))))
    print("command: fuzz_claims.py %s" % " ".join(sys.argv[1:]))


if __name__ == "__main__":
    main()
