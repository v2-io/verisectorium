-- G2. Closure against a three-step unrolling of it.
sig N { r: set N }
pred acyclic { no iden & ^r }
assert unroll3        { ^r in r + r.r + r.r.r }
assert unroll3acyclic { acyclic implies ^r in r + r.r + r.r.r }
u3:  check unroll3 for 3
u4:  check unroll3 for 4
ua4: check unroll3acyclic for 4
ua5: check unroll3acyclic for 5
