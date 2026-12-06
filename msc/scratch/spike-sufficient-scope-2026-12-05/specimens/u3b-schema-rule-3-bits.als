-- The same with three names: the path from "none" to "all three" has 8 elements,
-- which carry 0+1+1+2+1+2+2+3 = 12 attributes between them: 20 nodes.
open u0core

one sig B0, B1, B2 extends Name {}
fun bits[e : Element] : set Name { e.attributes.Attribute }
pred succ3[n, m : Element] {
  (B0 not in bits[n] and bits[m] = bits[n] + B0)
  or (B0 in bits[n] and B1 not in bits[n] and bits[m] = bits[n] - B0 + B1)
  or (B0 + B1 in bits[n] and B2 not in bits[n] and bits[m] = B2)
}
fact Schema { all e : Element, c : e.children.elems & Element | succ3[e, c] }
fact OnlyElementsAndAttributes { no SimpleNode and no Attribute.attributes and no Attribute.children and no Kind - RootKind }

assert NeverFull3 { no z, f : Element | no bits[z] and bits[f] = B0 + B1 + B2 and f in z.^inside }
at11 : check NeverFull3 for 11 but 3 seq                                   -- the lemma's number for two named nodes with holders (5*2-1 = 9), and then some
at7e12a : check NeverFull3 for 3 seq, 3 Name, 1 Kind, 7 Element, 12 Attribute, 0 Text, 0 Nil, 0 IntNode, 0 Float, 0 Bool
at8e12a : check NeverFull3 for 3 seq, 3 Name, 1 Kind, 8 Element, 12 Attribute, 0 Text, 0 Nil, 0 IntNode, 0 Float, 0 Bool
