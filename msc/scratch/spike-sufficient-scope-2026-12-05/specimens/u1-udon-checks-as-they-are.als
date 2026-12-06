-- udon's own checks against the generated model, at the scope udon uses and around it.
-- The model text below the line is specimens/u0-generated-udon-core.als without its module line.
open u0core

check UnderOneTop6 { all n : Node | no inside.n or (one t : tops | n in t.^inside) } for 6 but 3 seq
check OneNameEach6 { all a : Attribute | one nameOf[a] } for 6 but 3 seq
check OnlyTheRootIsParentless6 { all r : Root, n : branch[r] | no inside.n iff n = r } for 6 but 3 seq
check EveryTopIsAnElement6 { tops in Element } for 6 but 3 seq
check ValuesAreNeverAlone6 { all v : Nil + IntNode + Float + Bool | one children.v } for 6 but 3 seq
run anything6 {} for 6 but 3 seq
run deep6 { some n : Node | #(inside.^inside).n >= 0 and some r : Root | some r.inside.inside.inside.inside } for 6 but 3 seq
