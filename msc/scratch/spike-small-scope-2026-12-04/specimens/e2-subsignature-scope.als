-- Per signature means per TOP-LEVEL signature. The failure of noSub1 names one Super atom that must be a Sub1.
-- Scopes written per sub-signature miss it; the count belongs to the parent, with the children left unbounded.
-- (Found by the cross-family audit of 2026-12-06; rerun here.)
sig Super {}
sig Sub1, Sub2 extends Super {}
assert noSub1 { all x: Super | x not in Sub1 }
a: check noSub1 for 1 Super, 0 Sub1, 0 Sub2
b: check noSub1 for 0 Super, 1 Sub1, 0 Sub2
c: check noSub1 for 1 Super
