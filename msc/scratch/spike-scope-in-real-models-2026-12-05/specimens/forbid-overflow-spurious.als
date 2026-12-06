// From an Alloy4Fun "Graphs" submission (exercise: the graph is oriented, i.e. has no symmetric edges).
// In real arithmetic `s` and `o` are equivalent: #(adj - ~adj) = #adj exactly when adj & ~adj is empty.
//
//   alloy exec -f    -s glucose -c '*' forbid-overflow-spurious.als   -> c3 UNSAT, c4 SAT,  c3w UNSAT, c4w UNSAT
//   alloy exec -f -n -s glucose -c '*' forbid-overflow-spurious.als   -> c3 SAT,   c4 SAT,  c3w UNSAT, c4w UNSAT
//
// (-n is "forbid overflow"; observed 2026-12-05 with Alloy 6.2.0.) With 6-bit integers neither scope has a
// counterexample. With the default 4 bits, wrap-around gives one at 4 nodes (16 edges wraps to 0), and the
// forbid-overflow option gives one already at 3 nodes: an instance with 8 edges, where #adj overflows.
sig Node { adj : set Node }
pred s { #(adj - ~adj) = #adj }
pred o { no adj & ~adj }
check c3 { s iff o } for 3
check c4 { s iff o } for 4
check c3w { s iff o } for 3 but 6 Int
check c4w { s iff o } for 4 but 6 Int
