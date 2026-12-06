-- Route 2. The only fact is the rules that forbid (u0split.als). A rule that makes something exist
-- is assumed only at the nodes the claim names. What is then searched for is "some named atoms, and
-- nothing else has to exist", so a check at that many atoms is complete for the weakened question,
-- and no counterexample to the weakened question means none to the real one.
open u0split

-- OneNameEach. Named: the attribute, its holder and name (from held), and for "two names" two more holders and names.
p_OneNameEach : check { all a : Attribute | held[a] implies one nameOf[a] } for 4 but 3 seq
-- EveryTopIsAnElement. Named: the complex node, and its holder if it is an attribute.
p_EveryTopIsAnElement : check { all c : ComplexNode | held[c] implies (no inside.c implies c in Element) } for 2 but 3 seq
-- ValuesAreNeverAlone. Named: the value, its holder (from held), and a second holder for "held twice".
-- (My first version of this file ran it at 2, having counted only the value and one holder.)
p_ValuesAreNeverAlone : check { all v : Nil + IntNode + Float + Bool | held[v] implies one children.v } for 3 but 3 seq
-- OnlyTheRootIsParentless, with "n is under r" weakened to what it implies in one step: n is directly inside something.
-- Named: the root, the node, the node's holder. (First run at 2: the same miscount.)
p_OnlyTheRootIsParentless : check { all r : Root, n : Node | (n = r or some inside.n) implies (no inside.n iff n = r) } for 3 but 3 seq

-- Each of these can fail: the same claims with the assumption left out.
c_OneNameEach : check { all a : Attribute | one nameOf[a] } for 4 but 3 seq
c_EveryTopIsAnElement : check { all c : ComplexNode | no inside.c implies c in Element } for 2 but 3 seq
c_ValuesAreNeverAlone : check { all v : Nil + IntNode + Float + Bool | one children.v } for 3 but 3 seq

-- UnderOneTop. This check finds nothing (an unheld attribute simply counts as a top), at this scope or,
-- at any (each node still has at most one holder, nothing is inside itself, and instances are finite, so
-- following holders ends at exactly one node with none). But route 2's reasoning does not make that a proof at
-- any scope: the failure it searches for includes "everything above n has a holder", which is a
-- for-all-there-exists and not "some named atoms". The claim is true only because instances are finite
-- (an endless chain of holders would falsify it), and route 2 cannot use finiteness.
w_UnderOneTop_named  : check { all n : Node | held[n] implies (no inside.n or (one t : tops | n in t.^inside)) } for 6 but 3 seq
