-- For the debrief: a check whose "no counterexample" at a small scope is a proof for every scope.
-- Facts force nothing to exist (set fields; "no cycles" forbids). The failure of each claim names its atoms.
sig N { r: set N }
fact acyclic { no iden & ^r }
assert noTwoCycle  { no x, y: N | x->y in r and y->x in r }     -- failure names 2 atoms
assert transitive  { r.r in r }                                   -- failure names 3 atoms; false
two2:   check noTwoCycle for 2      -- none, and 2 is all the failure can name: a proof
two8:   check noTwoCycle for 8      -- (agrees)
tr2:    check transitive for 2      -- none: but the failure names 3, so this says nothing yet
tr3:    check transitive for 3      -- counterexample
