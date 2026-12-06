-- From the independent reader (finding 3), rerun here. The generated file carries, as a GAP, "whether nil, int,
-- float and bool may be an element's children or only an attribute's". Resolved the second way, it is a rule
-- tying what a node is to what holds it, and light pruning (named nodes and their tops) no longer applies.
open u0core
fact ValuesOnlyUnderAttributes { all v : Nil + IntNode + Float + Bool | children.v.Int in Attribute }
s2 : check { no x : Node | x in Nil } for 2 but 3 seq
s3 : check { no x : Node | x in Nil } for 3 but 3 seq
s4 : check { no x : Node | x in Nil } for 4 but 3 seq   -- 5*1-1, the with-holders number
