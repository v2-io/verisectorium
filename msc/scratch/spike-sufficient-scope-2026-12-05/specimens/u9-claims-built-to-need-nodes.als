-- Claims built by hand to need as many nodes as I could make them need while saying only what pruning keeps.
-- For each: the smallest scope with a counterexample, against the lemma's number.
open u0core
fun nm[x : Node] : set Name { (ComplexNode.attributes).x }

-- T1. Two attributes with one name, neither above the other, with the same tops above them.
-- Named: 2. Says: signature, name, above, is-a-top. Lemma: 4*2-1 = 7.
pred t1[x1, x2 : Attribute] {
  x1 != x2 and nm[x1] = nm[x2] and x1 not in x2.^inside and x2 not in x1.^inside
  all y : Node | no inside.y implies (x1 in y.^inside iff x2 in y.^inside)
}
T1s3 : check { no x1, x2 : Attribute | t1[x1, x2] } for 3 but 3 seq
T1s4 : check { no x1, x2 : Attribute | t1[x1, x2] } for 4 but 3 seq
T1s7 : check { no x1, x2 : Attribute | t1[x1, x2] } for 7 but 3 seq

-- T2. The same, and neither is directly inside a top. (Uses "directly inside" of a named node: with holders, 5*2-1 = 9.)
pred t2[x1, x2 : Attribute] {
  t1[x1, x2]
  all y : Node | no inside.y implies (x1 not in y.inside and x2 not in y.inside)
}
T2s4 : check { no x1, x2 : Attribute | t2[x1, x2] } for 4 but 3 seq
T2s5 : check { no x1, x2 : Attribute | t2[x1, x2] } for 5 but 3 seq
T2s9 : check { no x1, x2 : Attribute | t2[x1, x2] } for 9 but 3 seq

-- T3. Three attributes with one name, pairwise neither above the other, same tops, none directly inside a top,
-- and no two directly inside the same node. Named: 3. With holders: 5*3-1 = 14.
pred t3[x1, x2, x3 : Attribute] {
  disj[x1, x2, x3] and nm[x1] = nm[x2] and nm[x2] = nm[x3]
  no (x1 + x2 + x3) & (x1 + x2 + x3).^inside
  all y : Node | no inside.y implies ((x1 in y.^inside iff x2 in y.^inside) and (x2 in y.^inside iff x3 in y.^inside))
  all y : Node | no inside.y implies no (x1 + x2 + x3) & y.inside
}
T3s6 : check { no x1, x2, x3 : Attribute | t3[x1, x2, x3] } for 6 but 3 seq
T3s7 : check { no x1, x2, x3 : Attribute | t3[x1, x2, x3] } for 7 but 3 seq
T3s8 : check { no x1, x2, x3 : Attribute | t3[x1, x2, x3] } for 8 but 3 seq
