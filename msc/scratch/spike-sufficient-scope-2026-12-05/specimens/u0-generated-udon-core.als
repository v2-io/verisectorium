-- generated from udon_core by lower_alloy.rb; do not edit

module udon_core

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

fact { Gen_udon_core }

-- GAP: how a root says which sort it is (a file, a partial, a logical one, a result): a trait, which is an attribute holding true

-- GAP: what else a root carries about where its text came from

-- GAP: whether nil, int, float and bool may be an element's children or only an attribute's

-- GAP: the full definition of text

-- GAP: any other kinds of simple node

