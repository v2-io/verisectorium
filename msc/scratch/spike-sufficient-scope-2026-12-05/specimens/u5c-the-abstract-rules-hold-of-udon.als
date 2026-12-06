-- That udon's tree satisfies u5's rules, with `up` read as "is above". Bounded evidence only (scope 5):
-- the last one is UnderOneTop's own content, and none of these is made a proof by anything in this file.
open u0core
fun up : Node -> Node { ~(^inside) }
b1 : check { no iden & up } for 5 but 3 seq
b2 : check { up.up in up } for 5 but 3 seq
b3 : check { all x : Node, a, b : x.up | a = b or a in b.up or b in a.up } for 5 but 3 seq
b4 : check { no tops.up } for 5 but 3 seq
b5 : check { all h : Node - tops | some t : tops | t in h.up } for 5 but 3 seq
