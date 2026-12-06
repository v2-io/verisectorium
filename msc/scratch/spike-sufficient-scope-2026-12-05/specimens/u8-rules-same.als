-- The chikara spike's test C, rebuilt here: the generated model with its rules as a predicate and not a fact,
-- beside the two hand-written facts of udon's spec/alloy-def/core.md and root.md, copied as predicates.

module u8

sig Name {}   -- an «attribute-name»

sig Kind {}   -- an «element-kind»

one sig RootKind extends Kind {}   -- the «element-kind» a root has

enum BoolValue { True, False }

abstract sig Node {}

abstract sig SimpleNode extends Node {}   -- a «node» that holds only a value

sig Text extends SimpleNode {}   -- provisional; its content is left out; carries a string, which Alloy has no use for

sig Nil extends SimpleNode {}

sig IntNode extends SimpleNode {
  value : one Int
}

sig Float extends SimpleNode {}   -- carries a float, which Alloy has no use for

sig Bool extends SimpleNode {
  value : one BoolValue
}

abstract sig ComplexNode extends Node {   -- a «node» that can have «attributes» and children
  attributes : Name -> lone Attribute,
  children : seq (Element + SimpleNode)   -- each is a ChildNode
}

sig Element extends ComplexNode {
  kind : lone Kind
}

sig Root extends Element {}   -- what a text is read into

sig Attribute extends ComplexNode {}   -- its name is the name its parent holds it under

fun inside : ComplexNode -> Node {
  { c : ComplexNode, n : Node | n in c.attributes[Name] or n in c.children.elems }
}

fun nameOf[a : Attribute] : set Name {
  { n : Name | some c : ComplexNode | c.attributes[n] = a }
}

fun tops : set ComplexNode { { c : ComplexNode | no inside.c } }

fun branch[n : Node] : set Node { n.*inside }

pred Gen_udon_core {
  all x : SimpleNode | one children.x
  all x : Element | lone children.x
  no inside.Root
  all e : Element | e in Root iff e.kind = RootKind
  all x : Attribute | one attributes.x
  no n : Node | n in n.^inside
}


-- GAP: how a root says which sort it is (a file, a partial, a logical one, a result): a trait, which is an attribute holding true

-- GAP: what else a root carries about where its text came from

-- GAP: whether nil, int, float and bool may be an element's children or only an attribute's

-- GAP: the full definition of text

-- GAP: any other kinds of simple node


-- from spec/alloy-def/core.md, `fact Tree`, verbatim but for the first line
pred Hand_Tree {
  -- An «attribute» has exactly one parent, and one name there.
  all a : Attribute | one attributes.a
  -- A «simple·node» has exactly one parent, and one position there.
  all s : SimpleNode | one children.s
  -- An «element» has at most one parent, and one position there.
  all e : Element | lone children.e
  -- Nothing is inside itself, at any depth.
  no n : Node | n in n.^inside
}
-- from spec/alloy-def/root.md, `fact RootIsTheTop`, verbatim but for the first line
pred Hand_RootIsTheTop {
  all e : Element | e in Root iff e.kind = RootKind
  no inside.Root
}

-- The pruning lemma's number for a failure naming one node with its holder is 5*1-1 = 4.
RulesSame4 : check { Gen_udon_core iff (Hand_Tree and Hand_RootIsTheTop) } for 4 but 3 seq
RulesSame6 : check { Gen_udon_core iff (Hand_Tree and Hand_RootIsTheTop) } for 6 but 3 seq
NotVacuous : run { Gen_udon_core and some Root and some Attribute and some Text } for 4 but 3 seq
-- The check can fail: the hand-written rules with one word changed (an element exactly one holder).
pred Hand_Tree_changed {
  all a : Attribute | one attributes.a
  all s : SimpleNode | one children.s
  all e : Element | one children.e
  no n : Node | n in n.^inside
}
RulesDiffer4 : check { Gen_udon_core iff (Hand_Tree_changed and Hand_RootIsTheTop) } for 4 but 3 seq
