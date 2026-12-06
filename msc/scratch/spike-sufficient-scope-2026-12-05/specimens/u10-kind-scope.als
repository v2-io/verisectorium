-- From the independent reader (de-novo-feedback-1.md, finding 2), rerun here. A claim inside the covered form
-- whose smallest counterexample has 2 nodes but 3 Kind atoms: `one sig RootKind extends Kind` takes one atom of
-- the Kind scope whether or not there is a root, and the two elements have different kinds.
open u0core
pred bad[x : Node] {
  x in Element and not (no inside.x)
  all y : Node | y in Element and not (y in Root) and not (no y.kind)
  all y : Node | y = x or not (x.kind = y.kind)
}
s2   : check { no x : Node | bad[x] } for 2 but 3 seq
s3   : check { no x : Node | bad[x] } for 3 but 3 seq
s2k3 : check { no x : Node | bad[x] } for 2 but 3 seq, 3 Kind
