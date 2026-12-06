-- A rule that ties what an element holds to what its holder holds, added to udon's generated model.
-- Each element's "number" is the set of names it has attributes under (B0 is the low bit).
-- Rule: an element directly inside an element has the next number. Nothing is forced to exist.
-- Claim: an element with every name is never under an element with none.
-- The failure names two elements; the pruning lemma would give 4*2-1 = 7 nodes. It does not apply:
-- the rule denies "directly inside" for a pair unless their contents agree, and pruning makes new pairs.
open u0core

one sig B0, B1 extends Name {}
fun bits[e : Element] : set Name { e.attributes.Attribute }
pred succ2[n, m : Element] {
  (B0 not in bits[n] and bits[m] = bits[n] + B0)
  or (B0 in bits[n] and B1 not in bits[n] and bits[m] = B1)
}
fact Schema { all e : Element, c : e.children.elems & Element | succ2[e, c] }
-- Without the next line the first run of this file found a counterexample at 7: the path went through
-- an attribute (element, attribute, element), which the rule above says nothing about.
fact AttributesHoldNothing { no Attribute.attributes and no Attribute.children }

assert NeverFull2 { no z, f : Element | no bits[z] and bits[f] = B0 + B1 and f in z.^inside }
run   SchemaHasInstances { some e : Element | some e.children.elems & Element } for 4 but 3 seq
at7 : check NeverFull2 for 7 but 3 seq
at8 : check NeverFull2 for 8 but 3 seq
at10 : check NeverFull2 for 10 but 3 seq
