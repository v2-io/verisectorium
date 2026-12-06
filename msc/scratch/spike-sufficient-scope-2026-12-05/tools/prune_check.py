#!/usr/bin/env python3
"""
An executable test of the pruning lemma (10-the-pruning-lemma.md), independent of Alloy.

It builds instances of udon's tree in its own representation (so this tests the
CONSTRUCTION against my reading of the rules, not against Alloy's semantics; the
Alloy-side test is tools/fuzz_claims.py), picks a set W of named nodes, prunes the
instance to the kept set K, and checks that
  (1) the pruned instance satisfies every rule of the generated model,
  (2) every "stable" fact about kept nodes has the same truth value before and after,
  (3) the one-way facts go the way the lemma says,
  (4) |K| is within the stated bound.

Usage:
  prune_check.py exhaustive N        every instance with up to N nodes (document-order labelling), every W up to size 3
  prune_check.py random COUNT SEED   random instances of 1..14 nodes, random W of 1..4
Options by environment: WITH_PARENTS=0|1 (default 1) keep the holder of each named node.
MAXN (default 14) largest random instance. NO_STEP=1, NO_LCA=1: sabotage, to show the test can fail.
LIGHT=1: test the smaller kept set (named nodes and their tops), used only when W has at most one attribute;
it is checked for the rules, signatures, kinds, names, top-ness and ancestry, and NOT for order or holders.
LIGHT_ANY=1: sabotage, the smaller kept set with any W.
"""
import itertools, os, random, sys

SIMPLE = ("Text", "Nil", "IntNode", "Float", "Bool")
COMPLEX = ("Root", "Element", "Attribute")
SIGS = COMPLEX + SIMPLE
NAMES = ("a", "b")
KINDS = (None, "K1", "K2", "K3")   # a non-root element's kind: none, or one of three that are not RootKind
                                    # (one kind only until the independent reader pointed out what that hid)
WITH_PARENTS = os.environ.get("WITH_PARENTS", "1") == "1"
NO_STEP = os.environ.get("NO_STEP", "0") == "1"      # sabotage: leave out the "one node under each meeting point" closure
NO_LCA = os.environ.get("NO_LCA", "0") == "1"        # sabotage: leave out the meeting points
MAXN = int(os.environ.get("MAXN", "14"))
LIGHT = os.environ.get("LIGHT", "0") == "1"          # the smaller kept set: named nodes and their tops only.
LIGHT_ANY = os.environ.get("LIGHT_ANY", "0") == "1"  # sabotage: use it even when W has two or more attributes


class Inst:
    """nodes: dict id -> dict(sig, parent, name (if held as attribute), pos (if held as child), kind)"""
    def __init__(self, nodes):
        self.n = nodes

    def par(self, x): return self.n[x]["parent"]

    def ancestors(self, x):            # strict, nearest first
        out, p = [], self.par(x)
        while p is not None:
            out.append(p); p = self.par(p)
        return out

    def top(self, x):
        a = self.ancestors(x)
        return a[-1] if a else x

    def is_anc(self, y, x): return y in self.ancestors(x)     # y strictly above x

    def lca(self, x, y):
        ax = [x] + self.ancestors(x)
        for z in [y] + self.ancestors(y):
            if z in ax: return z
        return None

    def step(self, y, x):              # the node directly inside y on the way down to x (y strictly above x)
        chain = [x] + self.ancestors(x)
        return chain[chain.index(y) - 1]

    def kids(self, y): return [x for x in self.n if self.par(x) == y]

    def before(self, x, y):
        """x comes before y: at their meeting point both branches are children, and x's is earlier."""
        z = self.lca(x, y)
        if z is None or z in (x, y): return False
        bx, by = self.step(z, x), self.step(z, y)
        px, py = self.n[bx].get("pos"), self.n[by].get("pos")
        return px is not None and py is not None and px < py

    def violations(self):
        """Every rule of specimens/u0-generated-udon-core.als that this representation can break."""
        v = []
        for x, d in self.n.items():
            s, p = d["sig"], d["parent"]
            if p is not None and self.n[p]["sig"] not in COMPLEX: v.append((x, "held by a simple node"))
            if s == "Attribute":
                if p is None: v.append((x, "attribute with no holder"))
                if d.get("name") is None or d.get("pos") is not None: v.append((x, "attribute not held under a name"))
            elif s in SIMPLE:
                if p is None: v.append((x, "simple node with no holder"))
                if d.get("pos") is None or d.get("name") is not None: v.append((x, "simple node not held as a child"))
            elif s == "Element":
                if p is not None and (d.get("pos") is None or d.get("name") is not None): v.append((x, "element held, not as a child"))
                if d.get("kind") == "RootKind": v.append((x, "non-root with RootKind"))
            elif s == "Root":
                if p is not None: v.append((x, "root is held"))
                if d.get("kind") != "RootKind": v.append((x, "root without RootKind"))
            if x in self.ancestors(x): v.append((x, "inside itself"))
        for y in self.n:
            ks = self.kids(y)
            names = [self.n[k]["name"] for k in ks if self.n[k].get("name") is not None]
            if len(names) != len(set(names)): v.append((y, "two attributes under one name"))
            poss = sorted(self.n[k]["pos"] for k in ks if self.n[k].get("pos") is not None)
            if poss != list(range(len(poss))): v.append((y, "children positions are not 0..m-1: %r" % poss))
        return v


