-- 02 §1 lists "an upper bound on a count of a shrinking expression" as surviving deletion of atoms.
-- Fact: at most two A. Claim: any three A's include a repeat (true wherever the fact means what it says).
sig A {}
fact atMostTwo { #A <= 2 }
assert noThree { all a, b, c: A | a = b or b = c or a = c }
tight3: check noThree for 3
wide7:  check noThree for 7
wide8:  check noThree for 8
wide8w: check noThree for 8 but 5 Int
any8:   run { #A = 8 } for 8
