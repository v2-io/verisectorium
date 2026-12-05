-- Which side of an assertion is the expensive one? Facts purely universal (acyclic, r is a partial function).
sig N { r: lone N }
one sig Root extends N {}
fact { no iden & ^r }
-- (i) the assertion ASSERTS reachability; its negation denies a path: two named atoms.
assert allReach { all n: N | n in Root.*r }
-- (ii) the assertion DENIES reachability beyond 3 steps; its negation asserts a path.
assert noFar { all n: N | n in Root.^r implies n in Root.(r + r.r + r.r.r) }
reach2: check allReach for 2
reach6: check allReach for 6
far4:   check noFar for 4
far5:   check noFar for 5