def kept_set(m, W, with_parents):
    B = set(W) | {m.top(w) for w in W}
    if with_parents: B |= {m.par(w) for w in W if m.par(w) is not None}
    K0 = set(B)
    for x, y in itertools.combinations(B, 2):
        z = m.lca(x, y)
        if z is not None and not NO_LCA: K0.add(z)
    K1 = set(K0)
    for x in (() if NO_STEP else K0):
        up = [a for a in m.ancestors(x) if a in K0]
        if up: K1.add(m.step(up[0], x))
    return K0, K1


def prune(m, K):
    new = {}
    for x in K:
        d = dict(m.n[x])
        up = [a for a in m.ancestors(x) if a in K]
        d["parent"] = up[0] if up else None
        d["rehung"] = bool(up) and up[0] != m.par(x)
        new[x] = d
    out = Inst(new)
    for y in K:
        ks = out.kids(y)
        rehung = [k for k in ks if new[k]["rehung"]]
        if rehung:
            assert len(ks) == 1, "a re-hung node shares its new holder: %r under %r" % (ks, y)
            k = rehung[0]
            if new[k]["sig"] == "Attribute": new[k]["pos"] = None      # keeps its own name
            else: new[k]["pos"], new[k]["name"] = 0, None
        else:
            kids = sorted((k for k in ks if new[k].get("pos") is not None), key=lambda k: m.n[k]["pos"])
            for i, k in enumerate(kids): new[k]["pos"] = i
    return out


def prune_light(m, K):
    """Keep only K (named nodes and their tops). Each kept node hangs from its nearest kept node above:
    an attribute under its own name, anything else as a child, children in document order."""
    new = {}
    for x in K:
        d = dict(m.n[x])
        up = [a for a in m.ancestors(x) if a in K]
        d["parent"] = up[0] if up else None
        new[x] = d
    for y in K:
        i = 0
        for x in sorted(k for k in K if new[k]["parent"] == y):      # ids are in document order
            if new[x]["sig"] == "Attribute": new[x]["pos"] = None
            else: new[x]["pos"], new[x]["name"] = i, None; i += 1
    return Inst(new)


def check_light(m, W, stats):
    if sum(1 for w in W if m.n[w]["sig"] == "Attribute") > 1 and not LIGHT_ANY: return
    K = set(W) | {m.top(w) for w in W}
    assert len(K) <= 2 * len(W)
    p = prune_light(m, K)
    v = p.violations()
    assert not v, "lightly pruned instance breaks a rule: %r" % v
    for x in K:
        a, b = m.n[x], p.n[x]
        assert a["sig"] == b["sig"] and a.get("kind") == b.get("kind")
        assert (m.par(x) is None) == (p.par(x) is None), "top-ness changed"
        assert a.get("name") == b.get("name") or a["sig"] != "Attribute", "an attribute's name changed"
        for y in K: assert m.is_anc(x, y) == p.is_anc(x, y), "ancestry changed"
    stats["maxK"][len(W)] = max(stats["maxK"].get(len(W), 0), len(K))
    stats["checked"] += 1


def check(m, W, with_parents, stats):
    if LIGHT or LIGHT_ANY: return check_light(m, W, stats)
    K0, K = kept_set(m, W, with_parents)
    k = len(W)
    bound = (5 * k - 1) if with_parents else (4 * k - 1)
    assert len(K) <= bound, "bound: |K|=%d > %d" % (len(K), bound)
    stats["maxK"][k] = max(stats["maxK"].get(k, 0), len(K))
    p = prune(m, K)
    v = p.violations()
    assert not v, "pruned instance breaks a rule: %r" % v
    for x in K:
        a, b = m.n[x], p.n[x]
        assert a["sig"] == b["sig"] and a.get("kind") == b.get("kind")
        assert (m.par(x) is None) == (p.par(x) is None), "top-ness changed"
        assert a.get("name") == b.get("name") or a["sig"] != "Attribute", "an attribute's name changed"
        if m.par(x) in K: assert p.par(x) == m.par(x), "a kept holder was displaced"
        assert len(p.kids(x)) <= len(m.kids(x)), "a node gained contents"
        if x in K0:        # item 5, second half: attributes and children counted separately do not grow for these
            for role in ("name", "pos"):
                assert len([c for c in p.kids(x) if p.n[c].get(role) is not None]) <= len([c for c in m.kids(x) if m.n[c].get(role) is not None]), "a K0 node gained an attribute or a child"
    for x in K:
        for y in K:
            assert m.is_anc(x, y) == p.is_anc(x, y), "ancestry changed"
            assert m.before(x, y) == p.before(x, y), "order changed"
            assert m.lca(x, y) == p.lca(x, y), "meeting point changed"
            if m.par(y) == x: assert p.par(y) == x, "a holding was lost"
    if with_parents:
        for w in W:
            assert p.par(w) == m.par(w), "a named node's holder changed"
            assert p.n[w].get("name") == m.n[w].get("name")
            if m.n[w].get("pos") is not None:
                older = [s for s in m.kids(m.par(w)) if m.n[s].get("pos") is not None and m.n[s]["pos"] < m.n[w]["pos"]]
                assert p.n[w]["pos"] <= m.n[w]["pos"] and p.n[w]["pos"] == len([s for s in older if s in K])
    stats["checked"] += 1


