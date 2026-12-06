-- A claim that names an absolute position. Its failure names one node (the child at position 4),
-- and the lemma's number for one named node with its holder is 5*1-1 = 4. A sequence with something
-- at position 4 has five things in it, so the smallest counterexample has 6 nodes.
-- Pruning renumbers positions, so "is at position 4" is not among the things it keeps.
open u0core
assert NothingAtPosition4 { no c : ComplexNode | some c.children[4] }
at4 : check NothingAtPosition4 for 4 but 5 seq
at5 : check NothingAtPosition4 for 5 but 5 seq
at6 : check NothingAtPosition4 for 6 but 5 seq
