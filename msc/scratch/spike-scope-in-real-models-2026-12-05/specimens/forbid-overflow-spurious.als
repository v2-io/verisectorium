// From an Alloy4Fun "Graphs" submission (exercise: the graph is oriented, i.e. has no symmetric edges).
// In real arithmetic `s` and `o` are equivalent: #(adj - ~adj) = #adj exactly when adj & ~adj is empty.
//
//   alloy exec -f    -s glucose -c '*' forbid-overflow-spurious.als   -> c3 UNSAT, c4 SAT,  c3w UNSAT, c4w UNSAT
//   alloy exec -f -n -s glucose -c '*' forbid-overflow-spurious.als   -> c3 SAT,   c4 SAT,  c3w UNSAT, c4w UNSAT
//
// (-n is "forbid overflow"; observed 2026-12-05 with Alloy 6.2.0.) With 6-bit integers neither scope has a
// counterexample. With the default 4 bits, wrap-around gives one at 4 nodes (16 edges wraps to 0), and the
// forbid-overflow option gives one already at 3 nodes: an instance with 8 edges, where #adj overflows.
//
// Narrowed by the independent reader (de-novo-feedback-1.md, finding 7) and re-run by me: the `iff` is not needed.
// At 3 nodes with -n,
//     check s_imp_o3 { s implies o }        SAT    (default: UNSAT)
//     check o_imp_s3 { o implies s }        UNSAT  (default: UNSAT)
//     run   s_and_noto { s and not o }      UNSAT  (default: UNSAT)
//     run   both_false_8 { not s and not o and #adj = 8 }   UNSAT (default: SAT)
// I first read this as "a check and the run of its own negation disagree". The cross-model audit of 2026-12-06
// showed that reading is wrong, and I re-ran its commands: at 3 nodes with -n,
//     run   not_s_imp_o { not (s implies o) }   SAT    (agrees with check s_imp_o3)
//     check nots_or_o   { (not s) or o }        UNSAT  (agrees with run s_and_noto)
// So a check and the run of its literal negation agree. What differ are two ways of writing one condition:
// `s implies o` and `(not s) or o`.
sig Node { adj : set Node }
pred s { #(adj - ~adj) = #adj }
pred o { no adj & ~adj }
check c3 { s iff o } for 3
check c4 { s iff o } for 4
check c3w { s iff o } for 3 but 6 Int
check c4w { s iff o } for 4 but 6 Int
check s_imp_o3 { s implies o } for 3
check o_imp_s3 { o implies s } for 3
run   s_and_noto { s and not o } for 3
run   both_false_8 { not s and not o and #adj = 8 } for 3
// Added after the cross-model audit of 2026-12-06 (msc/notes/33-...feedback-1.md, section 2.1):
run   not_s_imp_o { not (s implies o) } for 3
check nots_or_o { (not s) or o } for 3