def finish(nodes):
    """Give positions to children in id order (ids are in document order), so siblings are ordered by id."""
    for y in nodes:
        i = 0
        for x in sorted(nodes):
            if nodes[x]["parent"] == y and nodes[x].get("name") is None:
                nodes[x]["pos"] = i; i += 1
    return Inst(nodes)


def exhaustive(N):
    """Every instance with N nodes numbered so that a holder has a smaller number than what it holds."""
    def rec(i, nodes):
        if i == N:
            yield {x: dict(d) for x, d in nodes.items()}; return
        for sig in ("Root", "Element", "Attribute", "Text"):       # the other simple kinds obey Text's rules exactly
            holders = [j for j in range(i) if nodes[j]["sig"] in COMPLEX]
            if sig == "Root":
                nodes[i] = dict(sig=sig, parent=None, kind="RootKind"); yield from rec(i + 1, nodes)
            elif sig == "Element":
                for kind in KINDS[:2]:           # exhaustive mode: no kind or one, to keep the count as it was
                    for p in [None] + holders:
                        nodes[i] = dict(sig=sig, parent=p, kind=kind); yield from rec(i + 1, nodes)
            elif sig == "Attribute":
                for p in holders:
                    for nm in NAMES:
                        if any(nodes[j]["parent"] == p and nodes[j].get("name") == nm for j in range(i)): continue
                        nodes[i] = dict(sig=sig, parent=p, name=nm); yield from rec(i + 1, nodes)
            else:
                for p in holders:
                    nodes[i] = dict(sig=sig, parent=p); yield from rec(i + 1, nodes)
        nodes.pop(i, None)
    yield from rec(0, {})


def random_inst(rng):
    N = rng.randint(1, MAXN); nodes = {}
    for i in range(N):
        holders = [j for j in range(i) if nodes[j]["sig"] in COMPLEX]
        sig = rng.choice(SIGS if holders else ("Root", "Element"))
        if sig == "Root": nodes[i] = dict(sig=sig, parent=None, kind="RootKind")
        elif sig == "Element":
            p = rng.choice([None] + holders * 3) if holders else None
            nodes[i] = dict(sig=sig, parent=p, kind=rng.choice(KINDS))
        elif sig == "Attribute":
            # prefer deep chains and repeated names, which is where collisions come from
            p = rng.choice(holders[-3:] if rng.random() < 0.6 else holders)
            free = [nm for nm in ("a", "b", "c") if not any(nodes[j]["parent"] == p and nodes[j].get("name") == nm for j in range(i))]
            if not free: nodes[i] = dict(sig="Text", parent=p)
            else: nodes[i] = dict(sig=sig, parent=p, name=free[0] if rng.random() < 0.7 else rng.choice(free))
        else:
            nodes[i] = dict(sig=sig, parent=rng.choice(holders))
    return finish(nodes)


def main():
    mode = sys.argv[1]
    stats = dict(checked=0, maxK={})
    insts = 0
    if mode == "exhaustive":
        N = int(sys.argv[2])
        for n in range(1, N + 1):
            for nodes in exhaustive(n):
                m = finish(nodes); insts += 1
                assert not m.violations(), m.violations()
                for k in (1, 2, 3):
                    for W in itertools.combinations(range(n), k):
                        check(m, W, WITH_PARENTS, stats)
    else:
        count, seed = int(sys.argv[2]), int(sys.argv[3]); rng = random.Random(seed)
        for _ in range(count):
            m = random_inst(rng); insts += 1
            assert not m.violations(), m.violations()
            for _ in range(4):
                W = rng.sample(sorted(m.n), min(len(m.n), rng.randint(1, 4)))
                check(m, tuple(W), WITH_PARENTS, stats)
    print("mode=%s args=%s with_parents=%s instances=%d (instance, W) pairs checked=%d, all passed" %
          (mode, " ".join(sys.argv[2:]), WITH_PARENTS, insts, stats["checked"]))
    print("largest kept set seen, by number of named nodes: %r   (bound: %s)" %
          (dict(sorted(stats["maxK"].items())), "2k, light" if (LIGHT or LIGHT_ANY) else ("5k-1" if WITH_PARENTS else "4k-1")))


if __name__ == "__main__":
    main()
