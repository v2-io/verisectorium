-- G1. A join chain hides witnesses: the negation of `r.r.r.r in r` needs a path of five atoms,
-- but only if something stops the path from folding back on itself.
sig N { r: set N }
pred acyclic { no iden & ^r }
assert folded   { r.r.r.r in r }
assert unfolded { acyclic implies r.r.r.r in r }
folded1:   check folded for 1
folded2:   check folded for 2
unfolded4: check unfolded for 4
unfolded5: check unfolded for 5
