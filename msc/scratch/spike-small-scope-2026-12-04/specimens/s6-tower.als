-- G6. A tower. L0 has one declared atom. Each level above is a signature whose atoms carry a set of
-- atoms of the level below. L1 and L2 are forced to hold every such set (zero exists; every non-full one
-- has its binary successor). L3 is the "reachable prefix" form of s5b, so the model has small instances
-- and the claim "L3 never fills" has a smallest counterexample. Order on each level is defined from the
-- order on the level below (compare the highest element in which two sets differ).
one sig Z {}                          -- L0
sig L1 { m1: set Z }
sig L2 { m2: set L1 }
sig L3 { m3: set L2, nxt: lone L3 }

pred lt0[a, b: Z]  { no a }           -- never: one element
pred lt1[a, b: L1] { let d = (a.m1 - b.m1) + (b.m1 - a.m1) | some t: d | t in b.m1 and no u: d | lt0[t, u] }
pred lt2[a, b: L2] { let d = (a.m2 - b.m2) + (b.m2 - a.m2) | some t: d | t in b.m2 and no u: d | lt1[t, u] }

pred succ1[x, y: L1] { some b: Z - x.m1  | (no u: Z - x.m1  | lt0[u, b]) and y.m1 = b + { e: x.m1 | lt0[b, e] } }
pred succ2[x, y: L2] { some b: L1 - x.m2 | (no u: L1 - x.m2 | lt1[u, b]) and y.m2 = b + { e: x.m2 | lt1[b, e] } }
pred succ3[x, y: L3] { some b: L2 - x.m3 | (no u: L2 - x.m3 | lt2[u, b]) and y.m3 = b + { e: x.m3 | lt2[b, e] } }

fact full1 { some x: L1 | no x.m1 }
fact full1b { all x: L1 | x.m1 != Z  implies some y: L1 | succ1[x, y] }
fact full2 { some x: L2 | no x.m2 }
fact full2b { all x: L2 | x.m2 != L1 implies some y: L2 | succ2[x, y] }

fact top   { some z: L3 | no z.m3 and L3 in z.*nxt }
fact topb  { all x: L3 | all y: x.nxt | succ3[x, y] }

assert L3neverFull { no x: L3 | x.m3 = L2 }
floor1:  run {} for 1 L1, 4 L2, 4 L3
floor2:  run {} for 2 L1, 3 L2, 4 L3
small:   run {} for 2 L1, 4 L2, 1 L3
t15:     check L3neverFull for 2 L1, 4 L2, 15 L3
t16:     check L3neverFull for 2 L1, 4 L2, 16 L3
