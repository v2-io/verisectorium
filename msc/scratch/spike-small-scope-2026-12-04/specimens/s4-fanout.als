-- G4. No cycle among the signatures: A needs B needs C needs D. Each atom has exactly two children,
-- and no child has two parents. One A then needs 2 B, 4 C, 8 D.
sig A { ka: set B }
sig B { kb: set C }
sig C { kc: set D }
sig D {}
fact two    { all a: A | #a.ka = 2   all b: B | #b.kb = 2   all c: C | #c.kc = 2 }
fact noShare{ all b: B | lone ka.b   all c: C | lone kb.c   all d: D | lone kc.d }
fact start  { some A }
assert bogus { no A }                 -- false in every instance there is
any3:    run {} for 3
bogus3:  check bogus for 3            -- "passes"
any7:    run {} for 1 A, 2 B, 4 C, 7 D
any8:    run {} for 1 A, 2 B, 4 C, 8 D
bogus8:  check bogus for 1 A, 2 B, 4 C, 8 D
