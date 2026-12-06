-- The cleanest case of a rule that pruning does not keep: which kind an element may have
-- depends on the kind of the element holding it. Nine kinds in a chain K1 -> K2 -> ... -> K9.
-- Claim: an element of kind K9 is never under an element of kind K1.
-- The failure names two elements and says only things the lemma keeps (their kinds, and "under"),
-- so the lemma's number would be 4*2-1 = 7. The smallest counterexample is the chain of nine.
open u0core

one sig K1, K2, K3, K4, K5, K6, K7, K8, K9 extends Kind {}
fun nxt : Kind -> Kind { K1->K2 + K2->K3 + K3->K4 + K4->K5 + K5->K6 + K6->K7 + K7->K8 + K8->K9 }
fact Schema { all e : Element, c : e.children.elems & Element | c.kind = e.kind.nxt and some c.kind }
fact AttributesHoldNothing { no Attribute.attributes and no Attribute.children }

assert NoK9UnderK1 { no a, b : Element | a.kind = K1 and b.kind = K9 and b in a.^inside }
run   SchemaHasInstances { some e : Element | some e.children.elems & Element } for 4 but 3 seq
at7 : check NoK9UnderK1 for 7 but 3 seq, 10 Kind
at8 : check NoK9UnderK1 for 8 but 3 seq, 10 Kind
at9 : check NoK9UnderK1 for 9 but 3 seq, 10 Kind
